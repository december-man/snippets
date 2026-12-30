-- Связь маркетинговых кампаний и групп рекламных объявлений из ресурса VK Ads
INSERT INTO work.w_t0604_campn_adgrp
(
  campn_id,
  adgrp_id,
  campn_adgrp_dict_cd,
  campn_adgrp_strt_dttm,
  campn_adgrp_end_dttm
)
SELECT DISTINCT
       k0600.dwh_key   AS campn_id,
       k0605.dwh_key   AS adgrp_id,
       4               AS campn_adgrp_dict_cd,
       NULL::TIMESTAMP AS campn_adgrp_strt_dttm,
       NULL::TIMESTAMP AS campn_adgrp_end_dttm
  FROM stg.s_api_vk_adgroups s
  JOIN key.k_t0600_s01_api_vk_campaigns k0600
    ON k0600.id = s.campaign_id
  JOIN key.k_t0605_s01_api_vk_adgroups k0605
    ON k0605.id = s.id
;;;

-- Связь маркетинговых кампаний и групп рекламных объявлений из ресурса TikTok
INSERT INTO work.w_t0604_campn_adgrp
(
  campn_id,
  adgrp_id,
  campn_adgrp_dict_cd,
  campn_adgrp_strt_dttm,
  campn_adgrp_end_dttm
)
SELECT DISTINCT
       k0600.dwh_key   AS campn_id,
       k0605.dwh_key   AS adgrp_id,
       5               AS campn_adgrp_dict_cd,
       NULL::TIMESTAMP AS campn_adgrp_strt_dttm,
       NULL::TIMESTAMP AS campn_adgrp_end_dttm
  FROM stg.s_api_tiktok_adgroups s
  JOIN key.k_t0600_s01_api_tiktok_campaigns k0600
    ON k0600.campaign_id = s.campaign_id
  JOIN key.k_t0605_s01_api_tiktok_adgroups k0605
    ON k0605.adgroup_id = s.adgroup_id
