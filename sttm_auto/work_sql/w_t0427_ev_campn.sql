-- Связь неорганических событий AppsFlyer на платформе Android приложения ИСКРА с Кампаниями из ресурса TikTok
INSERT INTO work.w_t0427_ev_campn
(
  ev_id,
  campn_id,
  ev_campn_name,
  ev_campn_dict_cd
)
SELECT k0400.dwh_key AS ev_id,
       k0600.dwh_key AS campn_id,
       s.campaign    AS ev_campn_name,
       26            AS ev_campn_dict_cd
  FROM stg.s_api_apf_in_app_events_report_iskra_andr s
  JOIN key.k_t0400_s01_api_apf_in_app_events_report_iskra_andr k0400
    ON s.event_time = k0400.event_time
   AND s.event_name = k0400.event_name
   AND s.event_value = k0400.event_value
   AND s.appsflyer_id = k0400.appsflyer_id
  JOIN key.k_t0600_s01_api_tiktok_campaigns k0600
    ON k0600.campaign_id = s.campaign_id
 WHERE s.media_source IN ('tiktokglobal_int')
;;;

-- Связь неорганических событий AppsFlyer на платформе IOS приложения ИСКРА с Кампаниями из ресурса TikTok
INSERT INTO work.w_t0427_ev_campn
(
  ev_id,
  campn_id,
  ev_campn_name,
  ev_campn_dict_cd
)
SELECT k0400.dwh_key AS ev_id,
       k0600.dwh_key AS campn_id,
       s.campaign    AS ev_campn_name,
       28            AS ev_campn_dict_cd
  FROM stg.s_api_apf_in_app_events_report_iskra_ios s
  JOIN key.k_t0400_s01_api_apf_in_app_events_report_iskra_ios k0400
    ON s.event_time = k0400.event_time
   AND s.event_name = k0400.event_name
   AND s.event_value = k0400.event_value
   AND s.appsflyer_id = k0400.appsflyer_id
  JOIN key.k_t0600_s01_api_tiktok_campaigns k0600
    ON k0600.campaign_id = s.campaign_id
 WHERE s.media_source IN ('tiktokglobal_int')
;;;

-- Связь ретаргетинг событий AppsFlyer на платформе Android приложения ИСКРА с Кампаниями из ресурса TikTok
INSERT INTO work.w_t0427_ev_campn
(
  ev_id,
  campn_id,
  ev_campn_name,
  ev_campn_dict_cd
)
SELECT k0400.dwh_key AS ev_id,
       k0600.dwh_key AS campn_id,
       s.campaign    AS ev_campn_name,
       30            AS ev_campn_dict_cd
  FROM stg.s_api_apf_in_app_events_retarget_iskra_andr s
  JOIN key.k_t0400_s01_api_apf_in_app_events_retarget_iskra_andr k0400
    ON s.event_time = k0400.event_time
   AND s.event_name = k0400.event_name
   AND s.event_value = k0400.event_value
   AND s.appsflyer_id = k0400.appsflyer_id
  JOIN key.k_t0600_s01_api_tiktok_campaigns k0600
    ON k0600.campaign_id = s.campaign_id
 WHERE s.media_source IN ('tiktokglobal_int')
;;;

-- Связь ретаргетинг событий AppsFlyer на платформе IOS приложения ИСКРА с Кампаниями из ресурса TikTok
INSERT INTO work.w_t0427_ev_campn
(
  ev_id,
  campn_id,
  ev_campn_name,
  ev_campn_dict_cd
)
SELECT k0400.dwh_key AS ev_id,
       k0600.dwh_key AS campn_id,
       s.campaign    AS ev_campn_name,
       32            AS ev_campn_dict_cd
  FROM stg.s_api_apf_in_app_events_retarget_iskra_ios s
  JOIN key.k_t0400_s01_api_apf_in_app_events_retarget_iskra_ios k0400
    ON s.event_time = k0400.event_time
   AND s.event_name = k0400.event_name
   AND s.event_value = k0400.event_value
   AND s.appsflyer_id = k0400.appsflyer_id
  JOIN key.k_t0600_s01_api_tiktok_campaigns k0600
    ON k0600.campaign_id = s.campaign_id
 WHERE s.media_source IN ('tiktokglobal_int')
