-- Связь групп рекламных объявлений с рекламными объявлениями из ресурса VK Ads
INSERT INTO work.w_t0606_adgrp_ad
(
  adgrp_id,
  ad_id,
  adgrp_ad_dict_cd,
  adgrp_ad_strt_dttm,
  adgrp_ad_end_dttm
)
SELECT DISTINCT
       k0605.dwh_key   AS adgrp_id,
       k0607.dwh_key   AS ad_id,
       4               AS adgrp_ad_dict_cd,
       NULL::TIMESTAMP AS adgrp_ad_strt_dttm,
       NULL::TIMESTAMP AS adgrp_ad_end_dttm
  FROM stg.s_api_vk_ads s
  JOIN key.k_t0605_s01_api_vk_adgroups k0605
    ON k0605.id = s.ad_group_id
  JOIN key.k_t0607_s01_api_vk_ads k0607
    ON k0607.id = s.id
;;;

-- Связь групп рекламных объявлений с рекламными объявлениями из ресурса TikTok
INSERT INTO work.w_t0606_adgrp_ad
(
  adgrp_id,
  ad_id,
  adgrp_ad_dict_cd,
  adgrp_ad_strt_dttm,
  adgrp_ad_end_dttm
)
SELECT DISTINCT
       k0605.dwh_key   AS adgrp_id,
       k0607.dwh_key   AS ad_id,
       5               AS adgrp_ad_dict_cd,
       NULL::TIMESTAMP AS adgrp_ad_strt_dttm,
       NULL::TIMESTAMP AS adgrp_ad_end_dttm
  FROM stg.s_api_tiktok_ads s
  JOIN key.k_t0605_s01_api_tiktok_adgroups k0605
    ON k0605.adgroup_id = s.adgroup_id
  JOIN key.k_t0607_s01_api_tiktok_ads k0607
    ON k0607.ad_id = s.ad_id
