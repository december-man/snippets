# STTM Increments Bundle: Marketing (VK Ads, TikTok, AppsFlyer Iskra ↔ TikTok) + `S_SBN_ADM_DOCATTRS` (`T0415_EV_TXT`)

Полный комплект актуальных инкрементов от слоя `key` до `dds`, синхронизированный с `dev/`.

> **Вне скоупа:** атрибуты `tariffplanbook` / `tariffplanlinkhist` (`T0802_TARIFF_RATE`, `T0804_TARIFF_RATE_AGMT`) пропущены — нет доступа на источнике.

## Структура папки

- `dds_dicts_inserts.sql` — 15 `INSERT ... ON CONFLICT (<dict_cd>, vld_to) DO NOTHING` в словари `dds.t04xx_*_dict` / `dds.t06xx_*_dict` (**36** новых сабтипов; триггеры автоматически создают партиции в `work` и `dds`).
- `key/key_yaml_increment.yaml` — фрагмент `dev/config/key.yaml`:
  - 9 блоков маркетинговых ключей (`T0600` GGL/VK/TikTok, `T0605` GGL/VK/TikTok, `T0607` GGL/VK/TikTok) с исправленной привязкой `dq` на `GK__T0600_s01_api_ggl_campaigns`.
  - 8 существующих Iskra-блоков (`GK__T0400_*_iskra_*`, `GK__T0700_*_iskra_*`) с добавленным `'tiktokglobal_int'` в `source_where_cond`.
- `dq_key_yaml/` — 6 overflow-проверок для `dev/dq/key/`:
  - `k_t0600_s01_api_ggl_campaigns.yaml` (`dwh_range_high: "40000"`)
  - `k_t0600_s01_api_vk_campaigns.yaml` (`dwh_range_high: "50000"`)
  - `k_t0605_s01_api_ggl_ad_grps.yaml` (`dwh_range_high: "300000"`)
  - `k_t0605_s01_api_vk_adgroups.yaml` (`dwh_range_high: "400000"`)
  - `k_t0607_s01_api_ggl_ad_grp_ads.yaml` (`dwh_range_high: "300000"`)
  - `k_t0607_s01_api_vk_ads.yaml` (`dwh_range_high: "400000"`)
- `work_sql/` — 15 файлов с новыми `INSERT ... SELECT` для `dev/sql_templates/work/` (**36** сабтипов, разделитель `;;;`).
- `dq_work_yaml/` — 15 YAML-списков с новыми проверками `compare_with_stage_*` для `dev/dq/work/` (**36** проверок; `compare_types` не тронут).
- `iskra_tiktok_filter_updates/` — обновлённые существующие блоки **Iskra** (не новые сабтипы), куда добавлен `'tiktokglobal_int'` в `media_source`:
  - `work_sql/`: `w_t0400_ev.sql` (4), `w_t0402_ev_prty.sql` (4), `w_t0415_ev_txt.sql` (4), `w_t0700_chnl.sql` (4), `w_t0702_chnl_ev.sql` (2).
  - `dq_work_yaml/`: `w_t0400_ev.yaml` (4), `w_t0402_ev_prty.yaml` (4), `w_t0415_ev_txt.yaml` (4), `w_t0700_chnl.yaml` (4), `w_t0702_chnl_ev.yaml` (4).
- `dds/dds_yaml_increment.yaml` — обновлённые `work_where_cond` для `DDS__T0415_ev_txt_scd_load_without_delete` и `DDS__T0415_ev_txt_scd_load_without_delete_lazy` (сабтип `56` добавлен к `(47,48,49,50,56)`).

## Порядок деплоя и тестирования

1. Выполнить `dds_dicts_inserts.sql` в `DWH_DEV` (создаст записи в 15 `dds.*_dict` и партиции `work.*` / `dds.*`).
2. Замержить `key/key_yaml_increment.yaml` в `config/key.yaml` и скопировать файлы из `dq_key_yaml/` в `dq/key/`.
3. Замержить `work_sql/w_*.sql` и `iskra_tiktok_filter_updates/work_sql/w_*.sql` в `sql_templates/work/`.
4. Замержить `dq_work_yaml/w_*.yaml` и `iskra_tiktok_filter_updates/dq_work_yaml/w_*.yaml` в `dq/work/` (перед `- compare_types:`, сами `compare_types` не трогать).
5. Замержить `dds/dds_yaml_increment.yaml` в `config/dds.yaml`.
6. Прогнать `key` → `work` → `dds` (DQ для `dds` нового кода не требует).

## Учтённые особенности (caveats)

- **VK Ads URL:** в реальных `stg.s_api_vk_{campaigns,adgroups,ads}` колонка называется `url` (в STTM были указаны имена JSON-подсловарей `utm_tags` / `url_with_utm_tags`).
- **VK Ads отчёты:** Gate v3 отдаёт только `s_api_vk_ads_report` (`date, ad_id, impressions, clicks, cost`), поэтому `w_t0610` (`5`) и `w_t0612` (`4`) джойнят словари и агрегируют `SUM(...)`.
- **TikTok `ad_url`:** в `stg.s_api_tiktok_ads` URL отсутствует; `w_t0609_ad_txt` (`5`) читает `ad_url` из `stg.s_api_tiktok_ads_report` через `STRING_AGG(DISTINCT s.ad_url, ',')` (аналогично Meta `3`).
- **TikTok связи (`T0604` / `T0606`):** использованы дочерние таблицы `stg.s_api_tiktok_adgroups` и `stg.s_api_tiktok_ads`.
- **AppsFlyer Iskra ↔ TikTok:** используется `'tiktokglobal_int'`. VK в `T0427`–`T0429` не раскладывается, т.к. данных VK в `media_source` пока нет.
- **Опечатки имён колонок в существующей схеме отчётов сохранены:** `campn_rprpt_name`, `adgrp_rprpt_name`, `ad_rprpt_name`.
- **`T0415` сабтип `56`:** два атрибута (`DC_RECEIVER` + `DC_SUBJ_ACCNUM`) через `FULL JOIN` и загрузка через `dds_scd_load_without_delete_lazy` по аналогии с `47`–`50`.
- **`dds_dicts_inserts.sql`:** без `SET ROLE`, формат `CURRENT_DATE, '9999-12-31'::DATE, -1, NULL` (как в `brscontracts_isclosed_load.sql`), оставлен `ON CONFLICT (...) DO NOTHING`.
