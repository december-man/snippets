-- ============================================================================
-- DDS Dictionary Inserts: Marketing (VK Ads, TikTok, AppsFlyer Iskra <-> TikTok)
--                         + S_SBN_ADM_DOCATTRS (T0415_EV_TXT)
-- ============================================================================
-- Inserting new subtypes into dds.*_dict tables triggers automatic partition
-- creation in both work.* and dds.* schemas.
-- Scope: 15 dictionary tables, 36 new subtypes.
-- Skipped (no source access yet): T0802_TARIFF_RATE, T0804_TARIFF_RATE_AGMT.
-- Safe to re-run: ON CONFLICT (<dict_cd>, vld_to) DO NOTHING.
-- ============================================================================

-- 1. dds.t0483_ev_txt_dict (ev_txt_dict_cd: 56, 57, 58, 59)
INSERT INTO dds.t0483_ev_txt_dict
(ev_txt_dict_cd, ev_txt_dict_desc, ev_txt_dict_eng_desc, vld_from, vld_to, ld_id, updt_id)
VALUES
  (56, 'SWIFT-код и IBAN счета контрагента', 'Counterparty bank SWIFT code and account IBAN', CURRENT_DATE, '9999-12-31'::DATE, -1, NULL),
  (57, 'Тип комиссии платежа', 'Payment commission type', CURRENT_DATE, '9999-12-31'::DATE, -1, NULL),
  (58, 'Наименование бенефициара', 'Beneficiary name', CURRENT_DATE, '9999-12-31'::DATE, -1, NULL),
  (59, 'БИК-код банка', 'Beneficiary bank BIC code', CURRENT_DATE, '9999-12-31'::DATE, -1, NULL)
ON CONFLICT (ev_txt_dict_cd, vld_to) DO NOTHING;

-- 2. dds.t0469_ev_campn_dict (ev_campn_dict_cd: 26, 28, 30, 32)
INSERT INTO dds.t0469_ev_campn_dict
(ev_campn_dict_cd, ev_campn_dict_desc, ev_campn_dict_eng_desc, vld_from, vld_to, ld_id, updt_id)
VALUES
  (26, 'Связь неорганических событий AppsFlyer на платформе Android приложения ИСКРА с Кампаниями из ресурса TikTok', 'Link between AppsFlyer Android ISKRA non-organic events and TikTok campaigns', CURRENT_DATE, '9999-12-31'::DATE, -1, NULL),
  (28, 'Связь неорганических событий AppsFlyer на платформе IOS приложения ИСКРА с Кампаниями из ресурса TikTok', 'Link between AppsFlyer iOS ISKRA non-organic events and TikTok campaigns', CURRENT_DATE, '9999-12-31'::DATE, -1, NULL),
  (30, 'Связь ретаргетинг событий AppsFlyer на платформе Android приложения ИСКРА с Кампаниями из ресурса TikTok', 'Link between AppsFlyer Android ISKRA retargeting events and TikTok campaigns', CURRENT_DATE, '9999-12-31'::DATE, -1, NULL),
  (32, 'Связь ретаргетинг событий AppsFlyer на платформе IOS приложения ИСКРА с Кампаниями из ресурса TikTok', 'Link between AppsFlyer iOS ISKRA retargeting events and TikTok campaigns', CURRENT_DATE, '9999-12-31'::DATE, -1, NULL)
ON CONFLICT (ev_campn_dict_cd, vld_to) DO NOTHING;

