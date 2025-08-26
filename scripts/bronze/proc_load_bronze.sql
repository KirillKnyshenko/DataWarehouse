/*
--------------------------------------------------------------------------------

================================================================================
					Процедура для загрузки данных
================================================================================

Цель:
	Загружает данные из CSV файлов в 6 таблиц бронзового слоя.

ПРЕДУПРЕЖДЕНИЕ:
	Предварительно удаляет текущие данные из таблиц.

--------------------------------------------------------------------------------
*/

CREATE OR REPLACE PROCEDURE bronze.load_bronze()
LANGUAGE plpgsql
as $$
DECLARE
	start_time TIMESTAMP;
    end_time TIMESTAMP;
    table_duration INTERVAL;
	
	batch_start_time TIMESTAMP;
    batch_end_time TIMESTAMP;
    batch_table_duration INTERVAL;

begin 
	batch_start_time := clock_timestamp();
	RAISE NOTICE '=======================================================';
	RAISE NOTICE 'Loading Bronze Layer';
	RAISE NOTICE '=======================================================';


	RAISE NOTICE '-------------------------------------------------------';
	RAISE NOTICE 'Loading CRM Tables';
	RAISE NOTICE '-------------------------------------------------------';

	start_time := clock_timestamp();
	RAISE NOTICE '>> Truncate Table: crm_cust_info';
	truncate table bronze.crm_cust_info;
	RAISE NOTICE '>> Inserting Data Into: crm_cust_info';
	copy bronze.crm_cust_info
	from 'E:\MyProjects\Data engineer\DataSets\PetProjects\DataWarehouse\datasets\source_crm\cust_info.csv'
	WITH DELIMITER ',' CSV HEADER;
	end_time := clock_timestamp();
    table_duration := end_time - start_time;
    RAISE NOTICE '>> Duration: %', table_duration;
	RAISE NOTICE '';

	start_time := clock_timestamp();
	RAISE NOTICE '>> Truncate Table: crm_prd_info';
	truncate table bronze.crm_prd_info;
	RAISE NOTICE '>> Inserting Data Into: crm_prd_info';
	copy bronze.crm_prd_info
	from 'E:\MyProjects\Data engineer\DataSets\PetProjects\DataWarehouse\datasets\source_crm\prd_info.csv'
	WITH DELIMITER ',' CSV HEADER;
	end_time := clock_timestamp();
    table_duration := end_time - start_time;
    RAISE NOTICE '>> Duration: %', table_duration;
	RAISE NOTICE '';

	start_time := clock_timestamp();
	RAISE NOTICE '>> Truncate Table: crm_sales_details';
	truncate table bronze.crm_sales_details;
	RAISE NOTICE '>> Inserting Data Into: crm_sales_details';
	copy bronze.crm_sales_details
	from 'E:\MyProjects\Data engineer\DataSets\PetProjects\DataWarehouse\datasets\source_crm\sales_details.csv'
	WITH DELIMITER ',' CSV HEADER;
	end_time := clock_timestamp();
    table_duration := end_time - start_time;
    RAISE NOTICE '>> Duration: %', table_duration;
	RAISE NOTICE '';

	RAISE NOTICE '-------------------------------------------------------';
	RAISE NOTICE 'Loading ERP Tables';
	RAISE NOTICE '-------------------------------------------------------';

	start_time := clock_timestamp();
	RAISE NOTICE '>> Truncate Table: erp_cust_az12';
	truncate table bronze.erp_cust_az12;
	RAISE NOTICE '>> Inserting Data Into: erp_cust_az12';
	copy bronze.erp_cust_az12
	from 'E:\MyProjects\Data engineer\DataSets\PetProjects\DataWarehouse\datasets\source_erp\CUST_AZ12.csv'
	WITH DELIMITER ',' CSV HEADER;
	end_time := clock_timestamp();
    table_duration := end_time - start_time;
    RAISE NOTICE '>> Duration: %', table_duration;
	RAISE NOTICE '';

	start_time := clock_timestamp();
	RAISE NOTICE '>> Truncate Table: erp_loc_a101';
	truncate table bronze.erp_loc_a101;
	RAISE NOTICE '>> Inserting Data Into: erp_loc_a101';
	copy bronze.erp_loc_a101
	from 'E:\MyProjects\Data engineer\DataSets\PetProjects\DataWarehouse\datasets\source_erp\LOC_A101.csv'
	WITH DELIMITER ',' CSV HEADER;
	end_time := clock_timestamp();
    table_duration := end_time - start_time;
    RAISE NOTICE '>> Duration: %', table_duration;
	RAISE NOTICE '';

	start_time := clock_timestamp();
	RAISE NOTICE '>> Truncate Table: erp_px_cat_g1v2';
	truncate table bronze.erp_px_cat_g1v2;
	RAISE NOTICE '>> Inserting Data Into: erp_px_cat_g1v2';
	copy bronze.erp_px_cat_g1v2
	from 'E:\MyProjects\Data engineer\DataSets\PetProjects\DataWarehouse\datasets\source_erp\PX_CAT_G1V2.csv'
	WITH DELIMITER ',' CSV HEADER;
	end_time := clock_timestamp();
    table_duration := end_time - start_time;
    RAISE NOTICE '>> Duration: %', table_duration;
	RAISE NOTICE '';

	batch_end_time := clock_timestamp();
	batch_table_duration := batch_end_time - batch_start_time;
	RAISE NOTICE '=======================================================';
	RAISE NOTICE '>> Bronze Layer Load Completed';
    RAISE NOTICE '>> Total Load Duration: %', batch_table_duration;
	RAISE NOTICE '=======================================================';
	RAISE NOTICE '';
EXCEPTION
 	WHEN OTHERS THEN
        RAISE NOTICE '=======================================================';
        RAISE NOTICE 'ERROR OCCURRED DURING LOADING BRONZE LAYER';
        RAISE NOTICE 'ERROR Message: %', SQLERRM;
        RAISE NOTICE '=======================================================';
        RAISE;
end;
$$;
