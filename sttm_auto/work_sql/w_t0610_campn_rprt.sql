-- Отчёт по эффективности маркетинговых кампаний из ресурса VK Ads
INSERT INTO work.w_t0610_campn_rprt
(
  campn_id,
  campn_rprt_dttm,
  src_sys_id,
  campn_rprpt_name,
  campn_rprt_desc,
  campn_rprt_strt_dttm,
  campn_rprt_end_dttm,
  campn_rprt_cnt,
  campn_rprt_amt,
  campn_rprt_qty,
  campn_rprt_txt,
  campn_rprt_chr,
  campn_rprt_dict_cd
)
SELECT k0600.dwh_key                      AS campn_id,
       TO_TIMESTAMP(s.date, 'YYYY-MM-DD') AS campn_rprt_dttm,
       -1                                 AS src_sys_id,
       NULL                               AS campn_rprpt_name,
       NULL                               AS campn_rprt_desc,
       NULL                               AS campn_rprt_strt_dttm,
       NULL                               AS campn_rprt_end_dttm,
       SUM(s.impressions::INT4)           AS campn_rprt_cnt,
       SUM(s.cost::NUMERIC(18, 4))        AS campn_rprt_amt,
       SUM(s.clicks::NUMERIC(18, 4))      AS campn_rprt_qty,
       NULL                               AS campn_rprt_txt,
       NULL                               AS campn_rprt_chr,
       5                                  AS campn_rprt_dict_cd
  FROM stg.s_api_vk_ads_report s
  JOIN stg.s_api_vk_ads a
    ON a.id = s.ad_id
  LEFT JOIN stg.s_api_vk_adgroups ag
    ON ag.id = a.ad_group_id
  JOIN key.k_t0600_s01_api_vk_campaigns k0600
    ON k0600.id = COALESCE(a.campaign_id, ag.campaign_id)
 WHERE s.date IS NOT NULL
 GROUP BY campn_id,
          campn_rprt_dttm
;;;

-- Отчёт по эффективности маркетинговых кампаний из ресурса TikTok
INSERT INTO work.w_t0610_campn_rprt
(
  campn_id,
  campn_rprt_dttm,
  src_sys_id,
  campn_rprpt_name,
  campn_rprt_desc,
  campn_rprt_strt_dttm,
  campn_rprt_end_dttm,
  campn_rprt_cnt,
  campn_rprt_amt,
  campn_rprt_qty,
  campn_rprt_txt,
  campn_rprt_chr,
  campn_rprt_dict_cd
)
SELECT k0600.dwh_key                                          AS campn_id,
       TO_TIMESTAMP(s.stat_time_day, 'YYYY-MM-DD hh24:mi:ss') AS campn_rprt_dttm,
       -1                                                     AS src_sys_id,
       NULL                                                   AS campn_rprpt_name,
       NULL                                                   AS campn_rprt_desc,
       NULL                                                   AS campn_rprt_strt_dttm,
       NULL                                                   AS campn_rprt_end_dttm,
       s.impressions::INT4                                    AS campn_rprt_cnt,
       s.spend::NUMERIC(18, 4)                                AS campn_rprt_amt,
       s.clicks::NUMERIC(18, 4)                               AS campn_rprt_qty,
       NULL                                                   AS campn_rprt_txt,
       NULL                                                   AS campn_rprt_chr,
       6                                                      AS campn_rprt_dict_cd
  FROM stg.s_api_tiktok_campaigns_report s
  JOIN key.k_t0600_s01_api_tiktok_campaigns k0600
    ON k0600.campaign_id = s.campaign_id
 WHERE s.stat_time_day IS NOT NULL
