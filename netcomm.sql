
-- ====================================================================
-- DATA PREPARATION & CLEANING PORTFOLIO
-- Project: Sales Achievement vs Target Analysis
-- Analyst: Hermansyah
-- ====================================================================

-- 1. Create a new database named 'netcomM' if it does not already exist
CREATE DATABASE IF NOT EXISTS netcomm
  CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- 2. Switch context to 'netcom' database for subsequent operations
USE netcomm;

-- 3. INITIAL DATA PROFILING
SHOW tables;

-- 4. stagging for raw data
USE netcomm;

-- 5. make table 
DROP TABLE IF EXISTS stagging_poa ;
CREATE TABLE stagging_poa (
  `Account No`            TEXT,
  `Name`                  TEXT,
  `Validate Date`         TEXT,
  `Activation Date`       TEXT,
  `Process Date`          TEXT,
  `Coordinate`            TEXT,
  `ODP Code`              TEXT,
  `ODP Owner`             TEXT,
  `Product Name`          TEXT,
  `Product Type`          TEXT,
  `Bandwidth (Mbps)`      TEXT,
  `Installation Fee`      TEXT,
  `Monthly Fee`           TEXT,
  `Sales Name`            TEXT,
  `team Leader`           TEXT,
  `Promo Name`            TEXT,
  `Email`                 TEXT,
  `No Telp`               TEXT,
  `No WA`                 TEXT,
  `Others Phone`          TEXT,
  `Area Name`             TEXT,
  `Address`               TEXT,
  `Location`              TEXT,
  `Kelurahan`             TEXT,
  `Kecamatan`             TEXT,
  `City`                  TEXT,
  `Region`                TEXT,
  `Vendor Partner`        TEXT,
  `Request Install Date`  TEXT,
  `Install Status`        TEXT,
  `Install Notes`         TEXT,
  `Status`                TEXT,
  `Cable Length (m)`      TEXT,
  `Actual Distance (m)`   TEXT,
  `Payment Date`          TEXT,
  `Provider`              TEXT
);


---------------------------------------------------
---------------- CLEANING DATA --------------------
---------------------------------------------------

-- 6. Profilling and cleaning data 
-- 6a. Using trim to remove space and change the selected header so can be read
SELECT 
	trim(`Account No`) AS account_no,
	trim(`Name`) AS name,
	trim(`Activation Date`) AS activation_date,
	trim(`ODP Code`) AS odp_code,
	trim(`ODP Owner`) AS odp_owner,
	trim(`Product Name`) AS product_name,
	trim(`Product Type`) AS product_type,
	trim(`Bandwidth (Mbps)`) AS bandwidth,
	trim(`Monthly Fee`) AS monthly_fee,
	trim(`Sales Name`) AS sales_name,
	trim(`team Leader`) AS team_leader,
	trim(`Promo Name`) AS promo,
	trim(`Kelurahan`) AS kelurahan,
	trim(`Kecamatan`) AS kecamatan,
	trim(`Region`) AS region
FROM stagging_poa
LIMIT 10;

-- 6b. check the data type
DESC stagging_poa;

-- 6c. change the data type 
SELECT 
	trim(`Account No`) AS account_no,
	trim(`Name`) AS name,
	str_to_date(`Activation Date`, '%d/%m/%Y') AS activation_date,  # CHANGE varchar TO date
	trim(`ODP Code`) AS odp_code,
	trim(`ODP Owner`) AS odp_owner,
	trim(`Product Name`) AS product_name,
	trim(`Product Type`) AS product_type,
	trim(`Bandwidth (Mbps)`) AS bandwidth,
	CAST(`Monthly Fee` AS UNSIGNED) AS monthly_fee, #CHANGE varchar TO positive int
	trim(`Sales Name`) AS sales_name,
	trim(`team Leader`) AS team_leader,
	trim(`Promo Name`) AS promo,
	trim(`Kelurahan`) AS kelurahan,
	trim(`Kecamatan`) AS kecamatan,
	trim(`Region`) AS region
FROM stagging_poa
LIMIT 10;

-- 6d. check null value
-- if exist, just handling the null value
SELECT 
	count(*) AS total_data,
	SUM(`Account No` IS NULL OR `Account No` = '') AS kosong_kolom_a,
	SUM(`Activation Date` IS NULL OR `Activation Date` = '') AS kosong_kolom_b,
	SUM(`Sales Name` IS NULL OR `Sales Name` = '') AS kosong_kolom_c,
	SUM(`Monthly Fee` IS NULL OR `Monthly Fee` = '') AS kosong_kolom_d,
	SUM(`ODP Owner` IS NULL OR `ODP Owner` = '') AS kosong_kolom_e,
	SUM(`Region` IS NULL OR `Region` = '') AS kosong_kolom_f,
	SUM(`Promo Name` IS NULL OR `Promo Name` = '') AS kosong_kolom_g
