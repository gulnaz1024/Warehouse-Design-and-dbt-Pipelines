CREATE TABLE dim_customer (
  customer_key  SERIAL PRIMARY KEY,
  customer_id   INT,
  customer_name VARCHAR(100),
  country       VARCHAR(50)
);

CREATE TABLE dim_product (
  product_key  SERIAL PRIMARY KEY,
  product_id   INT,
  product_name VARCHAR(100),
  category     VARCHAR(50)
);

CREATE TABLE dim_store (
  store_key   SERIAL PRIMARY KEY,
  store_id    INT,
  store_city  VARCHAR(100)
);

CREATE TABLE dim_date (
  date_key   SERIAL PRIMARY KEY,
  order_date DATE,
  year       INT,
  month      INT,
  day        INT
);

CREATE TABLE fact_sales (
  sale_id       SERIAL PRIMARY KEY,
  customer_key  INT REFERENCES dim_customer(customer_key),
  product_key   INT REFERENCES dim_product(product_key),
  store_key     INT REFERENCES dim_store(store_key),
  date_key      INT REFERENCES dim_date(date_key),
  quantity      INT,
  unit_price    NUMERIC(10,2),
  total_amount  NUMERIC(10,2)
);