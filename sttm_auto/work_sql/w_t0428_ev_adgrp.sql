-- Связь неорганических событий AppsFlyer на платформе Android приложения ИСКРА с Группами объявлений из ресурса TikTok
INSERT INTO work.w_t0428_ev_adgrp
(
  ev_id,
  adgrp_id,
  ev_adgrp_name,
  ev_adgrp_dict_cd
)
SELECT k0400.dwh_key AS ev_id,
       k0605.dwh_key AS adgrp_id,
       s.adset       AS ev_adgrp_name,
       26            AS ev_adgrp_dict_cd
  FROM stg.s_api_apf_in_app_events_report_iskra_andr s
  JOIN key.k_t0400_s01_api_apf_in_app_events_report_iskra_andr k0400
    ON s.event_time = k0400.event_time
   AND s.event_name = k0400.event_name
   AND s.event_value = k0400.event_value
   AND s.appsflyer_id = k0400.appsflyer_id
  JOIN key.k_t0605_s01_api_tiktok_adgroups k0605
    ON k0605.adgroup_id = s.adset_id
 WHERE s.media_source IN ('tiktokglobal_int')
   AND s.adset_id IS NOT NULL
;;;

-- Связь неорганических событий AppsFlyer на платформе IOS приложения ИСКРА с Группами объявлений из ресурса TikTok
INSERT INTO work.w_t0428_ev_adgrp
(
  ev_id,
  adgrp_id,
  ev_adgrp_name,
  ev_adgrp_dict_cd
)
SELECT k0400.dwh_key AS ev_id,
       k0605.dwh_key AS adgrp_id,
       s.adset       AS ev_adgrp_name,
       28            AS ev_adgrp_dict_cd
  FROM stg.s_api_apf_in_app_events_report_iskra_ios s
  JOIN key.k_t0400_s01_api_apf_in_app_events_report_iskra_ios k0400
    ON s.event_time = k0400.event_time
   AND s.event_name = k0400.event_name
   AND s.event_value = k0400.event_value
   AND s.appsflyer_id = k0400.appsflyer_id
  JOIN key.k_t0605_s01_api_tiktok_adgroups k0605
    ON k0605.adgroup_id = s.adset_id
 WHERE s.media_source IN ('tiktokglobal_int')
   AND s.adset_id IS NOT NULL
;;;

-- Связь ретаргетинг событий AppsFlyer на платформе Android приложения ИСКРА с Группами объявлений из ресурса TikTok
INSERT INTO work.w_t0428_ev_adgrp
(
  ev_id,
  adgrp_id,
  ev_adgrp_name,
  ev_adgrp_dict_cd
)
SELECT k0400.dwh_key AS ev_id,
       k0605.dwh_key AS adgrp_id,
       s.adset       AS ev_adgrp_name,
       30            AS ev_adgrp_dict_cd
  FROM stg.s_api_apf_in_app_events_retarget_iskra_andr s
  JOIN key.k_t0400_s01_api_apf_in_app_events_retarget_iskra_andr k0400
    ON s.event_time = k0400.event_time
   AND s.event_name = k0400.event_name
   AND s.event_value = k0400.event_value
   AND s.appsflyer_id = k0400.appsflyer_id
  JOIN key.k_t0605_s01_api_tiktok_adgroups k0605
    ON k0605.adgroup_id = s.adset_id
 WHERE s.media_source IN ('tiktokglobal_int')
   AND s.adset_id IS NOT NULL
;;;

-- Связь ретаргетинг событий AppsFlyer на платформе IOS приложения ИСКРА с Группами объявлений из ресурса TikTok
INSERT INTO work.w_t0428_ev_adgrp
(
  ev_id,
  adgrp_id,
  ev_adgrp_name,
  ev_adgrp_dict_cd
)
SELECT k0400.dwh_key AS ev_id,
       k0605.dwh_key AS adgrp_id,
       s.adset       AS ev_adgrp_name,
       32            AS ev_adgrp_dict_cd
  FROM stg.s_api_apf_in_app_events_retarget_iskra_ios s
  JOIN key.k_t0400_s01_api_apf_in_app_events_retarget_iskra_ios k0400
    ON s.event_time = k0400.event_time
   AND s.event_name = k0400.event_name
   AND s.event_value = k0400.event_value
   AND s.appsflyer_id = k0400.appsflyer_id
  JOIN key.k_t0605_s01_api_tiktok_adgroups k0605
    ON k0605.adgroup_id = s.adset_id
 WHERE s.media_source IN ('tiktokglobal_int')
   AND s.adset_id IS NOT NULL
