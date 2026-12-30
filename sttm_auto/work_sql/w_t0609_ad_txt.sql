-- Параметры отслеживания рекламных объявлений из ресурса VK Ads
INSERT INTO work.w_t0609_ad_txt
(
  ad_id,
  ad_txt_dict_cd,
  ad_txt_1,
  ad_txt_2,
  ad_txt_3,
  ad_txt_4
)
SELECT DISTINCT
       k0607.dwh_key AS ad_id,
       4             AS ad_txt_dict_cd,
       s.url         AS ad_txt_1,
       NULL          AS ad_txt_2,
       NULL          AS ad_txt_3,
       NULL          AS ad_txt_4
  FROM stg.s_api_vk_ads s
  JOIN key.k_t0607_s01_api_vk_ads k0607
    ON k0607.id = s.id
 WHERE s.url IS NOT NULL
;;;

-- Параметры отслеживания рекламных объявлений из ресурса TikTok
INSERT INTO work.w_t0609_ad_txt
(
  ad_id,
  ad_txt_dict_cd,
  ad_txt_1,
  ad_txt_2,
  ad_txt_3,
  ad_txt_4
)
SELECT k0607.dwh_key                      AS ad_id,
       5                                  AS ad_txt_dict_cd,
       STRING_AGG(DISTINCT s.ad_url, ',') AS ad_txt_1,
       NULL                               AS ad_txt_2,
       NULL                               AS ad_txt_3,
       NULL                               AS ad_txt_4
  FROM stg.s_api_tiktok_ads_report s
  JOIN key.k_t0607_s01_api_tiktok_ads k0607
    ON k0607.ad_id = s.ad_id
 WHERE s.ad_url IS NOT NULL
 GROUP BY k0607.dwh_key
