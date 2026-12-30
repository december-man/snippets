-- Existing Iskra blocks in w_t0400_ev.sql updated with 'tiktokglobal_int' in media_source filter

-- Неорганическеие события на платформе Android ISKRA из источника AppsFlyer
INSERT INTO work.w_t0400_ev
(
  ev_id,
  src_sys_id,
  ev_dict_cd,
  ev_desc,
  ev_strt_dttm,
  ev_end_dttm,
  ev_gmt_strt_dttm,
  ev_type_id,
  ev_extr_tsactn_id,
  ev_sys_rgstrn_dttm
)
SELECT k0400.dwh_key                                       AS ev_id,
       s.appsflyer_id                                      AS src_sys_id,
       61                                                  AS ev_dict_cd,
       s.event_name                                        AS ev_desc,
       TO_TIMESTAMP(s.event_time, 'YYYY-MM-DD hh24:mi:ss') AS ev_strt_dttm,
       NULL::TIMESTAMP                                     AS ev_end_dttm,
       NULL::TIMESTAMP                                     AS ev_gmt_strt_dttm,
       -1                                                  AS ev_type_id,
       NULL::INT8                                          AS ev_extr_tsactn_id,
       NULL::TIMESTAMP                                     AS ev_sys_rgstrn_dttm
  FROM stg.s_api_apf_in_app_events_report_iskra_andr s
  JOIN key.k_t0400_s01_api_apf_in_app_events_report_iskra_andr k0400
    ON s.event_time = k0400.event_time
   AND s.event_name = k0400.event_name
   AND s.event_value = k0400.event_value
   AND s.appsflyer_id = k0400.appsflyer_id
 WHERE s.media_source IN ('googleadwords_int', 'yandexdirect_int', 'Facebook Ads', 'tiktokglobal_int')
;;;

-- Неорганические события на платформе IOS ISKRA из источника AppsFlyer
INSERT INTO work.w_t0400_ev
(
  ev_id,
  src_sys_id,
  ev_dict_cd,
  ev_desc,
  ev_strt_dttm,
  ev_end_dttm,
  ev_gmt_strt_dttm,
  ev_type_id,
  ev_extr_tsactn_id,
  ev_sys_rgstrn_dttm
)
SELECT k0400.dwh_key                                       AS ev_id,
       s.appsflyer_id                                      AS src_sys_id,
       62                                                  AS ev_dict_cd,
       s.event_name                                        AS ev_desc,
       TO_TIMESTAMP(s.event_time, 'YYYY-MM-DD hh24:mi:ss') AS ev_strt_dttm,
       NULL::TIMESTAMP                                     AS ev_end_dttm,
       NULL::TIMESTAMP                                     AS ev_gmt_strt_dttm,
       -1                                                  AS ev_type_id,
       NULL::INT8                                          AS ev_extr_tsactn_id,
       NULL::TIMESTAMP                                     AS ev_sys_rgstrn_dttm
  FROM stg.s_api_apf_in_app_events_report_iskra_ios s
  JOIN key.k_t0400_s01_api_apf_in_app_events_report_iskra_ios k0400
    ON s.event_time = k0400.event_time
   AND s.event_name = k0400.event_name
   AND s.event_value = k0400.event_value
   AND s.appsflyer_id = k0400.appsflyer_id
 WHERE s.media_source IN ('googleadwords_int', 'yandexdirect_int', 'Facebook Ads', 'tiktokglobal_int')
;;;

-- Ретергетинг события на платформе Android ISKRA из источника AppsFlyer
INSERT INTO work.w_t0400_ev
(
  ev_id,
  src_sys_id,
  ev_dict_cd,
  ev_desc,
  ev_strt_dttm,
  ev_end_dttm,
  ev_gmt_strt_dttm,
  ev_type_id,
  ev_extr_tsactn_id,
  ev_sys_rgstrn_dttm
)
SELECT k0400.dwh_key                                       AS ev_id,
       s.appsflyer_id                                      AS src_sys_id,
       63                                                  AS ev_dict_cd,
       s.event_name                                        AS ev_desc,
       TO_TIMESTAMP(s.event_time, 'YYYY-MM-DD hh24:mi:ss') AS ev_strt_dttm,
       NULL::TIMESTAMP                                     AS ev_end_dttm,
       NULL::TIMESTAMP                                     AS ev_gmt_strt_dttm,
       -1                                                  AS ev_type_id,
       NULL::INT8                                          AS ev_extr_tsactn_id,
       NULL::TIMESTAMP                                     AS ev_sys_rgstrn_dttm
  FROM stg.s_api_apf_in_app_events_retarget_iskra_andr s
  JOIN key.k_t0400_s01_api_apf_in_app_events_retarget_iskra_andr k0400
    ON s.event_time = k0400.event_time
   AND s.event_name = k0400.event_name
   AND s.event_value = k0400.event_value
   AND s.appsflyer_id = k0400.appsflyer_id
 WHERE s.media_source in ('googleadwords_int', 'yandexdirect_int', 'Facebook Ads', 'tiktokglobal_int')
;;;

-- Ретергетинг события на платформе IOS ISKRA из источника AppsFlyer
INSERT INTO work.w_t0400_ev
(
  ev_id,
  src_sys_id,
  ev_dict_cd,
  ev_desc,
  ev_strt_dttm,
  ev_end_dttm,
  ev_gmt_strt_dttm,
  ev_type_id,
  ev_extr_tsactn_id,
  ev_sys_rgstrn_dttm
)
SELECT k0400.dwh_key                                       AS ev_id,
       s.appsflyer_id                                      AS src_sys_id,
       64                                                  AS ev_dict_cd,
       s.event_name                                        AS ev_desc,
       TO_TIMESTAMP(s.event_time, 'YYYY-MM-DD hh24:mi:ss') AS ev_strt_dttm,
       NULL::TIMESTAMP                                     AS ev_end_dttm,
       NULL::TIMESTAMP                                     AS ev_gmt_strt_dttm,
       -1                                                  AS ev_type_id,
       NULL::INT8                                          AS ev_extr_tsactn_id,
       NULL::TIMESTAMP                                     AS ev_sys_rgstrn_dttm
  FROM stg.s_api_apf_in_app_events_retarget_iskra_ios s
  JOIN key.k_t0400_s01_api_apf_in_app_events_retarget_iskra_ios k0400
    ON s.event_time = k0400.event_time
   AND s.event_name = k0400.event_name
   AND s.event_value = k0400.event_value
   AND s.appsflyer_id = k0400.appsflyer_id
 WHERE s.media_source in ('googleadwords_int', 'yandexdirect_int', 'Facebook Ads', 'tiktokglobal_int')
