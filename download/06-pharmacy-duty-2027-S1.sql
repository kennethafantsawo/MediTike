-- ============================================================
-- MediTike — Pharmacies de garde 1er Semestre 2027
-- DU 04/01/2027 AU 04/07/2027
-- À exécuter dans Supabase SQL Editor
-- ============================================================

BEGIN;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00001', NULL, 'SANTE', 'Près de NOPATO', '70 44 91 37', NULL, '2027-01-04', '2027-01-11', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00002', NULL, 'AKOFA', 'Av. Maman N’Danida Amoutivé', '22 21 00 97', '70 49 96 28', '2027-01-04', '2027-01-11', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00003', NULL, 'CENTRE', 'ASSIVITO, face WATT', '91 03 83 83', '22 21 83 30', '2027-01-04', '2027-01-11', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00004', NULL, 'CRISTAL', 'Face EPP BE-AKLASSOU, BOULEVARD (Bd) Felix H.BOIGNY', '22 20 90 91', '70 44 40 18', '2027-01-04', '2027-01-11', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00005', NULL, 'L''OCAM', 'Rue de l''ENTENTE', '92 85 99 55', '22 21 62 05', '2027-01-04', '2027-01-11', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00006', NULL, 'ADJOLOLO', '1319, Rue de la Charité proche du CMS de Nyekonakpoe', '70 49 95 00', '97 93 86 59', '2027-01-04', '2027-01-11', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00007', NULL, 'HOPITAL', 'Face Hôpital CHU-Tokoin', '22 20 08 08', '79 69 08 08', '2027-01-04', '2027-01-11', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00008', NULL, 'BON SECOURS', 'Rue du Grand Collège du Plateau - Cassablanca', '70 45 76 74', '96 80 08 83', '2027-01-04', '2027-01-11', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00009', NULL, 'LIBERATION', 'Avenue Libération Prolongée', '96 80 09 35', '22 22 25 25', '2027-01-04', '2027-01-11', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00010', NULL, 'LE JOURDAIN', 'Boulevard Léopold Sédar SENGHOR, face au CEG Tokoin Wuiti', '92 38 30 50', '22 61 56 14', '2027-01-04', '2027-01-11', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00011', NULL, 'ST PAUL', 'Bd. Jean Paul II', '96 80 09 67', '92 60 51 67', '2027-01-04', '2027-01-11', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00012', NULL, 'HEDZRANAWOE', 'Avenu du Grand Seminaire non loin de la banque Atlantique', '96 80 09 27', '92 51 34 38', '2027-01-04', '2027-01-11', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00013', NULL, 'JMIMSHAK', 'Rue Tchamba 964, à 50m de la Base SATOM 01 BP : 1391 Hountigomé Lomé - Togo', '92 24 42 70', '22 61 30 50', '2027-01-04', '2027-01-11', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00014', NULL, 'KOUESSAN', 'En face du stade de Kégué', '96 80 10 01', '90 50 48 12', '2027-01-04', '2027-01-11', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00015', NULL, 'THERYA', 'Petit contournement, à 500m de la Foire internationale Togo 2000', '70 44 81 77', '96 80 09 92', '2027-01-04', '2027-01-11', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00016', NULL, 'FIDELIA', 'Bè-Kpota, Route d''Attiégou, près de l''hôtel "LE REFERENTIEL"', '96 80 09 18', '22 71 95 95', '2027-01-04', '2027-01-11', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00017', NULL, 'SARAH', '186 Bd MALFAKASSA , Face au centre de santé d''ADAKPAME 32 BP60', '70 42 69 02', '72 33 51 58', '2027-01-04', '2027-01-11', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00018', NULL, 'ELI-BERACA', 'Route d''Adidogomé, Immeuble SIKOVIC face bureau de poste', '99 91 13 42', '99 69 89 21', '2027-01-04', '2027-01-11', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00019', NULL, 'AURORE', 'LANKOUVI, non-loin de l''école La divine providence', '92 53 12 93', '71 00 75 75', '2027-01-04', '2027-01-11', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00020', NULL, 'LA REFERENCE', 'Route de Kpalimé, Adidogomé Assiyéyé, à côté du bar Madiba', '70 49 96 47', '96 80 09 96', '2027-01-04', '2027-01-11', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00021', NULL, 'BONTE', 'Route de SEGBE, Wonyomé-Adidogomé en face de la station Sanol', '22 50 74 31', '96 80 09 00', '2027-01-04', '2027-01-11', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00022', NULL, 'AZUR', 'Apédokoè-Gbomamé, rte d''Atigangomé, Carrefour Obéna, près de l''eglise Pentécôte', '90 49 44 56', '98 89 80 09', '2027-01-04', '2027-01-11', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00023', NULL, 'JAHNAP', 'A côté de l''EPP Gakli, Djidjolé-Gakli, immeuble Favo', '22 51 22 86', '96 80 09 29', '2027-01-04', '2027-01-11', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00024', NULL, 'LA CONFIANCE', 'Face GTA', '70 15 78 46', '91 01 33 28', '2027-01-04', '2027-01-11', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00025', NULL, 'GROUPE C', 'Agbalépédogan face Clinique la VICTOIRE non loin de l''EPP Groupe C', '92 33 49 76', '99 98 20 87', '2027-01-04', '2027-01-11', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00026', NULL, 'LUMIERE', 'AGBALEPEDOGAN - Lossossime près du Rond Point de l''Œuf', '70 43 15 49', NULL, '2027-01-04', '2027-01-11', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00027', NULL, 'DES ORCHIDEES', 'AGOE-TELESSOU, LEO 2000', '93 43 10 49', '99 01 03 74', '2027-01-04', '2027-01-11', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00028', NULL, 'LA VICTOIRE', 'Avédji Wessomé, sur le Bd Faure Gnassingbé (voie douane d''Adidogomé - Carf Limousine), après les rails.', '70 45 74 92', '99 11 35 35', '2027-01-04', '2027-01-11', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00029', NULL, 'SOLIDARITE', 'Rue Avédji Limousine, Près de l''UTB Totsi BP : 8919 Lomé - TOGO', '22 50 37 07', '96 80 09 76', '2027-01-04', '2027-01-11', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00030', NULL, 'ARC-EN-CIEL', 'Agoè-Télessou, Carrefour Margot 05 BP 670 lomé-TOGO', '70 42 50 00', '91 50 50 45', '2027-01-04', '2027-01-11', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00031', NULL, 'AGOE-NYIVE', 'A côté de l’Eglise Catholique d’Agoè-Nyivé', '91 61 02 62', '22 25 83 38', '2027-01-04', '2027-01-11', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00032', NULL, 'SALA HOUBEIDA', 'Agoè Kelegougan (Koffi Panou, Carrefour O''queens)', '91 91 15 35', NULL, '2027-01-04', '2027-01-11', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00033', NULL, 'SHALOM', 'Agoè-Cacavéli, non loin de BKS. Sur Bd Faure GNASSINGBE', '93 58 78 23', '70 49 96 51', '2027-01-04', '2027-01-11', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00034', NULL, 'TAKOE', 'Avant la station CAP ESSO de Zongo (côté opposé)', '91 55 18 04', '96 80 09 77', '2027-01-04', '2027-01-11', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00035', NULL, 'ZONGO', 'Togblékopé carrefour Hermann entre Orabank et la station Sanol Togblékopé', '70 49 96 55', '99 99 22 39', '2027-01-04', '2027-01-11', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00036', NULL, 'ELEMAWUSSI', 'Adétikopé, Médina, Nationale N°1, avant PIA (Plateforme Industrielle)', '92 34 06 80', '97 67 09 37', '2027-01-04', '2027-01-11', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00037', NULL, 'EMMAÜS', 'Sur la route de Mission Tové à côté du bar Solidarité', '70 40 25 40', '96 80 09 12', '2027-01-04', '2027-01-11', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00038', NULL, 'ESPACE VIE', 'AGOE Logopé non loin de place de Loisir BKS 2', '99 85 89 07', NULL, '2027-01-04', '2027-01-11', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00039', NULL, 'AUREOLE', 'Agoè Trokpossimé au carrefour camp GP à 50m de l''EPP du camp GP', '70 70 98 98', '96 89 96 96', '2027-01-04', '2027-01-11', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00040', NULL, 'SANGUERA', 'Près du lycée Sanguera', '70 42 80 80', '99 90 89 72', '2027-01-04', '2027-01-11', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00041', NULL, 'LA SHEKINA', 'AGOE-NYIVE Qt Atiomé carrefour Amadenta', '93 33 92 05', '96 40 17 17', '2027-01-04', '2027-01-11', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00042', NULL, 'SAG''BIBA', 'AGOE-Nanegbe à côté de la station T-Oil', '91 83 87 83', '22 55 73 17', '2027-01-04', '2027-01-11', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00043', NULL, 'TRIOMPHE', 'Quartier Bokpokor,Route contournement,300m de carrefour kpala', '93 25 80 36', '91 00 11 91', '2027-01-04', '2027-01-11', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00044', NULL, 'M''BA', 'Agoè-Légbassito. Route de Mission Tové, 300 mètres après le marché de Légbassito', '70 27 81 81', '99 76 81 81', '2027-01-04', '2027-01-11', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00045', NULL, 'HYGEA', 'Face Lycée publique de Baguida sur la rte d''Afanoukopé', '93 33 99 66', '99 27 36 36', '2027-01-04', '2027-01-11', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00046', NULL, 'AVEPOZO', 'AVEPOZO Be Kome à côté de la place publique 04 BP: 353 Lomé - Togo', '93 01 73 51', '22 27 04 86', '2027-01-04', '2027-01-11', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00047', NULL, 'LUMEN', 'DJAGBLE, En face de l’EPP (Plakomé)', '70 41 68 36', NULL, '2027-01-04', '2027-01-11', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00048', NULL, 'STE MARIE', 'DJAGBLE, Non loin du marché d’Avéta (Adja Adoté-kopé)', '92 85 97 94', '22 60 46 97', '2027-01-04', '2027-01-11', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00049', NULL, 'JEANNE D''ARC', 'STATION TOTAL MARINA BAY PLAGE BENIGLATO  BLV DU GRAND MARCHÉ  FACE MER', '90 86 40 51', '22 22 08 01', '2027-01-11', '2027-01-18', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00050', NULL, 'DE KPEHENOU', 'Boulevard Félix HOUPHOUET BOIGNY Lomé-Bè à côté de l''agence UTB de Bè,07 BP 12470 Lomé', '70 44 25 03', '96 80 09 34', '2027-01-11', '2027-01-18', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00051', NULL, 'MATTHIA', '1048, Avenue de la Libération', '96 80 10 07', '22 21 29 64', '2027-01-11', '2027-01-18', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00052', NULL, 'BEL AIR', 'PRES DE L''EEPT DE AFEGAME (PLAGE) ET DE SUPER RAMCO MARINA (ANCIEN GOYISCORE)', '22 21 03 21', '96 80 08 75', '2027-01-11', '2027-01-18', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00053', NULL, 'CHATEAU D''EAU', 'Av. Augustino de Souza, près du Château d’eau de BE', '71 33 88 88', '96 80 08 88', '2027-01-11', '2027-01-18', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00054', NULL, 'EMMANUEL', '637, Av. Duisburg Face MIVIP Kodjoviakopé face église catholique Christ Roi', '90 09 94 03', '22 21 30 98', '2027-01-11', '2027-01-18', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00055', NULL, 'ROBERTSON', '607, Avenue François MITTERAND Nyékonakpoè', '22 22 28 41', NULL, '2027-01-11', '2027-01-18', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00056', NULL, 'GBOSSIME', '376, Boulevard de la Kara 08 B.P.: 80859 Lomé-TOGO', '92 47 61 21', '22 22 50 50', '2027-01-11', '2027-01-18', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00057', NULL, 'AMITIE', '72 Av. des Hydrocarbures (SOTED)', '70 25 62 57', '22 21 74 47', '2027-01-11', '2027-01-18', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00058', NULL, 'YEM-BLA', '258, Av. Akéï face à la Résidence', '90 88 98 72', '22 26 76 51', '2027-01-11', '2027-01-18', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00059', NULL, 'ISIS', 'Avenue Jean Paul II près des rails NUKAFU Gakpoto', '70 44 83 87', NULL, '2027-01-11', '2027-01-18', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00060', NULL, 'LA FRATERNITE', 'Hédzranawé près de la Clinique St Joseph', '96 80 09 19', '22 26 81 55', '2027-01-11', '2027-01-18', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00061', NULL, 'DEO GRATIAS', 'Rue Notre Dame de la Miséricorde KEGUE DINGBLE', '96 28 57 13', '96 80 08 93', '2027-01-11', '2027-01-18', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00062', NULL, 'BAH', 'Bd Zio, Face EPP Hédzranawé', '90 55 79 59', '22 26 03 20', '2027-01-11', '2027-01-18', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00063', NULL, 'CITRUS', 'Attiégou Carrefour DVA, Grand Contournement', '70 44 59 24', '96 80 09 03', '2027-01-11', '2027-01-18', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00064', NULL, 'MAWULE', '54 Bd de l''OTI Rond Point Gakpoto, Bè-Kpota', '70 45 91 86', NULL, '2027-01-11', '2027-01-18', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00065', NULL, 'MAËLYS', '1688, Bd Malfakassa - Bè Kpota en Face de NETADI', '70 44 86 79', '22 27 60 19', '2027-01-11', '2027-01-18', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00066', NULL, 'BETHEL', 'ADIDOGOME Soviépé, bd du 30 Août, face OraBank et Banque Atlantique', '22 25 23 70', '91 86 29 87', '2027-01-11', '2027-01-18', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00067', NULL, 'DES ECOLES', 'Face Lycée Technique Adidogomé et près du CEG, Route de Kpalimé', '22 51 75 75', '96 80 09 14', '2027-01-11', '2027-01-18', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00068', NULL, 'EL-NISSI', 'Rte Lomé-Kpalimé, carrefour Apédokoè-Gbomamé à 200 m de la station total d''Apédokoè', '99 73 39 32', '70 17 97 08', '2027-01-11', '2027-01-18', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00069', NULL, 'HOSANNA', 'Carrefour Sagbado-Sémékonawo, en face de la station service SANOL', '92 53 50 00', '97 77 69 59', '2027-01-11', '2027-01-18', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00070', NULL, 'MAGNIFICAT', 'Adidogomé yokoè Agblégan, rue de la pampa à 100m du palais royal de Yokoè', '70 44 51 59', '93 29 07 37', '2027-01-11', '2027-01-18', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00071', NULL, 'GREENRX', 'Segbe dans l''immeuble Mabiz Plaza Non loin du Rond point Douane', '92 96 19 19', '22 55 61 88', '2027-01-11', '2027-01-18', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00072', NULL, 'EL SHADAÏ', 'Face Ecole Théologie ESTAO', '96 80 09 10', '22 51 44 25', '2027-01-11', '2027-01-18', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00073', NULL, 'MATHILDA', 'Route PATASSE - Lomégan - ODEF', '93 02 52 12', NULL, '2027-01-11', '2027-01-18', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00074', NULL, 'ENOULI', 'Derrière la gare routière d''Agbalepedogan 05 BP 633', '22 55 86 46', '93 63 29 29', '2027-01-11', '2027-01-18', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00075', NULL, 'LE GALIEN', 'Rue Pavée d''Adidoadin', '22 51 71 71', '96 80 09 21', '2027-01-11', '2027-01-18', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00076', NULL, 'DES ROSES', 'AGOE - Vakpossito, entreprise de l''Union, près de la station Zener', '70 42 37 72', '96 80 09 62', '2027-01-11', '2027-01-18', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00077', NULL, 'BETANIA', 'Rue Sito, Totsi-Glenkomé non loin de la salle des Témoins de Jéhovah', '96 80 10 11', '70 43 89 40', '2027-01-11', '2027-01-18', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00078', NULL, 'VOLONTAS DEI', 'Avédji, Carrefour "SUN CITY", face à l''ancien bar Sun City', '70 42 23 60', '91 21 25 97', '2027-01-11', '2027-01-18', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00079', NULL, 'EL-SHAMMAH', 'Sise à Amadahomé à côté de la Maison des Jeunes 04BP: 1004', '70 43 25 85', '22 25 88 42', '2027-01-11', '2027-01-18', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00080', NULL, 'LA GRACE', 'Près de l’Auberge Sahara avant la Station SUN AGIP Agoè', '90 56 16 81', '22 25 91 65', '2027-01-11', '2027-01-18', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00081', NULL, 'N. DAME DE LOURDES', 'Carrefour Maison Blanche en allant à "Deux Lions" en face de STAM', '70 44 01 01', '96 80 10 19', '2027-01-11', '2027-01-18', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00082', NULL, 'EL NOUR', 'AGOE - Alinka non loin du CMS Togblekopé', '97 79 93 74', NULL, '2027-01-11', '2027-01-18', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00083', NULL, 'TCHEP’SON', 'Face Terminal du Sahel (Togblékopé)', '70 42 94 41', '96 90 04 64', '2027-01-11', '2027-01-18', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00084', NULL, 'REGINA PACIS', 'ADETIKOPE, Rte National N°1 près du bar Sous l''Antenne', '70 45 98 58', '96 55 71 55', '2027-01-11', '2027-01-18', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00085', NULL, 'EXCELLENCE', 'AGOE Démakpoé Voie CEDEAO', '22 50 24 47', '93 27 95 54', '2027-01-11', '2027-01-18', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00086', NULL, 'VITAS', 'Située à Agoè Assiyéyé du côté ouest', '22 25 63 43', NULL, '2027-01-11', '2027-01-18', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00087', NULL, 'ABRAHAM', 'AGOE - Logopé Kossigan', '92 25 99 83', '22 50 10 00', '2027-01-11', '2027-01-18', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00088', NULL, 'DENIS', 'AGOE Kové, Carrefour Kpogli', '93 08 46 40', '96 74 03 80', '2027-01-11', '2027-01-18', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00089', NULL, 'NELLY''S', 'Klémé Agokpanou, non loin du château d''eau, sur la voie de Ségbé à Sanguéra', '92 01 11 00', '99 90 90 80', '2027-01-11', '2027-01-18', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00090', NULL, 'GANFAT', 'AGOE DALIKO près du Carf EDEM (CAMP GP)', '22 55 08 15', '70 22 15 15', '2027-01-11', '2027-01-18', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00091', NULL, 'SAINT SYLVESTRE', 'Zanguéra,Quartier Sanyramé, non loin du rond-point Sanyramé', '93 51 51 98', NULL, '2027-01-11', '2027-01-18', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00092', NULL, 'GRATITUDE', 'Agoè Legbassito Zovadjin non loin du carrefour Avinato', '92 18 94 85', NULL, '2027-01-11', '2027-01-18', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00093', NULL, 'LA NOUVELLE TULIPE', 'Rte de Mission - Tové; Près de la station CAP Agoè-Légbassito', '99 47 00 70', NULL, '2027-01-11', '2027-01-18', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00094', NULL, 'VERSEAU', 'Près de la maison Bateau Baguida', '90 01 90 29', '92 05 23 49', '2027-01-11', '2027-01-18', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00095', NULL, 'PRINCIPALE', 'Rte d’Aného Kpogan Yovo Kopé', '90 82 67 67', '99 98 66 66', '2027-01-11', '2027-01-18', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00096', NULL, 'LA PATIENCE', 'DJAGBLE, A 300 mètres du CMS (Ayokléfé)', '70 05 23 39', '96 12 26 06', '2027-01-11', '2027-01-18', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00097', NULL, 'SAINT PIO', 'KLOBATEME, non loin du CMS Klobatèmé et près du complexe scolaire Le Bon Samaritain', '93 40 40 40', '96 86 86 86', '2027-01-11', '2027-01-18', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00098', NULL, 'BOULEVARD', 'Bd. Du 13 Janv. Doulassamé', '90 89 28 49', '22 21 65 49', '2027-01-18', '2027-01-25', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00099', NULL, 'HANOUKOPE', 'Avenue de la Nouvelle Marche, Immeuble Radio Kanal FM', '70 49 96 63', '96 80 09 26', '2027-01-18', '2027-01-25', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00100', NULL, 'OLIVIERS', '01, Rue du Rotary club international angle Bd Felix Houphët-Boigny 08 BP 8480 Lomé 08 TOGO', '96 80 09 50', '22 27 04 34', '2027-01-18', '2027-01-25', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00101', NULL, 'OCEANE', 'Rue HOULATA, perpendiculaire rue de l''OCAM, face Hôtel de la PAIX', '96 75 25 02', '22 22 62 77', '2027-01-18', '2027-01-25', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00102', NULL, 'DE LA MARINA', 'sur la RN2,BD du Mono en face du poste frontière D''Aflao Kodjoviakopé', '91 01 96 91', '22 21 48 46', '2027-01-18', '2027-01-25', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00103', NULL, 'HORIZON', '165, Bd du 13 janvier Nyékonakpoè. Face Sapeurs-Pompiers à côté de l''immeuble A.AC.', '90 56 52 56', '22 20 42 42', '2027-01-18', '2027-01-25', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00104', NULL, 'JUSTINE', '291, Bd des Armées - Tokoin Habitat', '96 80 09 31', '22 21 00 01', '2027-01-18', '2027-01-25', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00105', NULL, 'CAMPUS', 'ADEWI - Boulevard de la Kara à côté de UTB', '96 80 08 85', '93 38 08 84', '2027-01-18', '2027-01-25', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00106', NULL, 'MADINA', 'WUITI en face de la cité de la CNSS à côté de UTB Novissi', '91 18 33 33', '99 99 78 58', '2027-01-18', '2027-01-25', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00107', NULL, 'LA PROSPERITE', 'Bd Eyadéma entre l''immeuble EDA OBA et la Direction Police Judiciaire (DPJ)', '70 44 86 96', '96 80 09 91', '2027-01-18', '2027-01-25', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00108', NULL, 'PEUPLE', 'Rue Santiagou, près du marché NUKAFU 06 BP 61217 Lomé 06', '22 61 37 29', '98 25 04 86', '2027-01-18', '2027-01-25', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00109', NULL, 'BA-AYETA', 'KEGUE, Zogbédji non loin de la station NRL( ancienne station Ouando)', '71 32 33 33', '97 72 69 69', '2027-01-18', '2027-01-25', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00110', NULL, 'ST PIERRE', 'Sagboville Hédzranawé. Boulevard Haho', '70 43 26 67', '22 26 19 73', '2027-01-18', '2027-01-25', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00111', NULL, 'NOTRE DAME', 'Rte de l''Aéroport entre la foire TOGO 2000 et l''Aéroport', '96 80 10 12', NULL, '2027-01-18', '2027-01-25', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00112', NULL, 'O GRAIN D''OR', 'Ahadji - Kpota, Rue Carrefour Zorrobar, Grand Contournement, Lomé', '71 90 11 66', '22 71 90 06', '2027-01-18', '2027-01-25', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00113', NULL, 'PH. 2000', 'BE KPOTA près du Marché Dzifa', '96 37 94 25', '22 70 85 87', '2027-01-18', '2027-01-25', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00114', NULL, 'LA CITE', 'Boulevard du 30 Août - BP 8461 - LOME - TOGO', '99 08 15 35', '22 25 01 25', '2027-01-18', '2027-01-25', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00115', NULL, 'EPIPHANIA', 'Rue de La Pampa, Carrefour AGBEMADON, ADIDOGOME', '70 40 10 52', '96 80 10 04', '2027-01-18', '2027-01-25', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00116', NULL, 'BESDA', 'Route de Kpalimé , Adidogomé Aménopé 04 BP : 604 Lomé - TOGO', '70 42 68 25', '22 51 05 29', '2027-01-18', '2027-01-25', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00117', NULL, 'CONSEIL', 'Carrefour du CEG Sagbado Logoté', '93 10 92 92', '96 80 21 37', '2027-01-18', '2027-01-25', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00118', NULL, 'DODJI', 'Ségbé Akato, immeuble Akato plage non loin de l''Eglise Catholique d''Akato', '70 29 16 77', '97 74 28 36', '2027-01-18', '2027-01-25', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00119', NULL, 'POINT E', '506, rue 129 Aflao Gakli (Kiniti Gomè), à Djidjolé dans le von de la pharmacie Djidjolé', '90 37 45 96', '22 51 91 71', '2027-01-18', '2027-01-25', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00120', NULL, 'DE LA NATION', 'Face ancien Marché TOTSI', '96 80 09 47', '22 25 99 65', '2027-01-18', '2027-01-25', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00121', NULL, 'VERTE', 'Face Ecole du Parti Klikamé', '91 98 50 17', '22 25 03 26', '2027-01-18', '2027-01-25', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00122', NULL, 'DELALI', 'En face de l''hôpital de Cacavéli à 100m entre la Cour d''Appel et le marché de Cacavéli', '93 64 53 72', '99 29 13 13', '2027-01-18', '2027-01-25', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00123', NULL, 'LAUS DEO', 'Rte de Léo 2OOO, adidoadin carrefour adrounkpé', '93 00 65 75', '22 25 15 05', '2027-01-18', '2027-01-25', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00124', NULL, 'VITAFLORE', 'Agoè Vakpossito à 100 m de la station de service T-oil Agoè Vakpossito', '70 40 22 86', '96 80 09 83', '2027-01-18', '2027-01-25', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00125', NULL, 'MAÏNA', 'Quartier AVEDJI, non loin de Hôpital Source de Vie, à 500m du Carrefour Y', '70 43 65 34', '96 80 10 15', '2027-01-18', '2027-01-25', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00126', NULL, 'ADOUNI', 'Vakpossito-Logogomé, près du carrefour AISED', '70 39 39 39', '97 08 79 79', '2027-01-18', '2027-01-25', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00127', NULL, 'IRIS', 'Amadahomé, Imm. Havon, A 500m de la station CAP, Rue 50m à coté des Casses Auto', '91 68 48 04', '99 98 00 70', '2027-01-18', '2027-01-25', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00128', NULL, 'ADONAÏ', 'Face Hôtel la Plantation à Agoè-Nyivé', '22 50 04 05', NULL, '2027-01-18', '2027-01-25', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00129', NULL, 'NABINE', 'Sise à Agoè Anomé dit Plateau (Route du Bar Plateau)', '93 36 26 26', '99 01 77 77', '2027-01-18', '2027-01-25', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00130', NULL, 'LE ROCHER', 'Agoè zongo, sur la route national N°1, près du terrain de jeu de golf', '92 30 06 56', NULL, '2027-01-18', '2027-01-25', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00131', NULL, 'ZILIDJI', 'Derrière le marche d''agoè zongo', '92 61 66 08', NULL, '2027-01-18', '2027-01-25', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00132', NULL, 'AMEN', 'Marché Adétikopé, près de l''Eglise Catholique Christ-Roi', '90 88 55 88', '97 18 02 02', '2027-01-18', '2027-01-25', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00133', NULL, 'KOBOYO', 'DAVIE, rte de la Nationale No 1 avant le péage de Davié en face de la Station Sanol', '93 70 48 12', '93 70 34 78', '2027-01-18', '2027-01-25', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00134', NULL, 'LA MAIN DE DIEU', 'AGOE ASSIYEYE non loin de l''église des Assemblées de Dieu (Temple Galilée)', '93 40 21 21', NULL, '2027-01-18', '2027-01-25', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00135', NULL, 'ALTA', 'AGOE Anonkui Route Mission Tové en face du Centre Culturel Loyola', '22 25 94 47', '70 08 46 46', '2027-01-18', '2027-01-25', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00136', NULL, 'SATIS', 'Agoè-Logopé face CEG Agoègnivé Ouest (Kossigan) sur la rue de 50m', '70 44 85 17', NULL, '2027-01-18', '2027-01-25', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00137', NULL, 'DAFEANNE', 'Agoè-sogbossito,Route reliant le contournement au camp GP,à 300m de l''espace de loisirs privilège plus.', '70 77 69 42', '92 62 44 44', '2027-01-18', '2027-01-25', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00138', NULL, 'EVA', 'SANGUERA, Klikamé, Non loin du T-OIL', '92 16 32 32', NULL, '2027-01-18', '2027-01-25', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00139', NULL, 'EL-SALI', 'Rte Lomé-Kpalimé, Aflao Apédokoè Gbomamé, à 50 m de la quaincaillerie MACO', '97 53 44 44', '70 12 44 44', '2027-01-18', '2027-01-25', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00140', NULL, 'ZOSSIME', 'AGOE - Zossimé, près du marché', '22 55 43 52', '70 46 26 64', '2027-01-18', '2027-01-25', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00141', NULL, 'A DIEU LA GLOIRE', 'Marché de Légbassito, à côté de la Poste, sur le grand contournement', '93 26 36 00', NULL, '2027-01-18', '2027-01-25', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00142', NULL, 'MAWUNYO', 'AGOE-Sogbossito, route de Mission TOVE en face de la station OANDO', '70 42 34 64', NULL, '2027-01-18', '2027-01-25', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00143', NULL, 'EDEN', 'Route d''Aného, face Cité Baguida', '70 42 13 98', NULL, '2027-01-18', '2027-01-25', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00144', NULL, 'YMANI', 'AVEPOZO MAWUVI carrefour Ataya non loin du centre CROAD', '72 48 16 95', '96 08 01 21', '2027-01-18', '2027-01-25', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00145', NULL, 'SIKA', 'DJAGBLE, Hiheatro à 200m du complexe scolaire la Perseverance rte Akakope-Gbamakope', '92 62 06 51', '97 10 75 75', '2027-01-18', '2027-01-25', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00146', NULL, 'AJP-ABOLAVE', 'Djablé,sur la route d''abolavé, non loin de l''Institut Scolaire le Souverain', '90 41 34 02', '90 36 07 53', '2027-01-18', '2027-01-25', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00147', NULL, 'BON PASTEUR', '44 Av. de la libération, en face de Brother Home', '91 43 44 84', '22 21 13 67', '2027-01-25', '2027-02-01', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00148', NULL, '3EME ARRONDISSEMENT', 'Bd. du 13 Janvier, près de l''Immeuble FIATA', '96 32 97 71', '22 21 52 27', '2027-01-25', '2027-02-01', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00149', NULL, 'AMESSIAME', 'Marché de Bè', '96 32 97 60', '70 49 96 29', '2027-01-25', '2027-02-01', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00150', NULL, 'BIOVA', 'Bd. Houphët-Boigny', '70 23 19 23', '22 34 50 93', '2027-01-25', '2027-02-01', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00151', NULL, 'APOTRES', '49, Bd Moboutou Sese Seko, Akodésséwa, non loin du Centre de Formation CAMA', '70 45 38 05', NULL, '2027-01-25', '2027-02-01', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00152', NULL, 'DE L''ESPERANCE', 'Av F.J. STRAUSS, Face Ecole Française Nyékonakpoè (Rue Adjololo)', '22 21 01 28', NULL, '2027-01-25', '2027-02-01', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00153', NULL, 'SOURCE DE VIE', 'Face Collège Protestant Tokoin Lomé', '22 20 27 59', '90 88 25 82', '2027-01-25', '2027-02-01', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00154', NULL, 'ST KISITO', 'Bd. de la Kara près du Bar TAMTAM', '22 21 99 63', '96 80 09 64', '2027-01-25', '2027-02-01', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00155', NULL, 'AGBEGNIGAN', 'Tokoin Ramco - Gbadago, Av. de la Libération, près du PRÊT À MANGER', '70 20 00 00', '96 77 33 33', '2027-01-25', '2027-02-01', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00156', NULL, 'FOREVER', '01 BP 4884 Lomé 1-TOGO-52 Avenue des Kondona, face Garage Central Administratif', '91 00 29 17', '22 26 11 77', '2027-01-25', '2027-02-01', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00157', NULL, 'N. DAME DE LA TRINITE', 'Sise au 20 boulevard de la Paix à Super Taco', '93 69 22 34', '98 46 50 88', '2027-01-25', '2027-02-01', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00158', NULL, 'BIEN ÊTRE', '100, bd du haho, hedzranawoe, à côté de la station d''essence total', '70 54 29 07', '22 26 45 16', '2027-01-25', '2027-02-01', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00159', NULL, 'KELEGOUGAN', 'AGOE-Kelegougan,Voie du contournement, à 100m de la station TOTAL Kelegougan et du bar Obrigado', '92 95 38 38', '99 78 23 23', '2027-01-25', '2027-02-01', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00160', NULL, 'SANTA MADONNA', 'Kégué, face maison Kader Coubadja & Eglise catholique Ste Thèrèse', '70 01 03 03', '96 68 03 03', '2027-01-25', '2027-02-01', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00161', NULL, 'DES LILAS', '123HDN, 07 Route de Kégué Boulevard Jean Paul II prolongé', '96 16 55 89', '93 48 88 12', '2027-01-25', '2027-02-01', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00162', NULL, 'RAOUDHA', 'Située au 4495 Boulevard Zio Hédzranawoe, derrière TOGO 2000', '91 61 33 32', '70 51 66 21', '2027-01-25', '2027-02-01', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00163', NULL, 'LA RUCHE', 'Attiégou derrière la clôture de l’aéroport voie menant au Grand Contournement, non loin de l’école les Savoirs', '91 54 16 16', '99 41 52 52', '2027-01-25', '2027-02-01', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00164', NULL, 'LA MISERICORDE', 'BE-KPOTA à 300M de NISSAN, A côté de la Station MRS', '96 80 09 45', NULL, '2027-01-25', '2027-02-01', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00165', NULL, 'SEPOPO', 'ADAKPAME grand contournement, rond point Sawleto non loin de la station Somayaf', '70 34 65 65', '79 50 80 41', '2027-01-25', '2027-02-01', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00166', NULL, 'CHRIST-ROI', 'Kagomé', '97 77 12 31', '22 27 46 66', '2027-01-25', '2027-02-01', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00167', NULL, 'ADIDOGOME', 'Face au camp 2ème RI d''Adidogomé', '22 51 18 91', '91 05 78 21', '2027-01-25', '2027-02-01', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00168', NULL, 'SILOE', 'Carrefour Aflao Apédokoè Atigangomé', '90 80 26 39', '96 80 10 16', '2027-01-25', '2027-02-01', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00169', NULL, 'ACTUELLE', 'Route de Ségbé; Quartier Sagbado - Adidogomé', '90 61 46 44', '96 80 09 95', '2027-01-25', '2027-02-01', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00170', NULL, 'SEGBE', 'Ségbé qt Zanvi, près de l''EPP et du CEG Ségbé', '92 59 49 35', '79 30 07 29', '2027-01-25', '2027-02-01', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00171', NULL, 'WASTINE', 'Adidogome logoté, à 400m du carrefour logoté sur la route menant au quartier Lankouvi', '92 61 17 00', '22 51 81 19', '2027-01-25', '2027-02-01', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00172', NULL, 'DJIDJOLE', 'DJIDJOLE', '93 93 99 27', '22 25 65 12', '2027-01-25', '2027-02-01', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00173', NULL, 'ST JOSEPH', 'Bretelle BE KLIKAME', '22 25 74 65', '96 80 09 65', '2027-01-25', '2027-02-01', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00174', NULL, 'VIGUEUR', 'Rue 267, AGBALEPEDOGAN, Kilimandjaro', '70 44 81 96', '22 51 63 30', '2027-01-25', '2027-02-01', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00175', NULL, 'MILLENAIRE', 'Face réserve de la gendarmerie d''Agoè-Nyivé, sur la route de 50m à 300m du côté Nord', '70 21 31 97', NULL, '2027-01-25', '2027-02-01', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00176', NULL, 'DIEU DONNE', 'AGOE-TELESSOU NON LOIN DE LA STATION / CAP', '70 44 84 59', '79 98 33 33', '2027-01-25', '2027-02-01', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00177', NULL, 'OSSAN', 'Carrefour AVEDZI, face Ets LA LIMOUSINE', '70 40 44 25', NULL, '2027-01-25', '2027-02-01', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00178', NULL, 'APOLLON', 'Avédji, Face complexe scolaire Makafui - Non loin du carrefour des hirondelles', '93 50 42 55', '70 41 01 07', '2027-01-25', '2027-02-01', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00179', NULL, 'YESHUA', 'AGOE Vakpossito vers l''Ecole NDE, entre le CMS Mur et le CMS Maranatha', '98 77 21 53', '98 77 21 50', '2027-01-25', '2027-02-01', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00180', NULL, 'ST MICHEL', 'Située à Agoè-Nyivé entre la Brasserie BB et l''espace Télécom', '70 43 30 43', '22 51 70 22', '2027-01-25', '2027-02-01', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00181', NULL, 'ST ESPRIT', 'Sur la bretelle Agoè-Nyivé Kégué, Face au CEG Agoè-Est', '70 40 29 06', NULL, '2027-01-25', '2027-02-01', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00182', NULL, 'CLEMENCE', 'Rte de la Cour d''Appel, entre l''Agence CEET Agoè et l''Ecole privée La Source', '70 19 35 35', '70 21 26 26', '2027-01-25', '2027-02-01', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00183', NULL, 'LIDDY', 'AGOE-DIKAME, Bernard Copé après la station CAP en face du Camp de tir', '70 90 19 60', NULL, '2027-01-25', '2027-02-01', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00184', NULL, 'ZONGO', 'Togblékopé carrefour Hermann entre Orabank et la station Sanol Togblékopé', '70 49 96 55', '99 99 22 39', '2027-01-25', '2027-02-01', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00185', NULL, 'ASSURANCE', 'Adétikopé, National N°1, non loin du marché', '93 08 76 76', '96 82 76 76', '2027-01-25', '2027-02-01', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00186', NULL, 'LA CHARITE', 'A côté du CEG d''Agoè-Nyivé', '22 25 12 60', '90 65 21 90', '2027-01-25', '2027-02-01', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00187', NULL, 'MAA-LA', 'Agoè Demakpoè à côté de AZ Batiment non loin de l''école la Référence', '90 10 60 92', '22 51 07 80', '2027-01-25', '2027-02-01', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00188', NULL, 'DIVINA GRACIA', 'Quartier Agoè-Fiovi Carrefour Bafana-Bafana', '93 83 91 00', '96 80 10 21', '2027-01-25', '2027-02-01', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00189', NULL, 'LA BARAKA', 'Agoè LOGOPE, non loin de l''ECOLE LA BRUYERE A PROXIMITE DU CAMP GP', '90 17 49 28', '70 41 44 13', '2027-01-25', '2027-02-01', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00190', NULL, 'ST PHILIPPE', 'SANGUERA, Rte Lomé - Kpalimé près de la Station service OANDO', '90 67 33 24', '99 99 80 04', '2027-01-25', '2027-02-01', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00191', NULL, 'MAWULOM', 'Agoè Nyivé quartier Athiémé Carrefour kponsé', '99 34 97 97', '70 17 87 87', '2027-01-25', '2027-02-01', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00192', NULL, 'ZOPOMAHE', 'ZOPOMAHE, sur la route Zossimé - Sanguera à côté de la salle des témoins de Jehovah', '96 28 34 10', '98 80 68 83', '2027-01-25', '2027-02-01', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00193', NULL, 'M''BA', 'Agoè-Légbassito. Route de Mission Tové, 300 mètres après le marché de Légbassito', '70 27 81 81', '99 76 81 81', '2027-01-25', '2027-02-01', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00194', NULL, 'OBSERVANCE', 'SOGBOSSITO, en face de la station Total Energies à Côté du Camp BIR', '70 74 22 22', '22 50 48 60', '2027-01-25', '2027-02-01', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00195', NULL, 'LE DESTIN', 'A côté de l''Agence ECOBANK de Baguida', '70 41 15 41', NULL, '2027-01-25', '2027-02-01', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00196', NULL, 'VERONIQUE', 'Avépozo en face de l''école nationale de gendarmerie D''Avépozo', '92 03 40 40', '96 68 53 53', '2027-01-25', '2027-02-01', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00197', NULL, 'LUMEN', 'DJAGBLE, En face de l’EPP (Plakomé)', '70 41 68 36', NULL, '2027-01-25', '2027-02-01', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00198', NULL, 'HELENE', 'Aveta face au marché d'' Aveta', '96 98 15 15', '92 66 09 08', '2027-01-25', '2027-02-01', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00199', NULL, 'STE RITA', 'Route pavée, Doulassamé - Face Hôtel SANA', '96 80 09 70', '72 43 49 39', '2027-02-01', '2027-02-08', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00200', NULL, 'ETOILES', '10 Av. Nouvelle Marche', '96 27 05 05', '22 21 88 47', '2027-02-01', '2027-02-08', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00201', NULL, 'L''OCAM', 'Rue de l''ENTENTE', '92 85 99 55', '22 21 62 05', '2027-02-01', '2027-02-08', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00202', NULL, 'ECLAIR', 'Rue Avenou, Bè Ahligo, dans le prolongement du Marché de Ahligo', '96 80 09 06', NULL, '2027-02-01', '2027-02-08', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00203', NULL, 'DE LA MAIRIE', '39, Avenue Nicolas Grunitzky Nyekonakpoe', '91 03 21 21', '22 21 26 39', '2027-02-01', '2027-02-08', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00204', NULL, 'ADJOLOLO', '1319, Rue de la Charité proche du CMS de Nyekonakpoe', '70 49 95 00', '97 93 86 59', '2027-02-01', '2027-02-08', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00205', NULL, 'AVE MARIA', 'Face ENSF (Ecole Nationale des Sages Femmes) près du CHU Tokoin', '71 47 50 50', '99 03 20 12', '2027-02-01', '2027-02-08', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00206', NULL, 'BON SECOURS', 'Rue du Grand Collège du Plateau - Cassablanca', '70 45 76 74', '96 80 08 83', '2027-02-01', '2027-02-08', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00207', NULL, 'LIBERATION', 'Avenue Libération Prolongée', '96 80 09 35', '22 22 25 25', '2027-02-01', '2027-02-08', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00208', NULL, 'UNIVERS SANTE', 'Bd. GNASSINGBE Eyadéma, Cité OUA face à l''entrée du CHU-CAMPUS', '93 88 83 31', '22 61 81 43', '2027-02-01', '2027-02-08', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00209', NULL, 'LA PROVIDENCE', 'Bd. Jean Paul II', '91 14 88 88', '99 76 96 96', '2027-02-01', '2027-02-08', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00210', NULL, 'DE L''AEROPORT', 'Rte de l’Aéroport SITO', '96 51 59 74', '22 26 21 22', '2027-02-01', '2027-02-08', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00211', NULL, 'INTERNATIONALE', 'Sise Marché de Hédzranawoé "Assiyéyé", Boulevard du Haho', '22 26 89 94', '71 00 09 09', '2027-02-01', '2027-02-08', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00212', NULL, 'APOTHEKA', 'Face siège Fédération Togolaise de Football, route de Kegué', '22 61 57 75', '70 44 33 33', '2027-02-01', '2027-02-08', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00213', NULL, 'KLOKPE', 'Derrière la Foire Togo 2000', '96 80 10 03', '90 53 60 52', '2027-02-01', '2027-02-08', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00214', NULL, 'UNION', 'Bd Malfakassa, face crèmerie BAMUDAS - BE KPOTA', '96 32 97 26', '22 27 71 64', '2027-02-01', '2027-02-08', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00215', NULL, 'LE PROGRES', 'Grd contournement, face EPPL Universelle, non loin de la Gendarmerie d''AHADZI-Kpota', '70 45 86 55', '96 80 10 00', '2027-02-01', '2027-02-08', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00216', NULL, 'ELI-BERACA', 'Route d''Adidogomé, Immeuble SIKOVIC face bureau de poste', '99 91 13 42', '99 69 89 21', '2027-02-01', '2027-02-08', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00217', NULL, 'AURORE', 'LANKOUVI, non-loin de l''école La divine providence', '92 53 12 93', '71 00 75 75', '2027-02-01', '2027-02-08', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00218', NULL, 'LA REFERENCE', 'Route de Kpalimé, Adidogomé Assiyéyé, à côté du bar Madiba', '70 49 96 47', '96 80 09 96', '2027-02-01', '2027-02-08', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00219', NULL, 'BONTE', 'Route de SEGBE, Wonyomé-Adidogomé en face de la station Sanol', '22 50 74 31', '96 80 09 00', '2027-02-01', '2027-02-08', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00220', NULL, 'AZUR', 'Apédokoè-Gbomamé, rte d''Atigangomé, Carrefour Obéna, près de l''eglise Pentécôte', '90 49 44 56', '98 89 80 09', '2027-02-01', '2027-02-08', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00221', NULL, 'JAHNAP', 'A côté de l''EPP Gakli, Djidjolé-Gakli, immeuble Favo', '22 51 22 86', '96 80 09 29', '2027-02-01', '2027-02-08', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00222', NULL, 'LA CONFIANCE', 'Face GTA', '70 15 78 46', '91 01 33 28', '2027-02-01', '2027-02-08', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00223', NULL, 'GROUPE C', 'Agbalépédogan face Clinique la VICTOIRE non loin de l''EPP Groupe C', '92 33 49 76', '99 98 20 87', '2027-02-01', '2027-02-08', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00224', NULL, 'LUMIERE', 'AGBALEPEDOGAN - Lossossime près du Rond Point de l''Œuf', '70 43 15 49', NULL, '2027-02-01', '2027-02-08', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00225', NULL, 'DES ORCHIDEES', 'AGOE-TELESSOU, LEO 2000', '93 43 10 49', '99 01 03 74', '2027-02-01', '2027-02-08', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00226', NULL, 'LA VICTOIRE', 'Avédji Wessomé, sur le Bd Faure Gnassingbé (voie douane d''Adidogomé - Carf Limousine), après les rails.', '70 45 74 92', '99 11 35 35', '2027-02-01', '2027-02-08', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00227', NULL, 'SOLIDARITE', 'Rue Avédji Limousine, Près de l''UTB Totsi BP : 8919 Lomé - TOGO', '22 50 37 07', '96 80 09 76', '2027-02-01', '2027-02-08', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00228', NULL, 'ARC-EN-CIEL', 'Agoè-Télessou, Carrefour Margot 05 BP 670 lomé-TOGO', '70 42 50 00', '91 50 50 45', '2027-02-01', '2027-02-08', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00229', NULL, 'AGOE-NYIVE', 'A côté de l’Eglise Catholique d’Agoè-Nyivé', '91 61 02 62', '22 25 83 38', '2027-02-01', '2027-02-08', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00230', NULL, 'SALA HOUBEIDA', 'Agoè Kelegougan (Koffi Panou, Carrefour O''queens)', '91 91 15 35', NULL, '2027-02-01', '2027-02-08', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00231', NULL, 'SHALOM', 'Agoè-Cacavéli, non loin de BKS. Sur Bd Faure GNASSINGBE', '93 58 78 23', '70 49 96 51', '2027-02-01', '2027-02-08', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00232', NULL, 'TAKOE', 'Avant la station CAP ESSO de Zongo (côté opposé)', '91 55 18 04', '96 80 09 77', '2027-02-01', '2027-02-08', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00233', NULL, 'EL NOUR', 'AGOE - Alinka non loin du CMS Togblekopé', '97 79 93 74', NULL, '2027-02-01', '2027-02-08', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00234', NULL, 'ELEMAWUSSI', 'Adétikopé, Médina, Nationale N°1, avant PIA (Plateforme Industrielle)', '92 34 06 80', '97 67 09 37', '2027-02-01', '2027-02-08', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00235', NULL, 'EMMAÜS', 'Sur la route de Mission Tové à côté du bar Solidarité', '70 40 25 40', '96 80 09 12', '2027-02-01', '2027-02-08', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00236', NULL, 'ESPACE VIE', 'AGOE Logopé non loin de place de Loisir BKS 2', '99 85 89 07', NULL, '2027-02-01', '2027-02-08', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00237', NULL, 'AUREOLE', 'Agoè Trokpossimé au carrefour camp GP à 50m de l''EPP du camp GP', '70 70 98 98', '96 89 96 96', '2027-02-01', '2027-02-08', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00238', NULL, 'SANGUERA', 'Près du lycée Sanguera', '70 42 80 80', '99 90 89 72', '2027-02-01', '2027-02-08', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00239', NULL, 'LA SHEKINA', 'AGOE-NYIVE Qt Atiomé carrefour Amadenta', '93 33 92 05', '96 40 17 17', '2027-02-01', '2027-02-08', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00240', NULL, 'SAG''BIBA', 'AGOE-Nanegbe à côté de la station T-Oil', '91 83 87 83', '22 55 73 17', '2027-02-01', '2027-02-08', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00241', NULL, 'LA NOUVELLE TULIPE', 'Rte de Mission - Tové; Près de la station CAP Agoè-Légbassito', '99 47 00 70', NULL, '2027-02-01', '2027-02-08', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00242', NULL, 'TRIOMPHE', 'Quartier Bokpokor,Route contournement,300m de carrefour kpala', '93 25 80 36', '91 00 11 91', '2027-02-01', '2027-02-08', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00243', NULL, 'BAGUIDA', 'Face CMS de Baguida', '70 42 47 77', NULL, '2027-02-01', '2027-02-08', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00244', NULL, 'FLAMME D’AMOUR', 'Qt. Bobole kope / Kpogan Non Loin du cimétière Zogbedjimonou de Kpogan', '70 45 70 14', NULL, '2027-02-01', '2027-02-08', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00245', NULL, 'STE MARIE', 'DJAGBLE, Non loin du marché d’Avéta (Adja Adoté-kopé)', '92 85 97 94', '22 60 46 97', '2027-02-01', '2027-02-08', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00246', NULL, 'SAINT PIO', 'KLOBATEME, non loin du CMS Klobatèmé et près du complexe scolaire Le Bon Samaritain', '93 40 40 40', '96 86 86 86', '2027-02-01', '2027-02-08', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00247', NULL, 'DE KPEHENOU', 'Boulevard Félix HOUPHOUET BOIGNY Lomé-Bè à côté de l''agence UTB de Bè,07 BP 12470 Lomé', '70 44 25 03', '96 80 09 34', '2027-02-08', '2027-02-15', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00248', NULL, 'MATTHIA', '1048, Avenue de la Libération', '96 80 10 07', '22 21 29 64', '2027-02-08', '2027-02-15', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00249', NULL, 'BEL AIR', 'PRES DE L''EEPT DE AFEGAME (PLAGE) ET DE SUPER RAMCO MARINA (ANCIEN GOYISCORE)', '22 21 03 21', '96 80 08 75', '2027-02-08', '2027-02-15', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00250', NULL, 'BON SAMARITAIN', 'BE PA de SOUZA / Hôpital de BE', '22 21 45 30', '91 34 41 94', '2027-02-08', '2027-02-15', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00251', NULL, 'PORT', 'Face Hôtel Sarakawa', '70 41 54 53', '22 27 61 88', '2027-02-08', '2027-02-15', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00252', NULL, 'EMMANUEL', '637, Av. Duisburg Face MIVIP Kodjoviakopé face église catholique Christ Roi', '90 09 94 03', '22 21 30 98', '2027-02-08', '2027-02-15', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00253', NULL, 'HOPITAL', 'Face Hôpital CHU-Tokoin', '22 20 08 08', '79 69 08 08', '2027-02-08', '2027-02-15', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00254', NULL, 'GBOSSIME', '376, Boulevard de la Kara 08 B.P.: 80859 Lomé-TOGO', '92 47 61 21', '22 22 50 50', '2027-02-08', '2027-02-15', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00255', NULL, 'AMITIE', '72 Av. des Hydrocarbures (SOTED)', '70 25 62 57', '22 21 74 47', '2027-02-08', '2027-02-15', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00256', NULL, 'LE JOURDAIN', 'Boulevard Léopold Sédar SENGHOR, face au CEG Tokoin Wuiti', '92 38 30 50', '22 61 56 14', '2027-02-08', '2027-02-15', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00257', NULL, 'ST PAUL', 'Bd. Jean Paul II', '96 80 09 67', '92 60 51 67', '2027-02-08', '2027-02-15', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00258', NULL, 'HEDZRANAWOE', 'Avenu du Grand Seminaire non loin de la banque Atlantique', '96 80 09 27', '92 51 34 38', '2027-02-08', '2027-02-15', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00259', NULL, 'JMIMSHAK', 'Rue Tchamba 964, à 50m de la Base SATOM 01 BP : 1391 Hountigomé Lomé - Togo', '92 24 42 70', '22 61 30 50', '2027-02-08', '2027-02-15', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00260', NULL, 'KOUESSAN', 'En face du stade de Kégué', '96 80 10 01', '90 50 48 12', '2027-02-08', '2027-02-15', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00261', NULL, 'THERYA', 'Petit contournement, à 500m de la Foire internationale Togo 2000', '70 44 81 77', '96 80 09 92', '2027-02-08', '2027-02-15', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00262', NULL, 'FIDELIA', 'Bè-Kpota, Route d''Attiégou, près de l''hôtel "LE REFERENTIEL"', '96 80 09 18', '22 71 95 95', '2027-02-08', '2027-02-15', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00263', NULL, 'SARAH', '186 Bd MALFAKASSA , Face au centre de santé d''ADAKPAME 32 BP60', '70 42 69 02', '72 33 51 58', '2027-02-08', '2027-02-15', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00264', NULL, 'BETHEL', 'ADIDOGOME Soviépé, bd du 30 Août, face OraBank et Banque Atlantique', '22 25 23 70', '91 86 29 87', '2027-02-08', '2027-02-15', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00265', NULL, 'DES ECOLES', 'Face Lycée Technique Adidogomé et près du CEG, Route de Kpalimé', '22 51 75 75', '96 80 09 14', '2027-02-08', '2027-02-15', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00266', NULL, 'EL-NISSI', 'Rte Lomé-Kpalimé, carrefour Apédokoè-Gbomamé à 200 m de la station total d''Apédokoè', '99 73 39 32', '70 17 97 08', '2027-02-08', '2027-02-15', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00267', NULL, 'HOSANNA', 'Carrefour Sagbado-Sémékonawo, en face de la station service SANOL', '92 53 50 00', '97 77 69 59', '2027-02-08', '2027-02-15', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00268', NULL, 'MAGNIFICAT', 'Adidogomé yokoè Agblégan, rue de la pampa à 100m du palais royal de Yokoè', '70 44 51 59', '93 29 07 37', '2027-02-08', '2027-02-15', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00269', NULL, 'GREENRX', 'Segbe dans l''immeuble Mabiz Plaza Non loin du Rond point Douane', '92 96 19 19', '22 55 61 88', '2027-02-08', '2027-02-15', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00270', NULL, 'EL SHADAÏ', 'Face Ecole Théologie ESTAO', '96 80 09 10', '22 51 44 25', '2027-02-08', '2027-02-15', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00271', NULL, 'MATHILDA', 'Route PATASSE - Lomégan - ODEF', '93 02 52 12', NULL, '2027-02-08', '2027-02-15', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00272', NULL, 'ENOULI', 'Derrière la gare routière d''Agbalepedogan 05 BP 633', '22 55 86 46', '93 63 29 29', '2027-02-08', '2027-02-15', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00273', NULL, 'LE GALIEN', 'Rue Pavée d''Adidoadin', '22 51 71 71', '96 80 09 21', '2027-02-08', '2027-02-15', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00274', NULL, 'DES ROSES', 'AGOE - Vakpossito, entreprise de l''Union, près de la station Zener', '70 42 37 72', '96 80 09 62', '2027-02-08', '2027-02-15', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00275', NULL, 'BETANIA', 'Rue Sito, Totsi-Glenkomé non loin de la salle des Témoins de Jéhovah', '96 80 10 11', '70 43 89 40', '2027-02-08', '2027-02-15', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00276', NULL, 'VOLONTAS DEI', 'Avédji, Carrefour "SUN CITY", face à l''ancien bar Sun City', '70 42 23 60', '91 21 25 97', '2027-02-08', '2027-02-15', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00277', NULL, 'EL-SHAMMAH', 'Sise à Amadahomé à côté de la Maison des Jeunes 04BP: 1004', '70 43 25 85', '22 25 88 42', '2027-02-08', '2027-02-15', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00278', NULL, 'LA GRACE', 'Près de l’Auberge Sahara avant la Station SUN AGIP Agoè', '90 56 16 81', '22 25 91 65', '2027-02-08', '2027-02-15', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00279', NULL, 'N. DAME DE LOURDES', 'Carrefour Maison Blanche en allant à "Deux Lions" en face de STAM', '70 44 01 01', '96 80 10 19', '2027-02-08', '2027-02-15', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00280', NULL, 'TCHEP’SON', 'Face Terminal du Sahel (Togblékopé)', '70 42 94 41', '96 90 04 64', '2027-02-08', '2027-02-15', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00281', NULL, 'LE ROCHER', 'Agoè zongo, sur la route national N°1, près du terrain de jeu de golf', '92 30 06 56', NULL, '2027-02-08', '2027-02-15', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00282', NULL, 'REGINA PACIS', 'ADETIKOPE, Rte National N°1 près du bar Sous l''Antenne', '70 45 98 58', '96 55 71 55', '2027-02-08', '2027-02-15', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00283', NULL, 'KOBOYO', 'DAVIE, rte de la Nationale No 1 avant le péage de Davié en face de la Station Sanol', '93 70 48 12', '93 70 34 78', '2027-02-08', '2027-02-15', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00284', NULL, 'EXCELLENCE', 'AGOE Démakpoé Voie CEDEAO', '22 50 24 47', '93 27 95 54', '2027-02-08', '2027-02-15', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00285', NULL, 'VITAS', 'Située à Agoè Assiyéyé du côté ouest', '22 25 63 43', NULL, '2027-02-08', '2027-02-15', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00286', NULL, 'ABRAHAM', 'AGOE - Logopé Kossigan', '92 25 99 83', '22 50 10 00', '2027-02-08', '2027-02-15', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00287', NULL, 'DENIS', 'AGOE Kové, Carrefour Kpogli', '93 08 46 40', '96 74 03 80', '2027-02-08', '2027-02-15', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00288', NULL, 'NELLY''S', 'Klémé Agokpanou, non loin du château d''eau, sur la voie de Ségbé à Sanguéra', '92 01 11 00', '99 90 90 80', '2027-02-08', '2027-02-15', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00289', NULL, 'GANFAT', 'AGOE DALIKO près du Carf EDEM (CAMP GP)', '22 55 08 15', '70 22 15 15', '2027-02-08', '2027-02-15', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00290', NULL, 'SAINT SYLVESTRE', 'Zanguéra,Quartier Sanyramé, non loin du rond-point Sanyramé', '93 51 51 98', NULL, '2027-02-08', '2027-02-15', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00291', NULL, 'MAWUNYO', 'AGOE-Sogbossito, route de Mission TOVE en face de la station OANDO', '70 42 34 64', NULL, '2027-02-08', '2027-02-15', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00292', NULL, 'GRATITUDE', 'Agoè Legbassito Zovadjin non loin du carrefour Avinato', '92 18 94 85', NULL, '2027-02-08', '2027-02-15', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00293', NULL, 'HYGEA', 'Face Lycée publique de Baguida sur la rte d''Afanoukopé', '93 33 99 66', '99 27 36 36', '2027-02-08', '2027-02-15', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00294', NULL, 'AVEPOZO', 'AVEPOZO Be Kome à côté de la place publique 04 BP: 353 Lomé - Togo', '93 01 73 51', '22 27 04 86', '2027-02-08', '2027-02-15', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00295', NULL, 'LA PATIENCE', 'DJAGBLE, A 300 mètres du CMS (Ayokléfé)', '70 05 23 39', '96 12 26 06', '2027-02-08', '2027-02-15', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00296', NULL, 'SIKA', 'DJAGBLE, Hiheatro à 200m du complexe scolaire la Perseverance rte Akakope-Gbamakope', '92 62 06 51', '97 10 75 75', '2027-02-08', '2027-02-15', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00297', NULL, 'SANTE', 'Près de NOPATO', '70 44 91 37', NULL, '2027-02-15', '2027-02-22', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00298', NULL, 'AKOFA', 'Av. Maman N’Danida Amoutivé', '22 21 00 97', '70 49 96 28', '2027-02-15', '2027-02-22', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00299', NULL, 'CENTRE', 'ASSIVITO, face WATT', '91 03 83 83', '22 21 83 30', '2027-02-15', '2027-02-22', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00300', NULL, 'CRISTAL', 'Face EPP BE-AKLASSOU, BOULEVARD (Bd) Felix H.BOIGNY', '22 20 90 91', '70 44 40 18', '2027-02-15', '2027-02-22', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00301', NULL, 'OCEANE', 'Rue HOULATA, perpendiculaire rue de l''OCAM, face Hôtel de la PAIX', '96 75 25 02', '22 22 62 77', '2027-02-15', '2027-02-22', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00302', NULL, 'KODJOVIAKOPE', 'Avenue Duisbourg', '22 21 89 90', '22 20 44 71', '2027-02-15', '2027-02-22', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00303', NULL, 'JUSTINE', '291, Bd des Armées - Tokoin Habitat', '96 80 09 31', '22 21 00 01', '2027-02-15', '2027-02-22', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00304', NULL, 'CAMPUS', 'ADEWI - Boulevard de la Kara à côté de UTB', '96 80 08 85', '93 38 08 84', '2027-02-15', '2027-02-22', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00305', NULL, 'YEM-BLA', '258, Av. Akéï face à la Résidence', '90 88 98 72', '22 26 76 51', '2027-02-15', '2027-02-22', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00306', NULL, 'ISIS', 'Avenue Jean Paul II près des rails NUKAFU Gakpoto', '70 44 83 87', NULL, '2027-02-15', '2027-02-22', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00307', NULL, 'LA FRATERNITE', 'Hédzranawé près de la Clinique St Joseph', '96 80 09 19', '22 26 81 55', '2027-02-15', '2027-02-22', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00308', NULL, 'DEO GRATIAS', 'Rue Notre Dame de la Miséricorde KEGUE DINGBLE', '96 28 57 13', '96 80 08 93', '2027-02-15', '2027-02-22', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00309', NULL, 'BAH', 'Bd Zio, Face EPP Hédzranawé', '90 55 79 59', '22 26 03 20', '2027-02-15', '2027-02-22', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00310', NULL, 'CITRUS', 'Attiégou Carrefour DVA, Grand Contournement', '70 44 59 24', '96 80 09 03', '2027-02-15', '2027-02-22', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00311', NULL, 'MAWULE', '54 Bd de l''OTI Rond Point Gakpoto, Bè-Kpota', '70 45 91 86', NULL, '2027-02-15', '2027-02-22', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00312', NULL, 'MAËLYS', '1688, Bd Malfakassa - Bè Kpota en Face de NETADI', '70 44 86 79', '22 27 60 19', '2027-02-15', '2027-02-22', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00313', NULL, 'LA CITE', 'Boulevard du 30 Août - BP 8461 - LOME - TOGO', '99 08 15 35', '22 25 01 25', '2027-02-15', '2027-02-22', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00314', NULL, 'EPIPHANIA', 'Rue de La Pampa, Carrefour AGBEMADON, ADIDOGOME', '70 40 10 52', '96 80 10 04', '2027-02-15', '2027-02-22', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00315', NULL, 'BESDA', 'Route de Kpalimé , Adidogomé Aménopé 04 BP : 604 Lomé - TOGO', '70 42 68 25', '22 51 05 29', '2027-02-15', '2027-02-22', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00316', NULL, 'CONSEIL', 'Carrefour du CEG Sagbado Logoté', '93 10 92 92', '96 80 21 37', '2027-02-15', '2027-02-22', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00317', NULL, 'DODJI', 'Ségbé Akato, immeuble Akato plage non loin de l''Eglise Catholique d''Akato', '70 29 16 77', '97 74 28 36', '2027-02-15', '2027-02-22', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00318', NULL, 'POINT E', '506, rue 129 Aflao Gakli (Kiniti Gomè), à Djidjolé dans le von de la pharmacie Djidjolé', '90 37 45 96', '22 51 91 71', '2027-02-15', '2027-02-22', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00319', NULL, 'DE LA NATION', 'Face ancien Marché TOTSI', '96 80 09 47', '22 25 99 65', '2027-02-15', '2027-02-22', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00320', NULL, 'VERTE', 'Face Ecole du Parti Klikamé', '91 98 50 17', '22 25 03 26', '2027-02-15', '2027-02-22', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00321', NULL, 'DELALI', 'En face de l''hôpital de Cacavéli à 100m entre la Cour d''Appel et le marché de Cacavéli', '93 64 53 72', '99 29 13 13', '2027-02-15', '2027-02-22', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00322', NULL, 'LAUS DEO', 'Rte de Léo 2OOO, adidoadin carrefour adrounkpé', '93 00 65 75', '22 25 15 05', '2027-02-15', '2027-02-22', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00323', NULL, 'VITAFLORE', 'Agoè Vakpossito à 100 m de la station de service T-oil Agoè Vakpossito', '70 40 22 86', '96 80 09 83', '2027-02-15', '2027-02-22', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00324', NULL, 'MAÏNA', 'Quartier AVEDJI, non loin de Hôpital Source de Vie, à 500m du Carrefour Y', '70 43 65 34', '96 80 10 15', '2027-02-15', '2027-02-22', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00325', NULL, 'ADOUNI', 'Vakpossito-Logogomé, près du carrefour AISED', '70 39 39 39', '97 08 79 79', '2027-02-15', '2027-02-22', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00326', NULL, 'IRIS', 'Amadahomé, Imm. Havon, A 500m de la station CAP, Rue 50m à coté des Casses Auto', '91 68 48 04', '99 98 00 70', '2027-02-15', '2027-02-22', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00327', NULL, 'ADONAÏ', 'Face Hôtel la Plantation à Agoè-Nyivé', '22 50 04 05', NULL, '2027-02-15', '2027-02-22', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00328', NULL, 'NABINE', 'Sise à Agoè Anomé dit Plateau (Route du Bar Plateau)', '93 36 26 26', '99 01 77 77', '2027-02-15', '2027-02-22', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00329', NULL, 'ZILIDJI', 'Derrière le marche d''agoè zongo', '92 61 66 08', NULL, '2027-02-15', '2027-02-22', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00330', NULL, 'LIDDY', 'AGOE-DIKAME, Bernard Copé après la station CAP en face du Camp de tir', '70 90 19 60', NULL, '2027-02-15', '2027-02-22', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00331', NULL, 'AMEN', 'Marché Adétikopé, près de l''Eglise Catholique Christ-Roi', '90 88 55 88', '97 18 02 02', '2027-02-15', '2027-02-22', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00332', NULL, 'LA MAIN DE DIEU', 'AGOE ASSIYEYE non loin de l''église des Assemblées de Dieu (Temple Galilée)', '93 40 21 21', NULL, '2027-02-15', '2027-02-22', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00333', NULL, 'ALTA', 'AGOE Anonkui Route Mission Tové en face du Centre Culturel Loyola', '22 25 94 47', '70 08 46 46', '2027-02-15', '2027-02-22', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00334', NULL, 'DIVINA GRACIA', 'Quartier Agoè-Fiovi Carrefour Bafana-Bafana', '93 83 91 00', '96 80 10 21', '2027-02-15', '2027-02-22', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00335', NULL, 'LA BARAKA', 'Agoè LOGOPE, non loin de l''ECOLE LA BRUYERE A PROXIMITE DU CAMP GP', '90 17 49 28', '70 41 44 13', '2027-02-15', '2027-02-22', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00336', NULL, 'EVA', 'SANGUERA, Klikamé, Non loin du T-OIL', '92 16 32 32', NULL, '2027-02-15', '2027-02-22', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00337', NULL, 'EL-SALI', 'Rte Lomé-Kpalimé, Aflao Apédokoè Gbomamé, à 50 m de la quaincaillerie MACO', '97 53 44 44', '70 12 44 44', '2027-02-15', '2027-02-22', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00338', NULL, 'ZOSSIME', 'AGOE - Zossimé, près du marché', '22 55 43 52', '70 46 26 64', '2027-02-15', '2027-02-22', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00339', NULL, 'OBSERVANCE', 'SOGBOSSITO, en face de la station Total Energies à Côté du Camp BIR', '70 74 22 22', '22 50 48 60', '2027-02-15', '2027-02-22', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00340', NULL, 'A DIEU LA GLOIRE', 'Marché de Légbassito, à côté de la Poste, sur le grand contournement', '93 26 36 00', NULL, '2027-02-15', '2027-02-22', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00341', NULL, 'VERSEAU', 'Près de la maison Bateau Baguida', '90 01 90 29', '92 05 23 49', '2027-02-15', '2027-02-22', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00342', NULL, 'PRINCIPALE', 'Rte d’Aného Kpogan Yovo Kopé', '90 82 67 67', '99 98 66 66', '2027-02-15', '2027-02-22', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00343', NULL, 'HELENE', 'Aveta face au marché d'' Aveta', '96 98 15 15', '92 66 09 08', '2027-02-15', '2027-02-22', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00344', NULL, 'AJP-ABOLAVE', 'Djablé,sur la route d''abolavé, non loin de l''Institut Scolaire le Souverain', '90 41 34 02', '90 36 07 53', '2027-02-15', '2027-02-22', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00345', NULL, 'BON PASTEUR', '44 Av. de la libération, en face de Brother Home', '91 43 44 84', '22 21 13 67', '2027-02-22', '2027-03-01', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00346', NULL, 'JEANNE D''ARC', 'STATION TOTAL MARINA BAY PLAGE BENIGLATO  BLV DU GRAND MARCHÉ  FACE MER', '90 86 40 51', '22 22 08 01', '2027-02-22', '2027-03-01', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00347', NULL, 'CHATEAU D''EAU', 'Av. Augustino de Souza, près du Château d’eau de BE', '71 33 88 88', '96 80 08 88', '2027-02-22', '2027-03-01', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00348', NULL, 'BIOVA', 'Bd. Houphët-Boigny', '70 23 19 23', '22 34 50 93', '2027-02-22', '2027-03-01', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00349', NULL, 'APOTRES', '49, Bd Moboutou Sese Seko, Akodésséwa, non loin du Centre de Formation CAMA', '70 45 38 05', NULL, '2027-02-22', '2027-03-01', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00350', NULL, 'DE LA MARINA', 'sur la RN2,BD du Mono en face du poste frontière D''Aflao Kodjoviakopé', '91 01 96 91', '22 21 48 46', '2027-02-22', '2027-03-01', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00351', NULL, 'DE L''ESPERANCE', 'Av F.J. STRAUSS, Face Ecole Française Nyékonakpoè (Rue Adjololo)', '22 21 01 28', NULL, '2027-02-22', '2027-03-01', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00352', NULL, 'ROBERTSON', '607, Avenue François MITTERAND Nyékonakpoè', '22 22 28 41', NULL, '2027-02-22', '2027-03-01', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00353', NULL, 'ST KISITO', 'Bd. de la Kara près du Bar TAMTAM', '22 21 99 63', '96 80 09 64', '2027-02-22', '2027-03-01', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00354', NULL, 'AGBEGNIGAN', 'Tokoin Ramco - Gbadago, Av. de la Libération, près du PRÊT À MANGER', '70 20 00 00', '96 77 33 33', '2027-02-22', '2027-03-01', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00355', NULL, 'MADINA', 'WUITI en face de la cité de la CNSS à côté de UTB Novissi', '91 18 33 33', '99 99 78 58', '2027-02-22', '2027-03-01', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00356', NULL, 'LA PROSPERITE', 'Bd Eyadéma entre l''immeuble EDA OBA et la Direction Police Judiciaire (DPJ)', '70 44 86 96', '96 80 09 91', '2027-02-22', '2027-03-01', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00357', NULL, 'PEUPLE', 'Rue Santiagou, près du marché NUKAFU 06 BP 61217 Lomé 06', '22 61 37 29', '98 25 04 86', '2027-02-22', '2027-03-01', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00358', NULL, 'BA-AYETA', 'KEGUE, Zogbédji non loin de la station NRL( ancienne station Ouando)', '71 32 33 33', '97 72 69 69', '2027-02-22', '2027-03-01', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00359', NULL, 'ST PIERRE', 'Sagboville Hédzranawé. Boulevard Haho', '70 43 26 67', '22 26 19 73', '2027-02-22', '2027-03-01', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00360', NULL, 'NOTRE DAME', 'Rte de l''Aéroport entre la foire TOGO 2000 et l''Aéroport', '96 80 10 12', NULL, '2027-02-22', '2027-03-01', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00361', NULL, 'O GRAIN D''OR', 'Ahadji - Kpota, Rue Carrefour Zorrobar, Grand Contournement, Lomé', '71 90 11 66', '22 71 90 06', '2027-02-22', '2027-03-01', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00362', NULL, 'PH. 2000', 'BE KPOTA près du Marché Dzifa', '96 37 94 25', '22 70 85 87', '2027-02-22', '2027-03-01', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00363', NULL, 'ADIDOGOME', 'Face au camp 2ème RI d''Adidogomé', '22 51 18 91', '91 05 78 21', '2027-02-22', '2027-03-01', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00364', NULL, 'SILOE', 'Carrefour Aflao Apédokoè Atigangomé', '90 80 26 39', '96 80 10 16', '2027-02-22', '2027-03-01', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00365', NULL, 'ACTUELLE', 'Route de Ségbé; Quartier Sagbado - Adidogomé', '90 61 46 44', '96 80 09 95', '2027-02-22', '2027-03-01', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00366', NULL, 'SEGBE', 'Ségbé qt Zanvi, près de l''EPP et du CEG Ségbé', '92 59 49 35', '79 30 07 29', '2027-02-22', '2027-03-01', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00367', NULL, 'WASTINE', 'Adidogome logoté, à 400m du carrefour logoté sur la route menant au quartier Lankouvi', '92 61 17 00', '22 51 81 19', '2027-02-22', '2027-03-01', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00368', NULL, 'DJIDJOLE', 'DJIDJOLE', '93 93 99 27', '22 25 65 12', '2027-02-22', '2027-03-01', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00369', NULL, 'ST JOSEPH', 'Bretelle BE KLIKAME', '22 25 74 65', '96 80 09 65', '2027-02-22', '2027-03-01', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00370', NULL, 'VIGUEUR', 'Rue 267, AGBALEPEDOGAN, Kilimandjaro', '70 44 81 96', '22 51 63 30', '2027-02-22', '2027-03-01', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00371', NULL, 'MILLENAIRE', 'Face réserve de la gendarmerie d''Agoè-Nyivé, sur la route de 50m à 300m du côté Nord', '70 21 31 97', NULL, '2027-02-22', '2027-03-01', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00372', NULL, 'DIEU DONNE', 'AGOE-TELESSOU NON LOIN DE LA STATION / CAP', '70 44 84 59', '79 98 33 33', '2027-02-22', '2027-03-01', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00373', NULL, 'OSSAN', 'Carrefour AVEDZI, face Ets LA LIMOUSINE', '70 40 44 25', NULL, '2027-02-22', '2027-03-01', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00374', NULL, 'APOLLON', 'Avédji, Face complexe scolaire Makafui - Non loin du carrefour des hirondelles', '93 50 42 55', '70 41 01 07', '2027-02-22', '2027-03-01', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00375', NULL, 'YESHUA', 'AGOE Vakpossito vers l''Ecole NDE, entre le CMS Mur et le CMS Maranatha', '98 77 21 53', '98 77 21 50', '2027-02-22', '2027-03-01', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00376', NULL, 'ST MICHEL', 'Située à Agoè-Nyivé entre la Brasserie BB et l''espace Télécom', '70 43 30 43', '22 51 70 22', '2027-02-22', '2027-03-01', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00377', NULL, 'ST ESPRIT', 'Sur la bretelle Agoè-Nyivé Kégué, Face au CEG Agoè-Est', '70 40 29 06', NULL, '2027-02-22', '2027-03-01', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00378', NULL, 'CLEMENCE', 'Rte de la Cour d''Appel, entre l''Agence CEET Agoè et l''Ecole privée La Source', '70 19 35 35', '70 21 26 26', '2027-02-22', '2027-03-01', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00379', NULL, 'TAKOE', 'Avant la station CAP ESSO de Zongo (côté opposé)', '91 55 18 04', '96 80 09 77', '2027-02-22', '2027-03-01', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00380', NULL, 'ZONGO', 'Togblékopé carrefour Hermann entre Orabank et la station Sanol Togblékopé', '70 49 96 55', '99 99 22 39', '2027-02-22', '2027-03-01', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00381', NULL, 'ASSURANCE', 'Adétikopé, National N°1, non loin du marché', '93 08 76 76', '96 82 76 76', '2027-02-22', '2027-03-01', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00382', NULL, 'LA CHARITE', 'A côté du CEG d''Agoè-Nyivé', '22 25 12 60', '90 65 21 90', '2027-02-22', '2027-03-01', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00383', NULL, 'MAA-LA', 'Agoè Demakpoè à côté de AZ Batiment non loin de l''école la Référence', '90 10 60 92', '22 51 07 80', '2027-02-22', '2027-03-01', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00384', NULL, 'SATIS', 'Agoè-Logopé face CEG Agoègnivé Ouest (Kossigan) sur la rue de 50m', '70 44 85 17', NULL, '2027-02-22', '2027-03-01', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00385', NULL, 'DAFEANNE', 'Agoè-sogbossito,Route reliant le contournement au camp GP,à 300m de l''espace de loisirs privilège plus.', '70 77 69 42', '92 62 44 44', '2027-02-22', '2027-03-01', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00386', NULL, 'ST PHILIPPE', 'SANGUERA, Rte Lomé - Kpalimé près de la Station service OANDO', '90 67 33 24', '99 99 80 04', '2027-02-22', '2027-03-01', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00387', NULL, 'MAWULOM', 'Agoè Nyivé quartier Athiémé Carrefour kponsé', '99 34 97 97', '70 17 87 87', '2027-02-22', '2027-03-01', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00388', NULL, 'ZOPOMAHE', 'ZOPOMAHE, sur la route Zossimé - Sanguera à côté de la salle des témoins de Jehovah', '96 28 34 10', '98 80 68 83', '2027-02-22', '2027-03-01', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00389', NULL, 'TRIOMPHE', 'Quartier Bokpokor,Route contournement,300m de carrefour kpala', '93 25 80 36', '91 00 11 91', '2027-02-22', '2027-03-01', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00390', NULL, 'M''BA', 'Agoè-Légbassito. Route de Mission Tové, 300 mètres après le marché de Légbassito', '70 27 81 81', '99 76 81 81', '2027-02-22', '2027-03-01', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00391', NULL, 'EDEN', 'Route d''Aného, face Cité Baguida', '70 42 13 98', NULL, '2027-02-22', '2027-03-01', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00392', NULL, 'YMANI', 'AVEPOZO MAWUVI carrefour Ataya non loin du centre CROAD', '72 48 16 95', '96 08 01 21', '2027-02-22', '2027-03-01', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00393', NULL, 'LUMEN', 'DJAGBLE, En face de l’EPP (Plakomé)', '70 41 68 36', NULL, '2027-02-22', '2027-03-01', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00394', NULL, 'STE MARIE', 'DJAGBLE, Non loin du marché d’Avéta (Adja Adoté-kopé)', '92 85 97 94', '22 60 46 97', '2027-02-22', '2027-03-01', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00395', NULL, 'BOULEVARD', 'Bd. Du 13 Janv. Doulassamé', '90 89 28 49', '22 21 65 49', '2027-03-01', '2027-03-08', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00396', NULL, 'HANOUKOPE', 'Avenue de la Nouvelle Marche, Immeuble Radio Kanal FM', '70 49 96 63', '96 80 09 26', '2027-03-01', '2027-03-08', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00397', NULL, 'OLIVIERS', '01, Rue du Rotary club international angle Bd Felix Houphët-Boigny 08 BP 8480 Lomé 08 TOGO', '96 80 09 50', '22 27 04 34', '2027-03-01', '2027-03-08', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00398', NULL, 'L''OCAM', 'Rue de l''ENTENTE', '92 85 99 55', '22 21 62 05', '2027-03-01', '2027-03-08', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00399', NULL, 'HORIZON', '165, Bd du 13 janvier Nyékonakpoè. Face Sapeurs-Pompiers à côté de l''immeuble A.AC.', '90 56 52 56', '22 20 42 42', '2027-03-01', '2027-03-08', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00400', NULL, 'AVE MARIA', 'Face ENSF (Ecole Nationale des Sages Femmes) près du CHU Tokoin', '71 47 50 50', '99 03 20 12', '2027-03-01', '2027-03-08', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00401', NULL, 'BON SECOURS', 'Rue du Grand Collège du Plateau - Cassablanca', '70 45 76 74', '96 80 08 83', '2027-03-01', '2027-03-08', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00402', NULL, 'LIBERATION', 'Avenue Libération Prolongée', '96 80 09 35', '22 22 25 25', '2027-03-01', '2027-03-08', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00403', NULL, 'FOREVER', '01 BP 4884 Lomé 1-TOGO-52 Avenue des Kondona, face Garage Central Administratif', '91 00 29 17', '22 26 11 77', '2027-03-01', '2027-03-08', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00404', NULL, 'N. DAME DE LA TRINITE', 'Sise au 20 boulevard de la Paix à Super Taco', '93 69 22 34', '98 46 50 88', '2027-03-01', '2027-03-08', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00405', NULL, 'BIEN ÊTRE', '100, bd du haho, hedzranawoe, à côté de la station d''essence total', '70 54 29 07', '22 26 45 16', '2027-03-01', '2027-03-08', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00406', NULL, 'KELEGOUGAN', 'AGOE-Kelegougan,Voie du contournement, à 100m de la station TOTAL Kelegougan et du bar Obrigado', '92 95 38 38', '99 78 23 23', '2027-03-01', '2027-03-08', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00407', NULL, 'SANTA MADONNA', 'Kégué, face maison Kader Coubadja & Eglise catholique Ste Thèrèse', '70 01 03 03', '96 68 03 03', '2027-03-01', '2027-03-08', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00408', NULL, 'DES LILAS', '123HDN, 07 Route de Kégué Boulevard Jean Paul II prolongé', '96 16 55 89', '93 48 88 12', '2027-03-01', '2027-03-08', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00409', NULL, 'RAOUDHA', 'Située au 4495 Boulevard Zio Hédzranawoe, derrière TOGO 2000', '91 61 33 32', '70 51 66 21', '2027-03-01', '2027-03-08', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00410', NULL, 'LA RUCHE', 'Attiégou derrière la clôture de l’aéroport voie menant au Grand Contournement, non loin de l’école les Savoirs', '91 54 16 16', '99 41 52 52', '2027-03-01', '2027-03-08', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00411', NULL, 'LA MISERICORDE', 'BE-KPOTA à 300M de NISSAN, A côté de la Station MRS', '96 80 09 45', NULL, '2027-03-01', '2027-03-08', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00412', NULL, 'SEPOPO', 'ADAKPAME grand contournement, rond point Sawleto non loin de la station Somayaf', '70 34 65 65', '79 50 80 41', '2027-03-01', '2027-03-08', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00413', NULL, 'CHRIST-ROI', 'Kagomé', '97 77 12 31', '22 27 46 66', '2027-03-01', '2027-03-08', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00414', NULL, 'ELI-BERACA', 'Route d''Adidogomé, Immeuble SIKOVIC face bureau de poste', '99 91 13 42', '99 69 89 21', '2027-03-01', '2027-03-08', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00415', NULL, 'AURORE', 'LANKOUVI, non-loin de l''école La divine providence', '92 53 12 93', '71 00 75 75', '2027-03-01', '2027-03-08', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00416', NULL, 'LA REFERENCE', 'Route de Kpalimé, Adidogomé Assiyéyé, à côté du bar Madiba', '70 49 96 47', '96 80 09 96', '2027-03-01', '2027-03-08', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00417', NULL, 'BONTE', 'Route de SEGBE, Wonyomé-Adidogomé en face de la station Sanol', '22 50 74 31', '96 80 09 00', '2027-03-01', '2027-03-08', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00418', NULL, 'AZUR', 'Apédokoè-Gbomamé, rte d''Atigangomé, Carrefour Obéna, près de l''eglise Pentécôte', '90 49 44 56', '98 89 80 09', '2027-03-01', '2027-03-08', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00419', NULL, 'JAHNAP', 'A côté de l''EPP Gakli, Djidjolé-Gakli, immeuble Favo', '22 51 22 86', '96 80 09 29', '2027-03-01', '2027-03-08', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00420', NULL, 'LA CONFIANCE', 'Face GTA', '70 15 78 46', '91 01 33 28', '2027-03-01', '2027-03-08', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00421', NULL, 'GROUPE C', 'Agbalépédogan face Clinique la VICTOIRE non loin de l''EPP Groupe C', '92 33 49 76', '99 98 20 87', '2027-03-01', '2027-03-08', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00422', NULL, 'LUMIERE', 'AGBALEPEDOGAN - Lossossime près du Rond Point de l''Œuf', '70 43 15 49', NULL, '2027-03-01', '2027-03-08', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00423', NULL, 'DES ORCHIDEES', 'AGOE-TELESSOU, LEO 2000', '93 43 10 49', '99 01 03 74', '2027-03-01', '2027-03-08', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00424', NULL, 'LA VICTOIRE', 'Avédji Wessomé, sur le Bd Faure Gnassingbé (voie douane d''Adidogomé - Carf Limousine), après les rails.', '70 45 74 92', '99 11 35 35', '2027-03-01', '2027-03-08', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00425', NULL, 'SOLIDARITE', 'Rue Avédji Limousine, Près de l''UTB Totsi BP : 8919 Lomé - TOGO', '22 50 37 07', '96 80 09 76', '2027-03-01', '2027-03-08', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00426', NULL, 'ARC-EN-CIEL', 'Agoè-Télessou, Carrefour Margot 05 BP 670 lomé-TOGO', '70 42 50 00', '91 50 50 45', '2027-03-01', '2027-03-08', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00427', NULL, 'AGOE-NYIVE', 'A côté de l’Eglise Catholique d’Agoè-Nyivé', '91 61 02 62', '22 25 83 38', '2027-03-01', '2027-03-08', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00428', NULL, 'SALA HOUBEIDA', 'Agoè Kelegougan (Koffi Panou, Carrefour O''queens)', '91 91 15 35', NULL, '2027-03-01', '2027-03-08', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00429', NULL, 'SHALOM', 'Agoè-Cacavéli, non loin de BKS. Sur Bd Faure GNASSINGBE', '93 58 78 23', '70 49 96 51', '2027-03-01', '2027-03-08', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00430', NULL, 'EL NOUR', 'AGOE - Alinka non loin du CMS Togblekopé', '97 79 93 74', NULL, '2027-03-01', '2027-03-08', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00431', NULL, 'TCHEP’SON', 'Face Terminal du Sahel (Togblékopé)', '70 42 94 41', '96 90 04 64', '2027-03-01', '2027-03-08', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00432', NULL, 'ELEMAWUSSI', 'Adétikopé, Médina, Nationale N°1, avant PIA (Plateforme Industrielle)', '92 34 06 80', '97 67 09 37', '2027-03-01', '2027-03-08', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00433', NULL, 'KOBOYO', 'DAVIE, rte de la Nationale No 1 avant le péage de Davié en face de la Station Sanol', '93 70 48 12', '93 70 34 78', '2027-03-01', '2027-03-08', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00434', NULL, 'EMMAÜS', 'Sur la route de Mission Tové à côté du bar Solidarité', '70 40 25 40', '96 80 09 12', '2027-03-01', '2027-03-08', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00435', NULL, 'ESPACE VIE', 'AGOE Logopé non loin de place de Loisir BKS 2', '99 85 89 07', NULL, '2027-03-01', '2027-03-08', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00436', NULL, 'AUREOLE', 'Agoè Trokpossimé au carrefour camp GP à 50m de l''EPP du camp GP', '70 70 98 98', '96 89 96 96', '2027-03-01', '2027-03-08', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00437', NULL, 'SANGUERA', 'Près du lycée Sanguera', '70 42 80 80', '99 90 89 72', '2027-03-01', '2027-03-08', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00438', NULL, 'LA SHEKINA', 'AGOE-NYIVE Qt Atiomé carrefour Amadenta', '93 33 92 05', '96 40 17 17', '2027-03-01', '2027-03-08', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00439', NULL, 'SAG''BIBA', 'AGOE-Nanegbe à côté de la station T-Oil', '91 83 87 83', '22 55 73 17', '2027-03-01', '2027-03-08', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00440', NULL, 'GRATITUDE', 'Agoè Legbassito Zovadjin non loin du carrefour Avinato', '92 18 94 85', NULL, '2027-03-01', '2027-03-08', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00441', NULL, 'LA NOUVELLE TULIPE', 'Rte de Mission - Tové; Près de la station CAP Agoè-Légbassito', '99 47 00 70', NULL, '2027-03-01', '2027-03-08', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00442', NULL, 'LE DESTIN', 'A côté de l''Agence ECOBANK de Baguida', '70 41 15 41', NULL, '2027-03-01', '2027-03-08', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00443', NULL, 'VERONIQUE', 'Avépozo en face de l''école nationale de gendarmerie D''Avépozo', '92 03 40 40', '96 68 53 53', '2027-03-01', '2027-03-08', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00444', NULL, 'LA PATIENCE', 'DJAGBLE, A 300 mètres du CMS (Ayokléfé)', '70 05 23 39', '96 12 26 06', '2027-03-01', '2027-03-08', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00445', NULL, 'SAINT PIO', 'KLOBATEME, non loin du CMS Klobatèmé et près du complexe scolaire Le Bon Samaritain', '93 40 40 40', '96 86 86 86', '2027-03-01', '2027-03-08', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00446', NULL, '3EME ARRONDISSEMENT', 'Bd. du 13 Janvier, près de l''Immeuble FIATA', '96 32 97 71', '22 21 52 27', '2027-03-08', '2027-03-15', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00447', NULL, 'ETOILES', '10 Av. Nouvelle Marche', '96 27 05 05', '22 21 88 47', '2027-03-08', '2027-03-15', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00448', NULL, 'AMESSIAME', 'Marché de Bè', '96 32 97 60', '70 49 96 29', '2027-03-08', '2027-03-15', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00449', NULL, 'ECLAIR', 'Rue Avenou, Bè Ahligo, dans le prolongement du Marché de Ahligo', '96 80 09 06', NULL, '2027-03-08', '2027-03-15', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00450', NULL, 'DE LA MAIRIE', '39, Avenue Nicolas Grunitzky Nyekonakpoe', '91 03 21 21', '22 21 26 39', '2027-03-08', '2027-03-15', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00451', NULL, 'EMMANUEL', '637, Av. Duisburg Face MIVIP Kodjoviakopé face église catholique Christ Roi', '90 09 94 03', '22 21 30 98', '2027-03-08', '2027-03-15', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00452', NULL, 'SOURCE DE VIE', 'Face Collège Protestant Tokoin Lomé', '22 20 27 59', '90 88 25 82', '2027-03-08', '2027-03-15', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00453', NULL, 'GBOSSIME', '376, Boulevard de la Kara 08 B.P.: 80859 Lomé-TOGO', '92 47 61 21', '22 22 50 50', '2027-03-08', '2027-03-15', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00454', NULL, 'AMITIE', '72 Av. des Hydrocarbures (SOTED)', '70 25 62 57', '22 21 74 47', '2027-03-08', '2027-03-15', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00455', NULL, 'UNIVERS SANTE', 'Bd. GNASSINGBE Eyadéma, Cité OUA face à l''entrée du CHU-CAMPUS', '93 88 83 31', '22 61 81 43', '2027-03-08', '2027-03-15', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00456', NULL, 'LA PROVIDENCE', 'Bd. Jean Paul II', '91 14 88 88', '99 76 96 96', '2027-03-08', '2027-03-15', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00457', NULL, 'DE L''AEROPORT', 'Rte de l’Aéroport SITO', '96 51 59 74', '22 26 21 22', '2027-03-08', '2027-03-15', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00458', NULL, 'INTERNATIONALE', 'Sise Marché de Hédzranawoé "Assiyéyé", Boulevard du Haho', '22 26 89 94', '71 00 09 09', '2027-03-08', '2027-03-15', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00459', NULL, 'APOTHEKA', 'Face siège Fédération Togolaise de Football, route de Kegué', '22 61 57 75', '70 44 33 33', '2027-03-08', '2027-03-15', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00460', NULL, 'KLOKPE', 'Derrière la Foire Togo 2000', '96 80 10 03', '90 53 60 52', '2027-03-08', '2027-03-15', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00461', NULL, 'UNION', 'Bd Malfakassa, face crèmerie BAMUDAS - BE KPOTA', '96 32 97 26', '22 27 71 64', '2027-03-08', '2027-03-15', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00462', NULL, 'LE PROGRES', 'Grd contournement, face EPPL Universelle, non loin de la Gendarmerie d''AHADZI-Kpota', '70 45 86 55', '96 80 10 00', '2027-03-08', '2027-03-15', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00463', NULL, 'BETHEL', 'ADIDOGOME Soviépé, bd du 30 Août, face OraBank et Banque Atlantique', '22 25 23 70', '91 86 29 87', '2027-03-08', '2027-03-15', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00464', NULL, 'DES ECOLES', 'Face Lycée Technique Adidogomé et près du CEG, Route de Kpalimé', '22 51 75 75', '96 80 09 14', '2027-03-08', '2027-03-15', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00465', NULL, 'EL-NISSI', 'Rte Lomé-Kpalimé, carrefour Apédokoè-Gbomamé à 200 m de la station total d''Apédokoè', '99 73 39 32', '70 17 97 08', '2027-03-08', '2027-03-15', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00466', NULL, 'HOSANNA', 'Carrefour Sagbado-Sémékonawo, en face de la station service SANOL', '92 53 50 00', '97 77 69 59', '2027-03-08', '2027-03-15', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00467', NULL, 'MAGNIFICAT', 'Adidogomé yokoè Agblégan, rue de la pampa à 100m du palais royal de Yokoè', '70 44 51 59', '93 29 07 37', '2027-03-08', '2027-03-15', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00468', NULL, 'GREENRX', 'Segbe dans l''immeuble Mabiz Plaza Non loin du Rond point Douane', '92 96 19 19', '22 55 61 88', '2027-03-08', '2027-03-15', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00469', NULL, 'EL SHADAÏ', 'Face Ecole Théologie ESTAO', '96 80 09 10', '22 51 44 25', '2027-03-08', '2027-03-15', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00470', NULL, 'MATHILDA', 'Route PATASSE - Lomégan - ODEF', '93 02 52 12', NULL, '2027-03-08', '2027-03-15', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00471', NULL, 'ENOULI', 'Derrière la gare routière d''Agbalepedogan 05 BP 633', '22 55 86 46', '93 63 29 29', '2027-03-08', '2027-03-15', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00472', NULL, 'LE GALIEN', 'Rue Pavée d''Adidoadin', '22 51 71 71', '96 80 09 21', '2027-03-08', '2027-03-15', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00473', NULL, 'DES ROSES', 'AGOE - Vakpossito, entreprise de l''Union, près de la station Zener', '70 42 37 72', '96 80 09 62', '2027-03-08', '2027-03-15', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00474', NULL, 'BETANIA', 'Rue Sito, Totsi-Glenkomé non loin de la salle des Témoins de Jéhovah', '96 80 10 11', '70 43 89 40', '2027-03-08', '2027-03-15', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00475', NULL, 'VOLONTAS DEI', 'Avédji, Carrefour "SUN CITY", face à l''ancien bar Sun City', '70 42 23 60', '91 21 25 97', '2027-03-08', '2027-03-15', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00476', NULL, 'EL-SHAMMAH', 'Sise à Amadahomé à côté de la Maison des Jeunes 04BP: 1004', '70 43 25 85', '22 25 88 42', '2027-03-08', '2027-03-15', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00477', NULL, 'LA GRACE', 'Près de l’Auberge Sahara avant la Station SUN AGIP Agoè', '90 56 16 81', '22 25 91 65', '2027-03-08', '2027-03-15', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00478', NULL, 'N. DAME DE LOURDES', 'Carrefour Maison Blanche en allant à "Deux Lions" en face de STAM', '70 44 01 01', '96 80 10 19', '2027-03-08', '2027-03-15', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00479', NULL, 'LE ROCHER', 'Agoè zongo, sur la route national N°1, près du terrain de jeu de golf', '92 30 06 56', NULL, '2027-03-08', '2027-03-15', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00480', NULL, 'ZILIDJI', 'Derrière le marche d''agoè zongo', '92 61 66 08', NULL, '2027-03-08', '2027-03-15', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00481', NULL, 'REGINA PACIS', 'ADETIKOPE, Rte National N°1 près du bar Sous l''Antenne', '70 45 98 58', '96 55 71 55', '2027-03-08', '2027-03-15', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00482', NULL, 'EXCELLENCE', 'AGOE Démakpoé Voie CEDEAO', '22 50 24 47', '93 27 95 54', '2027-03-08', '2027-03-15', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00483', NULL, 'VITAS', 'Située à Agoè Assiyéyé du côté ouest', '22 25 63 43', NULL, '2027-03-08', '2027-03-15', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00484', NULL, 'ABRAHAM', 'AGOE - Logopé Kossigan', '92 25 99 83', '22 50 10 00', '2027-03-08', '2027-03-15', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00485', NULL, 'DENIS', 'AGOE Kové, Carrefour Kpogli', '93 08 46 40', '96 74 03 80', '2027-03-08', '2027-03-15', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00486', NULL, 'NELLY''S', 'Klémé Agokpanou, non loin du château d''eau, sur la voie de Ségbé à Sanguéra', '92 01 11 00', '99 90 90 80', '2027-03-08', '2027-03-15', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00487', NULL, 'GANFAT', 'AGOE DALIKO près du Carf EDEM (CAMP GP)', '22 55 08 15', '70 22 15 15', '2027-03-08', '2027-03-15', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00488', NULL, 'SAINT SYLVESTRE', 'Zanguéra,Quartier Sanyramé, non loin du rond-point Sanyramé', '93 51 51 98', NULL, '2027-03-08', '2027-03-15', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00489', NULL, 'A DIEU LA GLOIRE', 'Marché de Légbassito, à côté de la Poste, sur le grand contournement', '93 26 36 00', NULL, '2027-03-08', '2027-03-15', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00490', NULL, 'MAWUNYO', 'AGOE-Sogbossito, route de Mission TOVE en face de la station OANDO', '70 42 34 64', NULL, '2027-03-08', '2027-03-15', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00491', NULL, 'BAGUIDA', 'Face CMS de Baguida', '70 42 47 77', NULL, '2027-03-08', '2027-03-15', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00492', NULL, 'FLAMME D’AMOUR', 'Qt. Bobole kope / Kpogan Non Loin du cimétière Zogbedjimonou de Kpogan', '70 45 70 14', NULL, '2027-03-08', '2027-03-15', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00493', NULL, 'SIKA', 'DJAGBLE, Hiheatro à 200m du complexe scolaire la Perseverance rte Akakope-Gbamakope', '92 62 06 51', '97 10 75 75', '2027-03-08', '2027-03-15', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00494', NULL, 'AJP-ABOLAVE', 'Djablé,sur la route d''abolavé, non loin de l''Institut Scolaire le Souverain', '90 41 34 02', '90 36 07 53', '2027-03-08', '2027-03-15', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00495', NULL, 'STE RITA', 'Route pavée, Doulassamé - Face Hôtel SANA', '96 80 09 70', '72 43 49 39', '2027-03-15', '2027-03-22', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00496', NULL, 'CENTRE', 'ASSIVITO, face WATT', '91 03 83 83', '22 21 83 30', '2027-03-15', '2027-03-22', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00497', NULL, 'CRISTAL', 'Face EPP BE-AKLASSOU, BOULEVARD (Bd) Felix H.BOIGNY', '22 20 90 91', '70 44 40 18', '2027-03-15', '2027-03-22', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00498', NULL, 'BON SAMARITAIN', 'BE PA de SOUZA / Hôpital de BE', '22 21 45 30', '91 34 41 94', '2027-03-15', '2027-03-22', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00499', NULL, 'PORT', 'Face Hôtel Sarakawa', '70 41 54 53', '22 27 61 88', '2027-03-15', '2027-03-22', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00500', NULL, 'KODJOVIAKOPE', 'Avenue Duisbourg', '22 21 89 90', '22 20 44 71', '2027-03-15', '2027-03-22', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00501', NULL, 'HOPITAL', 'Face Hôpital CHU-Tokoin', '22 20 08 08', '79 69 08 08', '2027-03-15', '2027-03-22', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00502', NULL, 'CAMPUS', 'ADEWI - Boulevard de la Kara à côté de UTB', '96 80 08 85', '93 38 08 84', '2027-03-15', '2027-03-22', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00503', NULL, 'LE JOURDAIN', 'Boulevard Léopold Sédar SENGHOR, face au CEG Tokoin Wuiti', '92 38 30 50', '22 61 56 14', '2027-03-15', '2027-03-22', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00504', NULL, 'ST PAUL', 'Bd. Jean Paul II', '96 80 09 67', '92 60 51 67', '2027-03-15', '2027-03-22', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00505', NULL, 'HEDZRANAWOE', 'Avenu du Grand Seminaire non loin de la banque Atlantique', '96 80 09 27', '92 51 34 38', '2027-03-15', '2027-03-22', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00506', NULL, 'JMIMSHAK', 'Rue Tchamba 964, à 50m de la Base SATOM 01 BP : 1391 Hountigomé Lomé - Togo', '92 24 42 70', '22 61 30 50', '2027-03-15', '2027-03-22', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00507', NULL, 'KOUESSAN', 'En face du stade de Kégué', '96 80 10 01', '90 50 48 12', '2027-03-15', '2027-03-22', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00508', NULL, 'THERYA', 'Petit contournement, à 500m de la Foire internationale Togo 2000', '70 44 81 77', '96 80 09 92', '2027-03-15', '2027-03-22', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00509', NULL, 'FIDELIA', 'Bè-Kpota, Route d''Attiégou, près de l''hôtel "LE REFERENTIEL"', '96 80 09 18', '22 71 95 95', '2027-03-15', '2027-03-22', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00510', NULL, 'SARAH', '186 Bd MALFAKASSA , Face au centre de santé d''ADAKPAME 32 BP60', '70 42 69 02', '72 33 51 58', '2027-03-15', '2027-03-22', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00511', NULL, 'LA CITE', 'Boulevard du 30 Août - BP 8461 - LOME - TOGO', '99 08 15 35', '22 25 01 25', '2027-03-15', '2027-03-22', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00512', NULL, 'EPIPHANIA', 'Rue de La Pampa, Carrefour AGBEMADON, ADIDOGOME', '70 40 10 52', '96 80 10 04', '2027-03-15', '2027-03-22', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00513', NULL, 'BESDA', 'Route de Kpalimé , Adidogomé Aménopé 04 BP : 604 Lomé - TOGO', '70 42 68 25', '22 51 05 29', '2027-03-15', '2027-03-22', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00514', NULL, 'CONSEIL', 'Carrefour du CEG Sagbado Logoté', '93 10 92 92', '96 80 21 37', '2027-03-15', '2027-03-22', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00515', NULL, 'DODJI', 'Ségbé Akato, immeuble Akato plage non loin de l''Eglise Catholique d''Akato', '70 29 16 77', '97 74 28 36', '2027-03-15', '2027-03-22', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00516', NULL, 'POINT E', '506, rue 129 Aflao Gakli (Kiniti Gomè), à Djidjolé dans le von de la pharmacie Djidjolé', '90 37 45 96', '22 51 91 71', '2027-03-15', '2027-03-22', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00517', NULL, 'DE LA NATION', 'Face ancien Marché TOTSI', '96 80 09 47', '22 25 99 65', '2027-03-15', '2027-03-22', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00518', NULL, 'VERTE', 'Face Ecole du Parti Klikamé', '91 98 50 17', '22 25 03 26', '2027-03-15', '2027-03-22', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00519', NULL, 'DELALI', 'En face de l''hôpital de Cacavéli à 100m entre la Cour d''Appel et le marché de Cacavéli', '93 64 53 72', '99 29 13 13', '2027-03-15', '2027-03-22', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00520', NULL, 'LAUS DEO', 'Rte de Léo 2OOO, adidoadin carrefour adrounkpé', '93 00 65 75', '22 25 15 05', '2027-03-15', '2027-03-22', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00521', NULL, 'VITAFLORE', 'Agoè Vakpossito à 100 m de la station de service T-oil Agoè Vakpossito', '70 40 22 86', '96 80 09 83', '2027-03-15', '2027-03-22', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00522', NULL, 'MAÏNA', 'Quartier AVEDJI, non loin de Hôpital Source de Vie, à 500m du Carrefour Y', '70 43 65 34', '96 80 10 15', '2027-03-15', '2027-03-22', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00523', NULL, 'ADOUNI', 'Vakpossito-Logogomé, près du carrefour AISED', '70 39 39 39', '97 08 79 79', '2027-03-15', '2027-03-22', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00524', NULL, 'IRIS', 'Amadahomé, Imm. Havon, A 500m de la station CAP, Rue 50m à coté des Casses Auto', '91 68 48 04', '99 98 00 70', '2027-03-15', '2027-03-22', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00525', NULL, 'ADONAÏ', 'Face Hôtel la Plantation à Agoè-Nyivé', '22 50 04 05', NULL, '2027-03-15', '2027-03-22', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00526', NULL, 'NABINE', 'Sise à Agoè Anomé dit Plateau (Route du Bar Plateau)', '93 36 26 26', '99 01 77 77', '2027-03-15', '2027-03-22', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00527', NULL, 'LIDDY', 'AGOE-DIKAME, Bernard Copé après la station CAP en face du Camp de tir', '70 90 19 60', NULL, '2027-03-15', '2027-03-22', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00528', NULL, 'ZONGO', 'Togblékopé carrefour Hermann entre Orabank et la station Sanol Togblékopé', '70 49 96 55', '99 99 22 39', '2027-03-15', '2027-03-22', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00529', NULL, 'AMEN', 'Marché Adétikopé, près de l''Eglise Catholique Christ-Roi', '90 88 55 88', '97 18 02 02', '2027-03-15', '2027-03-22', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00530', NULL, 'LA MAIN DE DIEU', 'AGOE ASSIYEYE non loin de l''église des Assemblées de Dieu (Temple Galilée)', '93 40 21 21', NULL, '2027-03-15', '2027-03-22', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00531', NULL, 'ALTA', 'AGOE Anonkui Route Mission Tové en face du Centre Culturel Loyola', '22 25 94 47', '70 08 46 46', '2027-03-15', '2027-03-22', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00532', NULL, 'DIVINA GRACIA', 'Quartier Agoè-Fiovi Carrefour Bafana-Bafana', '93 83 91 00', '96 80 10 21', '2027-03-15', '2027-03-22', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00533', NULL, 'LA BARAKA', 'Agoè LOGOPE, non loin de l''ECOLE LA BRUYERE A PROXIMITE DU CAMP GP', '90 17 49 28', '70 41 44 13', '2027-03-15', '2027-03-22', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00534', NULL, 'EVA', 'SANGUERA, Klikamé, Non loin du T-OIL', '92 16 32 32', NULL, '2027-03-15', '2027-03-22', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00535', NULL, 'EL-SALI', 'Rte Lomé-Kpalimé, Aflao Apédokoè Gbomamé, à 50 m de la quaincaillerie MACO', '97 53 44 44', '70 12 44 44', '2027-03-15', '2027-03-22', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00536', NULL, 'ZOSSIME', 'AGOE - Zossimé, près du marché', '22 55 43 52', '70 46 26 64', '2027-03-15', '2027-03-22', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00537', NULL, 'M''BA', 'Agoè-Légbassito. Route de Mission Tové, 300 mètres après le marché de Légbassito', '70 27 81 81', '99 76 81 81', '2027-03-15', '2027-03-22', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00538', NULL, 'OBSERVANCE', 'SOGBOSSITO, en face de la station Total Energies à Côté du Camp BIR', '70 74 22 22', '22 50 48 60', '2027-03-15', '2027-03-22', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00539', NULL, 'HYGEA', 'Face Lycée publique de Baguida sur la rte d''Afanoukopé', '93 33 99 66', '99 27 36 36', '2027-03-15', '2027-03-22', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00540', NULL, 'AVEPOZO', 'AVEPOZO Be Kome à côté de la place publique 04 BP: 353 Lomé - Togo', '93 01 73 51', '22 27 04 86', '2027-03-15', '2027-03-22', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00541', NULL, 'LUMEN', 'DJAGBLE, En face de l’EPP (Plakomé)', '70 41 68 36', NULL, '2027-03-15', '2027-03-22', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00542', NULL, 'HELENE', 'Aveta face au marché d'' Aveta', '96 98 15 15', '92 66 09 08', '2027-03-15', '2027-03-22', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00543', NULL, 'JEANNE D''ARC', 'STATION TOTAL MARINA BAY PLAGE BENIGLATO  BLV DU GRAND MARCHÉ  FACE MER', '90 86 40 51', '22 22 08 01', '2027-03-22', '2027-03-29', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00544', NULL, 'DE KPEHENOU', 'Boulevard Félix HOUPHOUET BOIGNY Lomé-Bè à côté de l''agence UTB de Bè,07 BP 12470 Lomé', '70 44 25 03', '96 80 09 34', '2027-03-22', '2027-03-29', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00545', NULL, 'MATTHIA', '1048, Avenue de la Libération', '96 80 10 07', '22 21 29 64', '2027-03-22', '2027-03-29', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00546', NULL, 'BEL AIR', 'PRES DE L''EEPT DE AFEGAME (PLAGE) ET DE SUPER RAMCO MARINA (ANCIEN GOYISCORE)', '22 21 03 21', '96 80 08 75', '2027-03-22', '2027-03-29', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00547', NULL, 'CHATEAU D''EAU', 'Av. Augustino de Souza, près du Château d’eau de BE', '71 33 88 88', '96 80 08 88', '2027-03-22', '2027-03-29', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00548', NULL, 'ADJOLOLO', '1319, Rue de la Charité proche du CMS de Nyekonakpoe', '70 49 95 00', '97 93 86 59', '2027-03-22', '2027-03-29', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00549', NULL, 'ROBERTSON', '607, Avenue François MITTERAND Nyékonakpoè', '22 22 28 41', NULL, '2027-03-22', '2027-03-29', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00550', NULL, 'BON SECOURS', 'Rue du Grand Collège du Plateau - Cassablanca', '70 45 76 74', '96 80 08 83', '2027-03-22', '2027-03-29', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00551', NULL, 'AGBEGNIGAN', 'Tokoin Ramco - Gbadago, Av. de la Libération, près du PRÊT À MANGER', '70 20 00 00', '96 77 33 33', '2027-03-22', '2027-03-29', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00552', NULL, 'YEM-BLA', '258, Av. Akéï face à la Résidence', '90 88 98 72', '22 26 76 51', '2027-03-22', '2027-03-29', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00553', NULL, 'ISIS', 'Avenue Jean Paul II près des rails NUKAFU Gakpoto', '70 44 83 87', NULL, '2027-03-22', '2027-03-29', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00554', NULL, 'LA FRATERNITE', 'Hédzranawé près de la Clinique St Joseph', '96 80 09 19', '22 26 81 55', '2027-03-22', '2027-03-29', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00555', NULL, 'DEO GRATIAS', 'Rue Notre Dame de la Miséricorde KEGUE DINGBLE', '96 28 57 13', '96 80 08 93', '2027-03-22', '2027-03-29', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00556', NULL, 'BAH', 'Bd Zio, Face EPP Hédzranawé', '90 55 79 59', '22 26 03 20', '2027-03-22', '2027-03-29', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00557', NULL, 'CITRUS', 'Attiégou Carrefour DVA, Grand Contournement', '70 44 59 24', '96 80 09 03', '2027-03-22', '2027-03-29', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00558', NULL, 'MAWULE', '54 Bd de l''OTI Rond Point Gakpoto, Bè-Kpota', '70 45 91 86', NULL, '2027-03-22', '2027-03-29', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00559', NULL, 'MAËLYS', '1688, Bd Malfakassa - Bè Kpota en Face de NETADI', '70 44 86 79', '22 27 60 19', '2027-03-22', '2027-03-29', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00560', NULL, 'ADIDOGOME', 'Face au camp 2ème RI d''Adidogomé', '22 51 18 91', '91 05 78 21', '2027-03-22', '2027-03-29', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00561', NULL, 'SILOE', 'Carrefour Aflao Apédokoè Atigangomé', '90 80 26 39', '96 80 10 16', '2027-03-22', '2027-03-29', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00562', NULL, 'ACTUELLE', 'Route de Ségbé; Quartier Sagbado - Adidogomé', '90 61 46 44', '96 80 09 95', '2027-03-22', '2027-03-29', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00563', NULL, 'SEGBE', 'Ségbé qt Zanvi, près de l''EPP et du CEG Ségbé', '92 59 49 35', '79 30 07 29', '2027-03-22', '2027-03-29', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00564', NULL, 'WASTINE', 'Adidogome logoté, à 400m du carrefour logoté sur la route menant au quartier Lankouvi', '92 61 17 00', '22 51 81 19', '2027-03-22', '2027-03-29', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00565', NULL, 'DJIDJOLE', 'DJIDJOLE', '93 93 99 27', '22 25 65 12', '2027-03-22', '2027-03-29', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00566', NULL, 'ST JOSEPH', 'Bretelle BE KLIKAME', '22 25 74 65', '96 80 09 65', '2027-03-22', '2027-03-29', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00567', NULL, 'VIGUEUR', 'Rue 267, AGBALEPEDOGAN, Kilimandjaro', '70 44 81 96', '22 51 63 30', '2027-03-22', '2027-03-29', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00568', NULL, 'MILLENAIRE', 'Face réserve de la gendarmerie d''Agoè-Nyivé, sur la route de 50m à 300m du côté Nord', '70 21 31 97', NULL, '2027-03-22', '2027-03-29', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00569', NULL, 'DIEU DONNE', 'AGOE-TELESSOU NON LOIN DE LA STATION / CAP', '70 44 84 59', '79 98 33 33', '2027-03-22', '2027-03-29', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00570', NULL, 'OSSAN', 'Carrefour AVEDZI, face Ets LA LIMOUSINE', '70 40 44 25', NULL, '2027-03-22', '2027-03-29', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00571', NULL, 'APOLLON', 'Avédji, Face complexe scolaire Makafui - Non loin du carrefour des hirondelles', '93 50 42 55', '70 41 01 07', '2027-03-22', '2027-03-29', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00572', NULL, 'YESHUA', 'AGOE Vakpossito vers l''Ecole NDE, entre le CMS Mur et le CMS Maranatha', '98 77 21 53', '98 77 21 50', '2027-03-22', '2027-03-29', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00573', NULL, 'ST MICHEL', 'Située à Agoè-Nyivé entre la Brasserie BB et l''espace Télécom', '70 43 30 43', '22 51 70 22', '2027-03-22', '2027-03-29', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00574', NULL, 'ST ESPRIT', 'Sur la bretelle Agoè-Nyivé Kégué, Face au CEG Agoè-Est', '70 40 29 06', NULL, '2027-03-22', '2027-03-29', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00575', NULL, 'CLEMENCE', 'Rte de la Cour d''Appel, entre l''Agence CEET Agoè et l''Ecole privée La Source', '70 19 35 35', '70 21 26 26', '2027-03-22', '2027-03-29', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00576', NULL, 'TAKOE', 'Avant la station CAP ESSO de Zongo (côté opposé)', '91 55 18 04', '96 80 09 77', '2027-03-22', '2027-03-29', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00577', NULL, 'EL NOUR', 'AGOE - Alinka non loin du CMS Togblekopé', '97 79 93 74', NULL, '2027-03-22', '2027-03-29', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00578', NULL, 'ASSURANCE', 'Adétikopé, National N°1, non loin du marché', '93 08 76 76', '96 82 76 76', '2027-03-22', '2027-03-29', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00579', NULL, 'KOBOYO', 'DAVIE, rte de la Nationale No 1 avant le péage de Davié en face de la Station Sanol', '93 70 48 12', '93 70 34 78', '2027-03-22', '2027-03-29', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00580', NULL, 'LA CHARITE', 'A côté du CEG d''Agoè-Nyivé', '22 25 12 60', '90 65 21 90', '2027-03-22', '2027-03-29', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00581', NULL, 'MAA-LA', 'Agoè Demakpoè à côté de AZ Batiment non loin de l''école la Référence', '90 10 60 92', '22 51 07 80', '2027-03-22', '2027-03-29', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00582', NULL, 'SATIS', 'Agoè-Logopé face CEG Agoègnivé Ouest (Kossigan) sur la rue de 50m', '70 44 85 17', NULL, '2027-03-22', '2027-03-29', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00583', NULL, 'DAFEANNE', 'Agoè-sogbossito,Route reliant le contournement au camp GP,à 300m de l''espace de loisirs privilège plus.', '70 77 69 42', '92 62 44 44', '2027-03-22', '2027-03-29', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00584', NULL, 'ST PHILIPPE', 'SANGUERA, Rte Lomé - Kpalimé près de la Station service OANDO', '90 67 33 24', '99 99 80 04', '2027-03-22', '2027-03-29', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00585', NULL, 'MAWULOM', 'Agoè Nyivé quartier Athiémé Carrefour kponsé', '99 34 97 97', '70 17 87 87', '2027-03-22', '2027-03-29', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00586', NULL, 'ZOPOMAHE', 'ZOPOMAHE, sur la route Zossimé - Sanguera à côté de la salle des témoins de Jehovah', '96 28 34 10', '98 80 68 83', '2027-03-22', '2027-03-29', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00587', NULL, 'LA NOUVELLE TULIPE', 'Rte de Mission - Tové; Près de la station CAP Agoè-Légbassito', '99 47 00 70', NULL, '2027-03-22', '2027-03-29', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00588', NULL, 'TRIOMPHE', 'Quartier Bokpokor,Route contournement,300m de carrefour kpala', '93 25 80 36', '91 00 11 91', '2027-03-22', '2027-03-29', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00589', NULL, 'VERSEAU', 'Près de la maison Bateau Baguida', '90 01 90 29', '92 05 23 49', '2027-03-22', '2027-03-29', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00590', NULL, 'PRINCIPALE', 'Rte d’Aného Kpogan Yovo Kopé', '90 82 67 67', '99 98 66 66', '2027-03-22', '2027-03-29', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00591', NULL, 'STE MARIE', 'DJAGBLE, Non loin du marché d’Avéta (Adja Adoté-kopé)', '92 85 97 94', '22 60 46 97', '2027-03-22', '2027-03-29', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00592', NULL, 'SAINT PIO', 'KLOBATEME, non loin du CMS Klobatèmé et près du complexe scolaire Le Bon Samaritain', '93 40 40 40', '96 86 86 86', '2027-03-22', '2027-03-29', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00593', NULL, 'SANTE', 'Près de NOPATO', '70 44 91 37', NULL, '2027-03-29', '2027-04-05', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00594', NULL, 'AKOFA', 'Av. Maman N’Danida Amoutivé', '22 21 00 97', '70 49 96 28', '2027-03-29', '2027-04-05', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00595', NULL, 'HANOUKOPE', 'Avenue de la Nouvelle Marche, Immeuble Radio Kanal FM', '70 49 96 63', '96 80 09 26', '2027-03-29', '2027-04-05', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00596', NULL, 'OLIVIERS', '01, Rue du Rotary club international angle Bd Felix Houphët-Boigny 08 BP 8480 Lomé 08 TOGO', '96 80 09 50', '22 27 04 34', '2027-03-29', '2027-04-05', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00597', NULL, 'OCEANE', 'Rue HOULATA, perpendiculaire rue de l''OCAM, face Hôtel de la PAIX', '96 75 25 02', '22 22 62 77', '2027-03-29', '2027-04-05', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00598', NULL, 'DE LA MARINA', 'sur la RN2,BD du Mono en face du poste frontière D''Aflao Kodjoviakopé', '91 01 96 91', '22 21 48 46', '2027-03-29', '2027-04-05', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00599', NULL, 'HORIZON', '165, Bd du 13 janvier Nyékonakpoè. Face Sapeurs-Pompiers à côté de l''immeuble A.AC.', '90 56 52 56', '22 20 42 42', '2027-03-29', '2027-04-05', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00600', NULL, 'JUSTINE', '291, Bd des Armées - Tokoin Habitat', '96 80 09 31', '22 21 00 01', '2027-03-29', '2027-04-05', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00601', NULL, 'ST KISITO', 'Bd. de la Kara près du Bar TAMTAM', '22 21 99 63', '96 80 09 64', '2027-03-29', '2027-04-05', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00602', NULL, 'LIBERATION', 'Avenue Libération Prolongée', '96 80 09 35', '22 22 25 25', '2027-03-29', '2027-04-05', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00603', NULL, 'MADINA', 'WUITI en face de la cité de la CNSS à côté de UTB Novissi', '91 18 33 33', '99 99 78 58', '2027-03-29', '2027-04-05', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00604', NULL, 'LA PROSPERITE', 'Bd Eyadéma entre l''immeuble EDA OBA et la Direction Police Judiciaire (DPJ)', '70 44 86 96', '96 80 09 91', '2027-03-29', '2027-04-05', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00605', NULL, 'PEUPLE', 'Rue Santiagou, près du marché NUKAFU 06 BP 61217 Lomé 06', '22 61 37 29', '98 25 04 86', '2027-03-29', '2027-04-05', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00606', NULL, 'BA-AYETA', 'KEGUE, Zogbédji non loin de la station NRL( ancienne station Ouando)', '71 32 33 33', '97 72 69 69', '2027-03-29', '2027-04-05', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00607', NULL, 'ST PIERRE', 'Sagboville Hédzranawé. Boulevard Haho', '70 43 26 67', '22 26 19 73', '2027-03-29', '2027-04-05', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00608', NULL, 'NOTRE DAME', 'Rte de l''Aéroport entre la foire TOGO 2000 et l''Aéroport', '96 80 10 12', NULL, '2027-03-29', '2027-04-05', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00609', NULL, 'O GRAIN D''OR', 'Ahadji - Kpota, Rue Carrefour Zorrobar, Grand Contournement, Lomé', '71 90 11 66', '22 71 90 06', '2027-03-29', '2027-04-05', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00610', NULL, 'PH. 2000', 'BE KPOTA près du Marché Dzifa', '96 37 94 25', '22 70 85 87', '2027-03-29', '2027-04-05', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00611', NULL, 'ELI-BERACA', 'Route d''Adidogomé, Immeuble SIKOVIC face bureau de poste', '99 91 13 42', '99 69 89 21', '2027-03-29', '2027-04-05', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00612', NULL, 'AURORE', 'LANKOUVI, non-loin de l''école La divine providence', '92 53 12 93', '71 00 75 75', '2027-03-29', '2027-04-05', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00613', NULL, 'LA REFERENCE', 'Route de Kpalimé, Adidogomé Assiyéyé, à côté du bar Madiba', '70 49 96 47', '96 80 09 96', '2027-03-29', '2027-04-05', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00614', NULL, 'BONTE', 'Route de SEGBE, Wonyomé-Adidogomé en face de la station Sanol', '22 50 74 31', '96 80 09 00', '2027-03-29', '2027-04-05', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00615', NULL, 'AZUR', 'Apédokoè-Gbomamé, rte d''Atigangomé, Carrefour Obéna, près de l''eglise Pentécôte', '90 49 44 56', '98 89 80 09', '2027-03-29', '2027-04-05', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00616', NULL, 'JAHNAP', 'A côté de l''EPP Gakli, Djidjolé-Gakli, immeuble Favo', '22 51 22 86', '96 80 09 29', '2027-03-29', '2027-04-05', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00617', NULL, 'LA CONFIANCE', 'Face GTA', '70 15 78 46', '91 01 33 28', '2027-03-29', '2027-04-05', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00618', NULL, 'GROUPE C', 'Agbalépédogan face Clinique la VICTOIRE non loin de l''EPP Groupe C', '92 33 49 76', '99 98 20 87', '2027-03-29', '2027-04-05', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00619', NULL, 'LUMIERE', 'AGBALEPEDOGAN - Lossossime près du Rond Point de l''Œuf', '70 43 15 49', NULL, '2027-03-29', '2027-04-05', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00620', NULL, 'DES ORCHIDEES', 'AGOE-TELESSOU, LEO 2000', '93 43 10 49', '99 01 03 74', '2027-03-29', '2027-04-05', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00621', NULL, 'LA VICTOIRE', 'Avédji Wessomé, sur le Bd Faure Gnassingbé (voie douane d''Adidogomé - Carf Limousine), après les rails.', '70 45 74 92', '99 11 35 35', '2027-03-29', '2027-04-05', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00622', NULL, 'SOLIDARITE', 'Rue Avédji Limousine, Près de l''UTB Totsi BP : 8919 Lomé - TOGO', '22 50 37 07', '96 80 09 76', '2027-03-29', '2027-04-05', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00623', NULL, 'ARC-EN-CIEL', 'Agoè-Télessou, Carrefour Margot 05 BP 670 lomé-TOGO', '70 42 50 00', '91 50 50 45', '2027-03-29', '2027-04-05', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00624', NULL, 'AGOE-NYIVE', 'A côté de l’Eglise Catholique d’Agoè-Nyivé', '91 61 02 62', '22 25 83 38', '2027-03-29', '2027-04-05', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00625', NULL, 'SALA HOUBEIDA', 'Agoè Kelegougan (Koffi Panou, Carrefour O''queens)', '91 91 15 35', NULL, '2027-03-29', '2027-04-05', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00626', NULL, 'SHALOM', 'Agoè-Cacavéli, non loin de BKS. Sur Bd Faure GNASSINGBE', '93 58 78 23', '70 49 96 51', '2027-03-29', '2027-04-05', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00627', NULL, 'TCHEP’SON', 'Face Terminal du Sahel (Togblékopé)', '70 42 94 41', '96 90 04 64', '2027-03-29', '2027-04-05', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00628', NULL, 'LE ROCHER', 'Agoè zongo, sur la route national N°1, près du terrain de jeu de golf', '92 30 06 56', NULL, '2027-03-29', '2027-04-05', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00629', NULL, 'ELEMAWUSSI', 'Adétikopé, Médina, Nationale N°1, avant PIA (Plateforme Industrielle)', '92 34 06 80', '97 67 09 37', '2027-03-29', '2027-04-05', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00630', NULL, 'EMMAÜS', 'Sur la route de Mission Tové à côté du bar Solidarité', '70 40 25 40', '96 80 09 12', '2027-03-29', '2027-04-05', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00631', NULL, 'ESPACE VIE', 'AGOE Logopé non loin de place de Loisir BKS 2', '99 85 89 07', NULL, '2027-03-29', '2027-04-05', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00632', NULL, 'AUREOLE', 'Agoè Trokpossimé au carrefour camp GP à 50m de l''EPP du camp GP', '70 70 98 98', '96 89 96 96', '2027-03-29', '2027-04-05', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00633', NULL, 'SANGUERA', 'Près du lycée Sanguera', '70 42 80 80', '99 90 89 72', '2027-03-29', '2027-04-05', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00634', NULL, 'LA SHEKINA', 'AGOE-NYIVE Qt Atiomé carrefour Amadenta', '93 33 92 05', '96 40 17 17', '2027-03-29', '2027-04-05', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00635', NULL, 'SAG''BIBA', 'AGOE-Nanegbe à côté de la station T-Oil', '91 83 87 83', '22 55 73 17', '2027-03-29', '2027-04-05', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00636', NULL, 'MAWUNYO', 'AGOE-Sogbossito, route de Mission TOVE en face de la station OANDO', '70 42 34 64', NULL, '2027-03-29', '2027-04-05', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00637', NULL, 'GRATITUDE', 'Agoè Legbassito Zovadjin non loin du carrefour Avinato', '92 18 94 85', NULL, '2027-03-29', '2027-04-05', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00638', NULL, 'EDEN', 'Route d''Aného, face Cité Baguida', '70 42 13 98', NULL, '2027-03-29', '2027-04-05', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00639', NULL, 'YMANI', 'AVEPOZO MAWUVI carrefour Ataya non loin du centre CROAD', '72 48 16 95', '96 08 01 21', '2027-03-29', '2027-04-05', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00640', NULL, 'LA PATIENCE', 'DJAGBLE, A 300 mètres du CMS (Ayokléfé)', '70 05 23 39', '96 12 26 06', '2027-03-29', '2027-04-05', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00641', NULL, 'SIKA', 'DJAGBLE, Hiheatro à 200m du complexe scolaire la Perseverance rte Akakope-Gbamakope', '92 62 06 51', '97 10 75 75', '2027-03-29', '2027-04-05', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00642', NULL, 'BON PASTEUR', '44 Av. de la libération, en face de Brother Home', '91 43 44 84', '22 21 13 67', '2027-04-05', '2027-04-12', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00643', NULL, '3EME ARRONDISSEMENT', 'Bd. du 13 Janvier, près de l''Immeuble FIATA', '96 32 97 71', '22 21 52 27', '2027-04-05', '2027-04-12', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00644', NULL, 'AMESSIAME', 'Marché de Bè', '96 32 97 60', '70 49 96 29', '2027-04-05', '2027-04-12', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00645', NULL, 'BIOVA', 'Bd. Houphët-Boigny', '70 23 19 23', '22 34 50 93', '2027-04-05', '2027-04-12', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00646', NULL, 'APOTRES', '49, Bd Moboutou Sese Seko, Akodésséwa, non loin du Centre de Formation CAMA', '70 45 38 05', NULL, '2027-04-05', '2027-04-12', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00647', NULL, 'DE L''ESPERANCE', 'Av F.J. STRAUSS, Face Ecole Française Nyékonakpoè (Rue Adjololo)', '22 21 01 28', NULL, '2027-04-05', '2027-04-12', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00648', NULL, 'SOURCE DE VIE', 'Face Collège Protestant Tokoin Lomé', '22 20 27 59', '90 88 25 82', '2027-04-05', '2027-04-12', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00649', NULL, 'GBOSSIME', '376, Boulevard de la Kara 08 B.P.: 80859 Lomé-TOGO', '92 47 61 21', '22 22 50 50', '2027-04-05', '2027-04-12', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00650', NULL, 'AMITIE', '72 Av. des Hydrocarbures (SOTED)', '70 25 62 57', '22 21 74 47', '2027-04-05', '2027-04-12', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00651', NULL, 'FOREVER', '01 BP 4884 Lomé 1-TOGO-52 Avenue des Kondona, face Garage Central Administratif', '91 00 29 17', '22 26 11 77', '2027-04-05', '2027-04-12', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00652', NULL, 'N. DAME DE LA TRINITE', 'Sise au 20 boulevard de la Paix à Super Taco', '93 69 22 34', '98 46 50 88', '2027-04-05', '2027-04-12', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00653', NULL, 'BIEN ÊTRE', '100, bd du haho, hedzranawoe, à côté de la station d''essence total', '70 54 29 07', '22 26 45 16', '2027-04-05', '2027-04-12', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00654', NULL, 'KELEGOUGAN', 'AGOE-Kelegougan,Voie du contournement, à 100m de la station TOTAL Kelegougan et du bar Obrigado', '92 95 38 38', '99 78 23 23', '2027-04-05', '2027-04-12', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00655', NULL, 'SANTA MADONNA', 'Kégué, face maison Kader Coubadja & Eglise catholique Ste Thèrèse', '70 01 03 03', '96 68 03 03', '2027-04-05', '2027-04-12', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00656', NULL, 'DES LILAS', '123HDN, 07 Route de Kégué Boulevard Jean Paul II prolongé', '96 16 55 89', '93 48 88 12', '2027-04-05', '2027-04-12', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00657', NULL, 'RAOUDHA', 'Située au 4495 Boulevard Zio Hédzranawoe, derrière TOGO 2000', '91 61 33 32', '70 51 66 21', '2027-04-05', '2027-04-12', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00658', NULL, 'LA RUCHE', 'Attiégou derrière la clôture de l’aéroport voie menant au Grand Contournement, non loin de l’école les Savoirs', '91 54 16 16', '99 41 52 52', '2027-04-05', '2027-04-12', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00659', NULL, 'LA MISERICORDE', 'BE-KPOTA à 300M de NISSAN, A côté de la Station MRS', '96 80 09 45', NULL, '2027-04-05', '2027-04-12', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00660', NULL, 'SEPOPO', 'ADAKPAME grand contournement, rond point Sawleto non loin de la station Somayaf', '70 34 65 65', '79 50 80 41', '2027-04-05', '2027-04-12', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00661', NULL, 'CHRIST-ROI', 'Kagomé', '97 77 12 31', '22 27 46 66', '2027-04-05', '2027-04-12', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00662', NULL, 'BETHEL', 'ADIDOGOME Soviépé, bd du 30 Août, face OraBank et Banque Atlantique', '22 25 23 70', '91 86 29 87', '2027-04-05', '2027-04-12', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00663', NULL, 'DES ECOLES', 'Face Lycée Technique Adidogomé et près du CEG, Route de Kpalimé', '22 51 75 75', '96 80 09 14', '2027-04-05', '2027-04-12', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00664', NULL, 'EL-NISSI', 'Rte Lomé-Kpalimé, carrefour Apédokoè-Gbomamé à 200 m de la station total d''Apédokoè', '99 73 39 32', '70 17 97 08', '2027-04-05', '2027-04-12', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00665', NULL, 'HOSANNA', 'Carrefour Sagbado-Sémékonawo, en face de la station service SANOL', '92 53 50 00', '97 77 69 59', '2027-04-05', '2027-04-12', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00666', NULL, 'MAGNIFICAT', 'Adidogomé yokoè Agblégan, rue de la pampa à 100m du palais royal de Yokoè', '70 44 51 59', '93 29 07 37', '2027-04-05', '2027-04-12', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00667', NULL, 'GREENRX', 'Segbe dans l''immeuble Mabiz Plaza Non loin du Rond point Douane', '92 96 19 19', '22 55 61 88', '2027-04-05', '2027-04-12', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00668', NULL, 'EL SHADAÏ', 'Face Ecole Théologie ESTAO', '96 80 09 10', '22 51 44 25', '2027-04-05', '2027-04-12', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00669', NULL, 'MATHILDA', 'Route PATASSE - Lomégan - ODEF', '93 02 52 12', NULL, '2027-04-05', '2027-04-12', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00670', NULL, 'ENOULI', 'Derrière la gare routière d''Agbalepedogan 05 BP 633', '22 55 86 46', '93 63 29 29', '2027-04-05', '2027-04-12', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00671', NULL, 'LE GALIEN', 'Rue Pavée d''Adidoadin', '22 51 71 71', '96 80 09 21', '2027-04-05', '2027-04-12', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00672', NULL, 'DES ROSES', 'AGOE - Vakpossito, entreprise de l''Union, près de la station Zener', '70 42 37 72', '96 80 09 62', '2027-04-05', '2027-04-12', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00673', NULL, 'BETANIA', 'Rue Sito, Totsi-Glenkomé non loin de la salle des Témoins de Jéhovah', '96 80 10 11', '70 43 89 40', '2027-04-05', '2027-04-12', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00674', NULL, 'VOLONTAS DEI', 'Avédji, Carrefour "SUN CITY", face à l''ancien bar Sun City', '70 42 23 60', '91 21 25 97', '2027-04-05', '2027-04-12', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00675', NULL, 'EL-SHAMMAH', 'Sise à Amadahomé à côté de la Maison des Jeunes 04BP: 1004', '70 43 25 85', '22 25 88 42', '2027-04-05', '2027-04-12', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00676', NULL, 'LA GRACE', 'Près de l’Auberge Sahara avant la Station SUN AGIP Agoè', '90 56 16 81', '22 25 91 65', '2027-04-05', '2027-04-12', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00677', NULL, 'ST ESPRIT', 'Sur la bretelle Agoè-Nyivé Kégué, Face au CEG Agoè-Est', '70 40 29 06', NULL, '2027-04-05', '2027-04-12', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00678', NULL, 'N. DAME DE LOURDES', 'Carrefour Maison Blanche en allant à "Deux Lions" en face de STAM', '70 44 01 01', '96 80 10 19', '2027-04-05', '2027-04-12', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00679', NULL, 'ZILIDJI', 'Derrière le marche d''agoè zongo', '92 61 66 08', NULL, '2027-04-05', '2027-04-12', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00680', NULL, 'LIDDY', 'AGOE-DIKAME, Bernard Copé après la station CAP en face du Camp de tir', '70 90 19 60', NULL, '2027-04-05', '2027-04-12', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00681', NULL, 'REGINA PACIS', 'ADETIKOPE, Rte National N°1 près du bar Sous l''Antenne', '70 45 98 58', '96 55 71 55', '2027-04-05', '2027-04-12', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00682', NULL, 'EXCELLENCE', 'AGOE Démakpoé Voie CEDEAO', '22 50 24 47', '93 27 95 54', '2027-04-05', '2027-04-12', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00683', NULL, 'VITAS', 'Située à Agoè Assiyéyé du côté ouest', '22 25 63 43', NULL, '2027-04-05', '2027-04-12', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00684', NULL, 'ABRAHAM', 'AGOE - Logopé Kossigan', '92 25 99 83', '22 50 10 00', '2027-04-05', '2027-04-12', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00685', NULL, 'DENIS', 'AGOE Kové, Carrefour Kpogli', '93 08 46 40', '96 74 03 80', '2027-04-05', '2027-04-12', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00686', NULL, 'NELLY''S', 'Klémé Agokpanou, non loin du château d''eau, sur la voie de Ségbé à Sanguéra', '92 01 11 00', '99 90 90 80', '2027-04-05', '2027-04-12', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00687', NULL, 'GANFAT', 'AGOE DALIKO près du Carf EDEM (CAMP GP)', '22 55 08 15', '70 22 15 15', '2027-04-05', '2027-04-12', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00688', NULL, 'SAINT SYLVESTRE', 'Zanguéra,Quartier Sanyramé, non loin du rond-point Sanyramé', '93 51 51 98', NULL, '2027-04-05', '2027-04-12', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00689', NULL, 'OBSERVANCE', 'SOGBOSSITO, en face de la station Total Energies à Côté du Camp BIR', '70 74 22 22', '22 50 48 60', '2027-04-05', '2027-04-12', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00690', NULL, 'A DIEU LA GLOIRE', 'Marché de Légbassito, à côté de la Poste, sur le grand contournement', '93 26 36 00', NULL, '2027-04-05', '2027-04-12', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00691', NULL, 'LE DESTIN', 'A côté de l''Agence ECOBANK de Baguida', '70 41 15 41', NULL, '2027-04-05', '2027-04-12', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00692', NULL, 'VERONIQUE', 'Avépozo en face de l''école nationale de gendarmerie D''Avépozo', '92 03 40 40', '96 68 53 53', '2027-04-05', '2027-04-12', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00693', NULL, 'HELENE', 'Aveta face au marché d'' Aveta', '96 98 15 15', '92 66 09 08', '2027-04-05', '2027-04-12', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00694', NULL, 'AJP-ABOLAVE', 'Djablé,sur la route d''abolavé, non loin de l''Institut Scolaire le Souverain', '90 41 34 02', '90 36 07 53', '2027-04-05', '2027-04-12', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00695', NULL, 'BOULEVARD', 'Bd. Du 13 Janv. Doulassamé', '90 89 28 49', '22 21 65 49', '2027-04-12', '2027-04-19', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00696', NULL, 'CENTRE', 'ASSIVITO, face WATT', '91 03 83 83', '22 21 83 30', '2027-04-12', '2027-04-19', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00697', NULL, 'L''OCAM', 'Rue de l''ENTENTE', '92 85 99 55', '22 21 62 05', '2027-04-12', '2027-04-19', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00698', NULL, 'ECLAIR', 'Rue Avenou, Bè Ahligo, dans le prolongement du Marché de Ahligo', '96 80 09 06', NULL, '2027-04-12', '2027-04-19', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00699', NULL, 'DE LA MAIRIE', '39, Avenue Nicolas Grunitzky Nyekonakpoe', '91 03 21 21', '22 21 26 39', '2027-04-12', '2027-04-19', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00700', NULL, 'KODJOVIAKOPE', 'Avenue Duisbourg', '22 21 89 90', '22 20 44 71', '2027-04-12', '2027-04-19', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00701', NULL, 'AVE MARIA', 'Face ENSF (Ecole Nationale des Sages Femmes) près du CHU Tokoin', '71 47 50 50', '99 03 20 12', '2027-04-12', '2027-04-19', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00702', NULL, 'CAMPUS', 'ADEWI - Boulevard de la Kara à côté de UTB', '96 80 08 85', '93 38 08 84', '2027-04-12', '2027-04-19', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00703', NULL, 'UNIVERS SANTE', 'Bd. GNASSINGBE Eyadéma, Cité OUA face à l''entrée du CHU-CAMPUS', '93 88 83 31', '22 61 81 43', '2027-04-12', '2027-04-19', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00704', NULL, 'LA PROVIDENCE', 'Bd. Jean Paul II', '91 14 88 88', '99 76 96 96', '2027-04-12', '2027-04-19', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00705', NULL, 'DE L''AEROPORT', 'Rte de l’Aéroport SITO', '96 51 59 74', '22 26 21 22', '2027-04-12', '2027-04-19', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00706', NULL, 'INTERNATIONALE', 'Sise Marché de Hédzranawoé "Assiyéyé", Boulevard du Haho', '22 26 89 94', '71 00 09 09', '2027-04-12', '2027-04-19', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00707', NULL, 'APOTHEKA', 'Face siège Fédération Togolaise de Football, route de Kegué', '22 61 57 75', '70 44 33 33', '2027-04-12', '2027-04-19', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00708', NULL, 'KLOKPE', 'Derrière la Foire Togo 2000', '96 80 10 03', '90 53 60 52', '2027-04-12', '2027-04-19', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00709', NULL, 'UNION', 'Bd Malfakassa, face crèmerie BAMUDAS - BE KPOTA', '96 32 97 26', '22 27 71 64', '2027-04-12', '2027-04-19', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00710', NULL, 'LE PROGRES', 'Grd contournement, face EPPL Universelle, non loin de la Gendarmerie d''AHADZI-Kpota', '70 45 86 55', '96 80 10 00', '2027-04-12', '2027-04-19', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00711', NULL, 'LA CITE', 'Boulevard du 30 Août - BP 8461 - LOME - TOGO', '99 08 15 35', '22 25 01 25', '2027-04-12', '2027-04-19', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00712', NULL, 'EPIPHANIA', 'Rue de La Pampa, Carrefour AGBEMADON, ADIDOGOME', '70 40 10 52', '96 80 10 04', '2027-04-12', '2027-04-19', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00713', NULL, 'BESDA', 'Route de Kpalimé , Adidogomé Aménopé 04 BP : 604 Lomé - TOGO', '70 42 68 25', '22 51 05 29', '2027-04-12', '2027-04-19', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00714', NULL, 'CONSEIL', 'Carrefour du CEG Sagbado Logoté', '93 10 92 92', '96 80 21 37', '2027-04-12', '2027-04-19', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00715', NULL, 'DODJI', 'Ségbé Akato, immeuble Akato plage non loin de l''Eglise Catholique d''Akato', '70 29 16 77', '97 74 28 36', '2027-04-12', '2027-04-19', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00716', NULL, 'POINT E', '506, rue 129 Aflao Gakli (Kiniti Gomè), à Djidjolé dans le von de la pharmacie Djidjolé', '90 37 45 96', '22 51 91 71', '2027-04-12', '2027-04-19', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00717', NULL, 'DE LA NATION', 'Face ancien Marché TOTSI', '96 80 09 47', '22 25 99 65', '2027-04-12', '2027-04-19', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00718', NULL, 'VERTE', 'Face Ecole du Parti Klikamé', '91 98 50 17', '22 25 03 26', '2027-04-12', '2027-04-19', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00719', NULL, 'DELALI', 'En face de l''hôpital de Cacavéli à 100m entre la Cour d''Appel et le marché de Cacavéli', '93 64 53 72', '99 29 13 13', '2027-04-12', '2027-04-19', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00720', NULL, 'LAUS DEO', 'Rte de Léo 2OOO, adidoadin carrefour adrounkpé', '93 00 65 75', '22 25 15 05', '2027-04-12', '2027-04-19', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00721', NULL, 'VITAFLORE', 'Agoè Vakpossito à 100 m de la station de service T-oil Agoè Vakpossito', '70 40 22 86', '96 80 09 83', '2027-04-12', '2027-04-19', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00722', NULL, 'MAÏNA', 'Quartier AVEDJI, non loin de Hôpital Source de Vie, à 500m du Carrefour Y', '70 43 65 34', '96 80 10 15', '2027-04-12', '2027-04-19', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00723', NULL, 'ADOUNI', 'Vakpossito-Logogomé, près du carrefour AISED', '70 39 39 39', '97 08 79 79', '2027-04-12', '2027-04-19', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00724', NULL, 'IRIS', 'Amadahomé, Imm. Havon, A 500m de la station CAP, Rue 50m à coté des Casses Auto', '91 68 48 04', '99 98 00 70', '2027-04-12', '2027-04-19', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00725', NULL, 'ADONAÏ', 'Face Hôtel la Plantation à Agoè-Nyivé', '22 50 04 05', NULL, '2027-04-12', '2027-04-19', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00726', NULL, 'SALA HOUBEIDA', 'Agoè Kelegougan (Koffi Panou, Carrefour O''queens)', '91 91 15 35', NULL, '2027-04-12', '2027-04-19', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00727', NULL, 'NABINE', 'Sise à Agoè Anomé dit Plateau (Route du Bar Plateau)', '93 36 26 26', '99 01 77 77', '2027-04-12', '2027-04-19', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00728', NULL, 'TAKOE', 'Avant la station CAP ESSO de Zongo (côté opposé)', '91 55 18 04', '96 80 09 77', '2027-04-12', '2027-04-19', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00729', NULL, 'ZONGO', 'Togblékopé carrefour Hermann entre Orabank et la station Sanol Togblékopé', '70 49 96 55', '99 99 22 39', '2027-04-12', '2027-04-19', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00730', NULL, 'AMEN', 'Marché Adétikopé, près de l''Eglise Catholique Christ-Roi', '90 88 55 88', '97 18 02 02', '2027-04-12', '2027-04-19', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00731', NULL, 'KOBOYO', 'DAVIE, rte de la Nationale No 1 avant le péage de Davié en face de la Station Sanol', '93 70 48 12', '93 70 34 78', '2027-04-12', '2027-04-19', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00732', NULL, 'LA MAIN DE DIEU', 'AGOE ASSIYEYE non loin de l''église des Assemblées de Dieu (Temple Galilée)', '93 40 21 21', NULL, '2027-04-12', '2027-04-19', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00733', NULL, 'ALTA', 'AGOE Anonkui Route Mission Tové en face du Centre Culturel Loyola', '22 25 94 47', '70 08 46 46', '2027-04-12', '2027-04-19', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00734', NULL, 'DIVINA GRACIA', 'Quartier Agoè-Fiovi Carrefour Bafana-Bafana', '93 83 91 00', '96 80 10 21', '2027-04-12', '2027-04-19', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00735', NULL, 'LA BARAKA', 'Agoè LOGOPE, non loin de l''ECOLE LA BRUYERE A PROXIMITE DU CAMP GP', '90 17 49 28', '70 41 44 13', '2027-04-12', '2027-04-19', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00736', NULL, 'EVA', 'SANGUERA, Klikamé, Non loin du T-OIL', '92 16 32 32', NULL, '2027-04-12', '2027-04-19', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00737', NULL, 'EL-SALI', 'Rte Lomé-Kpalimé, Aflao Apédokoè Gbomamé, à 50 m de la quaincaillerie MACO', '97 53 44 44', '70 12 44 44', '2027-04-12', '2027-04-19', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00738', NULL, 'ZOSSIME', 'AGOE - Zossimé, près du marché', '22 55 43 52', '70 46 26 64', '2027-04-12', '2027-04-19', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00739', NULL, 'TRIOMPHE', 'Quartier Bokpokor,Route contournement,300m de carrefour kpala', '93 25 80 36', '91 00 11 91', '2027-04-12', '2027-04-19', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00740', NULL, 'M''BA', 'Agoè-Légbassito. Route de Mission Tové, 300 mètres après le marché de Légbassito', '70 27 81 81', '99 76 81 81', '2027-04-12', '2027-04-19', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00741', NULL, 'BAGUIDA', 'Face CMS de Baguida', '70 42 47 77', NULL, '2027-04-12', '2027-04-19', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00742', NULL, 'FLAMME D’AMOUR', 'Qt. Bobole kope / Kpogan Non Loin du cimétière Zogbedjimonou de Kpogan', '70 45 70 14', NULL, '2027-04-12', '2027-04-19', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00743', NULL, 'LUMEN', 'DJAGBLE, En face de l’EPP (Plakomé)', '70 41 68 36', NULL, '2027-04-12', '2027-04-19', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00744', NULL, 'STE MARIE', 'DJAGBLE, Non loin du marché d’Avéta (Adja Adoté-kopé)', '92 85 97 94', '22 60 46 97', '2027-04-12', '2027-04-19', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00745', NULL, 'STE RITA', 'Route pavée, Doulassamé - Face Hôtel SANA', '96 80 09 70', '72 43 49 39', '2027-04-19', '2027-04-26', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00746', NULL, 'ETOILES', '10 Av. Nouvelle Marche', '96 27 05 05', '22 21 88 47', '2027-04-19', '2027-04-26', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00747', NULL, 'CRISTAL', 'Face EPP BE-AKLASSOU, BOULEVARD (Bd) Felix H.BOIGNY', '22 20 90 91', '70 44 40 18', '2027-04-19', '2027-04-26', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00748', NULL, 'PORT', 'Face Hôtel Sarakawa', '70 41 54 53', '22 27 61 88', '2027-04-19', '2027-04-26', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00749', NULL, 'ADJOLOLO', '1319, Rue de la Charité proche du CMS de Nyekonakpoe', '70 49 95 00', '97 93 86 59', '2027-04-19', '2027-04-26', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00750', NULL, 'HOPITAL', 'Face Hôpital CHU-Tokoin', '22 20 08 08', '79 69 08 08', '2027-04-19', '2027-04-26', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00751', NULL, 'ST KISITO', 'Bd. de la Kara près du Bar TAMTAM', '22 21 99 63', '96 80 09 64', '2027-04-19', '2027-04-26', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00752', NULL, 'AGBEGNIGAN', 'Tokoin Ramco - Gbadago, Av. de la Libération, près du PRÊT À MANGER', '70 20 00 00', '96 77 33 33', '2027-04-19', '2027-04-26', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00753', NULL, 'LE JOURDAIN', 'Boulevard Léopold Sédar SENGHOR, face au CEG Tokoin Wuiti', '92 38 30 50', '22 61 56 14', '2027-04-19', '2027-04-26', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00754', NULL, 'ST PAUL', 'Bd. Jean Paul II', '96 80 09 67', '92 60 51 67', '2027-04-19', '2027-04-26', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00755', NULL, 'HEDZRANAWOE', 'Avenu du Grand Seminaire non loin de la banque Atlantique', '96 80 09 27', '92 51 34 38', '2027-04-19', '2027-04-26', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00756', NULL, 'JMIMSHAK', 'Rue Tchamba 964, à 50m de la Base SATOM 01 BP : 1391 Hountigomé Lomé - Togo', '92 24 42 70', '22 61 30 50', '2027-04-19', '2027-04-26', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00757', NULL, 'KOUESSAN', 'En face du stade de Kégué', '96 80 10 01', '90 50 48 12', '2027-04-19', '2027-04-26', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00758', NULL, 'THERYA', 'Petit contournement, à 500m de la Foire internationale Togo 2000', '70 44 81 77', '96 80 09 92', '2027-04-19', '2027-04-26', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00759', NULL, 'FIDELIA', 'Bè-Kpota, Route d''Attiégou, près de l''hôtel "LE REFERENTIEL"', '96 80 09 18', '22 71 95 95', '2027-04-19', '2027-04-26', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00760', NULL, 'SARAH', '186 Bd MALFAKASSA , Face au centre de santé d''ADAKPAME 32 BP60', '70 42 69 02', '72 33 51 58', '2027-04-19', '2027-04-26', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00761', NULL, 'ADIDOGOME', 'Face au camp 2ème RI d''Adidogomé', '22 51 18 91', '91 05 78 21', '2027-04-19', '2027-04-26', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00762', NULL, 'SILOE', 'Carrefour Aflao Apédokoè Atigangomé', '90 80 26 39', '96 80 10 16', '2027-04-19', '2027-04-26', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00763', NULL, 'ACTUELLE', 'Route de Ségbé; Quartier Sagbado - Adidogomé', '90 61 46 44', '96 80 09 95', '2027-04-19', '2027-04-26', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00764', NULL, 'SEGBE', 'Ségbé qt Zanvi, près de l''EPP et du CEG Ségbé', '92 59 49 35', '79 30 07 29', '2027-04-19', '2027-04-26', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00765', NULL, 'WASTINE', 'Adidogome logoté, à 400m du carrefour logoté sur la route menant au quartier Lankouvi', '92 61 17 00', '22 51 81 19', '2027-04-19', '2027-04-26', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00766', NULL, 'DJIDJOLE', 'DJIDJOLE', '93 93 99 27', '22 25 65 12', '2027-04-19', '2027-04-26', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00767', NULL, 'ST JOSEPH', 'Bretelle BE KLIKAME', '22 25 74 65', '96 80 09 65', '2027-04-19', '2027-04-26', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00768', NULL, 'VIGUEUR', 'Rue 267, AGBALEPEDOGAN, Kilimandjaro', '70 44 81 96', '22 51 63 30', '2027-04-19', '2027-04-26', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00769', NULL, 'MILLENAIRE', 'Face réserve de la gendarmerie d''Agoè-Nyivé, sur la route de 50m à 300m du côté Nord', '70 21 31 97', NULL, '2027-04-19', '2027-04-26', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00770', NULL, 'DIEU DONNE', 'AGOE-TELESSOU NON LOIN DE LA STATION / CAP', '70 44 84 59', '79 98 33 33', '2027-04-19', '2027-04-26', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00771', NULL, 'OSSAN', 'Carrefour AVEDZI, face Ets LA LIMOUSINE', '70 40 44 25', NULL, '2027-04-19', '2027-04-26', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00772', NULL, 'APOLLON', 'Avédji, Face complexe scolaire Makafui - Non loin du carrefour des hirondelles', '93 50 42 55', '70 41 01 07', '2027-04-19', '2027-04-26', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00773', NULL, 'YESHUA', 'AGOE Vakpossito vers l''Ecole NDE, entre le CMS Mur et le CMS Maranatha', '98 77 21 53', '98 77 21 50', '2027-04-19', '2027-04-26', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00774', NULL, 'ST MICHEL', 'Située à Agoè-Nyivé entre la Brasserie BB et l''espace Télécom', '70 43 30 43', '22 51 70 22', '2027-04-19', '2027-04-26', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00775', NULL, 'CLEMENCE', 'Rte de la Cour d''Appel, entre l''Agence CEET Agoè et l''Ecole privée La Source', '70 19 35 35', '70 21 26 26', '2027-04-19', '2027-04-26', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00776', NULL, 'EL NOUR', 'AGOE - Alinka non loin du CMS Togblekopé', '97 79 93 74', NULL, '2027-04-19', '2027-04-26', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00777', NULL, 'TCHEP’SON', 'Face Terminal du Sahel (Togblékopé)', '70 42 94 41', '96 90 04 64', '2027-04-19', '2027-04-26', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00778', NULL, 'ASSURANCE', 'Adétikopé, National N°1, non loin du marché', '93 08 76 76', '96 82 76 76', '2027-04-19', '2027-04-26', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00779', NULL, 'LA CHARITE', 'A côté du CEG d''Agoè-Nyivé', '22 25 12 60', '90 65 21 90', '2027-04-19', '2027-04-26', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00780', NULL, 'EMMAÜS', 'Sur la route de Mission Tové à côté du bar Solidarité', '70 40 25 40', '96 80 09 12', '2027-04-19', '2027-04-26', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00781', NULL, 'SATIS', 'Agoè-Logopé face CEG Agoègnivé Ouest (Kossigan) sur la rue de 50m', '70 44 85 17', NULL, '2027-04-19', '2027-04-26', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00782', NULL, 'DAFEANNE', 'Agoè-sogbossito,Route reliant le contournement au camp GP,à 300m de l''espace de loisirs privilège plus.', '70 77 69 42', '92 62 44 44', '2027-04-19', '2027-04-26', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00783', NULL, 'ST PHILIPPE', 'SANGUERA, Rte Lomé - Kpalimé près de la Station service OANDO', '90 67 33 24', '99 99 80 04', '2027-04-19', '2027-04-26', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00784', NULL, 'MAWULOM', 'Agoè Nyivé quartier Athiémé Carrefour kponsé', '99 34 97 97', '70 17 87 87', '2027-04-19', '2027-04-26', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00785', NULL, 'ZOPOMAHE', 'ZOPOMAHE, sur la route Zossimé - Sanguera à côté de la salle des témoins de Jehovah', '96 28 34 10', '98 80 68 83', '2027-04-19', '2027-04-26', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00786', NULL, 'GRATITUDE', 'Agoè Legbassito Zovadjin non loin du carrefour Avinato', '92 18 94 85', NULL, '2027-04-19', '2027-04-26', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00787', NULL, 'LA NOUVELLE TULIPE', 'Rte de Mission - Tové; Près de la station CAP Agoè-Légbassito', '99 47 00 70', NULL, '2027-04-19', '2027-04-26', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00788', NULL, 'HYGEA', 'Face Lycée publique de Baguida sur la rte d''Afanoukopé', '93 33 99 66', '99 27 36 36', '2027-04-19', '2027-04-26', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00789', NULL, 'AVEPOZO', 'AVEPOZO Be Kome à côté de la place publique 04 BP: 353 Lomé - Togo', '93 01 73 51', '22 27 04 86', '2027-04-19', '2027-04-26', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00790', NULL, 'LA PATIENCE', 'DJAGBLE, A 300 mètres du CMS (Ayokléfé)', '70 05 23 39', '96 12 26 06', '2027-04-19', '2027-04-26', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00791', NULL, 'SAINT PIO', 'KLOBATEME, non loin du CMS Klobatèmé et près du complexe scolaire Le Bon Samaritain', '93 40 40 40', '96 86 86 86', '2027-04-19', '2027-04-26', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00792', NULL, 'SANTE', 'Près de NOPATO', '70 44 91 37', NULL, '2027-04-26', '2027-05-03', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00793', NULL, 'AKOFA', 'Av. Maman N’Danida Amoutivé', '22 21 00 97', '70 49 96 28', '2027-04-26', '2027-05-03', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00794', NULL, 'HANOUKOPE', 'Avenue de la Nouvelle Marche, Immeuble Radio Kanal FM', '70 49 96 63', '96 80 09 26', '2027-04-26', '2027-05-03', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00795', NULL, 'OLIVIERS', '01, Rue du Rotary club international angle Bd Felix Houphët-Boigny 08 BP 8480 Lomé 08 TOGO', '96 80 09 50', '22 27 04 34', '2027-04-26', '2027-05-03', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00796', NULL, 'BON SAMARITAIN', 'BE PA de SOUZA / Hôpital de BE', '22 21 45 30', '91 34 41 94', '2027-04-26', '2027-05-03', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00797', NULL, 'EMMANUEL', '637, Av. Duisburg Face MIVIP Kodjoviakopé face église catholique Christ Roi', '90 09 94 03', '22 21 30 98', '2027-04-26', '2027-05-03', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00798', NULL, 'JUSTINE', '291, Bd des Armées - Tokoin Habitat', '96 80 09 31', '22 21 00 01', '2027-04-26', '2027-05-03', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00799', NULL, 'BON SECOURS', 'Rue du Grand Collège du Plateau - Cassablanca', '70 45 76 74', '96 80 08 83', '2027-04-26', '2027-05-03', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00800', NULL, 'LIBERATION', 'Avenue Libération Prolongée', '96 80 09 35', '22 22 25 25', '2027-04-26', '2027-05-03', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00801', NULL, 'YEM-BLA', '258, Av. Akéï face à la Résidence', '90 88 98 72', '22 26 76 51', '2027-04-26', '2027-05-03', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00802', NULL, 'ISIS', 'Avenue Jean Paul II près des rails NUKAFU Gakpoto', '70 44 83 87', NULL, '2027-04-26', '2027-05-03', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00803', NULL, 'LA FRATERNITE', 'Hédzranawé près de la Clinique St Joseph', '96 80 09 19', '22 26 81 55', '2027-04-26', '2027-05-03', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00804', NULL, 'DEO GRATIAS', 'Rue Notre Dame de la Miséricorde KEGUE DINGBLE', '96 28 57 13', '96 80 08 93', '2027-04-26', '2027-05-03', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00805', NULL, 'BAH', 'Bd Zio, Face EPP Hédzranawé', '90 55 79 59', '22 26 03 20', '2027-04-26', '2027-05-03', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00806', NULL, 'CITRUS', 'Attiégou Carrefour DVA, Grand Contournement', '70 44 59 24', '96 80 09 03', '2027-04-26', '2027-05-03', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00807', NULL, 'MAWULE', '54 Bd de l''OTI Rond Point Gakpoto, Bè-Kpota', '70 45 91 86', NULL, '2027-04-26', '2027-05-03', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00808', NULL, 'MAËLYS', '1688, Bd Malfakassa - Bè Kpota en Face de NETADI', '70 44 86 79', '22 27 60 19', '2027-04-26', '2027-05-03', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00809', NULL, 'ELI-BERACA', 'Route d''Adidogomé, Immeuble SIKOVIC face bureau de poste', '99 91 13 42', '99 69 89 21', '2027-04-26', '2027-05-03', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00810', NULL, 'AURORE', 'LANKOUVI, non-loin de l''école La divine providence', '92 53 12 93', '71 00 75 75', '2027-04-26', '2027-05-03', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00811', NULL, 'LA REFERENCE', 'Route de Kpalimé, Adidogomé Assiyéyé, à côté du bar Madiba', '70 49 96 47', '96 80 09 96', '2027-04-26', '2027-05-03', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00812', NULL, 'BONTE', 'Route de SEGBE, Wonyomé-Adidogomé en face de la station Sanol', '22 50 74 31', '96 80 09 00', '2027-04-26', '2027-05-03', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00813', NULL, 'AZUR', 'Apédokoè-Gbomamé, rte d''Atigangomé, Carrefour Obéna, près de l''eglise Pentécôte', '90 49 44 56', '98 89 80 09', '2027-04-26', '2027-05-03', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00814', NULL, 'JAHNAP', 'A côté de l''EPP Gakli, Djidjolé-Gakli, immeuble Favo', '22 51 22 86', '96 80 09 29', '2027-04-26', '2027-05-03', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00815', NULL, 'LA CONFIANCE', 'Face GTA', '70 15 78 46', '91 01 33 28', '2027-04-26', '2027-05-03', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00816', NULL, 'GROUPE C', 'Agbalépédogan face Clinique la VICTOIRE non loin de l''EPP Groupe C', '92 33 49 76', '99 98 20 87', '2027-04-26', '2027-05-03', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00817', NULL, 'LUMIERE', 'AGBALEPEDOGAN - Lossossime près du Rond Point de l''Œuf', '70 43 15 49', NULL, '2027-04-26', '2027-05-03', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00818', NULL, 'DES ORCHIDEES', 'AGOE-TELESSOU, LEO 2000', '93 43 10 49', '99 01 03 74', '2027-04-26', '2027-05-03', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00819', NULL, 'LA VICTOIRE', 'Avédji Wessomé, sur le Bd Faure Gnassingbé (voie douane d''Adidogomé - Carf Limousine), après les rails.', '70 45 74 92', '99 11 35 35', '2027-04-26', '2027-05-03', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00820', NULL, 'SOLIDARITE', 'Rue Avédji Limousine, Près de l''UTB Totsi BP : 8919 Lomé - TOGO', '22 50 37 07', '96 80 09 76', '2027-04-26', '2027-05-03', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00821', NULL, 'ARC-EN-CIEL', 'Agoè-Télessou, Carrefour Margot 05 BP 670 lomé-TOGO', '70 42 50 00', '91 50 50 45', '2027-04-26', '2027-05-03', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00822', NULL, 'AGOE-NYIVE', 'A côté de l’Eglise Catholique d’Agoè-Nyivé', '91 61 02 62', '22 25 83 38', '2027-04-26', '2027-05-03', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00823', NULL, 'SHALOM', 'Agoè-Cacavéli, non loin de BKS. Sur Bd Faure GNASSINGBE', '93 58 78 23', '70 49 96 51', '2027-04-26', '2027-05-03', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00824', NULL, 'LE ROCHER', 'Agoè zongo, sur la route national N°1, près du terrain de jeu de golf', '92 30 06 56', NULL, '2027-04-26', '2027-05-03', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00825', NULL, 'ZILIDJI', 'Derrière le marche d''agoè zongo', '92 61 66 08', NULL, '2027-04-26', '2027-05-03', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00826', NULL, 'ELEMAWUSSI', 'Adétikopé, Médina, Nationale N°1, avant PIA (Plateforme Industrielle)', '92 34 06 80', '97 67 09 37', '2027-04-26', '2027-05-03', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00827', NULL, 'MAA-LA', 'Agoè Demakpoè à côté de AZ Batiment non loin de l''école la Référence', '90 10 60 92', '22 51 07 80', '2027-04-26', '2027-05-03', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00828', NULL, 'ESPACE VIE', 'AGOE Logopé non loin de place de Loisir BKS 2', '99 85 89 07', NULL, '2027-04-26', '2027-05-03', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00829', NULL, 'AUREOLE', 'Agoè Trokpossimé au carrefour camp GP à 50m de l''EPP du camp GP', '70 70 98 98', '96 89 96 96', '2027-04-26', '2027-05-03', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00830', NULL, 'SANGUERA', 'Près du lycée Sanguera', '70 42 80 80', '99 90 89 72', '2027-04-26', '2027-05-03', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00831', NULL, 'LA SHEKINA', 'AGOE-NYIVE Qt Atiomé carrefour Amadenta', '93 33 92 05', '96 40 17 17', '2027-04-26', '2027-05-03', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00832', NULL, 'SAG''BIBA', 'AGOE-Nanegbe à côté de la station T-Oil', '91 83 87 83', '22 55 73 17', '2027-04-26', '2027-05-03', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00833', NULL, 'A DIEU LA GLOIRE', 'Marché de Légbassito, à côté de la Poste, sur le grand contournement', '93 26 36 00', NULL, '2027-04-26', '2027-05-03', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00834', NULL, 'MAWUNYO', 'AGOE-Sogbossito, route de Mission TOVE en face de la station OANDO', '70 42 34 64', NULL, '2027-04-26', '2027-05-03', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00835', NULL, 'VERSEAU', 'Près de la maison Bateau Baguida', '90 01 90 29', '92 05 23 49', '2027-04-26', '2027-05-03', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00836', NULL, 'PRINCIPALE', 'Rte d’Aného Kpogan Yovo Kopé', '90 82 67 67', '99 98 66 66', '2027-04-26', '2027-05-03', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00837', NULL, 'SIKA', 'DJAGBLE, Hiheatro à 200m du complexe scolaire la Perseverance rte Akakope-Gbamakope', '92 62 06 51', '97 10 75 75', '2027-04-26', '2027-05-03', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00838', NULL, 'AJP-ABOLAVE', 'Djablé,sur la route d''abolavé, non loin de l''Institut Scolaire le Souverain', '90 41 34 02', '90 36 07 53', '2027-04-26', '2027-05-03', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00839', NULL, 'JEANNE D''ARC', 'STATION TOTAL MARINA BAY PLAGE BENIGLATO  BLV DU GRAND MARCHÉ  FACE MER', '90 86 40 51', '22 22 08 01', '2027-05-03', '2027-05-10', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00840', NULL, 'DE KPEHENOU', 'Boulevard Félix HOUPHOUET BOIGNY Lomé-Bè à côté de l''agence UTB de Bè,07 BP 12470 Lomé', '70 44 25 03', '96 80 09 34', '2027-05-03', '2027-05-10', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00841', NULL, 'MATTHIA', '1048, Avenue de la Libération', '96 80 10 07', '22 21 29 64', '2027-05-03', '2027-05-10', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00842', NULL, 'BEL AIR', 'PRES DE L''EEPT DE AFEGAME (PLAGE) ET DE SUPER RAMCO MARINA (ANCIEN GOYISCORE)', '22 21 03 21', '96 80 08 75', '2027-05-03', '2027-05-10', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00843', NULL, 'CHATEAU D''EAU', 'Av. Augustino de Souza, près du Château d’eau de BE', '71 33 88 88', '96 80 08 88', '2027-05-03', '2027-05-10', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00844', NULL, 'DE LA MARINA', 'sur la RN2,BD du Mono en face du poste frontière D''Aflao Kodjoviakopé', '91 01 96 91', '22 21 48 46', '2027-05-03', '2027-05-10', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00845', NULL, 'DE L''ESPERANCE', 'Av F.J. STRAUSS, Face Ecole Française Nyékonakpoè (Rue Adjololo)', '22 21 01 28', NULL, '2027-05-03', '2027-05-10', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00846', NULL, 'ROBERTSON', '607, Avenue François MITTERAND Nyékonakpoè', '22 22 28 41', NULL, '2027-05-03', '2027-05-10', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00847', NULL, 'GBOSSIME', '376, Boulevard de la Kara 08 B.P.: 80859 Lomé-TOGO', '92 47 61 21', '22 22 50 50', '2027-05-03', '2027-05-10', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00848', NULL, 'AMITIE', '72 Av. des Hydrocarbures (SOTED)', '70 25 62 57', '22 21 74 47', '2027-05-03', '2027-05-10', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00849', NULL, 'MADINA', 'WUITI en face de la cité de la CNSS à côté de UTB Novissi', '91 18 33 33', '99 99 78 58', '2027-05-03', '2027-05-10', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00850', NULL, 'LA PROSPERITE', 'Bd Eyadéma entre l''immeuble EDA OBA et la Direction Police Judiciaire (DPJ)', '70 44 86 96', '96 80 09 91', '2027-05-03', '2027-05-10', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00851', NULL, 'PEUPLE', 'Rue Santiagou, près du marché NUKAFU 06 BP 61217 Lomé 06', '22 61 37 29', '98 25 04 86', '2027-05-03', '2027-05-10', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00852', NULL, 'BA-AYETA', 'KEGUE, Zogbédji non loin de la station NRL( ancienne station Ouando)', '71 32 33 33', '97 72 69 69', '2027-05-03', '2027-05-10', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00853', NULL, 'ST PIERRE', 'Sagboville Hédzranawé. Boulevard Haho', '70 43 26 67', '22 26 19 73', '2027-05-03', '2027-05-10', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00854', NULL, 'NOTRE DAME', 'Rte de l''Aéroport entre la foire TOGO 2000 et l''Aéroport', '96 80 10 12', NULL, '2027-05-03', '2027-05-10', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00855', NULL, 'O GRAIN D''OR', 'Ahadji - Kpota, Rue Carrefour Zorrobar, Grand Contournement, Lomé', '71 90 11 66', '22 71 90 06', '2027-05-03', '2027-05-10', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00856', NULL, 'PH. 2000', 'BE KPOTA près du Marché Dzifa', '96 37 94 25', '22 70 85 87', '2027-05-03', '2027-05-10', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00857', NULL, 'BETHEL', 'ADIDOGOME Soviépé, bd du 30 Août, face OraBank et Banque Atlantique', '22 25 23 70', '91 86 29 87', '2027-05-03', '2027-05-10', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00858', NULL, 'DES ECOLES', 'Face Lycée Technique Adidogomé et près du CEG, Route de Kpalimé', '22 51 75 75', '96 80 09 14', '2027-05-03', '2027-05-10', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00859', NULL, 'EL-NISSI', 'Rte Lomé-Kpalimé, carrefour Apédokoè-Gbomamé à 200 m de la station total d''Apédokoè', '99 73 39 32', '70 17 97 08', '2027-05-03', '2027-05-10', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00860', NULL, 'HOSANNA', 'Carrefour Sagbado-Sémékonawo, en face de la station service SANOL', '92 53 50 00', '97 77 69 59', '2027-05-03', '2027-05-10', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00861', NULL, 'MAGNIFICAT', 'Adidogomé yokoè Agblégan, rue de la pampa à 100m du palais royal de Yokoè', '70 44 51 59', '93 29 07 37', '2027-05-03', '2027-05-10', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00862', NULL, 'GREENRX', 'Segbe dans l''immeuble Mabiz Plaza Non loin du Rond point Douane', '92 96 19 19', '22 55 61 88', '2027-05-03', '2027-05-10', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00863', NULL, 'EL SHADAÏ', 'Face Ecole Théologie ESTAO', '96 80 09 10', '22 51 44 25', '2027-05-03', '2027-05-10', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00864', NULL, 'MATHILDA', 'Route PATASSE - Lomégan - ODEF', '93 02 52 12', NULL, '2027-05-03', '2027-05-10', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00865', NULL, 'ENOULI', 'Derrière la gare routière d''Agbalepedogan 05 BP 633', '22 55 86 46', '93 63 29 29', '2027-05-03', '2027-05-10', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00866', NULL, 'LE GALIEN', 'Rue Pavée d''Adidoadin', '22 51 71 71', '96 80 09 21', '2027-05-03', '2027-05-10', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00867', NULL, 'DES ROSES', 'AGOE - Vakpossito, entreprise de l''Union, près de la station Zener', '70 42 37 72', '96 80 09 62', '2027-05-03', '2027-05-10', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00868', NULL, 'BETANIA', 'Rue Sito, Totsi-Glenkomé non loin de la salle des Témoins de Jéhovah', '96 80 10 11', '70 43 89 40', '2027-05-03', '2027-05-10', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00869', NULL, 'VOLONTAS DEI', 'Avédji, Carrefour "SUN CITY", face à l''ancien bar Sun City', '70 42 23 60', '91 21 25 97', '2027-05-03', '2027-05-10', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00870', NULL, 'EL-SHAMMAH', 'Sise à Amadahomé à côté de la Maison des Jeunes 04BP: 1004', '70 43 25 85', '22 25 88 42', '2027-05-03', '2027-05-10', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00871', NULL, 'LA GRACE', 'Près de l’Auberge Sahara avant la Station SUN AGIP Agoè', '90 56 16 81', '22 25 91 65', '2027-05-03', '2027-05-10', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00872', NULL, 'ST ESPRIT', 'Sur la bretelle Agoè-Nyivé Kégué, Face au CEG Agoè-Est', '70 40 29 06', NULL, '2027-05-03', '2027-05-10', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00873', NULL, 'N. DAME DE LOURDES', 'Carrefour Maison Blanche en allant à "Deux Lions" en face de STAM', '70 44 01 01', '96 80 10 19', '2027-05-03', '2027-05-10', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00874', NULL, 'LIDDY', 'AGOE-DIKAME, Bernard Copé après la station CAP en face du Camp de tir', '70 90 19 60', NULL, '2027-05-03', '2027-05-10', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00875', NULL, 'ZONGO', 'Togblékopé carrefour Hermann entre Orabank et la station Sanol Togblékopé', '70 49 96 55', '99 99 22 39', '2027-05-03', '2027-05-10', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00876', NULL, 'REGINA PACIS', 'ADETIKOPE, Rte National N°1 près du bar Sous l''Antenne', '70 45 98 58', '96 55 71 55', '2027-05-03', '2027-05-10', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00877', NULL, 'KOBOYO', 'DAVIE, rte de la Nationale No 1 avant le péage de Davié en face de la Station Sanol', '93 70 48 12', '93 70 34 78', '2027-05-03', '2027-05-10', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00878', NULL, 'EXCELLENCE', 'AGOE Démakpoé Voie CEDEAO', '22 50 24 47', '93 27 95 54', '2027-05-03', '2027-05-10', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00879', NULL, 'VITAS', 'Située à Agoè Assiyéyé du côté ouest', '22 25 63 43', NULL, '2027-05-03', '2027-05-10', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00880', NULL, 'ABRAHAM', 'AGOE - Logopé Kossigan', '92 25 99 83', '22 50 10 00', '2027-05-03', '2027-05-10', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00881', NULL, 'DENIS', 'AGOE Kové, Carrefour Kpogli', '93 08 46 40', '96 74 03 80', '2027-05-03', '2027-05-10', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00882', NULL, 'NELLY''S', 'Klémé Agokpanou, non loin du château d''eau, sur la voie de Ségbé à Sanguéra', '92 01 11 00', '99 90 90 80', '2027-05-03', '2027-05-10', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00883', NULL, 'GANFAT', 'AGOE DALIKO près du Carf EDEM (CAMP GP)', '22 55 08 15', '70 22 15 15', '2027-05-03', '2027-05-10', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00884', NULL, 'SAINT SYLVESTRE', 'Zanguéra,Quartier Sanyramé, non loin du rond-point Sanyramé', '93 51 51 98', NULL, '2027-05-03', '2027-05-10', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00885', NULL, 'M''BA', 'Agoè-Légbassito. Route de Mission Tové, 300 mètres après le marché de Légbassito', '70 27 81 81', '99 76 81 81', '2027-05-03', '2027-05-10', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00886', NULL, 'OBSERVANCE', 'SOGBOSSITO, en face de la station Total Energies à Côté du Camp BIR', '70 74 22 22', '22 50 48 60', '2027-05-03', '2027-05-10', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00887', NULL, 'EDEN', 'Route d''Aného, face Cité Baguida', '70 42 13 98', NULL, '2027-05-03', '2027-05-10', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00888', NULL, 'YMANI', 'AVEPOZO MAWUVI carrefour Ataya non loin du centre CROAD', '72 48 16 95', '96 08 01 21', '2027-05-03', '2027-05-10', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00889', NULL, 'LUMEN', 'DJAGBLE, En face de l’EPP (Plakomé)', '70 41 68 36', NULL, '2027-05-03', '2027-05-10', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00890', NULL, 'HELENE', 'Aveta face au marché d'' Aveta', '96 98 15 15', '92 66 09 08', '2027-05-03', '2027-05-10', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00891', NULL, 'BON PASTEUR', '44 Av. de la libération, en face de Brother Home', '91 43 44 84', '22 21 13 67', '2027-05-10', '2027-05-17', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00892', NULL, 'BOULEVARD', 'Bd. Du 13 Janv. Doulassamé', '90 89 28 49', '22 21 65 49', '2027-05-10', '2027-05-17', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00893', NULL, 'OCEANE', 'Rue HOULATA, perpendiculaire rue de l''OCAM, face Hôtel de la PAIX', '96 75 25 02', '22 22 62 77', '2027-05-10', '2027-05-17', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00894', NULL, 'ECLAIR', 'Rue Avenou, Bè Ahligo, dans le prolongement du Marché de Ahligo', '96 80 09 06', NULL, '2027-05-10', '2027-05-17', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00895', NULL, 'HORIZON', '165, Bd du 13 janvier Nyékonakpoè. Face Sapeurs-Pompiers à côté de l''immeuble A.AC.', '90 56 52 56', '22 20 42 42', '2027-05-10', '2027-05-17', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00896', NULL, 'AVE MARIA', 'Face ENSF (Ecole Nationale des Sages Femmes) près du CHU Tokoin', '71 47 50 50', '99 03 20 12', '2027-05-10', '2027-05-17', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00897', NULL, 'CAMPUS', 'ADEWI - Boulevard de la Kara à côté de UTB', '96 80 08 85', '93 38 08 84', '2027-05-10', '2027-05-17', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00898', NULL, 'FOREVER', '01 BP 4884 Lomé 1-TOGO-52 Avenue des Kondona, face Garage Central Administratif', '91 00 29 17', '22 26 11 77', '2027-05-10', '2027-05-17', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00899', NULL, 'N. DAME DE LA TRINITE', 'Sise au 20 boulevard de la Paix à Super Taco', '93 69 22 34', '98 46 50 88', '2027-05-10', '2027-05-17', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00900', NULL, 'BIEN ÊTRE', '100, bd du haho, hedzranawoe, à côté de la station d''essence total', '70 54 29 07', '22 26 45 16', '2027-05-10', '2027-05-17', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00901', NULL, 'KELEGOUGAN', 'AGOE-Kelegougan,Voie du contournement, à 100m de la station TOTAL Kelegougan et du bar Obrigado', '92 95 38 38', '99 78 23 23', '2027-05-10', '2027-05-17', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00902', NULL, 'SANTA MADONNA', 'Kégué, face maison Kader Coubadja & Eglise catholique Ste Thèrèse', '70 01 03 03', '96 68 03 03', '2027-05-10', '2027-05-17', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00903', NULL, 'DES LILAS', '123HDN, 07 Route de Kégué Boulevard Jean Paul II prolongé', '96 16 55 89', '93 48 88 12', '2027-05-10', '2027-05-17', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00904', NULL, 'RAOUDHA', 'Située au 4495 Boulevard Zio Hédzranawoe, derrière TOGO 2000', '91 61 33 32', '70 51 66 21', '2027-05-10', '2027-05-17', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00905', NULL, 'LA RUCHE', 'Attiégou derrière la clôture de l’aéroport voie menant au Grand Contournement, non loin de l’école les Savoirs', '91 54 16 16', '99 41 52 52', '2027-05-10', '2027-05-17', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00906', NULL, 'LA MISERICORDE', 'BE-KPOTA à 300M de NISSAN, A côté de la Station MRS', '96 80 09 45', NULL, '2027-05-10', '2027-05-17', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00907', NULL, 'SEPOPO', 'ADAKPAME grand contournement, rond point Sawleto non loin de la station Somayaf', '70 34 65 65', '79 50 80 41', '2027-05-10', '2027-05-17', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00908', NULL, 'CHRIST-ROI', 'Kagomé', '97 77 12 31', '22 27 46 66', '2027-05-10', '2027-05-17', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00909', NULL, 'LA CITE', 'Boulevard du 30 Août - BP 8461 - LOME - TOGO', '99 08 15 35', '22 25 01 25', '2027-05-10', '2027-05-17', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00910', NULL, 'EPIPHANIA', 'Rue de La Pampa, Carrefour AGBEMADON, ADIDOGOME', '70 40 10 52', '96 80 10 04', '2027-05-10', '2027-05-17', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00911', NULL, 'BESDA', 'Route de Kpalimé , Adidogomé Aménopé 04 BP : 604 Lomé - TOGO', '70 42 68 25', '22 51 05 29', '2027-05-10', '2027-05-17', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00912', NULL, 'CONSEIL', 'Carrefour du CEG Sagbado Logoté', '93 10 92 92', '96 80 21 37', '2027-05-10', '2027-05-17', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00913', NULL, 'DODJI', 'Ségbé Akato, immeuble Akato plage non loin de l''Eglise Catholique d''Akato', '70 29 16 77', '97 74 28 36', '2027-05-10', '2027-05-17', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00914', NULL, 'POINT E', '506, rue 129 Aflao Gakli (Kiniti Gomè), à Djidjolé dans le von de la pharmacie Djidjolé', '90 37 45 96', '22 51 91 71', '2027-05-10', '2027-05-17', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00915', NULL, 'DE LA NATION', 'Face ancien Marché TOTSI', '96 80 09 47', '22 25 99 65', '2027-05-10', '2027-05-17', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00916', NULL, 'VERTE', 'Face Ecole du Parti Klikamé', '91 98 50 17', '22 25 03 26', '2027-05-10', '2027-05-17', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00917', NULL, 'DELALI', 'En face de l''hôpital de Cacavéli à 100m entre la Cour d''Appel et le marché de Cacavéli', '93 64 53 72', '99 29 13 13', '2027-05-10', '2027-05-17', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00918', NULL, 'LAUS DEO', 'Rte de Léo 2OOO, adidoadin carrefour adrounkpé', '93 00 65 75', '22 25 15 05', '2027-05-10', '2027-05-17', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00919', NULL, 'VITAFLORE', 'Agoè Vakpossito à 100 m de la station de service T-oil Agoè Vakpossito', '70 40 22 86', '96 80 09 83', '2027-05-10', '2027-05-17', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00920', NULL, 'MAÏNA', 'Quartier AVEDJI, non loin de Hôpital Source de Vie, à 500m du Carrefour Y', '70 43 65 34', '96 80 10 15', '2027-05-10', '2027-05-17', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00921', NULL, 'ADOUNI', 'Vakpossito-Logogomé, près du carrefour AISED', '70 39 39 39', '97 08 79 79', '2027-05-10', '2027-05-17', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00922', NULL, 'IRIS', 'Amadahomé, Imm. Havon, A 500m de la station CAP, Rue 50m à coté des Casses Auto', '91 68 48 04', '99 98 00 70', '2027-05-10', '2027-05-17', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00923', NULL, 'ADONAÏ', 'Face Hôtel la Plantation à Agoè-Nyivé', '22 50 04 05', NULL, '2027-05-10', '2027-05-17', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00924', NULL, 'SALA HOUBEIDA', 'Agoè Kelegougan (Koffi Panou, Carrefour O''queens)', '91 91 15 35', NULL, '2027-05-10', '2027-05-17', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00925', NULL, 'NABINE', 'Sise à Agoè Anomé dit Plateau (Route du Bar Plateau)', '93 36 26 26', '99 01 77 77', '2027-05-10', '2027-05-17', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00926', NULL, 'TAKOE', 'Avant la station CAP ESSO de Zongo (côté opposé)', '91 55 18 04', '96 80 09 77', '2027-05-10', '2027-05-17', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00927', NULL, 'EL NOUR', 'AGOE - Alinka non loin du CMS Togblekopé', '97 79 93 74', NULL, '2027-05-10', '2027-05-17', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00928', NULL, 'AMEN', 'Marché Adétikopé, près de l''Eglise Catholique Christ-Roi', '90 88 55 88', '97 18 02 02', '2027-05-10', '2027-05-17', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00929', NULL, 'LA MAIN DE DIEU', 'AGOE ASSIYEYE non loin de l''église des Assemblées de Dieu (Temple Galilée)', '93 40 21 21', NULL, '2027-05-10', '2027-05-17', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00930', NULL, 'ALTA', 'AGOE Anonkui Route Mission Tové en face du Centre Culturel Loyola', '22 25 94 47', '70 08 46 46', '2027-05-10', '2027-05-17', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00931', NULL, 'DIVINA GRACIA', 'Quartier Agoè-Fiovi Carrefour Bafana-Bafana', '93 83 91 00', '96 80 10 21', '2027-05-10', '2027-05-17', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00932', NULL, 'LA BARAKA', 'Agoè LOGOPE, non loin de l''ECOLE LA BRUYERE A PROXIMITE DU CAMP GP', '90 17 49 28', '70 41 44 13', '2027-05-10', '2027-05-17', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00933', NULL, 'EVA', 'SANGUERA, Klikamé, Non loin du T-OIL', '92 16 32 32', NULL, '2027-05-10', '2027-05-17', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00934', NULL, 'EL-SALI', 'Rte Lomé-Kpalimé, Aflao Apédokoè Gbomamé, à 50 m de la quaincaillerie MACO', '97 53 44 44', '70 12 44 44', '2027-05-10', '2027-05-17', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00935', NULL, 'ZOSSIME', 'AGOE - Zossimé, près du marché', '22 55 43 52', '70 46 26 64', '2027-05-10', '2027-05-17', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00936', NULL, 'LA NOUVELLE TULIPE', 'Rte de Mission - Tové; Près de la station CAP Agoè-Légbassito', '99 47 00 70', NULL, '2027-05-10', '2027-05-17', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00937', NULL, 'TRIOMPHE', 'Quartier Bokpokor,Route contournement,300m de carrefour kpala', '93 25 80 36', '91 00 11 91', '2027-05-10', '2027-05-17', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00938', NULL, 'LE DESTIN', 'A côté de l''Agence ECOBANK de Baguida', '70 41 15 41', NULL, '2027-05-10', '2027-05-17', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00939', NULL, 'VERONIQUE', 'Avépozo en face de l''école nationale de gendarmerie D''Avépozo', '92 03 40 40', '96 68 53 53', '2027-05-10', '2027-05-17', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00940', NULL, 'STE MARIE', 'DJAGBLE, Non loin du marché d’Avéta (Adja Adoté-kopé)', '92 85 97 94', '22 60 46 97', '2027-05-10', '2027-05-17', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00941', NULL, 'SAINT PIO', 'KLOBATEME, non loin du CMS Klobatèmé et près du complexe scolaire Le Bon Samaritain', '93 40 40 40', '96 86 86 86', '2027-05-10', '2027-05-17', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00942', NULL, '3EME ARRONDISSEMENT', 'Bd. du 13 Janvier, près de l''Immeuble FIATA', '96 32 97 71', '22 21 52 27', '2027-05-17', '2027-05-24', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00943', NULL, 'ETOILES', '10 Av. Nouvelle Marche', '96 27 05 05', '22 21 88 47', '2027-05-17', '2027-05-24', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00944', NULL, 'AMESSIAME', 'Marché de Bè', '96 32 97 60', '70 49 96 29', '2027-05-17', '2027-05-24', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00945', NULL, 'BIOVA', 'Bd. Houphët-Boigny', '70 23 19 23', '22 34 50 93', '2027-05-17', '2027-05-24', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00946', NULL, 'APOTRES', '49, Bd Moboutou Sese Seko, Akodésséwa, non loin du Centre de Formation CAMA', '70 45 38 05', NULL, '2027-05-17', '2027-05-24', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00947', NULL, 'DE LA MAIRIE', '39, Avenue Nicolas Grunitzky Nyekonakpoe', '91 03 21 21', '22 21 26 39', '2027-05-17', '2027-05-24', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00948', NULL, 'ADJOLOLO', '1319, Rue de la Charité proche du CMS de Nyekonakpoe', '70 49 95 00', '97 93 86 59', '2027-05-17', '2027-05-24', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00949', NULL, 'SOURCE DE VIE', 'Face Collège Protestant Tokoin Lomé', '22 20 27 59', '90 88 25 82', '2027-05-17', '2027-05-24', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00950', NULL, 'ST KISITO', 'Bd. de la Kara près du Bar TAMTAM', '22 21 99 63', '96 80 09 64', '2027-05-17', '2027-05-24', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00951', NULL, 'AGBEGNIGAN', 'Tokoin Ramco - Gbadago, Av. de la Libération, près du PRÊT À MANGER', '70 20 00 00', '96 77 33 33', '2027-05-17', '2027-05-24', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00952', NULL, 'UNIVERS SANTE', 'Bd. GNASSINGBE Eyadéma, Cité OUA face à l''entrée du CHU-CAMPUS', '93 88 83 31', '22 61 81 43', '2027-05-17', '2027-05-24', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00953', NULL, 'LA PROVIDENCE', 'Bd. Jean Paul II', '91 14 88 88', '99 76 96 96', '2027-05-17', '2027-05-24', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00954', NULL, 'DE L''AEROPORT', 'Rte de l’Aéroport SITO', '96 51 59 74', '22 26 21 22', '2027-05-17', '2027-05-24', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00955', NULL, 'INTERNATIONALE', 'Sise Marché de Hédzranawoé "Assiyéyé", Boulevard du Haho', '22 26 89 94', '71 00 09 09', '2027-05-17', '2027-05-24', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00956', NULL, 'APOTHEKA', 'Face siège Fédération Togolaise de Football, route de Kegué', '22 61 57 75', '70 44 33 33', '2027-05-17', '2027-05-24', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00957', NULL, 'KLOKPE', 'Derrière la Foire Togo 2000', '96 80 10 03', '90 53 60 52', '2027-05-17', '2027-05-24', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00958', NULL, 'UNION', 'Bd Malfakassa, face crèmerie BAMUDAS - BE KPOTA', '96 32 97 26', '22 27 71 64', '2027-05-17', '2027-05-24', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00959', NULL, 'LE PROGRES', 'Grd contournement, face EPPL Universelle, non loin de la Gendarmerie d''AHADZI-Kpota', '70 45 86 55', '96 80 10 00', '2027-05-17', '2027-05-24', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00960', NULL, 'ADIDOGOME', 'Face au camp 2ème RI d''Adidogomé', '22 51 18 91', '91 05 78 21', '2027-05-17', '2027-05-24', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00961', NULL, 'SILOE', 'Carrefour Aflao Apédokoè Atigangomé', '90 80 26 39', '96 80 10 16', '2027-05-17', '2027-05-24', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00962', NULL, 'ACTUELLE', 'Route de Ségbé; Quartier Sagbado - Adidogomé', '90 61 46 44', '96 80 09 95', '2027-05-17', '2027-05-24', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00963', NULL, 'SEGBE', 'Ségbé qt Zanvi, près de l''EPP et du CEG Ségbé', '92 59 49 35', '79 30 07 29', '2027-05-17', '2027-05-24', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00964', NULL, 'WASTINE', 'Adidogome logoté, à 400m du carrefour logoté sur la route menant au quartier Lankouvi', '92 61 17 00', '22 51 81 19', '2027-05-17', '2027-05-24', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00965', NULL, 'DJIDJOLE', 'DJIDJOLE', '93 93 99 27', '22 25 65 12', '2027-05-17', '2027-05-24', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00966', NULL, 'ST JOSEPH', 'Bretelle BE KLIKAME', '22 25 74 65', '96 80 09 65', '2027-05-17', '2027-05-24', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00967', NULL, 'VIGUEUR', 'Rue 267, AGBALEPEDOGAN, Kilimandjaro', '70 44 81 96', '22 51 63 30', '2027-05-17', '2027-05-24', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00968', NULL, 'MILLENAIRE', 'Face réserve de la gendarmerie d''Agoè-Nyivé, sur la route de 50m à 300m du côté Nord', '70 21 31 97', NULL, '2027-05-17', '2027-05-24', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00969', NULL, 'DIEU DONNE', 'AGOE-TELESSOU NON LOIN DE LA STATION / CAP', '70 44 84 59', '79 98 33 33', '2027-05-17', '2027-05-24', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00970', NULL, 'OSSAN', 'Carrefour AVEDZI, face Ets LA LIMOUSINE', '70 40 44 25', NULL, '2027-05-17', '2027-05-24', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00971', NULL, 'APOLLON', 'Avédji, Face complexe scolaire Makafui - Non loin du carrefour des hirondelles', '93 50 42 55', '70 41 01 07', '2027-05-17', '2027-05-24', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00972', NULL, 'YESHUA', 'AGOE Vakpossito vers l''Ecole NDE, entre le CMS Mur et le CMS Maranatha', '98 77 21 53', '98 77 21 50', '2027-05-17', '2027-05-24', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00973', NULL, 'ST MICHEL', 'Située à Agoè-Nyivé entre la Brasserie BB et l''espace Télécom', '70 43 30 43', '22 51 70 22', '2027-05-17', '2027-05-24', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00974', NULL, 'CLEMENCE', 'Rte de la Cour d''Appel, entre l''Agence CEET Agoè et l''Ecole privée La Source', '70 19 35 35', '70 21 26 26', '2027-05-17', '2027-05-24', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00975', NULL, 'TCHEP’SON', 'Face Terminal du Sahel (Togblékopé)', '70 42 94 41', '96 90 04 64', '2027-05-17', '2027-05-24', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00976', NULL, 'LE ROCHER', 'Agoè zongo, sur la route national N°1, près du terrain de jeu de golf', '92 30 06 56', NULL, '2027-05-17', '2027-05-24', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00977', NULL, 'ASSURANCE', 'Adétikopé, National N°1, non loin du marché', '93 08 76 76', '96 82 76 76', '2027-05-17', '2027-05-24', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00978', NULL, 'LA CHARITE', 'A côté du CEG d''Agoè-Nyivé', '22 25 12 60', '90 65 21 90', '2027-05-17', '2027-05-24', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00979', NULL, 'EMMAÜS', 'Sur la route de Mission Tové à côté du bar Solidarité', '70 40 25 40', '96 80 09 12', '2027-05-17', '2027-05-24', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00980', NULL, 'SATIS', 'Agoè-Logopé face CEG Agoègnivé Ouest (Kossigan) sur la rue de 50m', '70 44 85 17', NULL, '2027-05-17', '2027-05-24', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00981', NULL, 'DAFEANNE', 'Agoè-sogbossito,Route reliant le contournement au camp GP,à 300m de l''espace de loisirs privilège plus.', '70 77 69 42', '92 62 44 44', '2027-05-17', '2027-05-24', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00982', NULL, 'ST PHILIPPE', 'SANGUERA, Rte Lomé - Kpalimé près de la Station service OANDO', '90 67 33 24', '99 99 80 04', '2027-05-17', '2027-05-24', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00983', NULL, 'MAWULOM', 'Agoè Nyivé quartier Athiémé Carrefour kponsé', '99 34 97 97', '70 17 87 87', '2027-05-17', '2027-05-24', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00984', NULL, 'ZOPOMAHE', 'ZOPOMAHE, sur la route Zossimé - Sanguera à côté de la salle des témoins de Jehovah', '96 28 34 10', '98 80 68 83', '2027-05-17', '2027-05-24', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00985', NULL, 'MAWUNYO', 'AGOE-Sogbossito, route de Mission TOVE en face de la station OANDO', '70 42 34 64', NULL, '2027-05-17', '2027-05-24', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00986', NULL, 'GRATITUDE', 'Agoè Legbassito Zovadjin non loin du carrefour Avinato', '92 18 94 85', NULL, '2027-05-17', '2027-05-24', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00987', NULL, 'BAGUIDA', 'Face CMS de Baguida', '70 42 47 77', NULL, '2027-05-17', '2027-05-24', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00988', NULL, 'FLAMME D’AMOUR', 'Qt. Bobole kope / Kpogan Non Loin du cimétière Zogbedjimonou de Kpogan', '70 45 70 14', NULL, '2027-05-17', '2027-05-24', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00989', NULL, 'LA PATIENCE', 'DJAGBLE, A 300 mètres du CMS (Ayokléfé)', '70 05 23 39', '96 12 26 06', '2027-05-17', '2027-05-24', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00990', NULL, 'SIKA', 'DJAGBLE, Hiheatro à 200m du complexe scolaire la Perseverance rte Akakope-Gbamakope', '92 62 06 51', '97 10 75 75', '2027-05-17', '2027-05-24', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00991', NULL, 'STE RITA', 'Route pavée, Doulassamé - Face Hôtel SANA', '96 80 09 70', '72 43 49 39', '2027-05-24', '2027-05-31', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00992', NULL, 'CENTRE', 'ASSIVITO, face WATT', '91 03 83 83', '22 21 83 30', '2027-05-24', '2027-05-31', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00993', NULL, 'BON SAMARITAIN', 'BE PA de SOUZA / Hôpital de BE', '22 21 45 30', '91 34 41 94', '2027-05-24', '2027-05-31', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00994', NULL, 'L''OCAM', 'Rue de l''ENTENTE', '92 85 99 55', '22 21 62 05', '2027-05-24', '2027-05-31', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00995', NULL, 'EMMANUEL', '637, Av. Duisburg Face MIVIP Kodjoviakopé face église catholique Christ Roi', '90 09 94 03', '22 21 30 98', '2027-05-24', '2027-05-31', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00996', NULL, 'HOPITAL', 'Face Hôpital CHU-Tokoin', '22 20 08 08', '79 69 08 08', '2027-05-24', '2027-05-31', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00997', NULL, 'BON SECOURS', 'Rue du Grand Collège du Plateau - Cassablanca', '70 45 76 74', '96 80 08 83', '2027-05-24', '2027-05-31', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00998', NULL, 'LIBERATION', 'Avenue Libération Prolongée', '96 80 09 35', '22 22 25 25', '2027-05-24', '2027-05-31', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-00999', NULL, 'LE JOURDAIN', 'Boulevard Léopold Sédar SENGHOR, face au CEG Tokoin Wuiti', '92 38 30 50', '22 61 56 14', '2027-05-24', '2027-05-31', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01000', NULL, 'ST PAUL', 'Bd. Jean Paul II', '96 80 09 67', '92 60 51 67', '2027-05-24', '2027-05-31', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01001', NULL, 'HEDZRANAWOE', 'Avenu du Grand Seminaire non loin de la banque Atlantique', '96 80 09 27', '92 51 34 38', '2027-05-24', '2027-05-31', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01002', NULL, 'JMIMSHAK', 'Rue Tchamba 964, à 50m de la Base SATOM 01 BP : 1391 Hountigomé Lomé - Togo', '92 24 42 70', '22 61 30 50', '2027-05-24', '2027-05-31', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01003', NULL, 'KOUESSAN', 'En face du stade de Kégué', '96 80 10 01', '90 50 48 12', '2027-05-24', '2027-05-31', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01004', NULL, 'THERYA', 'Petit contournement, à 500m de la Foire internationale Togo 2000', '70 44 81 77', '96 80 09 92', '2027-05-24', '2027-05-31', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01005', NULL, 'FIDELIA', 'Bè-Kpota, Route d''Attiégou, près de l''hôtel "LE REFERENTIEL"', '96 80 09 18', '22 71 95 95', '2027-05-24', '2027-05-31', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01006', NULL, 'SARAH', '186 Bd MALFAKASSA , Face au centre de santé d''ADAKPAME 32 BP60', '70 42 69 02', '72 33 51 58', '2027-05-24', '2027-05-31', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01007', NULL, 'ELI-BERACA', 'Route d''Adidogomé, Immeuble SIKOVIC face bureau de poste', '99 91 13 42', '99 69 89 21', '2027-05-24', '2027-05-31', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01008', NULL, 'AURORE', 'LANKOUVI, non-loin de l''école La divine providence', '92 53 12 93', '71 00 75 75', '2027-05-24', '2027-05-31', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01009', NULL, 'LA REFERENCE', 'Route de Kpalimé, Adidogomé Assiyéyé, à côté du bar Madiba', '70 49 96 47', '96 80 09 96', '2027-05-24', '2027-05-31', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01010', NULL, 'BONTE', 'Route de SEGBE, Wonyomé-Adidogomé en face de la station Sanol', '22 50 74 31', '96 80 09 00', '2027-05-24', '2027-05-31', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01011', NULL, 'AZUR', 'Apédokoè-Gbomamé, rte d''Atigangomé, Carrefour Obéna, près de l''eglise Pentécôte', '90 49 44 56', '98 89 80 09', '2027-05-24', '2027-05-31', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01012', NULL, 'JAHNAP', 'A côté de l''EPP Gakli, Djidjolé-Gakli, immeuble Favo', '22 51 22 86', '96 80 09 29', '2027-05-24', '2027-05-31', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01013', NULL, 'LA CONFIANCE', 'Face GTA', '70 15 78 46', '91 01 33 28', '2027-05-24', '2027-05-31', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01014', NULL, 'GROUPE C', 'Agbalépédogan face Clinique la VICTOIRE non loin de l''EPP Groupe C', '92 33 49 76', '99 98 20 87', '2027-05-24', '2027-05-31', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01015', NULL, 'LUMIERE', 'AGBALEPEDOGAN - Lossossime près du Rond Point de l''Œuf', '70 43 15 49', NULL, '2027-05-24', '2027-05-31', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01016', NULL, 'DES ORCHIDEES', 'AGOE-TELESSOU, LEO 2000', '93 43 10 49', '99 01 03 74', '2027-05-24', '2027-05-31', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01017', NULL, 'LA VICTOIRE', 'Avédji Wessomé, sur le Bd Faure Gnassingbé (voie douane d''Adidogomé - Carf Limousine), après les rails.', '70 45 74 92', '99 11 35 35', '2027-05-24', '2027-05-31', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01018', NULL, 'SOLIDARITE', 'Rue Avédji Limousine, Près de l''UTB Totsi BP : 8919 Lomé - TOGO', '22 50 37 07', '96 80 09 76', '2027-05-24', '2027-05-31', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01019', NULL, 'ARC-EN-CIEL', 'Agoè-Télessou, Carrefour Margot 05 BP 670 lomé-TOGO', '70 42 50 00', '91 50 50 45', '2027-05-24', '2027-05-31', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01020', NULL, 'AGOE-NYIVE', 'A côté de l’Eglise Catholique d’Agoè-Nyivé', '91 61 02 62', '22 25 83 38', '2027-05-24', '2027-05-31', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01021', NULL, 'SHALOM', 'Agoè-Cacavéli, non loin de BKS. Sur Bd Faure GNASSINGBE', '93 58 78 23', '70 49 96 51', '2027-05-24', '2027-05-31', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01022', NULL, 'ZILIDJI', 'Derrière le marche d''agoè zongo', '92 61 66 08', NULL, '2027-05-24', '2027-05-31', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01023', NULL, 'LIDDY', 'AGOE-DIKAME, Bernard Copé après la station CAP en face du Camp de tir', '70 90 19 60', NULL, '2027-05-24', '2027-05-31', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01024', NULL, 'ELEMAWUSSI', 'Adétikopé, Médina, Nationale N°1, avant PIA (Plateforme Industrielle)', '92 34 06 80', '97 67 09 37', '2027-05-24', '2027-05-31', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01025', NULL, 'KOBOYO', 'DAVIE, rte de la Nationale No 1 avant le péage de Davié en face de la Station Sanol', '93 70 48 12', '93 70 34 78', '2027-05-24', '2027-05-31', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01026', NULL, 'MAA-LA', 'Agoè Demakpoè à côté de AZ Batiment non loin de l''école la Référence', '90 10 60 92', '22 51 07 80', '2027-05-24', '2027-05-31', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01027', NULL, 'ESPACE VIE', 'AGOE Logopé non loin de place de Loisir BKS 2', '99 85 89 07', NULL, '2027-05-24', '2027-05-31', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01028', NULL, 'AUREOLE', 'Agoè Trokpossimé au carrefour camp GP à 50m de l''EPP du camp GP', '70 70 98 98', '96 89 96 96', '2027-05-24', '2027-05-31', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01029', NULL, 'SANGUERA', 'Près du lycée Sanguera', '70 42 80 80', '99 90 89 72', '2027-05-24', '2027-05-31', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01030', NULL, 'LA SHEKINA', 'AGOE-NYIVE Qt Atiomé carrefour Amadenta', '93 33 92 05', '96 40 17 17', '2027-05-24', '2027-05-31', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01031', NULL, 'SAG''BIBA', 'AGOE-Nanegbe à côté de la station T-Oil', '91 83 87 83', '22 55 73 17', '2027-05-24', '2027-05-31', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01032', NULL, 'OBSERVANCE', 'SOGBOSSITO, en face de la station Total Energies à Côté du Camp BIR', '70 74 22 22', '22 50 48 60', '2027-05-24', '2027-05-31', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01033', NULL, 'A DIEU LA GLOIRE', 'Marché de Légbassito, à côté de la Poste, sur le grand contournement', '93 26 36 00', NULL, '2027-05-24', '2027-05-31', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01034', NULL, 'HYGEA', 'Face Lycée publique de Baguida sur la rte d''Afanoukopé', '93 33 99 66', '99 27 36 36', '2027-05-24', '2027-05-31', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01035', NULL, 'AVEPOZO', 'AVEPOZO Be Kome à côté de la place publique 04 BP: 353 Lomé - Togo', '93 01 73 51', '22 27 04 86', '2027-05-24', '2027-05-31', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01036', NULL, 'HELENE', 'Aveta face au marché d'' Aveta', '96 98 15 15', '92 66 09 08', '2027-05-24', '2027-05-31', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01037', NULL, 'AJP-ABOLAVE', 'Djablé,sur la route d''abolavé, non loin de l''Institut Scolaire le Souverain', '90 41 34 02', '90 36 07 53', '2027-05-24', '2027-05-31', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01038', NULL, 'JEANNE D''ARC', 'STATION TOTAL MARINA BAY PLAGE BENIGLATO  BLV DU GRAND MARCHÉ  FACE MER', '90 86 40 51', '22 22 08 01', '2027-05-31', '2027-06-07', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01039', NULL, 'DE KPEHENOU', 'Boulevard Félix HOUPHOUET BOIGNY Lomé-Bè à côté de l''agence UTB de Bè,07 BP 12470 Lomé', '70 44 25 03', '96 80 09 34', '2027-05-31', '2027-06-07', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01040', NULL, 'MATTHIA', '1048, Avenue de la Libération', '96 80 10 07', '22 21 29 64', '2027-05-31', '2027-06-07', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01041', NULL, 'CRISTAL', 'Face EPP BE-AKLASSOU, BOULEVARD (Bd) Felix H.BOIGNY', '22 20 90 91', '70 44 40 18', '2027-05-31', '2027-06-07', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01042', NULL, 'PORT', 'Face Hôtel Sarakawa', '70 41 54 53', '22 27 61 88', '2027-05-31', '2027-06-07', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01043', NULL, 'KODJOVIAKOPE', 'Avenue Duisbourg', '22 21 89 90', '22 20 44 71', '2027-05-31', '2027-06-07', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01044', NULL, 'ROBERTSON', '607, Avenue François MITTERAND Nyékonakpoè', '22 22 28 41', NULL, '2027-05-31', '2027-06-07', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01045', NULL, 'GBOSSIME', '376, Boulevard de la Kara 08 B.P.: 80859 Lomé-TOGO', '92 47 61 21', '22 22 50 50', '2027-05-31', '2027-06-07', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01046', NULL, 'AMITIE', '72 Av. des Hydrocarbures (SOTED)', '70 25 62 57', '22 21 74 47', '2027-05-31', '2027-06-07', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01047', NULL, 'YEM-BLA', '258, Av. Akéï face à la Résidence', '90 88 98 72', '22 26 76 51', '2027-05-31', '2027-06-07', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01048', NULL, 'ISIS', 'Avenue Jean Paul II près des rails NUKAFU Gakpoto', '70 44 83 87', NULL, '2027-05-31', '2027-06-07', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01049', NULL, 'LA FRATERNITE', 'Hédzranawé près de la Clinique St Joseph', '96 80 09 19', '22 26 81 55', '2027-05-31', '2027-06-07', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01050', NULL, 'DEO GRATIAS', 'Rue Notre Dame de la Miséricorde KEGUE DINGBLE', '96 28 57 13', '96 80 08 93', '2027-05-31', '2027-06-07', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01051', NULL, 'BAH', 'Bd Zio, Face EPP Hédzranawé', '90 55 79 59', '22 26 03 20', '2027-05-31', '2027-06-07', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01052', NULL, 'CITRUS', 'Attiégou Carrefour DVA, Grand Contournement', '70 44 59 24', '96 80 09 03', '2027-05-31', '2027-06-07', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01053', NULL, 'MAWULE', '54 Bd de l''OTI Rond Point Gakpoto, Bè-Kpota', '70 45 91 86', NULL, '2027-05-31', '2027-06-07', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01054', NULL, 'MAËLYS', '1688, Bd Malfakassa - Bè Kpota en Face de NETADI', '70 44 86 79', '22 27 60 19', '2027-05-31', '2027-06-07', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01055', NULL, 'BETHEL', 'ADIDOGOME Soviépé, bd du 30 Août, face OraBank et Banque Atlantique', '22 25 23 70', '91 86 29 87', '2027-05-31', '2027-06-07', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01056', NULL, 'DES ECOLES', 'Face Lycée Technique Adidogomé et près du CEG, Route de Kpalimé', '22 51 75 75', '96 80 09 14', '2027-05-31', '2027-06-07', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01057', NULL, 'EL-NISSI', 'Rte Lomé-Kpalimé, carrefour Apédokoè-Gbomamé à 200 m de la station total d''Apédokoè', '99 73 39 32', '70 17 97 08', '2027-05-31', '2027-06-07', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01058', NULL, 'HOSANNA', 'Carrefour Sagbado-Sémékonawo, en face de la station service SANOL', '92 53 50 00', '97 77 69 59', '2027-05-31', '2027-06-07', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01059', NULL, 'MAGNIFICAT', 'Adidogomé yokoè Agblégan, rue de la pampa à 100m du palais royal de Yokoè', '70 44 51 59', '93 29 07 37', '2027-05-31', '2027-06-07', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01060', NULL, 'GREENRX', 'Segbe dans l''immeuble Mabiz Plaza Non loin du Rond point Douane', '92 96 19 19', '22 55 61 88', '2027-05-31', '2027-06-07', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01061', NULL, 'EL SHADAÏ', 'Face Ecole Théologie ESTAO', '96 80 09 10', '22 51 44 25', '2027-05-31', '2027-06-07', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01062', NULL, 'MATHILDA', 'Route PATASSE - Lomégan - ODEF', '93 02 52 12', NULL, '2027-05-31', '2027-06-07', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01063', NULL, 'ENOULI', 'Derrière la gare routière d''Agbalepedogan 05 BP 633', '22 55 86 46', '93 63 29 29', '2027-05-31', '2027-06-07', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01064', NULL, 'LE GALIEN', 'Rue Pavée d''Adidoadin', '22 51 71 71', '96 80 09 21', '2027-05-31', '2027-06-07', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01065', NULL, 'DES ROSES', 'AGOE - Vakpossito, entreprise de l''Union, près de la station Zener', '70 42 37 72', '96 80 09 62', '2027-05-31', '2027-06-07', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01066', NULL, 'BETANIA', 'Rue Sito, Totsi-Glenkomé non loin de la salle des Témoins de Jéhovah', '96 80 10 11', '70 43 89 40', '2027-05-31', '2027-06-07', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01067', NULL, 'VOLONTAS DEI', 'Avédji, Carrefour "SUN CITY", face à l''ancien bar Sun City', '70 42 23 60', '91 21 25 97', '2027-05-31', '2027-06-07', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01068', NULL, 'EL-SHAMMAH', 'Sise à Amadahomé à côté de la Maison des Jeunes 04BP: 1004', '70 43 25 85', '22 25 88 42', '2027-05-31', '2027-06-07', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01069', NULL, 'LA GRACE', 'Près de l’Auberge Sahara avant la Station SUN AGIP Agoè', '90 56 16 81', '22 25 91 65', '2027-05-31', '2027-06-07', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01070', NULL, 'ST ESPRIT', 'Sur la bretelle Agoè-Nyivé Kégué, Face au CEG Agoè-Est', '70 40 29 06', NULL, '2027-05-31', '2027-06-07', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01071', NULL, 'N. DAME DE LOURDES', 'Carrefour Maison Blanche en allant à "Deux Lions" en face de STAM', '70 44 01 01', '96 80 10 19', '2027-05-31', '2027-06-07', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01072', NULL, 'TAKOE', 'Avant la station CAP ESSO de Zongo (côté opposé)', '91 55 18 04', '96 80 09 77', '2027-05-31', '2027-06-07', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01073', NULL, 'ZONGO', 'Togblékopé carrefour Hermann entre Orabank et la station Sanol Togblékopé', '70 49 96 55', '99 99 22 39', '2027-05-31', '2027-06-07', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01074', NULL, 'REGINA PACIS', 'ADETIKOPE, Rte National N°1 près du bar Sous l''Antenne', '70 45 98 58', '96 55 71 55', '2027-05-31', '2027-06-07', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01075', NULL, 'EXCELLENCE', 'AGOE Démakpoé Voie CEDEAO', '22 50 24 47', '93 27 95 54', '2027-05-31', '2027-06-07', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01076', NULL, 'VITAS', 'Située à Agoè Assiyéyé du côté ouest', '22 25 63 43', NULL, '2027-05-31', '2027-06-07', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01077', NULL, 'ABRAHAM', 'AGOE - Logopé Kossigan', '92 25 99 83', '22 50 10 00', '2027-05-31', '2027-06-07', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01078', NULL, 'DENIS', 'AGOE Kové, Carrefour Kpogli', '93 08 46 40', '96 74 03 80', '2027-05-31', '2027-06-07', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01079', NULL, 'NELLY''S', 'Klémé Agokpanou, non loin du château d''eau, sur la voie de Ségbé à Sanguéra', '92 01 11 00', '99 90 90 80', '2027-05-31', '2027-06-07', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01080', NULL, 'GANFAT', 'AGOE DALIKO près du Carf EDEM (CAMP GP)', '22 55 08 15', '70 22 15 15', '2027-05-31', '2027-06-07', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01081', NULL, 'SAINT SYLVESTRE', 'Zanguéra,Quartier Sanyramé, non loin du rond-point Sanyramé', '93 51 51 98', NULL, '2027-05-31', '2027-06-07', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01082', NULL, 'TRIOMPHE', 'Quartier Bokpokor,Route contournement,300m de carrefour kpala', '93 25 80 36', '91 00 11 91', '2027-05-31', '2027-06-07', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01083', NULL, 'M''BA', 'Agoè-Légbassito. Route de Mission Tové, 300 mètres après le marché de Légbassito', '70 27 81 81', '99 76 81 81', '2027-05-31', '2027-06-07', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01084', NULL, 'VERSEAU', 'Près de la maison Bateau Baguida', '90 01 90 29', '92 05 23 49', '2027-05-31', '2027-06-07', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01085', NULL, 'PRINCIPALE', 'Rte d’Aného Kpogan Yovo Kopé', '90 82 67 67', '99 98 66 66', '2027-05-31', '2027-06-07', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01086', NULL, 'LUMEN', 'DJAGBLE, En face de l’EPP (Plakomé)', '70 41 68 36', NULL, '2027-05-31', '2027-06-07', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01087', NULL, 'STE MARIE', 'DJAGBLE, Non loin du marché d’Avéta (Adja Adoté-kopé)', '92 85 97 94', '22 60 46 97', '2027-05-31', '2027-06-07', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01088', NULL, 'SANTE', 'Près de NOPATO', '70 44 91 37', NULL, '2027-06-07', '2027-06-14', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01089', NULL, 'AKOFA', 'Av. Maman N’Danida Amoutivé', '22 21 00 97', '70 49 96 28', '2027-06-07', '2027-06-14', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01090', NULL, 'HANOUKOPE', 'Avenue de la Nouvelle Marche, Immeuble Radio Kanal FM', '70 49 96 63', '96 80 09 26', '2027-06-07', '2027-06-14', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01091', NULL, 'OLIVIERS', '01, Rue du Rotary club international angle Bd Felix Houphët-Boigny 08 BP 8480 Lomé 08 TOGO', '96 80 09 50', '22 27 04 34', '2027-06-07', '2027-06-14', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01092', NULL, 'OCEANE', 'Rue HOULATA, perpendiculaire rue de l''OCAM, face Hôtel de la PAIX', '96 75 25 02', '22 22 62 77', '2027-06-07', '2027-06-14', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01093', NULL, 'DE LA MARINA', 'sur la RN2,BD du Mono en face du poste frontière D''Aflao Kodjoviakopé', '91 01 96 91', '22 21 48 46', '2027-06-07', '2027-06-14', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01094', NULL, 'HORIZON', '165, Bd du 13 janvier Nyékonakpoè. Face Sapeurs-Pompiers à côté de l''immeuble A.AC.', '90 56 52 56', '22 20 42 42', '2027-06-07', '2027-06-14', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01095', NULL, 'JUSTINE', '291, Bd des Armées - Tokoin Habitat', '96 80 09 31', '22 21 00 01', '2027-06-07', '2027-06-14', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01096', NULL, 'CAMPUS', 'ADEWI - Boulevard de la Kara à côté de UTB', '96 80 08 85', '93 38 08 84', '2027-06-07', '2027-06-14', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01097', NULL, 'MADINA', 'WUITI en face de la cité de la CNSS à côté de UTB Novissi', '91 18 33 33', '99 99 78 58', '2027-06-07', '2027-06-14', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01098', NULL, 'LA PROSPERITE', 'Bd Eyadéma entre l''immeuble EDA OBA et la Direction Police Judiciaire (DPJ)', '70 44 86 96', '96 80 09 91', '2027-06-07', '2027-06-14', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01099', NULL, 'PEUPLE', 'Rue Santiagou, près du marché NUKAFU 06 BP 61217 Lomé 06', '22 61 37 29', '98 25 04 86', '2027-06-07', '2027-06-14', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01100', NULL, 'BA-AYETA', 'KEGUE, Zogbédji non loin de la station NRL( ancienne station Ouando)', '71 32 33 33', '97 72 69 69', '2027-06-07', '2027-06-14', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01101', NULL, 'ST PIERRE', 'Sagboville Hédzranawé. Boulevard Haho', '70 43 26 67', '22 26 19 73', '2027-06-07', '2027-06-14', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01102', NULL, 'NOTRE DAME', 'Rte de l''Aéroport entre la foire TOGO 2000 et l''Aéroport', '96 80 10 12', NULL, '2027-06-07', '2027-06-14', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01103', NULL, 'O GRAIN D''OR', 'Ahadji - Kpota, Rue Carrefour Zorrobar, Grand Contournement, Lomé', '71 90 11 66', '22 71 90 06', '2027-06-07', '2027-06-14', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01104', NULL, 'PH. 2000', 'BE KPOTA près du Marché Dzifa', '96 37 94 25', '22 70 85 87', '2027-06-07', '2027-06-14', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01105', NULL, 'LA CITE', 'Boulevard du 30 Août - BP 8461 - LOME - TOGO', '99 08 15 35', '22 25 01 25', '2027-06-07', '2027-06-14', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01106', NULL, 'EPIPHANIA', 'Rue de La Pampa, Carrefour AGBEMADON, ADIDOGOME', '70 40 10 52', '96 80 10 04', '2027-06-07', '2027-06-14', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01107', NULL, 'BESDA', 'Route de Kpalimé , Adidogomé Aménopé 04 BP : 604 Lomé - TOGO', '70 42 68 25', '22 51 05 29', '2027-06-07', '2027-06-14', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01108', NULL, 'CONSEIL', 'Carrefour du CEG Sagbado Logoté', '93 10 92 92', '96 80 21 37', '2027-06-07', '2027-06-14', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01109', NULL, 'DODJI', 'Ségbé Akato, immeuble Akato plage non loin de l''Eglise Catholique d''Akato', '70 29 16 77', '97 74 28 36', '2027-06-07', '2027-06-14', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01110', NULL, 'POINT E', '506, rue 129 Aflao Gakli (Kiniti Gomè), à Djidjolé dans le von de la pharmacie Djidjolé', '90 37 45 96', '22 51 91 71', '2027-06-07', '2027-06-14', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01111', NULL, 'DE LA NATION', 'Face ancien Marché TOTSI', '96 80 09 47', '22 25 99 65', '2027-06-07', '2027-06-14', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01112', NULL, 'VERTE', 'Face Ecole du Parti Klikamé', '91 98 50 17', '22 25 03 26', '2027-06-07', '2027-06-14', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01113', NULL, 'DELALI', 'En face de l''hôpital de Cacavéli à 100m entre la Cour d''Appel et le marché de Cacavéli', '93 64 53 72', '99 29 13 13', '2027-06-07', '2027-06-14', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01114', NULL, 'LAUS DEO', 'Rte de Léo 2OOO, adidoadin carrefour adrounkpé', '93 00 65 75', '22 25 15 05', '2027-06-07', '2027-06-14', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01115', NULL, 'VITAFLORE', 'Agoè Vakpossito à 100 m de la station de service T-oil Agoè Vakpossito', '70 40 22 86', '96 80 09 83', '2027-06-07', '2027-06-14', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01116', NULL, 'MAÏNA', 'Quartier AVEDJI, non loin de Hôpital Source de Vie, à 500m du Carrefour Y', '70 43 65 34', '96 80 10 15', '2027-06-07', '2027-06-14', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01117', NULL, 'ADOUNI', 'Vakpossito-Logogomé, près du carrefour AISED', '70 39 39 39', '97 08 79 79', '2027-06-07', '2027-06-14', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01118', NULL, 'IRIS', 'Amadahomé, Imm. Havon, A 500m de la station CAP, Rue 50m à coté des Casses Auto', '91 68 48 04', '99 98 00 70', '2027-06-07', '2027-06-14', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01119', NULL, 'ADONAÏ', 'Face Hôtel la Plantation à Agoè-Nyivé', '22 50 04 05', NULL, '2027-06-07', '2027-06-14', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01120', NULL, 'SALA HOUBEIDA', 'Agoè Kelegougan (Koffi Panou, Carrefour O''queens)', '91 91 15 35', NULL, '2027-06-07', '2027-06-14', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01121', NULL, 'NABINE', 'Sise à Agoè Anomé dit Plateau (Route du Bar Plateau)', '93 36 26 26', '99 01 77 77', '2027-06-07', '2027-06-14', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01122', NULL, 'EL NOUR', 'AGOE - Alinka non loin du CMS Togblekopé', '97 79 93 74', NULL, '2027-06-07', '2027-06-14', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01123', NULL, 'TCHEP’SON', 'Face Terminal du Sahel (Togblékopé)', '70 42 94 41', '96 90 04 64', '2027-06-07', '2027-06-14', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01124', NULL, 'AMEN', 'Marché Adétikopé, près de l''Eglise Catholique Christ-Roi', '90 88 55 88', '97 18 02 02', '2027-06-07', '2027-06-14', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01125', NULL, 'LA MAIN DE DIEU', 'AGOE ASSIYEYE non loin de l''église des Assemblées de Dieu (Temple Galilée)', '93 40 21 21', NULL, '2027-06-07', '2027-06-14', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01126', NULL, 'ALTA', 'AGOE Anonkui Route Mission Tové en face du Centre Culturel Loyola', '22 25 94 47', '70 08 46 46', '2027-06-07', '2027-06-14', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01127', NULL, 'DIVINA GRACIA', 'Quartier Agoè-Fiovi Carrefour Bafana-Bafana', '93 83 91 00', '96 80 10 21', '2027-06-07', '2027-06-14', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01128', NULL, 'LA BARAKA', 'Agoè LOGOPE, non loin de l''ECOLE LA BRUYERE A PROXIMITE DU CAMP GP', '90 17 49 28', '70 41 44 13', '2027-06-07', '2027-06-14', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01129', NULL, 'EVA', 'SANGUERA, Klikamé, Non loin du T-OIL', '92 16 32 32', NULL, '2027-06-07', '2027-06-14', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01130', NULL, 'EL-SALI', 'Rte Lomé-Kpalimé, Aflao Apédokoè Gbomamé, à 50 m de la quaincaillerie MACO', '97 53 44 44', '70 12 44 44', '2027-06-07', '2027-06-14', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01131', NULL, 'ZOSSIME', 'AGOE - Zossimé, près du marché', '22 55 43 52', '70 46 26 64', '2027-06-07', '2027-06-14', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01132', NULL, 'GRATITUDE', 'Agoè Legbassito Zovadjin non loin du carrefour Avinato', '92 18 94 85', NULL, '2027-06-07', '2027-06-14', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01133', NULL, 'LA NOUVELLE TULIPE', 'Rte de Mission - Tové; Près de la station CAP Agoè-Légbassito', '99 47 00 70', NULL, '2027-06-07', '2027-06-14', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01134', NULL, 'EDEN', 'Route d''Aného, face Cité Baguida', '70 42 13 98', NULL, '2027-06-07', '2027-06-14', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01135', NULL, 'YMANI', 'AVEPOZO MAWUVI carrefour Ataya non loin du centre CROAD', '72 48 16 95', '96 08 01 21', '2027-06-07', '2027-06-14', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01136', NULL, 'LA PATIENCE', 'DJAGBLE, A 300 mètres du CMS (Ayokléfé)', '70 05 23 39', '96 12 26 06', '2027-06-07', '2027-06-14', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01137', NULL, 'SAINT PIO', 'KLOBATEME, non loin du CMS Klobatèmé et près du complexe scolaire Le Bon Samaritain', '93 40 40 40', '96 86 86 86', '2027-06-07', '2027-06-14', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01138', NULL, 'BOULEVARD', 'Bd. Du 13 Janv. Doulassamé', '90 89 28 49', '22 21 65 49', '2027-06-14', '2027-06-21', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01139', NULL, 'BEL AIR', 'PRES DE L''EEPT DE AFEGAME (PLAGE) ET DE SUPER RAMCO MARINA (ANCIEN GOYISCORE)', '22 21 03 21', '96 80 08 75', '2027-06-14', '2027-06-21', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01140', NULL, 'CHATEAU D''EAU', 'Av. Augustino de Souza, près du Château d’eau de BE', '71 33 88 88', '96 80 08 88', '2027-06-14', '2027-06-21', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01141', NULL, 'APOTRES', '49, Bd Moboutou Sese Seko, Akodésséwa, non loin du Centre de Formation CAMA', '70 45 38 05', NULL, '2027-06-14', '2027-06-21', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01142', NULL, 'DE L''ESPERANCE', 'Av F.J. STRAUSS, Face Ecole Française Nyékonakpoè (Rue Adjololo)', '22 21 01 28', NULL, '2027-06-14', '2027-06-21', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01143', NULL, 'SOURCE DE VIE', 'Face Collège Protestant Tokoin Lomé', '22 20 27 59', '90 88 25 82', '2027-06-14', '2027-06-21', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01144', NULL, 'ST KISITO', 'Bd. de la Kara près du Bar TAMTAM', '22 21 99 63', '96 80 09 64', '2027-06-14', '2027-06-21', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01145', NULL, 'AGBEGNIGAN', 'Tokoin Ramco - Gbadago, Av. de la Libération, près du PRÊT À MANGER', '70 20 00 00', '96 77 33 33', '2027-06-14', '2027-06-21', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01146', NULL, 'FOREVER', '01 BP 4884 Lomé 1-TOGO-52 Avenue des Kondona, face Garage Central Administratif', '91 00 29 17', '22 26 11 77', '2027-06-14', '2027-06-21', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01147', NULL, 'N. DAME DE LA TRINITE', 'Sise au 20 boulevard de la Paix à Super Taco', '93 69 22 34', '98 46 50 88', '2027-06-14', '2027-06-21', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01148', NULL, 'BIEN ÊTRE', '100, bd du haho, hedzranawoe, à côté de la station d''essence total', '70 54 29 07', '22 26 45 16', '2027-06-14', '2027-06-21', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01149', NULL, 'KELEGOUGAN', 'AGOE-Kelegougan,Voie du contournement, à 100m de la station TOTAL Kelegougan et du bar Obrigado', '92 95 38 38', '99 78 23 23', '2027-06-14', '2027-06-21', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01150', NULL, 'SANTA MADONNA', 'Kégué, face maison Kader Coubadja & Eglise catholique Ste Thèrèse', '70 01 03 03', '96 68 03 03', '2027-06-14', '2027-06-21', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01151', NULL, 'DES LILAS', '123HDN, 07 Route de Kégué Boulevard Jean Paul II prolongé', '96 16 55 89', '93 48 88 12', '2027-06-14', '2027-06-21', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01152', NULL, 'RAOUDHA', 'Située au 4495 Boulevard Zio Hédzranawoe, derrière TOGO 2000', '91 61 33 32', '70 51 66 21', '2027-06-14', '2027-06-21', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01153', NULL, 'LA RUCHE', 'Attiégou derrière la clôture de l’aéroport voie menant au Grand Contournement, non loin de l’école les Savoirs', '91 54 16 16', '99 41 52 52', '2027-06-14', '2027-06-21', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01154', NULL, 'LA MISERICORDE', 'BE-KPOTA à 300M de NISSAN, A côté de la Station MRS', '96 80 09 45', NULL, '2027-06-14', '2027-06-21', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01155', NULL, 'SEPOPO', 'ADAKPAME grand contournement, rond point Sawleto non loin de la station Somayaf', '70 34 65 65', '79 50 80 41', '2027-06-14', '2027-06-21', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01156', NULL, 'CHRIST-ROI', 'Kagomé', '97 77 12 31', '22 27 46 66', '2027-06-14', '2027-06-21', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01157', NULL, 'ADIDOGOME', 'Face au camp 2ème RI d''Adidogomé', '22 51 18 91', '91 05 78 21', '2027-06-14', '2027-06-21', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01158', NULL, 'SILOE', 'Carrefour Aflao Apédokoè Atigangomé', '90 80 26 39', '96 80 10 16', '2027-06-14', '2027-06-21', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01159', NULL, 'ACTUELLE', 'Route de Ségbé; Quartier Sagbado - Adidogomé', '90 61 46 44', '96 80 09 95', '2027-06-14', '2027-06-21', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01160', NULL, 'SEGBE', 'Ségbé qt Zanvi, près de l''EPP et du CEG Ségbé', '92 59 49 35', '79 30 07 29', '2027-06-14', '2027-06-21', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01161', NULL, 'WASTINE', 'Adidogome logoté, à 400m du carrefour logoté sur la route menant au quartier Lankouvi', '92 61 17 00', '22 51 81 19', '2027-06-14', '2027-06-21', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01162', NULL, 'DJIDJOLE', 'DJIDJOLE', '93 93 99 27', '22 25 65 12', '2027-06-14', '2027-06-21', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01163', NULL, 'ST JOSEPH', 'Bretelle BE KLIKAME', '22 25 74 65', '96 80 09 65', '2027-06-14', '2027-06-21', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01164', NULL, 'VIGUEUR', 'Rue 267, AGBALEPEDOGAN, Kilimandjaro', '70 44 81 96', '22 51 63 30', '2027-06-14', '2027-06-21', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01165', NULL, 'MILLENAIRE', 'Face réserve de la gendarmerie d''Agoè-Nyivé, sur la route de 50m à 300m du côté Nord', '70 21 31 97', NULL, '2027-06-14', '2027-06-21', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01166', NULL, 'DIEU DONNE', 'AGOE-TELESSOU NON LOIN DE LA STATION / CAP', '70 44 84 59', '79 98 33 33', '2027-06-14', '2027-06-21', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01167', NULL, 'OSSAN', 'Carrefour AVEDZI, face Ets LA LIMOUSINE', '70 40 44 25', NULL, '2027-06-14', '2027-06-21', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01168', NULL, 'APOLLON', 'Avédji, Face complexe scolaire Makafui - Non loin du carrefour des hirondelles', '93 50 42 55', '70 41 01 07', '2027-06-14', '2027-06-21', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01169', NULL, 'YESHUA', 'AGOE Vakpossito vers l''Ecole NDE, entre le CMS Mur et le CMS Maranatha', '98 77 21 53', '98 77 21 50', '2027-06-14', '2027-06-21', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01170', NULL, 'ST MICHEL', 'Située à Agoè-Nyivé entre la Brasserie BB et l''espace Télécom', '70 43 30 43', '22 51 70 22', '2027-06-14', '2027-06-21', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01171', NULL, 'CLEMENCE', 'Rte de la Cour d''Appel, entre l''Agence CEET Agoè et l''Ecole privée La Source', '70 19 35 35', '70 21 26 26', '2027-06-14', '2027-06-21', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01172', NULL, 'LE ROCHER', 'Agoè zongo, sur la route national N°1, près du terrain de jeu de golf', '92 30 06 56', NULL, '2027-06-14', '2027-06-21', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01173', NULL, 'ZILIDJI', 'Derrière le marche d''agoè zongo', '92 61 66 08', NULL, '2027-06-14', '2027-06-21', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01174', NULL, 'ASSURANCE', 'Adétikopé, National N°1, non loin du marché', '93 08 76 76', '96 82 76 76', '2027-06-14', '2027-06-21', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01175', NULL, 'KOBOYO', 'DAVIE, rte de la Nationale No 1 avant le péage de Davié en face de la Station Sanol', '93 70 48 12', '93 70 34 78', '2027-06-14', '2027-06-21', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01176', NULL, 'LA CHARITE', 'A côté du CEG d''Agoè-Nyivé', '22 25 12 60', '90 65 21 90', '2027-06-14', '2027-06-21', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01177', NULL, 'EMMAÜS', 'Sur la route de Mission Tové à côté du bar Solidarité', '70 40 25 40', '96 80 09 12', '2027-06-14', '2027-06-21', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01178', NULL, 'SATIS', 'Agoè-Logopé face CEG Agoègnivé Ouest (Kossigan) sur la rue de 50m', '70 44 85 17', NULL, '2027-06-14', '2027-06-21', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01179', NULL, 'DAFEANNE', 'Agoè-sogbossito,Route reliant le contournement au camp GP,à 300m de l''espace de loisirs privilège plus.', '70 77 69 42', '92 62 44 44', '2027-06-14', '2027-06-21', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01180', NULL, 'ST PHILIPPE', 'SANGUERA, Rte Lomé - Kpalimé près de la Station service OANDO', '90 67 33 24', '99 99 80 04', '2027-06-14', '2027-06-21', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01181', NULL, 'MAWULOM', 'Agoè Nyivé quartier Athiémé Carrefour kponsé', '99 34 97 97', '70 17 87 87', '2027-06-14', '2027-06-21', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01182', NULL, 'ZOPOMAHE', 'ZOPOMAHE, sur la route Zossimé - Sanguera à côté de la salle des témoins de Jehovah', '96 28 34 10', '98 80 68 83', '2027-06-14', '2027-06-21', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01183', NULL, 'A DIEU LA GLOIRE', 'Marché de Légbassito, à côté de la Poste, sur le grand contournement', '93 26 36 00', NULL, '2027-06-14', '2027-06-21', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01184', NULL, 'MAWUNYO', 'AGOE-Sogbossito, route de Mission TOVE en face de la station OANDO', '70 42 34 64', NULL, '2027-06-14', '2027-06-21', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01185', NULL, 'LE DESTIN', 'A côté de l''Agence ECOBANK de Baguida', '70 41 15 41', NULL, '2027-06-14', '2027-06-21', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01186', NULL, 'VERONIQUE', 'Avépozo en face de l''école nationale de gendarmerie D''Avépozo', '92 03 40 40', '96 68 53 53', '2027-06-14', '2027-06-21', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01187', NULL, 'SIKA', 'DJAGBLE, Hiheatro à 200m du complexe scolaire la Perseverance rte Akakope-Gbamakope', '92 62 06 51', '97 10 75 75', '2027-06-14', '2027-06-21', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01188', NULL, 'AJP-ABOLAVE', 'Djablé,sur la route d''abolavé, non loin de l''Institut Scolaire le Souverain', '90 41 34 02', '90 36 07 53', '2027-06-14', '2027-06-21', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01189', NULL, 'BON PASTEUR', '44 Av. de la libération, en face de Brother Home', '91 43 44 84', '22 21 13 67', '2027-06-21', '2027-06-28', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01190', NULL, '3EME ARRONDISSEMENT', 'Bd. du 13 Janvier, près de l''Immeuble FIATA', '96 32 97 71', '22 21 52 27', '2027-06-21', '2027-06-28', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01191', NULL, 'AMESSIAME', 'Marché de Bè', '96 32 97 60', '70 49 96 29', '2027-06-21', '2027-06-28', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01192', NULL, 'ECLAIR', 'Rue Avenou, Bè Ahligo, dans le prolongement du Marché de Ahligo', '96 80 09 06', NULL, '2027-06-21', '2027-06-28', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01193', NULL, 'DE LA MAIRIE', '39, Avenue Nicolas Grunitzky Nyekonakpoe', '91 03 21 21', '22 21 26 39', '2027-06-21', '2027-06-28', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01194', NULL, 'EMMANUEL', '637, Av. Duisburg Face MIVIP Kodjoviakopé face église catholique Christ Roi', '90 09 94 03', '22 21 30 98', '2027-06-21', '2027-06-28', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01195', NULL, 'AVE MARIA', 'Face ENSF (Ecole Nationale des Sages Femmes) près du CHU Tokoin', '71 47 50 50', '99 03 20 12', '2027-06-21', '2027-06-28', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01196', NULL, 'BON SECOURS', 'Rue du Grand Collège du Plateau - Cassablanca', '70 45 76 74', '96 80 08 83', '2027-06-21', '2027-06-28', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01197', NULL, 'LIBERATION', 'Avenue Libération Prolongée', '96 80 09 35', '22 22 25 25', '2027-06-21', '2027-06-28', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01198', NULL, 'UNIVERS SANTE', 'Bd. GNASSINGBE Eyadéma, Cité OUA face à l''entrée du CHU-CAMPUS', '93 88 83 31', '22 61 81 43', '2027-06-21', '2027-06-28', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01199', NULL, 'LA PROVIDENCE', 'Bd. Jean Paul II', '91 14 88 88', '99 76 96 96', '2027-06-21', '2027-06-28', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01200', NULL, 'DE L''AEROPORT', 'Rte de l’Aéroport SITO', '96 51 59 74', '22 26 21 22', '2027-06-21', '2027-06-28', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01201', NULL, 'INTERNATIONALE', 'Sise Marché de Hédzranawoé "Assiyéyé", Boulevard du Haho', '22 26 89 94', '71 00 09 09', '2027-06-21', '2027-06-28', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01202', NULL, 'APOTHEKA', 'Face siège Fédération Togolaise de Football, route de Kegué', '22 61 57 75', '70 44 33 33', '2027-06-21', '2027-06-28', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01203', NULL, 'KLOKPE', 'Derrière la Foire Togo 2000', '96 80 10 03', '90 53 60 52', '2027-06-21', '2027-06-28', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01204', NULL, 'UNION', 'Bd Malfakassa, face crèmerie BAMUDAS - BE KPOTA', '96 32 97 26', '22 27 71 64', '2027-06-21', '2027-06-28', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01205', NULL, 'LE PROGRES', 'Grd contournement, face EPPL Universelle, non loin de la Gendarmerie d''AHADZI-Kpota', '70 45 86 55', '96 80 10 00', '2027-06-21', '2027-06-28', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01206', NULL, 'ELI-BERACA', 'Route d''Adidogomé, Immeuble SIKOVIC face bureau de poste', '99 91 13 42', '99 69 89 21', '2027-06-21', '2027-06-28', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01207', NULL, 'AURORE', 'LANKOUVI, non-loin de l''école La divine providence', '92 53 12 93', '71 00 75 75', '2027-06-21', '2027-06-28', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01208', NULL, 'LA REFERENCE', 'Route de Kpalimé, Adidogomé Assiyéyé, à côté du bar Madiba', '70 49 96 47', '96 80 09 96', '2027-06-21', '2027-06-28', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01209', NULL, 'BONTE', 'Route de SEGBE, Wonyomé-Adidogomé en face de la station Sanol', '22 50 74 31', '96 80 09 00', '2027-06-21', '2027-06-28', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01210', NULL, 'AZUR', 'Apédokoè-Gbomamé, rte d''Atigangomé, Carrefour Obéna, près de l''eglise Pentécôte', '90 49 44 56', '98 89 80 09', '2027-06-21', '2027-06-28', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01211', NULL, 'JAHNAP', 'A côté de l''EPP Gakli, Djidjolé-Gakli, immeuble Favo', '22 51 22 86', '96 80 09 29', '2027-06-21', '2027-06-28', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01212', NULL, 'LA CONFIANCE', 'Face GTA', '70 15 78 46', '91 01 33 28', '2027-06-21', '2027-06-28', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01213', NULL, 'GROUPE C', 'Agbalépédogan face Clinique la VICTOIRE non loin de l''EPP Groupe C', '92 33 49 76', '99 98 20 87', '2027-06-21', '2027-06-28', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01214', NULL, 'LUMIERE', 'AGBALEPEDOGAN - Lossossime près du Rond Point de l''Œuf', '70 43 15 49', NULL, '2027-06-21', '2027-06-28', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01215', NULL, 'DES ORCHIDEES', 'AGOE-TELESSOU, LEO 2000', '93 43 10 49', '99 01 03 74', '2027-06-21', '2027-06-28', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01216', NULL, 'LA VICTOIRE', 'Avédji Wessomé, sur le Bd Faure Gnassingbé (voie douane d''Adidogomé - Carf Limousine), après les rails.', '70 45 74 92', '99 11 35 35', '2027-06-21', '2027-06-28', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01217', NULL, 'SOLIDARITE', 'Rue Avédji Limousine, Près de l''UTB Totsi BP : 8919 Lomé - TOGO', '22 50 37 07', '96 80 09 76', '2027-06-21', '2027-06-28', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01218', NULL, 'ARC-EN-CIEL', 'Agoè-Télessou, Carrefour Margot 05 BP 670 lomé-TOGO', '70 42 50 00', '91 50 50 45', '2027-06-21', '2027-06-28', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01219', NULL, 'AGOE-NYIVE', 'A côté de l’Eglise Catholique d’Agoè-Nyivé', '91 61 02 62', '22 25 83 38', '2027-06-21', '2027-06-28', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01220', NULL, 'SHALOM', 'Agoè-Cacavéli, non loin de BKS. Sur Bd Faure GNASSINGBE', '93 58 78 23', '70 49 96 51', '2027-06-21', '2027-06-28', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01221', NULL, 'LIDDY', 'AGOE-DIKAME, Bernard Copé après la station CAP en face du Camp de tir', '70 90 19 60', NULL, '2027-06-21', '2027-06-28', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01222', NULL, 'ZONGO', 'Togblékopé carrefour Hermann entre Orabank et la station Sanol Togblékopé', '70 49 96 55', '99 99 22 39', '2027-06-21', '2027-06-28', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01223', NULL, 'ELEMAWUSSI', 'Adétikopé, Médina, Nationale N°1, avant PIA (Plateforme Industrielle)', '92 34 06 80', '97 67 09 37', '2027-06-21', '2027-06-28', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01224', NULL, 'MAA-LA', 'Agoè Demakpoè à côté de AZ Batiment non loin de l''école la Référence', '90 10 60 92', '22 51 07 80', '2027-06-21', '2027-06-28', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01225', NULL, 'ESPACE VIE', 'AGOE Logopé non loin de place de Loisir BKS 2', '99 85 89 07', NULL, '2027-06-21', '2027-06-28', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01226', NULL, 'AUREOLE', 'Agoè Trokpossimé au carrefour camp GP à 50m de l''EPP du camp GP', '70 70 98 98', '96 89 96 96', '2027-06-21', '2027-06-28', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01227', NULL, 'SANGUERA', 'Près du lycée Sanguera', '70 42 80 80', '99 90 89 72', '2027-06-21', '2027-06-28', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01228', NULL, 'LA SHEKINA', 'AGOE-NYIVE Qt Atiomé carrefour Amadenta', '93 33 92 05', '96 40 17 17', '2027-06-21', '2027-06-28', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01229', NULL, 'SAG''BIBA', 'AGOE-Nanegbe à côté de la station T-Oil', '91 83 87 83', '22 55 73 17', '2027-06-21', '2027-06-28', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01230', NULL, 'M''BA', 'Agoè-Légbassito. Route de Mission Tové, 300 mètres après le marché de Légbassito', '70 27 81 81', '99 76 81 81', '2027-06-21', '2027-06-28', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01231', NULL, 'OBSERVANCE', 'SOGBOSSITO, en face de la station Total Energies à Côté du Camp BIR', '70 74 22 22', '22 50 48 60', '2027-06-21', '2027-06-28', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01232', NULL, 'BAGUIDA', 'Face CMS de Baguida', '70 42 47 77', NULL, '2027-06-21', '2027-06-28', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01233', NULL, 'FLAMME D’AMOUR', 'Qt. Bobole kope / Kpogan Non Loin du cimétière Zogbedjimonou de Kpogan', '70 45 70 14', NULL, '2027-06-21', '2027-06-28', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01234', NULL, 'LUMEN', 'DJAGBLE, En face de l’EPP (Plakomé)', '70 41 68 36', NULL, '2027-06-21', '2027-06-28', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01235', NULL, 'HELENE', 'Aveta face au marché d'' Aveta', '96 98 15 15', '92 66 09 08', '2027-06-21', '2027-06-28', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01236', NULL, 'STE RITA', 'Route pavée, Doulassamé - Face Hôtel SANA', '96 80 09 70', '72 43 49 39', '2027-06-28', '2027-07-05', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01237', NULL, 'ETOILES', '10 Av. Nouvelle Marche', '96 27 05 05', '22 21 88 47', '2027-06-28', '2027-07-05', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01238', NULL, 'BIOVA', 'Bd. Houphët-Boigny', '70 23 19 23', '22 34 50 93', '2027-06-28', '2027-07-05', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01239', NULL, 'BON SAMARITAIN', 'BE PA de SOUZA / Hôpital de BE', '22 21 45 30', '91 34 41 94', '2027-06-28', '2027-07-05', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01240', NULL, 'PORT', 'Face Hôtel Sarakawa', '70 41 54 53', '22 27 61 88', '2027-06-28', '2027-07-05', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01241', NULL, 'KODJOVIAKOPE', 'Avenue Duisbourg', '22 21 89 90', '22 20 44 71', '2027-06-28', '2027-07-05', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01242', NULL, 'HOPITAL', 'Face Hôpital CHU-Tokoin', '22 20 08 08', '79 69 08 08', '2027-06-28', '2027-07-05', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01243', NULL, 'GBOSSIME', '376, Boulevard de la Kara 08 B.P.: 80859 Lomé-TOGO', '92 47 61 21', '22 22 50 50', '2027-06-28', '2027-07-05', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01244', NULL, 'AMITIE', '72 Av. des Hydrocarbures (SOTED)', '70 25 62 57', '22 21 74 47', '2027-06-28', '2027-07-05', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01245', NULL, 'LE JOURDAIN', 'Boulevard Léopold Sédar SENGHOR, face au CEG Tokoin Wuiti', '92 38 30 50', '22 61 56 14', '2027-06-28', '2027-07-05', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01246', NULL, 'ST PAUL', 'Bd. Jean Paul II', '96 80 09 67', '92 60 51 67', '2027-06-28', '2027-07-05', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01247', NULL, 'HEDZRANAWOE', 'Avenu du Grand Seminaire non loin de la banque Atlantique', '96 80 09 27', '92 51 34 38', '2027-06-28', '2027-07-05', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01248', NULL, 'JMIMSHAK', 'Rue Tchamba 964, à 50m de la Base SATOM 01 BP : 1391 Hountigomé Lomé - Togo', '92 24 42 70', '22 61 30 50', '2027-06-28', '2027-07-05', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01249', NULL, 'KOUESSAN', 'En face du stade de Kégué', '96 80 10 01', '90 50 48 12', '2027-06-28', '2027-07-05', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01250', NULL, 'THERYA', 'Petit contournement, à 500m de la Foire internationale Togo 2000', '70 44 81 77', '96 80 09 92', '2027-06-28', '2027-07-05', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01251', NULL, 'FIDELIA', 'Bè-Kpota, Route d''Attiégou, près de l''hôtel "LE REFERENTIEL"', '96 80 09 18', '22 71 95 95', '2027-06-28', '2027-07-05', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01252', NULL, 'SARAH', '186 Bd MALFAKASSA , Face au centre de santé d''ADAKPAME 32 BP60', '70 42 69 02', '72 33 51 58', '2027-06-28', '2027-07-05', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01253', NULL, 'BETHEL', 'ADIDOGOME Soviépé, bd du 30 Août, face OraBank et Banque Atlantique', '22 25 23 70', '91 86 29 87', '2027-06-28', '2027-07-05', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01254', NULL, 'DES ECOLES', 'Face Lycée Technique Adidogomé et près du CEG, Route de Kpalimé', '22 51 75 75', '96 80 09 14', '2027-06-28', '2027-07-05', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01255', NULL, 'EL-NISSI', 'Rte Lomé-Kpalimé, carrefour Apédokoè-Gbomamé à 200 m de la station total d''Apédokoè', '99 73 39 32', '70 17 97 08', '2027-06-28', '2027-07-05', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01256', NULL, 'HOSANNA', 'Carrefour Sagbado-Sémékonawo, en face de la station service SANOL', '92 53 50 00', '97 77 69 59', '2027-06-28', '2027-07-05', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01257', NULL, 'MAGNIFICAT', 'Adidogomé yokoè Agblégan, rue de la pampa à 100m du palais royal de Yokoè', '70 44 51 59', '93 29 07 37', '2027-06-28', '2027-07-05', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01258', NULL, 'GREENRX', 'Segbe dans l''immeuble Mabiz Plaza Non loin du Rond point Douane', '92 96 19 19', '22 55 61 88', '2027-06-28', '2027-07-05', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01259', NULL, 'EL SHADAÏ', 'Face Ecole Théologie ESTAO', '96 80 09 10', '22 51 44 25', '2027-06-28', '2027-07-05', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01260', NULL, 'MATHILDA', 'Route PATASSE - Lomégan - ODEF', '93 02 52 12', NULL, '2027-06-28', '2027-07-05', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01261', NULL, 'ENOULI', 'Derrière la gare routière d''Agbalepedogan 05 BP 633', '22 55 86 46', '93 63 29 29', '2027-06-28', '2027-07-05', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01262', NULL, 'LE GALIEN', 'Rue Pavée d''Adidoadin', '22 51 71 71', '96 80 09 21', '2027-06-28', '2027-07-05', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01263', NULL, 'DES ROSES', 'AGOE - Vakpossito, entreprise de l''Union, près de la station Zener', '70 42 37 72', '96 80 09 62', '2027-06-28', '2027-07-05', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01264', NULL, 'BETANIA', 'Rue Sito, Totsi-Glenkomé non loin de la salle des Témoins de Jéhovah', '96 80 10 11', '70 43 89 40', '2027-06-28', '2027-07-05', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01265', NULL, 'VOLONTAS DEI', 'Avédji, Carrefour "SUN CITY", face à l''ancien bar Sun City', '70 42 23 60', '91 21 25 97', '2027-06-28', '2027-07-05', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01266', NULL, 'EL-SHAMMAH', 'Sise à Amadahomé à côté de la Maison des Jeunes 04BP: 1004', '70 43 25 85', '22 25 88 42', '2027-06-28', '2027-07-05', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01267', NULL, 'LA GRACE', 'Près de l’Auberge Sahara avant la Station SUN AGIP Agoè', '90 56 16 81', '22 25 91 65', '2027-06-28', '2027-07-05', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01268', NULL, 'ST ESPRIT', 'Sur la bretelle Agoè-Nyivé Kégué, Face au CEG Agoè-Est', '70 40 29 06', NULL, '2027-06-28', '2027-07-05', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01269', NULL, 'N. DAME DE LOURDES', 'Carrefour Maison Blanche en allant à "Deux Lions" en face de STAM', '70 44 01 01', '96 80 10 19', '2027-06-28', '2027-07-05', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01270', NULL, 'TAKOE', 'Avant la station CAP ESSO de Zongo (côté opposé)', '91 55 18 04', '96 80 09 77', '2027-06-28', '2027-07-05', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01271', NULL, 'EL NOUR', 'AGOE - Alinka non loin du CMS Togblekopé', '97 79 93 74', NULL, '2027-06-28', '2027-07-05', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01272', NULL, 'REGINA PACIS', 'ADETIKOPE, Rte National N°1 près du bar Sous l''Antenne', '70 45 98 58', '96 55 71 55', '2027-06-28', '2027-07-05', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01273', NULL, 'EXCELLENCE', 'AGOE Démakpoé Voie CEDEAO', '22 50 24 47', '93 27 95 54', '2027-06-28', '2027-07-05', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01274', NULL, 'VITAS', 'Située à Agoè Assiyéyé du côté ouest', '22 25 63 43', NULL, '2027-06-28', '2027-07-05', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01275', NULL, 'ABRAHAM', 'AGOE - Logopé Kossigan', '92 25 99 83', '22 50 10 00', '2027-06-28', '2027-07-05', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01276', NULL, 'DENIS', 'AGOE Kové, Carrefour Kpogli', '93 08 46 40', '96 74 03 80', '2027-06-28', '2027-07-05', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01277', NULL, 'NELLY''S', 'Klémé Agokpanou, non loin du château d''eau, sur la voie de Ségbé à Sanguéra', '92 01 11 00', '99 90 90 80', '2027-06-28', '2027-07-05', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01278', NULL, 'GANFAT', 'AGOE DALIKO près du Carf EDEM (CAMP GP)', '22 55 08 15', '70 22 15 15', '2027-06-28', '2027-07-05', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01279', NULL, 'SAINT SYLVESTRE', 'Zanguéra,Quartier Sanyramé, non loin du rond-point Sanyramé', '93 51 51 98', NULL, '2027-06-28', '2027-07-05', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01280', NULL, 'LA NOUVELLE TULIPE', 'Rte de Mission - Tové; Près de la station CAP Agoè-Légbassito', '99 47 00 70', NULL, '2027-06-28', '2027-07-05', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01281', NULL, 'TRIOMPHE', 'Quartier Bokpokor,Route contournement,300m de carrefour kpala', '93 25 80 36', '91 00 11 91', '2027-06-28', '2027-07-05', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01282', NULL, 'HYGEA', 'Face Lycée publique de Baguida sur la rte d''Afanoukopé', '93 33 99 66', '99 27 36 36', '2027-06-28', '2027-07-05', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01283', NULL, 'AVEPOZO', 'AVEPOZO Be Kome à côté de la place publique 04 BP: 353 Lomé - Togo', '93 01 73 51', '22 27 04 86', '2027-06-28', '2027-07-05', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01284', NULL, 'STE MARIE', 'DJAGBLE, Non loin du marché d’Avéta (Adja Adoté-kopé)', '92 85 97 94', '22 60 46 97', '2027-06-28', '2027-07-05', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

INSERT INTO "PharmacyDuty" (id, "pharmacyId", name, address, phone1, phone2, "weekStart", "weekEnd", "sourceFile", "importedAt")
VALUES ('duty-2027-01285', NULL, 'SAINT PIO', 'KLOBATEME, non loin du CMS Klobatèmé et près du complexe scolaire Le Bon Samaritain', '93 40 40 40', '96 86 86 86', '2027-06-28', '2027-07-05', 'TDG_2027_S1.xlsx', now())
ON CONFLICT (name, "weekStart") DO NOTHING;

COMMIT;

-- Vérification
SELECT COUNT(*) AS pharmacies_2027 FROM "PharmacyDuty" WHERE "weekStart" >= '2027-01-01';
SELECT COUNT(DISTINCT "weekStart") AS semaines_2027 FROM "PharmacyDuty" WHERE "weekStart" >= '2027-01-01';
