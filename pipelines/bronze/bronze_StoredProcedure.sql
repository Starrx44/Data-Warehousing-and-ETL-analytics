--CREATE A STORED PROCEDURE AS WE HAVE TO RUN THIS SCRIPT EACH DAY 
--IT IS WAY EASIER THAN RUNNING THOSE SCRIPTS EACH TIME 

EXECUTE bronze.load_bronze
CREATE OR ALTER PROCEDURE bronze.load_bronze AS 
BEGIN
	DECLARE @batch_start_time DATETIME, @batch_end_time DATETIME; 
	BEGIN TRY 
		
		SET @batch_start_time = GETDATE();
	
		PRINT '================================================';
		PRINT 'Loading Bronze Layer';
		PRINT '================================================';

		PRINT '------------------------------------------------';
		PRINT 'Loading CRM Tables';
		PRINT '------------------------------------------------';

		--- TABLE 1 
		TRUNCATE TABLE bronze.crm_cust_info;

		BULK INSERT bronze.crm_cust_info
		FROM 'C:\Users\USER\OneDrive\Documents\SQL_project_tables\source_crm\cust_info.csv'
		WITH (
			FIRSTROW=2,
			FIELDTERMINATOR =',',
			TABLOCK 
		);
		PRINT '>> Inserting Data Into: bronze.crm_cust_info';

	
		--- TABLE 2 
		TRUNCATE TABLE bronze.crm_prd_info;

		BULK INSERT bronze.crm_prd_info
		FROM 'C:\Users\USER\OneDrive\Documents\SQL_project_tables\source_crm\prd_info.csv'
		WITH (
			FIRSTROW=2,
			FIELDTERMINATOR =',',
			TABLOCK 
		);
		PRINT '>> Inserting Data Into: bronze.crm_prd_info';


		--- TABLE 3
		TRUNCATE TABLE bronze.crm_sales_details;

		BULK INSERT bronze.crm_sales_details
		FROM 'C:\Users\USER\OneDrive\Documents\SQL_project_tables\source_crm\sales_details.csv'
		WITH (
			FIRSTROW=2,
			FIELDTERMINATOR =',',
			TABLOCK 
		);

		PRINT '>> Inserting Data Into: bronze.crm_sales_details';



		PRINT '------------------------------------------------';
		PRINT 'Loading ERP Tables';
		PRINT '------------------------------------------------';
		
		--- TABLE 4
		TRUNCATE TABLE Bronze.erp_cust_az12;

		BULK INSERT Bronze.erp_cust_az12
		FROM 'C:\Users\USER\OneDrive\Documents\SQL_project_tables\source_erp\cust_az12.csv'
		WITH (
			FIRSTROW=2,
			FIELDTERMINATOR =',',
			TABLOCK 
		);
		PRINT '>> Inserting Data Into: Bronze.erp_cust_az12';

		--- TABLE 5
		TRUNCATE TABLE bronze.erp_loc_a101;

		BULK INSERT bronze.erp_loc_a101
		FROM 'C:\Users\USER\OneDrive\Documents\SQL_project_tables\source_erp\loc_a101.csv'
		WITH (
			FIRSTROW=2,
			FIELDTERMINATOR =',',
			TABLOCK 
		);
		PRINT '>> Inserting Data Into: bronze.erp_loc_a101';

		--- TABLE 6
		TRUNCATE TABLE bronze.erp_px_cat_g1v2;

		BULK INSERT bronze.erp_px_cat_g1v2
		FROM 'C:\Users\USER\OneDrive\Documents\SQL_project_tables\source_erp\px_cat_g1v2.csv'
		WITH (
			FIRSTROW=2,
			FIELDTERMINATOR =',',
			TABLOCK 
		);
		PRINT '>> Inserting Data Into: bronze.erp_px_cat_g1v2';
		PRINT 'SUCCESSFULL EXECUTION'

		SET @batch_end_time = GETDATE();
		PRINT 'TOTAL EXECUTION TIME:' + CAST (DATEDIFF(Second,@batch_start_time,@batch_end_time) AS NVARCHAR) + 'SECONDS';
	END TRY 

	BEGIN CATCH
		PRINT'================================================';
		PRINT'ERROR OCCURED WHILE LOADING BRONZE LAYER';
		PRINT'================================================';
	END CATCH 
END 