FROM stagging_poa; 

-- 6e. handling null value
SELECT 
	trim(`Account No`) AS account_no,
	trim(`Name`) AS name,
	str_to_date(`Activation Date`, '%d/%m/%Y') AS activation_date,  # CHANGE varchar TO date
	trim(`ODP Code`) AS odp_code,
	trim(`ODP Owner`) AS odp_owner,
	trim(`Product Name`) AS product_name,
	trim(`Product Type`) AS product_type,
	trim(`Bandwidth (Mbps)`) AS bandwidth,
	CAST(`Monthly Fee` AS UNSIGNED) AS monthly_fee, #CHANGE varchar TO positive int
	trim(`Sales Name`) AS sales_name,
	trim(`team Leader`) AS team_leader,
	COALESCE(NULLIF(trim(`Promo Name`),''), 'No Promo') AS promo, # handling null
	trim(`Kelurahan`) AS kelurahan,
	trim(`Kecamatan`) AS kecamatan,
	trim(`Region`) AS region
FROM stagging_poa
LIMIT 10;


-- 6f. check duplicate
SELECT COUNT(*)                                AS total_baris,
       COUNT(DISTINCT `Account no`)            AS account_unik,
       COUNT(*) - COUNT(DISTINCT `Account no`) AS baris_lebih
FROM stagging_poa;

-- 6g. show the duplicate value found USING WINDOWS FUNCTION and subquery from
SELECT *
FROM 
	(SELECT *, COUNT(*) OVER (PARTITION BY TRIM(`Account No`)) AS total_double FROM stagging_poa) AS x
WHERE total_double > 1
ORDER BY TRIM(`Account No`);


-- 7. FINAL CLEANING + DUPLICATE HANDLING
-- 7a test handling duplicate
SELECT *
FROM 
(
	SELECT
    	TRIM(`Account No`) AS account_no,
        str_to_date(`Activation Date`, '%d/%m/%Y') AS activation_date,
        ROW_NUMBER() OVER (PARTITION BY TRIM(`Account No`) ORDER BY str_to_date(`Activation Date`, '%d/%m/%Y') DESC) AS rn
    FROM stagging_poa
) AS x
WHERE rn > 1;
	
-- 7b. final cleaning 
SELECT
    account_no,
    name,
    activation_date,
    odp_code,
    odp_owner,
    product_name,
    product_type,
    bandwidth,
    monthly_fee,
    sales_name,
    team_leader,
    promo,
    kelurahan,
    kecamatan,
    region
FROM 
(
    SELECT 
	trim(`Account No`) AS account_no,
	trim(`Name`) AS name,
	str_to_date(`Activation Date`, '%d/%m/%Y') AS activation_date,  # CHANGE varchar TO date
	trim(`ODP Code`) AS odp_code,
	trim(`ODP Owner`) AS odp_owner,
	trim(`Product Name`) AS product_name,
	trim(`Product Type`) AS product_type,
	trim(`Bandwidth (Mbps)`) AS bandwidth,
	CAST(`Monthly Fee` AS UNSIGNED) AS monthly_fee, #CHANGE varchar TO positive int
	trim(`Sales Name`) AS sales_name,
	trim(`team Leader`) AS team_leader,
	COALESCE(NULLIF(trim(`Promo Name`), ''), 'No Promo') AS promo,
	trim(`Kelurahan`) AS kelurahan,
	trim(`Kecamatan`) AS kecamatan,
	trim(`Region`) AS region,
	ROW_NUMBER() OVER (PARTITION BY TRIM(`Account No`) ORDER BY str_to_date(`Activation Date`, '%d/%m/%Y') DESC) AS rn
   	FROM stagging_poa
) AS x
WHERE rn = 1;

---------------------------------------------------
---------------- VIEW CLEANING --------------------
---------------------------------------------------

-- 8. VIEW CLEANING FINAL
CREATE OR REPLACE VIEW view_cleaning AS 
SELECT
    account_no,
    name,
    activation_date,
    odp_code,
    odp_owner,
    product_name,
    product_type,
    bandwidth,
    monthly_fee,
    sales_name,
    team_leader,
    promo,
    kelurahan,
    kecamatan,
    region
