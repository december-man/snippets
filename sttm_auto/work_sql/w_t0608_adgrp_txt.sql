-- Параметры отслеживания групп рекламных объявлений из ресурса VK Ads
INSERT INTO work.w_t0608_adgrp_txt
(
  adgrp_id,
  adgrp_txt_dict_cd,
  adgrp_txt_1,
  adgrp_txt_2,
  adgrp_txt_3,
  adgrp_txt_4,
  adgrp_txt_5
)
SELECT DISTINCT
       k0605.dwh_key AS adgrp_id,
       3             AS adgrp_txt_dict_cd,
       s.url         AS adgrp_txt_1,
       NULL          AS adgrp_txt_2,
       NULL          AS adgrp_txt_3,
       NULL          AS adgrp_txt_4,
       NULL          AS adgrp_txt_5
  FROM stg.s_api_vk_adgroups s
  JOIN key.k_t0605_s01_api_vk_adgroups k0605
    ON k0605.id = s.id
 WHERE s.url IS NOT NULL
