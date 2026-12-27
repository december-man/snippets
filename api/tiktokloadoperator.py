from contextlib import closing
from io import StringIO
import json
import os

import arrow
import pandas as pd
import requests
from airflow.exceptions import AirflowFailException

from SQLExecuteQueryCustomOperator import SQLExecuteQueryCustomOperator


class TikTokLoadOperator(SQLExecuteQueryCustomOperator):
    def __init__(self, sql, conn_id, **kwargs) -> None:
        super().__init__(sql="", **kwargs)
        self.conn_id = conn_id

    def execute(self, context: "Context") -> None:
        hook = self.get_db_hook()

        target_table = self.params["TARGET_TABLE"]
        hook.run(sql=f"TRUNCATE {target_table}")

        api_token = os.environ["TIKTOK_API_KEY"]
        advertiser_id = os.environ["TIKTOK_ACCID"]

        endpoint = self.params["ENDPOINT"].strip("/")
        url = f"https://business-api.tiktok.com/open_api/v1.3/{endpoint}/"
        headers = {
            "Access-Token": api_token,
            "Content-Type": "application/json",
        }

        page_size = int(self.params.get("PAGE_SIZE", 1000))
        is_report = endpoint == "report/integrated/get"

        if is_report:
            dimensions = [d.strip() for d in self.params["DIMENSIONS"].split(",")]
            metrics = [m.strip() for m in self.params["METRICS"].split(",")]
            header = dimensions + metrics

            chunk = 30
            if self.params.get("START_DATE"):
                lb = arrow.get(self.params["START_DATE"])
                rb = arrow.get(self.params["REPORT_DATE"]).shift(days=-1)
            elif self.params.get("DELTA_DURATION"):
                lb = arrow.get(self.params["REPORT_DATE"]).shift(days=-self.params["DELTA_DURATION"])
                rb = arrow.get(self.params["REPORT_DATE"]).shift(days=-1)
            else:
                lb = arrow.get(self.params["REPORT_DATE"]).shift(days=-1)
                rb = lb

            date_ranges = []
            while lb <= rb:
                chunk_end = lb.shift(days=+(chunk - 1)) if lb.shift(days=+(chunk - 1)) <= rb else rb
                date_ranges.append((lb.strftime("%Y-%m-%d"), chunk_end.strftime("%Y-%m-%d")))
                lb = chunk_end.shift(days=+1)
        else:
            header = [c.strip() for c in self.params["SRC_COLUMN_LIST"].split(",")]
            date_ranges = [(None, None)]

        for start_date, end_date in date_ranges:
            page = 1
            while True:
                req_params = {
                    "advertiser_id": advertiser_id,
                    "page": page,
                    "page_size": page_size,
                }
                if is_report:
                    req_params.update(
                        {
                            "report_type": self.params.get("REPORT_TYPE", "BASIC"),
                            "data_level": self.params["DATA_LEVEL"],
                            "dimensions": json.dumps(dimensions),
                            "metrics": json.dumps(metrics),
                            "start_date": start_date,
                            "end_date": end_date,
                        }
                    )
                    self.log.info(
                        f"Fetching TikTok report {endpoint} ({start_date} - {end_date}), page {page}"
                    )
                else:
                    req_params["fields"] = json.dumps(header)
                    self.log.info(f"Fetching TikTok entity {endpoint}, page {page}")

                response = requests.get(url, headers=headers, params=req_params)
                response.encoding = "utf-8-sig"

                if response.status_code != 200:
                    raise AirflowFailException(
                        f"TikTok API HTTP error: {response.status_code} - {response.text}"
                    )

                payload = response.json()
                if payload.get("code") != 0:
                    raise AirflowFailException(
                        f"TikTok API error: code={payload.get('code')}, "
                        f"message={payload.get('message')}, request_id={payload.get('request_id')}"
                    )

                data = payload.get("data") or {}
                items = data.get("list") or []
                if not items:
                    self.log.info("No records returned for this page.")
                    break

                if is_report:
                    rows = [
                        {**item.get("dimensions", {}), **item.get("metrics", {})}
                        for item in items
                    ]
                    df = pd.DataFrame(rows)
                else:
                    df = pd.json_normalize(items, sep="_")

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

                page_info = data.get("page_info") or {}
                total_page = page_info.get("total_page", 1)
                if page >= total_page:
                    break
                page += 1