FROM 
(
    SELECT 
	trim(`Account No`) AS account_no,
	trim(`Name`) AS name,
	str_to_date(`Activation Date`, '%d/%m/%Y') AS activation_date,  # CHANGE varchar TO date
	trim(`ODP Code`) AS odp_code,
	trim(`ODP Owner`) AS odp_owner,
	trim(`Product Name`) AS product_name,
	trim(`Product Type`) AS product_type,
	trim(`Bandwidth (Mbps)`) AS bandwidth,
	CAST(`Monthly Fee` AS UNSIGNED) AS monthly_fee, #CHANGE varchar TO positive int
	trim(`Sales Name`) AS sales_name,
	trim(`team Leader`) AS team_leader,
	COALESCE(NULLIF(trim(`Promo Name`), ''), 'No Promo') AS promo,
	trim(`Kelurahan`) AS kelurahan,
	trim(`Kecamatan`) AS kecamatan,
	trim(`Region`) AS region,
	ROW_NUMBER() OVER (PARTITION BY TRIM(`Account No`) ORDER BY str_to_date(`Activation Date`, '%d/%m/%Y') DESC) AS rn
   	FROM stagging_poa
) AS x
WHERE rn = 1;


-- 9 check data from raw data and data cleaning
SELECT 
	(SELECT COUNT(*) FROM stagging_poa) AS total_data_stagging,
	(SELECT COUNT(*) FROM view_cleaning) AS total_data_cleaning;


SELECT COUNT(*) AS total_baris,
       COUNT(DISTINCT account_no) AS account_unik
FROM view_cleaning;


---------------------------------------------------
---------------- STAGING_CURRENT_DATA -------------
---------------------------------------------------

-- 10 staging_poa_current for current data
CREATE TABLE staging_poa_current LIKE stagging_poa;

 -- check the data
SELECT
    COUNT(*) AS total_row,
    MIN(str_to_date(`Activation Date`, '%d/%m/%Y')) AS tanggal_awal,
    MAX(str_to_date(`Activation Date`, '%d/%m/%Y')) AS tanggal_akhir
FROM staging_poa_current;

-- VIEW CLEANING CURRENT DATA
CREATE OR REPLACE VIEW view_cleaning_current AS 
SELECT
    account_no,
    name,
    activation_date,
    odp_code,
    odp_owner,
    product_name,
    product_type,
    bandwidth,
    monthly_fee,
    sales_name,
    team_leader,
    promo,
    kelurahan,
    kecamatan,
    region
FROM 
(
    SELECT 
	trim(`Account No`) AS account_no,
	trim(`Name`) AS name,
	str_to_date(`Activation Date`, '%d/%m/%Y') AS activation_date,  # CHANGE varchar TO date
	trim(`ODP Code`) AS odp_code,
	trim(`ODP Owner`) AS odp_owner,
	trim(`Product Name`) AS product_name,
	trim(`Product Type`) AS product_type,
	trim(`Bandwidth (Mbps)`) AS bandwidth,
	CAST(`Monthly Fee` AS UNSIGNED) AS monthly_fee, #CHANGE varchar TO positive int
	trim(`Sales Name`) AS sales_name,
	trim(`team Leader`) AS team_leader,
	COALESCE(NULLIF(trim(`Promo Name`), ''), 'No Promo') AS promo,
	trim(`Kelurahan`) AS kelurahan,
	trim(`Kecamatan`) AS kecamatan,
	trim(`Region`) AS region,
	ROW_NUMBER() OVER (PARTITION BY TRIM(`Account No`) ORDER BY str_to_date(`Activation Date`, '%d/%m/%Y') DESC) AS rn
   	FROM staging_poa_current
) AS x
WHERE rn = 1;

-- check data raw current to view_cleaning
SELECT COUNT(*) AS total_baris,
       COUNT(DISTINCT account_no) AS account_unik
FROM view_cleaning_current;



-- final check if there is overlap data between full data and current data
SELECT COUNT(*) AS account_overlap
FROM view_cleaning_current c
JOIN view_cleaning h ON h.account_no = c.account_no;


---------------------------------------------------
---------------- VIEW_ALL_DATA --------------------
---------------------------------------------------

-- 11. create view for all combine datas
CREATE OR REPLACE VIEW view_poa_all AS
SELECT * FROM view_cleaning
UNION ALL
SELECT * FROM view_cleaning_current;

-- check data
SELECT COUNT(*) AS total_baris,
       COUNT(DISTINCT account_no) AS account_unik
FROM view_poa_all;


---------------------------------------------------
----------- CHANGE DATA FOR DUMMY PORJECT ---------
---------------------------------------------------

--  change the dummy dat for sales, region, and SPV or leader
CREATE TABLE map_sales (
  id         INT AUTO_INCREMENT PRIMARY KEY,
  sales_name VARCHAR(255) NOT NULL UNIQUE
);

INSERT IGNORE INTO map_sales (sales_name)
SELECT DISTINCT sales_name
FROM view_poa_all
WHERE sales_name IS NOT NULL AND sales_name <> ''
ORDER BY sales_name;

SELECT COUNT(*) AS total_sales FROM map_sales;


SELECT COUNT(DISTINCT sales_name) AS sales_unik
FROM view_poa_all
WHERE sales_name IS NOT NULL AND sales_name <> '';


