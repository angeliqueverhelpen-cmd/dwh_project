CREATE OR ALTER PROCEDURE bronze.load_bronze AS
BEGIN

TRUNCATE TABLE bronze.crm_cust_info;


BULK INSERT bronze.crm_cust_info
FROM "C:\Users\User\OneDrive\02_DataProjecten\DataWarehouseSQL\01_ Datasets\source_crm\cust_info.csv"
WITH (
FIRSTROW = 2,
FIELDTERMINATOR = ',',
TABLOCK
);

-- TEST 1
--SELECT * FROM bronze.crm_cust_info

--TEST 2
--SELECT COUNT(*) FROM bronze.crm_cust_info

TRUNCATE TABLE bronze.crm_prd_info;


BULK INSERT bronze.crm_prd_info
FROM "C:\Users\User\OneDrive\02_DataProjecten\DataWarehouseSQL\01_ Datasets\source_crm\prd_info.csv"
WITH (
FIRSTROW = 2,
FIELDTERMINATOR = ',',
TABLOCK
);

TRUNCATE TABLE bronze.crm_sales_details;


BULK INSERT bronze.crm_sales_details
FROM "C:\Users\User\OneDrive\02_DataProjecten\DataWarehouseSQL\01_ Datasets\source_crm\sales_details.csv"
WITH (
FIRSTROW = 2,
FIELDTERMINATOR = ',',
TABLOCK
);

TRUNCATE TABLE bronze.erp_cust_az12;


BULK INSERT bronze.erp_cust_az12
FROM "C:\Users\User\OneDrive\02_DataProjecten\DataWarehouseSQL\01_ Datasets\source_erp\cust_az12.csv"
WITH (
FIRSTROW = 2,
FIELDTERMINATOR = ',',
TABLOCK
);

TRUNCATE TABLE bronze.erp_loc_a101;


BULK INSERT bronze.erp_loc_a101
FROM "C:\Users\User\OneDrive\02_DataProjecten\DataWarehouseSQL\01_ Datasets\source_erp\loc_a101.csv"
WITH (
FIRSTROW = 2,
FIELDTERMINATOR = ',',
TABLOCK
);

TRUNCATE TABLE bronze.erp_px_cat_g1v2;


BULK INSERT bronze.erp_px_cat_g1v2
FROM "C:\Users\User\OneDrive\02_DataProjecten\DataWarehouseSQL\01_ Datasets\source_erp\px_cat_g1v2.csv"

WITH (
FIRSTROW = 2,
FIELDTERMINATOR = ',',
TABLOCK
);
END
