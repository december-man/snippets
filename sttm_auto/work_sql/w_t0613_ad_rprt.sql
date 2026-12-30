-- Отчёт по эффективности рекламных объявлений из ресурса VK Ads
INSERT INTO work.w_t0613_ad_rprt
(
  adgrp_id,
  ad_id,
  ad_rprt_dttm,
  src_sys_id,
  ad_rprpt_name,
  ad_rprt_desc,
  ad_rprt_strt_dttm,
  ad_rprt_end_dttm,
  ad_rprt_cnt,
  ad_rprt_amt,
  ad_rprt_qty,
  ad_rprt_txt,
  ad_rprt_chr,
  ad_rprt_dict_cd
)
SELECT COALESCE(k0605.dwh_key, -1)        AS adgrp_id,
       k0607.dwh_key                      AS ad_id,
       TO_TIMESTAMP(s.date, 'YYYY-MM-DD') AS ad_rprt_dttm,
       -1                                 AS src_sys_id,
       NULL                               AS ad_rprpt_name,
       NULL                               AS ad_rprt_desc,
       NULL                               AS ad_rprt_strt_dttm,
       NULL                               AS ad_rprt_end_dttm,
       s.impressions::INT4                AS ad_rprt_cnt,
       s.cost::NUMERIC(18, 4)             AS ad_rprt_amt,
       s.clicks::NUMERIC(18, 4)           AS ad_rprt_qty,
       NULL                               AS ad_rprt_txt,
       NULL                               AS ad_rprt_chr,
       4                                  AS ad_rprt_dict_cd
  FROM stg.s_api_vk_ads_report s
  LEFT JOIN stg.s_api_vk_ads a
    ON a.id = s.ad_id
  LEFT JOIN key.k_t0605_s01_api_vk_adgroups k0605
    ON k0605.id = a.ad_group_id
  JOIN key.k_t0607_s01_api_vk_ads k0607
    ON k0607.id = s.ad_id
 WHERE s.date IS NOT NULL
;;;

-- Отчёт по эффективности рекламных объявлений из ресурса TikTok
INSERT INTO work.w_t0613_ad_rprt
(
  adgrp_id,
  ad_id,
  ad_rprt_dttm,
  src_sys_id,
  ad_rprpt_name,
  ad_rprt_desc,
  ad_rprt_strt_dttm,
  ad_rprt_end_dttm,
  ad_rprt_cnt,
  ad_rprt_amt,
  ad_rprt_qty,
  ad_rprt_txt,
  ad_rprt_chr,
  ad_rprt_dict_cd
)
SELECT k0605.dwh_key                                          AS adgrp_id,
       k0607.dwh_key                                          AS ad_id,
       TO_TIMESTAMP(s.stat_time_day, 'YYYY-MM-DD hh24:mi:ss') AS ad_rprt_dttm,
       -1                                                     AS src_sys_id,
       NULL                                                   AS ad_rprpt_name,
       NULL                                                   AS ad_rprt_desc,
       NULL                                                   AS ad_rprt_strt_dttm,
       NULL                                                   AS ad_rprt_end_dttm,
       s.impressions::INT4                                    AS ad_rprt_cnt,
       s.spend::NUMERIC(18, 4)                                AS ad_rprt_amt,
       s.clicks::NUMERIC(18, 4)                               AS ad_rprt_qty,
       NULL                                                   AS ad_rprt_txt,
       NULL                                                   AS ad_rprt_chr,
       5                                                      AS ad_rprt_dict_cd
  FROM stg.s_api_tiktok_ads_report s
  JOIN key.k_t0605_s01_api_tiktok_adgroups k0605
    ON k0605.adgroup_id = s.adgroup_id
  JOIN key.k_t0607_s01_api_tiktok_ads k0607
    ON k0607.ad_id = s.ad_id
 WHERE s.stat_time_day IS NOT NULL