-- 3. dds.t0468_ev_adgrp_dict (ev_adgrp_dict_cd: 26, 28, 30, 32)
INSERT INTO dds.t0468_ev_adgrp_dict
(ev_adgrp_dict_cd, ev_adgrp_dict_desc, ev_adgrp_dict_eng_desc, vld_from, vld_to, ld_id, updt_id)
VALUES
  (26, 'Связь неорганических событий AppsFlyer на платформе Android приложения ИСКРА с Группами объявлений из ресурса TikTok', 'Link between AppsFlyer Android ISKRA non-organic events and TikTok ad groups', CURRENT_DATE, '9999-12-31'::DATE, -1, NULL),
  (28, 'Связь неорганических событий AppsFlyer на платформе IOS приложения ИСКРА с Группами объявлений из ресурса TikTok', 'Link between AppsFlyer iOS ISKRA non-organic events and TikTok ad groups', CURRENT_DATE, '9999-12-31'::DATE, -1, NULL),
  (30, 'Связь ретаргетинг событий AppsFlyer на платформе Android приложения ИСКРА с Группами объявлений из ресурса TikTok', 'Link between AppsFlyer Android ISKRA retargeting events and TikTok ad groups', CURRENT_DATE, '9999-12-31'::DATE, -1, NULL),
  (32, 'Связь ретаргетинг событий AppsFlyer на платформе IOS приложения ИСКРА с Группами объявлений из ресурса TikTok', 'Link between AppsFlyer iOS ISKRA retargeting events and TikTok ad groups', CURRENT_DATE, '9999-12-31'::DATE, -1, NULL)
ON CONFLICT (ev_adgrp_dict_cd, vld_to) DO NOTHING;

-- 4. dds.t0467_ev_ad_dict (ev_ad_dict_cd: 26, 28, 30, 32)
INSERT INTO dds.t0467_ev_ad_dict
(ev_ad_dict_cd, ev_ad_dict_desc, ev_ad_dict_eng_desc, vld_from, vld_to, ld_id, updt_id)
VALUES
  (26, 'Связь неорганических событий AppsFlyer на платформе Android приложения ИСКРА с Рекламными объявлениями из ресурса TikTok', 'Link between AppsFlyer Android ISKRA non-organic events and TikTok ads', CURRENT_DATE, '9999-12-31'::DATE, -1, NULL),
  (28, 'Связь неорганических событий AppsFlyer на платформе IOS приложения ИСКРА с Рекламными объявлениями из ресурса TikTok', 'Link between AppsFlyer iOS ISKRA non-organic events and TikTok ads', CURRENT_DATE, '9999-12-31'::DATE, -1, NULL),
  (30, 'Связь ретаргетинг событий AppsFlyer на платформе Android приложения ИСКРА с Рекламными объявлениями из ресурса TikTok', 'Link between AppsFlyer Android ISKRA retargeting events and TikTok ads', CURRENT_DATE, '9999-12-31'::DATE, -1, NULL),
  (32, 'Связь ретаргетинг событий AppsFlyer на платформе IOS приложения ИСКРА с Рекламными объявлениями из ресурса TikTok', 'Link between AppsFlyer iOS ISKRA retargeting events and TikTok ads', CURRENT_DATE, '9999-12-31'::DATE, -1, NULL)
ON CONFLICT (ev_ad_dict_cd, vld_to) DO NOTHING;

-- 5. dds.t0699_campn_dict (campn_dict_cd: 5, 6)
INSERT INTO dds.t0699_campn_dict
(campn_dict_cd, campn_dict_desc, campn_dict_eng_desc, vld_from, vld_to, ld_id, updt_id)
VALUES
  (5, 'Маркетинговые кампании из ресурса VK Ads', 'Marketing campaigns from VK Ads', CURRENT_DATE, '9999-12-31'::DATE, -1, NULL),
  (6, 'Маркетинговые кампании из ресурса TikTok', 'Marketing campaigns from TikTok', CURRENT_DATE, '9999-12-31'::DATE, -1, NULL)
ON CONFLICT (campn_dict_cd, vld_to) DO NOTHING;

