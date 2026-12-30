-- SWIFT-код и IBAN счета контрагента
INSERT INTO work.w_t0415_ev_txt
(
  ev_id,
  ev_txt_dict_cd,
  ev_txt_1,
  ev_txt_2
)
SELECT k0400.dwh_key AS ev_id,
       56            AS ev_txt_dict_cd,
       s1.attrvalue  AS ev_txt_1,
       s2.attrvalue  AS ev_txt_2
  FROM (SELECT docid, attrrefid, attrvalue
          FROM stg.s_sbn_adm_docattrs
         WHERE attrrefid = 'DC_RECEIVER'
           AND actualstate = 0
           AND attrvalue IS NOT NULL) s1
  FULL JOIN (SELECT docid, attrrefid, attrvalue
               FROM stg.s_sbn_adm_docattrs
              WHERE attrrefid = 'DC_SUBJ_ACCNUM'
                AND actualstate = 0
                AND attrvalue IS NOT NULL) s2
    ON s1.docid = s2.docid
  JOIN key.k_t0400_s01_sbn_adm_documents k0400
    ON COALESCE(s1.docid, s2.docid) = k0400.docid
;;;

-- Тип комиссии платежа
INSERT INTO work.w_t0415_ev_txt
(
  ev_id,
  ev_txt_dict_cd,
  ev_txt_1,
  ev_txt_2
)
SELECT k0400.dwh_key AS ev_id,
       57            AS ev_txt_dict_cd,
       s.attrvalue   AS ev_txt_1,
       NULL          AS ev_txt_2
  FROM stg.s_sbn_adm_docattrs s
  JOIN key.k_t0400_s01_sbn_adm_documents k0400
    ON s.docid = k0400.docid
 WHERE s.attrrefid = 'DC_KOM_71A_TEXT'
   AND s.actualstate = 0
   AND s.attrvalue IS NOT NULL
;;;

-- Наименование бенефициара
INSERT INTO work.w_t0415_ev_txt
(
  ev_id,
  ev_txt_dict_cd,
  ev_txt_1,
  ev_txt_2
)
SELECT k0400.dwh_key AS ev_id,
       58            AS ev_txt_dict_cd,
       s.attrvalue   AS ev_txt_1,
       NULL          AS ev_txt_2
  FROM stg.s_sbn_adm_docattrs s
  JOIN key.k_t0400_s01_sbn_adm_documents k0400
    ON s.docid = k0400.docid
 WHERE s.attrrefid = 'DC_SUBJ_NAME'
   AND s.actualstate = 0
   AND s.attrvalue IS NOT NULL
;;;

-- БИК-код банка
INSERT INTO work.w_t0415_ev_txt
(
  ev_id,
  ev_txt_dict_cd,
  ev_txt_1,
  ev_txt_2
)
SELECT k0400.dwh_key AS ev_id,
       59            AS ev_txt_dict_cd,
       s.attrvalue   AS ev_txt_1,
       NULL          AS ev_txt_2
  FROM stg.s_sbn_adm_docattrs s
  JOIN key.k_t0400_s01_sbn_adm_documents k0400
    ON s.docid = k0400.docid
 WHERE s.attrrefid = 'BENEFICIARY_BIC'
   AND s.actualstate = 0
   AND s.attrvalue IS NOT NULL