CREATE TABLE map_spv (
  id        INT AUTO_INCREMENT PRIMARY KEY,
  spv_name  VARCHAR(255) NOT NULL UNIQUE
);

INSERT IGNORE INTO map_spv (spv_name)
SELECT DISTINCT team_leader
FROM view_poa_all
WHERE team_leader IS NOT NULL AND team_leader <> ''
ORDER BY team_leader;

SELECT
  (SELECT COUNT(*) FROM map_spv) AS di_mapping,
  (SELECT COUNT(DISTINCT team_leader) FROM view_poa_all
   WHERE team_leader IS NOT NULL AND team_leader <> '') AS di_data;


CREATE TABLE map_branch (
  id           INT AUTO_INCREMENT PRIMARY KEY,
  branch_name  VARCHAR(255) NOT NULL UNIQUE
);

INSERT IGNORE INTO map_branch (branch_name)
SELECT DISTINCT region
FROM view_poa_all
WHERE region IS NOT NULL AND region <> ''
ORDER BY region;

SELECT
  (SELECT COUNT(*) FROM map_branch) AS di_mapping,
  (SELECT COUNT(DISTINCT region) FROM view_poa_all
   WHERE region IS NOT NULL AND region <> '') AS di_data;


---------------------------------------------------
----------- CHANGE DATA FOR DUMMY PORJECT ---------
---------------------------------------------------


---------------------------------------------------
------------------- VIEW PUBLIC -------------------
---------------------------------------------------

-- 12 CREATE VIEW public 
CREATE OR REPLACE VIEW view_public AS
SELECT
	a.account_no,
    a.activation_date,
    a.odp_code,
    a.odp_owner,
    a.product_name,
    a.product_type,
    a.bandwidth,
    a.monthly_fee,
    a.promo,
    a.kelurahan,
    a.kecamatan,
    CONCAT('BR',  LPAD(b.id, 2, '0')) AS branch_code,
  	CONCAT('SPV', LPAD(p.id, 3, '0')) AS spv_code,
  	CONCAT('SLS', LPAD(s.id, 4, '0')) AS sales_code
FROM view_poa_all a
LEFT JOIN map_sales  s ON s.sales_name  = a.sales_name
LEFT JOIN map_spv    p ON p.spv_name    = a.team_leader
LEFT JOIN map_branch b ON b.branch_name = a.region;

-- check data
SELECT COUNT(*)                    AS total_baris,
       SUM(sales_code  IS NULL)    AS sales_null,
       SUM(spv_code    IS NULL)    AS spv_null,
       SUM(branch_code IS NULL)    AS branch_null
FROM view_public;



-- 13 view summary ready

CREATE OR REPLACE VIEW view_summary_poa AS
SELECT 
	EXTRACT(YEAR FROM activation_date) AS Tahun,
	activation_date,
	branch_code,
	spv_code,
	sales_code, 
	count(account_no) AS POA,
	count(CASE WHEN odp_owner = 'JLM' THEN account_no END) AS POA_JLM,	
	count(CASE WHEN odp_owner = 'OMG' THEN account_no END) AS POA_OMG,
	count(CASE WHEN odp_owner = 'OA' THEN account_no END) AS POA_OA,	
	count(CASE WHEN odp_owner = 'Asianet' THEN account_no END) AS POA_ASIANET,
	sum(monthly_fee) AS Revenue
FROM view_public
GROUP BY 
	EXTRACT(YEAR FROM activation_date),
	activation_date,
	branch_code,
	spv_code,
	sales_code;

SELECT COUNT(*) AS total_data FROM view_summary_poa;

SELECT * FROM view_summary_poa LIMIT 10;




-- ============================================================
-- GANTI BULAN: pindahkan data current ke data full
-- Jalankan HANYA saat bulan berjalan sudah final.
-- Jalankan per blok (Ctrl+Enter), jangan Alt+X.
-- Buka komentar blok 2 dan 4 saat dipakai, lalu beri komentar lagi setelahnya.
-- ============================================================

-- 1. cek overlap (harus 0, kalau tidak berhenti)
SELECT COUNT(*) AS overlap
FROM staging_poa_current c
JOIN stagging_poa h ON TRIM(h.`Account No`) = TRIM(c.`Account No`);

-- 2. pindahkan current ke full
-- INSERT INTO stagging_poa
-- SELECT * FROM staging_poa_current;

-- 3. cek jumlah (full_sekarang harus bertambah sebanyak current_jml)
SELECT (SELECT COUNT(*) FROM stagging_poa)         AS full_sekarang,
       (SELECT COUNT(*) FROM staging_poa_current) AS current_jml;

-- 4. kosongkan current (HANYA kalau blok 3 cocok)
-- TRUNCATE TABLE stagging_poa_current;
