-- Existing Iskra blocks in w_t0415_ev_txt.sql updated with 'tiktokglobal_int' in media_source filter

-- Описание из неорганических событий на платформе ISKRA Android для ресурса AppsFlyer
INSERT INTO work.w_t0415_ev_txt
(
  ev_id,
  ev_txt_dict_cd,
  ev_txt_1,
  ev_txt_2
)
SELECT k0400.dwh_key AS ev_id,
       41            AS ev_txt_dict_cd,
       s.event_value AS ev_txt_1,
       NULL          AS ev_txt_2
  FROM stg.s_api_apf_in_app_events_report_iskra_andr s
  JOIN key.k_t0400_s01_api_apf_in_app_events_report_iskra_andr k0400
    ON s.event_time = k0400.event_time
   AND s.event_name = k0400.event_name
   AND s.event_value = k0400.event_value
   AND s.appsflyer_id = k0400.appsflyer_id
 WHERE s.media_source IN ('googleadwords_int', 'yandexdirect_int', 'Facebook Ads', 'tiktokglobal_int')
;;;

-- Описание из неорганических событий на платформе ISKRA IOS для ресурса AppsFlyer
INSERT INTO work.w_t0415_ev_txt
(
  ev_id,
  ev_txt_dict_cd,
  ev_txt_1,
  ev_txt_2
)
SELECT k0400.dwh_key AS ev_id,
       42            AS ev_txt_dict_cd,
       s.event_value AS ev_txt_1,
       NULL          AS ev_txt_2
  FROM stg.s_api_apf_in_app_events_report_iskra_ios s
  JOIN key.k_t0400_s01_api_apf_in_app_events_report_iskra_ios k0400
    ON s.event_time = k0400.event_time
   AND s.event_name = k0400.event_name
   AND s.event_value = k0400.event_value
   AND s.appsflyer_id = k0400.appsflyer_id
 WHERE s.media_source IN ('googleadwords_int', 'yandexdirect_int', 'Facebook Ads', 'tiktokglobal_int')
;;;

-- Описание из Ретаргетинг событий на платформе ISKRA Android для ресурса AppsFlyer
INSERT INTO work.w_t0415_ev_txt
(
  ev_id,
  ev_txt_dict_cd,
  ev_txt_1,
  ev_txt_2
)
SELECT k0400.dwh_key AS ev_id,
       43            AS ev_txt_dict_cd,
       s.event_value AS ev_txt_1,
       NULL          AS ev_txt_2
  FROM stg.s_api_apf_in_app_events_retarget_iskra_andr s
  JOIN key.k_t0400_s01_api_apf_in_app_events_retarget_iskra_andr k0400
    ON s.event_time = k0400.event_time
   AND s.event_name = k0400.event_name
   AND s.event_value = k0400.event_value
   AND s.appsflyer_id = k0400.appsflyer_id
 WHERE s.media_source IN ('googleadwords_int', 'yandexdirect_int', 'Facebook Ads', 'tiktokglobal_int')
;;;

-- Описание из Ретаргетинг событий на платформе ISKRA IOS для ресурса AppsFlyer
INSERT INTO work.w_t0415_ev_txt
(
  ev_id,
  ev_txt_dict_cd,
  ev_txt_1,
  ev_txt_2
)
SELECT k0400.dwh_key AS ev_id,
       44            AS ev_txt_dict_cd,
       s.event_value AS ev_txt_1,
       NULL          AS ev_txt_2
  FROM stg.s_api_apf_in_app_events_retarget_iskra_ios s
  JOIN key.k_t0400_s01_api_apf_in_app_events_retarget_iskra_ios k0400
    ON s.event_time = k0400.event_time
   AND s.event_name = k0400.event_name
   AND s.event_value = k0400.event_value
   AND s.appsflyer_id = k0400.appsflyer_id
 WHERE s.media_source IN ('googleadwords_int', 'yandexdirect_int', 'Facebook Ads', 'tiktokglobal_int')