-- 6. dds.t0697_campn_txt_dict (campn_txt_dict_cd: 3)
INSERT INTO dds.t0697_campn_txt_dict
(campn_txt_dict_cd, campn_txt_dict_desc, campn_txt_dict_eng_desc, vld_from, vld_to, ld_id, updt_id)
VALUES
  (3, 'Параметры отслеживания маркетинговых кампаний из ресурса VK Ads', 'Marketing campaign tracking parameters from VK Ads', CURRENT_DATE, '9999-12-31'::DATE, -1, NULL)
ON CONFLICT (campn_txt_dict_cd, vld_to) DO NOTHING;

-- 7. dds.t0696_campn_adgrp_dict (campn_adgrp_dict_cd: 4, 5)
INSERT INTO dds.t0696_campn_adgrp_dict
(campn_adgrp_dict_cd, campn_adgrp_dict_desc, campn_adgrp_dict_eng_desc, vld_from, vld_to, ld_id, updt_id)
VALUES
  (4, 'Связь маркетинговых кампаний и групп рекламных объявлений из ресурса VK Ads', 'Link between marketing campaigns and ad groups from VK Ads', CURRENT_DATE, '9999-12-31'::DATE, -1, NULL),
  (5, 'Связь маркетинговых кампаний и групп рекламных объявлений из ресурса TikTok', 'Link between marketing campaigns and ad groups from TikTok', CURRENT_DATE, '9999-12-31'::DATE, -1, NULL)
ON CONFLICT (campn_adgrp_dict_cd, vld_to) DO NOTHING;

-- 8. dds.t0695_adgrp_dict (adgrp_dict_cd: 4, 5)
INSERT INTO dds.t0695_adgrp_dict
(adgrp_dict_cd, adgrp_dict_desc, adgrp_dict_eng_desc, vld_from, vld_to, ld_id, updt_id)
VALUES
  (4, 'Группы рекламных объявлений из ресурса VK Ads', 'Ad groups from VK Ads', CURRENT_DATE, '9999-12-31'::DATE, -1, NULL),
  (5, 'Группы рекламных объявлений из ресурса TikTok', 'Ad groups from TikTok', CURRENT_DATE, '9999-12-31'::DATE, -1, NULL)
ON CONFLICT (adgrp_dict_cd, vld_to) DO NOTHING;

-- 9. dds.t0694_adgrp_ad_dict (adgrp_ad_dict_cd: 4, 5)
INSERT INTO dds.t0694_adgrp_ad_dict
(adgrp_ad_dict_cd, adgrp_ad_dict_desc, adgrp_ad_dict_eng_desc, vld_from, vld_to, ld_id, updt_id)
VALUES
  (4, 'Связь групп рекламных объявлений с рекламными объявлениями из ресурса VK Ads', 'Link between ad groups and ads from VK Ads', CURRENT_DATE, '9999-12-31'::DATE, -1, NULL),
  (5, 'Связь групп рекламных объявлений с рекламными объявлениями из ресурса TikTok', 'Link between ad groups and ads from TikTok', CURRENT_DATE, '9999-12-31'::DATE, -1, NULL)
ON CONFLICT (adgrp_ad_dict_cd, vld_to) DO NOTHING;

-- 10. dds.t0693_ad_dict (ad_dict_cd: 4, 5)
INSERT INTO dds.t0693_ad_dict
(ad_dict_cd, ad_dict_desc, ad_dict_eng_desc, vld_from, vld_to, ld_id, updt_id)
VALUES
  (4, 'Рекламные объявления из ресурса VK Ads', 'Ads from VK Ads', CURRENT_DATE, '9999-12-31'::DATE, -1, NULL),
  (5, 'Рекламные объявления из ресурса TikTok', 'Ads from TikTok', CURRENT_DATE, '9999-12-31'::DATE, -1, NULL)
ON CONFLICT (ad_dict_cd, vld_to) DO NOTHING;

