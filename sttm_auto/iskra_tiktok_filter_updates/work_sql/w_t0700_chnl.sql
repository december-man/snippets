-- Existing Iskra blocks in w_t0700_chnl.sql updated with 'tiktokglobal_int' in media_source filter

-- Каналы коммуникации из неорганических событий AppsFlyer для платформы ISKRA Android
INSERT INTO work.w_t0700_chnl
(
  chnl_id,
  src_sys_id,
  chnl_dict_cd,
  chnl_name,
  chnl_strt_dttm,
  chnl_end_dttm
)
SELECT DISTINCT
       k0700.dwh_key   AS chnl_id,
       -1              AS src_sys_id,
       10              AS chnl_dict_cd,
       s.channel       AS chnl_name,
       NULL::TIMESTAMP AS chnl_strt_dttm,
       NULL::TIMESTAMP AS chnl_end_dttm
  FROM stg.s_api_apf_in_app_events_report_iskra_andr s
  JOIN key.k_t0700_s01_api_apf_in_app_events_report_iskra_andr k0700
    ON k0700.channel = s.channel
 WHERE s.media_source IN ('googleadwords_int', 'yandexdirect_int', 'Facebook Ads', 'tiktokglobal_int')
;;;

-- Каналы коммуникации из неорганических событий AppsFlyer для платформы ISKRA IOS
INSERT INTO work.w_t0700_chnl
(
  chnl_id,
  src_sys_id,
  chnl_dict_cd,
  chnl_name,
  chnl_strt_dttm,
  chnl_end_dttm
)
SELECT DISTINCT
       k0700.dwh_key   AS chnl_id,
       -1              AS src_sys_id,
       11              AS chnl_dict_cd,
       s.channel       AS chnl_name,
       NULL::TIMESTAMP AS chnl_strt_dttm,
       NULL::TIMESTAMP AS chnl_end_dttm
  FROM stg.s_api_apf_in_app_events_report_iskra_ios s
  JOIN key.k_t0700_s01_api_apf_in_app_events_report_iskra_ios k0700
    ON k0700.channel = s.channel
 WHERE s.media_source IN ('googleadwords_int', 'yandexdirect_int', 'Facebook Ads', 'tiktokglobal_int')
;;;

-- Каналы коммуникации из Ретаргетинг событий AppsFlyer для платформы ISKRA Android
INSERT INTO work.w_t0700_chnl
(
  chnl_id,
  src_sys_id,
  chnl_dict_cd,
  chnl_name,
  chnl_strt_dttm,
  chnl_end_dttm
)
SELECT DISTINCT
       k0700.dwh_key   AS chnl_id,
       -1              AS src_sys_id,
       12              AS chnl_dict_cd,
       s.channel       AS chnl_name,
       NULL::TIMESTAMP AS chnl_strt_dttm,
       NULL::TIMESTAMP AS chnl_end_dttm
  FROM stg.s_api_apf_in_app_events_retarget_iskra_andr s
  JOIN key.k_t0700_s01_api_apf_in_app_events_retarget_iskra_andr k0700
    ON k0700.channel = s.channel
 WHERE s.media_source IN ('googleadwords_int', 'yandexdirect_int', 'Facebook Ads', 'tiktokglobal_int')
;;;

-- Каналы коммуникации из Ретаргетинг событий AppsFlyer для платформы ISKRA IOS
INSERT INTO work.w_t0700_chnl
(
  chnl_id,
  src_sys_id,
  chnl_dict_cd,
  chnl_name,
  chnl_strt_dttm,
  chnl_end_dttm
)
SELECT DISTINCT
       k0700.dwh_key   AS chnl_id,
       -1              AS src_sys_id,
       13              AS chnl_dict_cd,
       s.channel       AS chnl_name,
       NULL::TIMESTAMP AS chnl_strt_dttm,
       NULL::TIMESTAMP AS chnl_end_dttm
  FROM stg.s_api_apf_in_app_events_retarget_iskra_ios s
  JOIN key.k_t0700_s01_api_apf_in_app_events_retarget_iskra_ios k0700
    ON k0700.channel = s.channel
 WHERE s.media_source IN ('googleadwords_int', 'yandexdirect_int', 'Facebook Ads', 'tiktokglobal_int')
