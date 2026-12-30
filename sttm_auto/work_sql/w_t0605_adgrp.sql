-- Группы рекламных объявлений из ресурса VK Ads
INSERT INTO work.w_t0605_adgrp
(
  adgrp_id,
  src_sys_id,
  adgrp_name,
  adgrp_desc,
  adgrp_strt_dttm,
  adgrp_end_dttm,
  adgrp_type_id,
  adgrp_dict_cd
)
SELECT DISTINCT
       k0605.dwh_key   AS adgrp_id,
       s.id            AS src_sys_id,
       s.name          AS adgrp_name,
       NULL::TEXT      AS adgrp_desc,
       NULL::TIMESTAMP AS adgrp_strt_dttm,
       NULL::TIMESTAMP AS adgrp_end_dttm,
       NULL::INT4      AS adgrp_type_id,
       4               AS adgrp_dict_cd
  FROM stg.s_api_vk_adgroups s
  JOIN key.k_t0605_s01_api_vk_adgroups k0605
    ON k0605.id = s.id
;;;

-- Группы рекламных объявлений из ресурса TikTok
INSERT INTO work.w_t0605_adgrp
(
  adgrp_id,
  src_sys_id,
  adgrp_name,
  adgrp_desc,
  adgrp_strt_dttm,
  adgrp_end_dttm,
  adgrp_type_id,
  adgrp_dict_cd
)
SELECT DISTINCT
       k0605.dwh_key   AS adgrp_id,
       s.adgroup_id    AS src_sys_id,
       s.adgroup_name  AS adgrp_name,
       NULL::TEXT      AS adgrp_desc,
       NULL::TIMESTAMP AS adgrp_strt_dttm,
       NULL::TIMESTAMP AS adgrp_end_dttm,
       NULL::INT4      AS adgrp_type_id,
       5               AS adgrp_dict_cd
  FROM stg.s_api_tiktok_adgroups s
  JOIN key.k_t0605_s01_api_tiktok_adgroups k0605
    ON k0605.adgroup_id = s.adgroup_id
