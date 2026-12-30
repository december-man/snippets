-- Параметры отслеживания маркетинговых кампаний из ресурса VK Ads
INSERT INTO work.w_t0602_campn_txt
(
  campn_id,
  campn_txt_dict_cd,
  campn_txt_1,
  campn_txt_2,
  campn_txt_3
)
SELECT DISTINCT
       k0600.dwh_key AS campn_id,
       3             AS campn_txt_dict_cd,
       s.url         AS campn_txt_1,
       NULL          AS campn_txt_2,
       NULL          AS campn_txt_3
  FROM stg.s_api_vk_campaigns s
  JOIN key.k_t0600_s01_api_vk_campaigns k0600
    ON k0600.id = s.id
 WHERE s.url IS NOT NULL
