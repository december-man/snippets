-- Маркетинговые кампании из ресурса VK Ads
INSERT INTO work.w_t0600_campn
(
  campn_id,
  src_sys_id,
  campn_name,
  campn_desc,
  campn_strt_dttm,
  campn_end_dttm,
  campn_type_id,
  campn_dict_cd
)
SELECT DISTINCT
       k0600.dwh_key   AS campn_id,
       s.id            AS src_sys_id,
       s.name          AS campn_name,
       NULL            AS campn_desc,
       NULL::TIMESTAMP AS campn_strt_dttm,
       NULL::TIMESTAMP AS campn_end_dttm,
       -1              AS campn_type_id,
       5               AS campn_dict_cd
  FROM stg.s_api_vk_campaigns s
  JOIN key.k_t0600_s01_api_vk_campaigns k0600
    ON k0600.id = s.id
;;;

-- Маркетинговые кампании из ресурса TikTok
INSERT INTO work.w_t0600_campn
(
  campn_id,
  src_sys_id,
  campn_name,
  campn_desc,
  campn_strt_dttm,
  campn_end_dttm,
  campn_type_id,
  campn_dict_cd
)
SELECT DISTINCT
       k0600.dwh_key   AS campn_id,
       s.campaign_id   AS src_sys_id,
       s.campaign_name AS campn_name,
       NULL            AS campn_desc,
       NULL::TIMESTAMP AS campn_strt_dttm,
       NULL::TIMESTAMP AS campn_end_dttm,
       -1              AS campn_type_id,
       6               AS campn_dict_cd
  FROM stg.s_api_tiktok_campaigns s
  JOIN key.k_t0600_s01_api_tiktok_campaigns k0600
    ON k0600.campaign_id = s.campaign_id
