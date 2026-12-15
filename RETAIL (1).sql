

CREATE WAREHOUSE RETAIL
CREATE DATABASE RETAIL_TA

CREATE SCHEMA RAW


CREATE OR REPLACE TABLE RAW_CUSTOMERS
(
    CUSTOMER_ID     VARCHAR(100),
    CUSTOMER_NAME   VARCHAR(100),
    EMAIL           VARCHAR(200),
    CITY            VARCHAR(100),
    STATE           VARCHAR(50),
    PHONE           VARCHAR(30),
    CREATED_DATE    VARCHAR(100)
);

CREATE OR REPLACE TABLE RAW_PRODUCTS
(
    PRODUCT_ID      VARCHAR(20),
    PRODUCT_NAME    VARCHAR(200),
    CATEGORY        VARCHAR(100),
    BRAND           VARCHAR(100),
    PRICE           VARCHAR(100)
);

CREATE OR REPLACE TABLE RAW_ORDERS
(
    ORDER_ID        VARCHAR(30),
    CUSTOMER_ID     VARCHAR(30),
    ORDER_DATE      VARCHAR(30),
    ORDER_STATUS    VARCHAR(30)
);

CREATE OR REPLACE TABLE RAW_ORDER_ITEMS
(
    ORDER_ID        VARCHAR(20),
    PRODUCT_ID      VARCHAR(20),
    QUANTITY        VARCHAR(20)
);



DROP VIEW FACT_SALES


s3://ratail-demo-data/my-retail-source/

  CREATE FILE FORMAT IF NOT EXISTS CSV_FORMAT_1
  TYPE = 'CSV' 
  FIELD_DELIMITER = ','
  SKIP_HEADER = 1

SHOW FILE FORMATS;

CREATE OR REPLACE STAGE retailtage
FILE_FORMAT = CSV_FORMAT_1
URL='s3://ratail-demo-data/my-retail-source/';

  

COPY INTO RAW_CUSTOMERS
FRoM @retailtage
FILES=('Day1_Customers.csv')
CREDENTIALS=(aws_key_id = ' ....', aws_secret_key = '....');


COPY INTO RAW_ORDER_ITEMS
FRoM @retailtage
FILES=('Day1_OrderItems.csv')
CREDENTIALS=(aws_key_id = ' ....', aws_secret_key = '....');



COPY INTO RAW_ORDERS
FRoM @retailtage
FILES=('Day1_Orders.csv')
CREDENTIALS=(aws_key_id = ' ....', aws_secret_key = '....');

COPY INTO RAW_PRODUCTS
FRoM @retailtage
FILES=('Day1_Products.csv')
CREDENTIALS=(aws_key_id = ' ....', aws_secret_key = '....');



select* from RAW_CUSTOMERS
select* from  RAW_ORDER_ITEMS
select* from RAW_ORDERS
select* from RAW_PRODUCTS