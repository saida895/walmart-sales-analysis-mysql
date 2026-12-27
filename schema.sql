-- Walmart Sales Analysis
-- Database schema (final tables)
-- Dataset: Walmart Sales Forecast
-- Source: https://www.kaggle.com/datasets/aslanahmedov/walmart-sales-forecast

CREATE DATABASE IF NOT EXISTS walmart_sales_analysis;
USE walmart_sales_analysis;

-- Stores table: store details
CREATE TABLE stores (
    Store INT PRIMARY KEY,
    Type VARCHAR(80) NOT NULL,
    Size INT NOT NULL
);

-- Features table: store-level information by date
CREATE TABLE features (
    Store INT NOT NULL,
    Date DATE NOT NULL,
    Temperature DECIMAL(10,2),
    Fuel_Price DECIMAL(10,3),
    MarkDown1 DECIMAL(12,2),
    MarkDown2 DECIMAL(12,2),
    MarkDown3 DECIMAL(12,2),
    MarkDown4 DECIMAL(12,2),
    MarkDown5 DECIMAL(12,2),
    CPI DECIMAL(12,4),
    Unemployment DECIMAL(10,4),
    IsHoliday BOOLEAN,
    PRIMARY KEY (Store, Date),
    FOREIGN KEY (Store) REFERENCES stores(Store)
);

-- Train table: weekly sales records
-- ID is used as the primary key so repeated Store-Dept-Date combinations
-- in the imported data can be retained.
CREATE TABLE train (
    ID INT AUTO_INCREMENT PRIMARY KEY,
    Store INT NOT NULL,
    Dept INT NOT NULL,
    Date DATE NOT NULL,
    Weekly_Sales DECIMAL(12,2),
    IsHoliday BOOLEAN,
    FOREIGN KEY (Store) REFERENCES stores(Store)
);

-- Supporting index for Store-based joins
CREATE INDEX idx_train_store ON train(Store);
