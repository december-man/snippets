-- Связь неорганических событий AppsFlyer на платформе Android приложения ИСКРА с Рекламными объявлениями из ресурса TikTok
INSERT INTO work.w_t0429_ev_ad
(
  ev_id,
  ad_id,
  ev_ad_name,
  ev_ad_dict_cd
)
SELECT k0400.dwh_key AS ev_id,
       k0607.dwh_key AS ad_id,
       s.ad          AS ev_ad_name,
       26            AS ev_ad_dict_cd
  FROM stg.s_api_apf_in_app_events_report_iskra_andr s
  JOIN key.k_t0400_s01_api_apf_in_app_events_report_iskra_andr k0400
    ON s.event_time = k0400.event_time
   AND s.event_name = k0400.event_name
   AND s.event_value = k0400.event_value
   AND s.appsflyer_id = k0400.appsflyer_id
  JOIN key.k_t0607_s01_api_tiktok_ads k0607
    ON k0607.ad_id = s.ad_id
 WHERE s.media_source IN ('tiktokglobal_int')
   AND s.ad_id IS NOT NULL
;;;

-- Связь неорганических событий AppsFlyer на платформе IOS приложения ИСКРА с Рекламными объявлениями из ресурса TikTok
INSERT INTO work.w_t0429_ev_ad
(
  ev_id,
  ad_id,
  ev_ad_name,
  ev_ad_dict_cd
)
SELECT k0400.dwh_key AS ev_id,
       k0607.dwh_key AS ad_id,
       s.ad          AS ev_ad_name,
       28            AS ev_ad_dict_cd
  FROM stg.s_api_apf_in_app_events_report_iskra_ios s
  JOIN key.k_t0400_s01_api_apf_in_app_events_report_iskra_ios k0400
    ON s.event_time = k0400.event_time
   AND s.event_name = k0400.event_name
   AND s.event_value = k0400.event_value
   AND s.appsflyer_id = k0400.appsflyer_id
  JOIN key.k_t0607_s01_api_tiktok_ads k0607
    ON k0607.ad_id = s.ad_id
 WHERE s.media_source IN ('tiktokglobal_int')
   AND s.ad_id IS NOT NULL
;;;

-- Связь ретаргетинг событий AppsFlyer на платформе Android приложения ИСКРА с Рекламными объявлениями из ресурса TikTok
INSERT INTO work.w_t0429_ev_ad
(
  ev_id,
  ad_id,
  ev_ad_name,
  ev_ad_dict_cd
)
SELECT k0400.dwh_key AS ev_id,
       k0607.dwh_key AS ad_id,
       s.ad          AS ev_ad_name,
       30            AS ev_ad_dict_cd
  FROM stg.s_api_apf_in_app_events_retarget_iskra_andr s
  JOIN key.k_t0400_s01_api_apf_in_app_events_retarget_iskra_andr k0400
    ON s.event_time = k0400.event_time
   AND s.event_name = k0400.event_name
   AND s.event_value = k0400.event_value
   AND s.appsflyer_id = k0400.appsflyer_id
  JOIN key.k_t0607_s01_api_tiktok_ads k0607
    ON k0607.ad_id = s.ad_id
 WHERE s.media_source IN ('tiktokglobal_int')
   AND s.ad_id IS NOT NULL
;;;

-- Связь ретаргетинг событий AppsFlyer на платформе IOS приложения ИСКРА с Рекламными объявлениями из ресурса TikTok
INSERT INTO work.w_t0429_ev_ad
(
  ev_id,
  ad_id,
  ev_ad_name,
  ev_ad_dict_cd
)
SELECT k0400.dwh_key AS ev_id,
       k0607.dwh_key AS ad_id,
       s.ad          AS ev_ad_name,
       32            AS ev_ad_dict_cd
  FROM stg.s_api_apf_in_app_events_retarget_iskra_ios s
  JOIN key.k_t0400_s01_api_apf_in_app_events_retarget_iskra_ios k0400
    ON s.event_time = k0400.event_time
   AND s.event_name = k0400.event_name
   AND s.event_value = k0400.event_value
   AND s.appsflyer_id = k0400.appsflyer_id
  JOIN key.k_t0607_s01_api_tiktok_ads k0607
    ON k0607.ad_id = s.ad_id
 WHERE s.media_source IN ('tiktokglobal_int')
   AND s.ad_id IS NOT NULL
