-- Отчёт по эффективности групп рекламных объявлений из ресурса VK Ads
INSERT INTO work.w_t0612_adgrp_rprt
(
  campn_id,
  adgrp_id,
  adgrp_rprt_dttm,
  src_sys_id,
  adgrp_rprpt_name,
  adgrp_rprt_desc,
  adgrp_rprt_strt_dttm,
  adgrp_rprt_end_dttm,
  adgrp_rprt_cnt,
  adgrp_rprt_amt,
  adgrp_rprt_qty,
  adgrp_rprt_txt,
  adgrp_rprt_chr,
  adgrp_rprt_dict_cd
)
SELECT k0600.dwh_key                      AS campn_id,
       k0605.dwh_key                      AS adgrp_id,
       TO_TIMESTAMP(s.date, 'YYYY-MM-DD') AS adgrp_rprt_dttm,
       -1                                 AS src_sys_id,
       NULL                               AS adgrp_rprpt_name,
       NULL                               AS adgrp_rprt_desc,
       NULL                               AS adgrp_rprt_strt_dttm,
       NULL                               AS adgrp_rprt_end_dttm,
       SUM(s.impressions::INT4)           AS adgrp_rprt_cnt,
       SUM(s.cost::NUMERIC(18, 4))        AS adgrp_rprt_amt,
       SUM(s.clicks::NUMERIC(18, 4))      AS adgrp_rprt_qty,
       NULL                               AS adgrp_rprt_txt,
       NULL                               AS adgrp_rprt_chr,
       4                                  AS adgrp_rprt_dict_cd
  FROM stg.s_api_vk_ads_report s
  JOIN stg.s_api_vk_ads a
    ON a.id = s.ad_id
  LEFT JOIN stg.s_api_vk_adgroups ag
    ON ag.id = a.ad_group_id
  JOIN key.k_t0600_s01_api_vk_campaigns k0600
    ON k0600.id = COALESCE(a.campaign_id, ag.campaign_id)
  JOIN key.k_t0605_s01_api_vk_adgroups k0605
    ON k0605.id = a.ad_group_id
 WHERE s.date IS NOT NULL
 GROUP BY campn_id,
          adgrp_id,
          adgrp_rprt_dttm
;;;

-- Отчёт по эффективности групп рекламных объявлений из ресурса TikTok
INSERT INTO work.w_t0612_adgrp_rprt
(
  campn_id,
  adgrp_id,
  adgrp_rprt_dttm,
  src_sys_id,
  adgrp_rprpt_name,
  adgrp_rprt_desc,
  adgrp_rprt_strt_dttm,
  adgrp_rprt_end_dttm,
  adgrp_rprt_cnt,
  adgrp_rprt_amt,
  adgrp_rprt_qty,
  adgrp_rprt_txt,
  adgrp_rprt_chr,
  adgrp_rprt_dict_cd
)
SELECT k0600.dwh_key                                          AS campn_id,
       k0605.dwh_key                                          AS adgrp_id,
       TO_TIMESTAMP(s.stat_time_day, 'YYYY-MM-DD hh24:mi:ss') AS adgrp_rprt_dttm,
       -1                                                     AS src_sys_id,
       NULL                                                   AS adgrp_rprpt_name,
       NULL                                                   AS adgrp_rprt_desc,
       NULL                                                   AS adgrp_rprt_strt_dttm,
       NULL                                                   AS adgrp_rprt_end_dttm,
       s.impressions::INT4                                    AS adgrp_rprt_cnt,
       s.spend::NUMERIC(18, 4)                                AS adgrp_rprt_amt,
       s.clicks::NUMERIC(18, 4)                               AS adgrp_rprt_qty,
       NULL                                                   AS adgrp_rprt_txt,
       NULL                                                   AS adgrp_rprt_chr,
       5                                                      AS adgrp_rprt_dict_cd
  FROM stg.s_api_tiktok_adgroups_report s
  JOIN key.k_t0600_s01_api_tiktok_campaigns k0600
    ON k0600.campaign_id = s.campaign_id
  JOIN key.k_t0605_s01_api_tiktok_adgroups k0605
    ON k0605.adgroup_id = s.adgroup_id
 WHERE s.stat_time_day IS NOT NULL