-- 11. dds.t0692_adgrp_txt_dict (adgrp_txt_dict_cd: 3)
INSERT INTO dds.t0692_adgrp_txt_dict
(adgrp_txt_dict_cd, adgrp_txt_dict_desc, adgrp_txt_dict_eng_desc, vld_from, vld_to, ld_id, updt_id)
VALUES
  (3, 'Параметры отслеживания групп рекламных объявлений из ресурса VK Ads', 'Ad group tracking parameters from VK Ads', CURRENT_DATE, '9999-12-31'::DATE, -1, NULL)
ON CONFLICT (adgrp_txt_dict_cd, vld_to) DO NOTHING;

-- 12. dds.t0691_ad_txt_dict (ad_txt_dict_cd: 4, 5)
INSERT INTO dds.t0691_ad_txt_dict
(ad_txt_dict_cd, ad_txt_dict_desc, ad_txt_dict_eng_desc, vld_from, vld_to, ld_id, updt_id)
VALUES
  (4, 'Параметры отслеживания рекламных объявлений из ресурса VK Ads', 'Ad tracking parameters from VK Ads', CURRENT_DATE, '9999-12-31'::DATE, -1, NULL),
  (5, 'Параметры отслеживания рекламных объявлений из ресурса TikTok', 'Ad tracking parameters from TikTok', CURRENT_DATE, '9999-12-31'::DATE, -1, NULL)
ON CONFLICT (ad_txt_dict_cd, vld_to) DO NOTHING;

-- 13. dds.t0690_campn_rprt_dict (campn_rprt_dict_cd: 5, 6)
INSERT INTO dds.t0690_campn_rprt_dict
(campn_rprt_dict_cd, campn_rprt_dict_desc, campn_rprt_dict_eng_desc, vld_from, vld_to, ld_id, updt_id)
VALUES
  (5, 'Отчёт по эффективности маркетинговых кампаний из ресурса VK Ads', 'Marketing campaign performance report from VK Ads', CURRENT_DATE, '9999-12-31'::DATE, -1, NULL),
  (6, 'Отчёт по эффективности маркетинговых кампаний из ресурса TikTok', 'Marketing campaign performance report from TikTok', CURRENT_DATE, '9999-12-31'::DATE, -1, NULL)
ON CONFLICT (campn_rprt_dict_cd, vld_to) DO NOTHING;

-- 14. dds.t0688_adgrp_rprt_dict (adgrp_rprt_dict_cd: 4, 5)
INSERT INTO dds.t0688_adgrp_rprt_dict
(adgrp_rprt_dict_cd, adgrp_rprt_dict_desc, adgrp_rprt_dict_eng_desc, vld_from, vld_to, ld_id, updt_id)
VALUES
  (4, 'Отчёт по эффективности групп рекламных объявлений из ресурса VK Ads', 'Ad group performance report from VK Ads', CURRENT_DATE, '9999-12-31'::DATE, -1, NULL),
  (5, 'Отчёт по эффективности групп рекламных объявлений из ресурса TikTok', 'Ad group performance report from TikTok', CURRENT_DATE, '9999-12-31'::DATE, -1, NULL)
ON CONFLICT (adgrp_rprt_dict_cd, vld_to) DO NOTHING;

-- 15. dds.t0687_ad_rprt_dict (ad_rprt_dict_cd: 4, 5)
INSERT INTO dds.t0687_ad_rprt_dict
(ad_rprt_dict_cd, ad_rprt_dict_desc, ad_rprt_dict_eng_desc, vld_from, vld_to, ld_id, updt_id)
VALUES
  (4, 'Отчёт по эффективности рекламных объявлений из ресурса VK Ads', 'Ad performance report from VK Ads', CURRENT_DATE, '9999-12-31'::DATE, -1, NULL),
  (5, 'Отчёт по эффективности рекламных объявлений из ресурса TikTok', 'Ad performance report from TikTok', CURRENT_DATE, '9999-12-31'::DATE, -1, NULL)
ON CONFLICT (ad_rprt_dict_cd, vld_to) DO NOTHING;
