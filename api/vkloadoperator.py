from contextlib import closing
from decimal import Decimal
from io import StringIO
import os

import arrow
import pandas as pd
import requests
from airflow.exceptions import AirflowFailException

from SQLExecuteQueryCustomOperator import SQLExecuteQueryCustomOperator


class VKLoadOperator(SQLExecuteQueryCustomOperator):
    def __init__(self, sql, conn_id, **kwargs) -> None:
        super().__init__(sql="", **kwargs)
        self.conn_id = conn_id

    def execute(self, context: "Context") -> None:
        hook = self.get_db_hook()

        target_table = self.params["TARGET_TABLE"]
        hook.run(sql=f"TRUNCATE {target_table}")

        api_token = os.environ["VK_API_KEY"]
        account_id = os.environ["VK_ACCID"]

        report = self.params["REPORT"].strip("/")
        is_dict = str(self.params.get("REPORT_TYPE", "")).lower() == "dict"
        header = [c.strip() for c in self.params["SRC_COLUMN_LIST"].split(",") if c.strip()]

        base_url = f"https://gate.s-tools.app/v3/api/services/vk_ads/accounts/{account_id}"
        headers = {
            "Authorization": f"Bearer {api_token}",
            "Content-Type": "application/json",
            "Accept": "application/json",
        }

        if is_dict:
            url = f"{base_url}/{report}/get"
            if self.params.get("FIELDS"):
                fields = [f.strip() for f in self.params["FIELDS"].split(",") if f.strip()]
            else:
                fields = []
                for col in header:
                    if col == "id":
                        continue
                    mapped = "utm_settings" if col == "url" else col
                    if mapped not in fields:
                        fields.append(mapped)

            body = {"fields": fields}
            self.log.info(f"Fetching VK Ads dict {report}, fields={fields}")
            response = requests.post(url, headers=headers, json=body)
            response.encoding = "utf-8-sig"

            if response.status_code != 200:
                raise AirflowFailException(
                    f"VK Ads API HTTP error: {response.status_code} - {response.text}"
                )

            payload = response.json()
            if payload.get("code") != 10000:
                raise AirflowFailException(
                    f"VK Ads API error: code={payload.get('code')}, "
                    f"message={payload.get('message')}, trace_id={payload.get('trace_id')}"
                )

            data = payload.get("data")
            items = data if isinstance(data, list) else (data or {}).get("rows") or []
            if not items:
                self.log.info("No records returned for VK Ads dict request.")
            else:
                rows = []
                for item in items:
                    row = dict(item)
                    if "url" in header:
                        if item.get("url") not in (None, ""):
                            row["url"] = item.get("url")
                        elif isinstance(item.get("utm_settings"), dict):
                            row["url"] = item["utm_settings"].get("url_with_utm_tags")
                        else:
                            row["url"] = item.get("utm_settings")
                    rows.append(row)
                df = pd.DataFrame(rows)
                for col in header:
                    if col not in df.columns:
                        df[col] = None
                buf = StringIO()
                df[header].to_csv(buf, index=False, header=False, encoding="utf-8-sig")
                buf.seek(0)

                with closing(hook.get_conn()) as conn:
                    with closing(conn.cursor()) as cur:
                        self.sql = (
                            f"COPY {target_table} FROM STDIN "
                            "WITH (FORMAT CSV, HEADER FALSE, DELIMITER ',')"
                        )
                        cur.copy_expert(self.sql, buf)
                        self.log.info(f"COPY {cur.rowcount}")
                        conn.commit()
        else:
            url = f"{base_url}/{report}/report/get"
            if self.params.get("DIMENSIONS"):
                dimensions = [d.strip() for d in self.params["DIMENSIONS"].split(",") if d.strip()]
            else:
                dimensions = ["ad_id", "date"]
            if self.params.get("METRICS"):
                metrics = [m.strip() for m in self.params["METRICS"].split(",") if m.strip()]
            else:
                metrics = ["impressions", "clicks", "cost"]

            chunk = int(self.params.get("CHUNK_DAYS", 90))
            if self.params.get("START_DATE"):
                lb = arrow.get(self.params["START_DATE"])
                rb = arrow.get(self.params["REPORT_DATE"]).shift(days=-1)
            elif self.params.get("DELTA_DURATION"):
                lb = arrow.get(self.params["REPORT_DATE"]).shift(
                    days=-int(self.params["DELTA_DURATION"])
                )
                rb = arrow.get(self.params["REPORT_DATE"]).shift(days=-1)
            else:
                lb = arrow.get(self.params["REPORT_DATE"]).shift(days=-1)
                rb = lb

            date_ranges = []
            while lb <= rb:
                chunk_end = (
                    lb.shift(days=+(chunk - 1)) if lb.shift(days=+(chunk - 1)) <= rb else rb
                )
                date_ranges.append((lb.strftime("%Y-%m-%d"), chunk_end.strftime("%Y-%m-%d")))
                lb = chunk_end.shift(days=+1)

            for start_date, end_date in date_ranges:
                body = {
                    "start_date": start_date,
                    "end_date": end_date,
                    "dimensions": dimensions,
                    "metrics": metrics,
                }
                self.log.info(f"Fetching VK Ads report {report} ({start_date} - {end_date})")
                response = requests.post(url, headers=headers, json=body)
                response.encoding = "utf-8-sig"

                if response.status_code != 200:
                    raise AirflowFailException(
                        f"VK Ads API HTTP error: {response.status_code} - {response.text}"
                    )

                payload = response.json()
                if payload.get("code") != 10000:
                    raise AirflowFailException(
                        f"VK Ads API error: code={payload.get('code')}, "
                        f"message={payload.get('message')}, trace_id={payload.get('trace_id')}"
                    )

                items = (payload.get("data") or {}).get("rows") or []
                if not items:
                    self.log.info(f"No records returned for {start_date} - {end_date}.")
                    continue

                rows = []
                for item in items:
                    row = {**(item.get("dimensions") or {}), **(item.get("metrics") or {})}
                    if "cost" in row:
                        raw_cost = row.get("cost")
                        if raw_cost is None or raw_cost == "":
                            row["cost"] = None
                        else:
                            scaled = Decimal(str(raw_cost)) / Decimal("10000")
                            row["cost"] = format(scaled, "f").rstrip("0").rstrip(".") or "0"
                    if "spend" in header and "spend" not in row:
                        row["spend"] = row.get("cost")
                    rows.append(row)

                df = pd.DataFrame(rows)
                for col in header:
                    if col not in df.columns:
                        df[col] = None
                buf = StringIO()
                df[header].to_csv(buf, index=False, header=False, encoding="utf-8-sig")
                buf.seek(0)

                with closing(hook.get_conn()) as conn:
                    with closing(conn.cursor()) as cur:
                        self.sql = (
                            f"COPY {target_table} FROM STDIN "
                            "WITH (FORMAT CSV, HEADER FALSE, DELIMITER ',')"
                        )
                        cur.copy_expert(self.sql, buf)
                        self.log.info(f"COPY {cur.rowcount}")
                        conn.commit()
