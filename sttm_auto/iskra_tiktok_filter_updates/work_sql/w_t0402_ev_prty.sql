-- Existing Iskra blocks in w_t0402_ev_prty.sql updated with 'tiktokglobal_int' in media_source filter

-- Связь неорганических событий из AppsFlyer на платформе ISKRA Android с клиентами Retail
INSERT INTO work.w_t0402_ev_prty
(
  ev_id,
  prty_id,
  ev_prty_dict_cd,
  ev_prty_strt_dttm,
  ev_prty_end_dttm,
  ev_prty_type_id
)
SELECT k0400.dwh_key   AS ev_id,
       k0100.dwh_key   AS prty_id,
       28              AS ev_prty_dict_cd,
       NULL::TIMESTAMP AS ev_prty_strt_dttm,
       NULL::TIMESTAMP AS ev_prty_end_dttm,
       -1              AS ev_prty_type_id
  FROM stg.s_api_apf_in_app_events_report_iskra_andr s
  JOIN key.k_t0400_s01_api_apf_in_app_events_report_iskra_andr k0400
    ON s.event_time = k0400.event_time
   AND s.event_name = k0400.event_name
   AND s.event_value = k0400.event_value
   AND s.appsflyer_id = k0400.appsflyer_id
  JOIN stg.s_sbn_adm_clients s1
    ON s1.clientid = s.customer_user_id::NUMERIC
   AND s1.subjtypeid = 4
  JOIN key.k_t0100_s02_sbn_adm_clients k0100
    ON k0100.clientid = s1.clientid
 WHERE s.media_source IN ('googleadwords_int', 'yandexdirect_int', 'Facebook Ads', 'tiktokglobal_int')
;;;

-- Связь неорганических событий из AppsFlyer на платформе ISKRA IOS с клиентами Retail
INSERT INTO work.w_t0402_ev_prty
(
  ev_id,
  prty_id,
  ev_prty_dict_cd,
  ev_prty_strt_dttm,
  ev_prty_end_dttm,
  ev_prty_type_id
)
SELECT k0400.dwh_key   AS ev_id,
       k0100.dwh_key   AS prty_id,
       29              AS ev_prty_dict_cd,
       NULL::TIMESTAMP AS ev_prty_strt_dttm,
       NULL::TIMESTAMP AS ev_prty_end_dttm,
       -1              AS ev_prty_type_id
  FROM stg.s_api_apf_in_app_events_report_iskra_ios s
  JOIN key.k_t0400_s01_api_apf_in_app_events_report_iskra_ios k0400
    ON s.event_time = k0400.event_time
   AND s.event_name = k0400.event_name
   AND s.event_value = k0400.event_value
   AND s.appsflyer_id = k0400.appsflyer_id
  JOIN stg.s_sbn_adm_clients s1
    ON s1.clientid = s.customer_user_id::NUMERIC
   AND s1.subjtypeid = 4
  JOIN key.k_t0100_s02_sbn_adm_clients k0100
    ON k0100.clientid = s1.clientid
 WHERE s.media_source IN ('googleadwords_int', 'yandexdirect_int', 'Facebook Ads', 'tiktokglobal_int')
;;;

-- Связь Ретаргетинг событий из AppsFlyer на платформе ISKRA Android с клиентами Retail
INSERT INTO work.w_t0402_ev_prty
(
  ev_id,
  prty_id,
  ev_prty_dict_cd,
  ev_prty_strt_dttm,
  ev_prty_end_dttm,
  ev_prty_type_id
)
SELECT k0400.dwh_key   AS ev_id,
       k0100.dwh_key   AS prty_id,
       30              AS ev_prty_dict_cd,
       NULL::TIMESTAMP AS ev_prty_strt_dttm,
       NULL::TIMESTAMP AS ev_prty_end_dttm,
       -1              AS ev_prty_type_id
  FROM stg.s_api_apf_in_app_events_retarget_iskra_andr s
  JOIN key.k_t0400_s01_api_apf_in_app_events_retarget_iskra_andr k0400
    ON s.event_time = k0400.event_time
   AND s.event_name = k0400.event_name
   AND s.event_value = k0400.event_value
   AND s.appsflyer_id = k0400.appsflyer_id
  JOIN stg.s_sbn_adm_clients s1
    ON s1.clientid = s.customer_user_id::NUMERIC
  JOIN key.k_t0100_s02_sbn_adm_clients k0100
    ON k0100.clientid = s1.clientid
 WHERE s1.subjtypeid = 4
   AND s.media_source IN ('googleadwords_int', 'yandexdirect_int', 'Facebook Ads', 'tiktokglobal_int')
;;;

-- Связь Ретаргетинг событий из AppsFlyer на платформе ISKRA Android с клиентами Retail
INSERT INTO work.w_t0402_ev_prty
(
  ev_id,
  prty_id,
  ev_prty_dict_cd,
  ev_prty_strt_dttm,
  ev_prty_end_dttm,
  ev_prty_type_id
)
SELECT k0400.dwh_key   AS ev_id,
       k0100.dwh_key   AS prty_id,
       31              AS ev_prty_dict_cd,
       NULL::TIMESTAMP AS ev_prty_strt_dttm,
       NULL::TIMESTAMP AS ev_prty_end_dttm,
       -1              AS ev_prty_type_id
  FROM stg.s_api_apf_in_app_events_retarget_iskra_ios s
  JOIN key.k_t0400_s01_api_apf_in_app_events_retarget_iskra_ios k0400
    ON s.event_time = k0400.event_time
   AND s.event_name = k0400.event_name
   AND s.event_value = k0400.event_value
   AND s.appsflyer_id = k0400.appsflyer_id
  JOIN stg.s_sbn_adm_clients s1
    ON s1.clientid = s.customer_user_id::NUMERIC
  JOIN key.k_t0100_s02_sbn_adm_clients k0100
    ON k0100.clientid = s1.clientid
 WHERE s1.subjtypeid = 4
   AND s.media_source IN ('googleadwords_int', 'yandexdirect_int', 'Facebook Ads', 'tiktokglobal_int')
