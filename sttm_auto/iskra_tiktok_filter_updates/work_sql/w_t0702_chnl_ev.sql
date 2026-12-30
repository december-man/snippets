-- Existing Iskra blocks in w_t0702_chnl_ev.sql updated with 'tiktokglobal_int' in media_source filter

-- Связь каналов коммуникации с неорганическими событиями AppsFlyer для платформы ISKRA Android
INSERT INTO work.w_t0702_chnl_ev
(
  ev_id,
  chnl_id,
  chnl_ev_dict_cd,
  chnl_ev_strt_dttm,
  chnl_ev_end_dttm
)
SELECT k0400.dwh_key AS ev_id,
       k0700.dwh_key AS chnl_id,
       9             AS chnl_ev_dict_cd,
       NULL          AS chnl_ev_strt_dttm,
       NULL          AS chnl_ev_end_dttm
  FROM stg.s_api_apf_in_app_events_report_iskra_andr s
  JOIN key.k_t0400_s01_api_apf_in_app_events_report_iskra_andr k0400
    ON s.event_time = k0400.event_time
   AND s.event_name = k0400.event_name
   AND s.event_value = k0400.event_value
   AND s.appsflyer_id = k0400.appsflyer_id
  JOIN key.k_t0700_s01_api_apf_in_app_events_report_iskra_andr k0700
    ON k0700.channel = s.channel
 WHERE s.media_source IN ('googleadwords_int', 'yandexdirect_int', 'Facebook Ads', 'tiktokglobal_int')
;;;

-- Связь каналов коммуникации с неорганическими событиями AppsFlyer для платформы ISKRA IOS
INSERT INTO work.w_t0702_chnl_ev
(
  ev_id,
  chnl_id,
  chnl_ev_dict_cd,
  chnl_ev_strt_dttm,
  chnl_ev_end_dttm
)
SELECT k0400.dwh_key AS ev_id,
       k0700.dwh_key AS chnl_id,
       10            AS chnl_ev_dict_cd,
       NULL          AS chnl_ev_strt_dttm,
       NULL          AS chnl_ev_end_dttm
  FROM stg.s_api_apf_in_app_events_report_iskra_ios s
  JOIN key.k_t0400_s01_api_apf_in_app_events_report_iskra_ios k0400
    ON s.event_time = k0400.event_time
   AND s.event_name = k0400.event_name
   AND s.event_value = k0400.event_value
   AND s.appsflyer_id = k0400.appsflyer_id
  JOIN key.k_t0700_s01_api_apf_in_app_events_report_iskra_ios k0700
    ON k0700.channel = s.channel
 WHERE s.media_source IN ('googleadwords_int', 'yandexdirect_int', 'Facebook Ads', 'tiktokglobal_int')
