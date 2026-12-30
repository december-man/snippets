-- Рекламные объявления из ресурса VK Ads
INSERT INTO work.w_t0607_ad
(
  ad_id,
  src_sys_id,
  ad_name,
  ad_desc,
  ad_strt_dttm,
  ad_end_dttm,
  ad_type_id,
  ad_dict_cd
)
SELECT DISTINCT
       k0607.dwh_key   AS ad_id,
       s.id            AS src_sys_id,
       s.name          AS ad_name,
       NULL::TEXT      AS ad_desc,
       NULL::TIMESTAMP AS ad_strt_dttm,
       NULL::TIMESTAMP AS ad_end_dttm,
       NULL::INT4      AS ad_type_id,
       4               AS ad_dict_cd
  FROM stg.s_api_vk_ads s
  JOIN key.k_t0607_s01_api_vk_ads k0607
    ON k0607.id = s.id
;;;

-- Рекламные объявления из ресурса TikTok
INSERT INTO work.w_t0607_ad
(
  ad_id,
  src_sys_id,
  ad_name,
  ad_desc,
  ad_strt_dttm,
  ad_end_dttm,
  ad_type_id,
  ad_dict_cd
)
SELECT DISTINCT
       k0607.dwh_key   AS ad_id,
       s.ad_id         AS src_sys_id,
       s.ad_name       AS ad_name,
       NULL::TEXT      AS ad_desc,
       NULL::TIMESTAMP AS ad_strt_dttm,
       NULL::TIMESTAMP AS ad_end_dttm,
       NULL::INT4      AS ad_type_id,
       5               AS ad_dict_cd
  FROM stg.s_api_tiktok_ads s
  JOIN key.k_t0607_s01_api_tiktok_ads k0607
    ON k0607.ad_id = s.ad_id
