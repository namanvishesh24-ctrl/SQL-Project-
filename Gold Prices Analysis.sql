# CREATE A DATABASE 
create database Gold_Prices_Analysis;
# USE DATABASE
use Gold_Prices_Analysis;

select * from Gold_Prices;

 ##Date Formatting Data Cleaning
#Step 1 Convert Date from TEXT to DATE

UPDATE gold_prices
SET Date = DATE(Date);

ALTER TABLE gold_prices
MODIFY Date DATE;

# Step 2 Convert TEXT numeric columns to DOUBLE

UPDATE gold_prices SET Daily_Return = NULL WHERE Daily_Return = '';
UPDATE gold_prices SET MA_20 = NULL WHERE MA_20 = '';
UPDATE gold_prices SET MA_50 = NULL WHERE MA_50 = '';
UPDATE gold_prices SET MA_200 = NULL WHERE MA_200 = '';
UPDATE gold_prices SET Volatility_20 = NULL WHERE Volatility_20 = '';

ALTER TABLE gold_prices MODIFY Date DATE;
ALTER TABLE gold_prices MODIFY Daily_Return DOUBLE;
ALTER TABLE gold_prices MODIFY MA_20 DOUBLE;
ALTER TABLE gold_prices MODIFY MA_50 DOUBLE;
ALTER TABLE gold_prices MODIFY MA_200 DOUBLE;
ALTER TABLE gold_prices MODIFY Volatility_20 DOUBLE;


# Step 3 Final structure check

DESCRIBE gold_prices;


### PRICE & TREND ANALYSIS

# 1. What is the average gold closing price over 10 years?

SELECT ROUND(AVG(Close),2) AS avg_gold_price
FROM gold_prices;

# 2. What is the long-term trend of gold prices over 10 years?

SELECT Year, ROUND(AVG(Close),2)
FROM gold_prices
GROUP BY Year
ORDER BY Year;

# 3. What is the highest and lowest gold price recorded?

SELECT 
MAX(High) AS highest_price,
MIN(Low) AS lowest_price
FROM gold_prices;

# 4. Which year had the highest average gold price?
SELECT Year, ROUND(AVG(Close),2) AS avg_price
FROM gold_prices
GROUP BY Year
ORDER BY avg_price DESC
LIMIT 1;

# 5. Monthly average gold price trend

SELECT Month, ROUND(AVG(Close),2) AS avg_monthly_price
FROM gold_prices
GROUP BY Month
ORDER BY Month;

# 6. Year-wise gold price trend

SELECT Year, ROUND(AVG(Close),2) AS avg_yearly_price
FROM gold_prices
GROUP BY Year
ORDER BY Year;

# 7. Which month historically has the highest gold prices?

SELECT Month, ROUND(AVG(Close),2)
FROM gold_prices
GROUP BY Month
ORDER BY AVG(Close) DESC;

### VOLATILITY & RISK ANALYSIS

# 8. What is the average daily return?

SELECT ROUND(AVG(Daily_Return),4) AS avg_daily_return
FROM gold_prices;

# 9. Most volatile year (based on Volatility_20)

SELECT Year, ROUND(AVG(Volatility_20),4) AS avg_volatility
FROM gold_prices
GROUP BY Year
ORDER BY avg_volatility DESC
LIMIT 1;

# 10. Days with extremely high volatility 

SELECT Date, Volatility_20
FROM gold_prices
WHERE Volatility_20 > 
      (SELECT AVG(Volatility_20) FROM gold_prices);
      
# 11 Which year was the most volatile for gold prices? 

SELECT Year, AVG(Volatility_20)
FROM gold_prices
GROUP BY Year
ORDER BY AVG(Volatility_20) DESC;
     

## MOVING AVERAGE ANALYSIS

# 12. Compare 20-day, 50-day, and 200-day moving averages

SELECT Date, Close, MA_20, MA_50, MA_200
FROM gold_prices;

### TIME-BASED INSIGHTS

# 13. Which quarter shows highest average gold price?

SELECT Quarter, ROUND(AVG(Close),2) AS avg_price
FROM gold_prices
GROUP BY Quarter
ORDER BY avg_price DESC
LIMIT 1;

# 14. Best day of week for gold prices

SELECT Day_of_Week, ROUND(AVG(Close),2) AS avg_price
FROM gold_prices
GROUP BY Day_of_Week
ORDER BY avg_price DESC;

### VOLUME ANALYSIS

# 15. Average trading volume

SELECT ROUND(AVG(Volume),0) AS avg_volume
FROM gold_prices;

# 16. Days with unusually high volume

SELECT Date, Volume
FROM gold_prices
WHERE Volume >
      (SELECT AVG(Volume) FROM gold_prices);


##FINAL DATA VALIDATION

SELECT COUNT(*) AS remaining_errors
FROM gold_prices
WHERE Date IS NULL
   OR Close IS NULL;





















