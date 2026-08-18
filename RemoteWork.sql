SELECT 
  rv.country, 
  rv. visa_name, 
  rv. duration_months, 
  rv. renewable,
ROUND(AVG(col.cost_of_living_index), 2) AS avg_cost_of_living,
ROUND(AVG(col.groceries_index), 2) AS avg_groceries,
ROUND(AVG(col.internet_speed_mbps), 2) AS avg_internet_speed,
ROUND(AVG(col.housing_price_to_income_ratio), 2) AS avg_housing_ratio
FROM `remote-work-505716.Remote_visa.RV_countries` AS rv
JOIN `remote-work-505716.Updated_COL.Updated_COL_2026`AS col
ON rv.country = col.country
WHERE (duration_months >= 24 OR renewable = true)
AND col.cost_of_living_index <= 75
GROUP BY 
  rv.country, 
  rv.visa_name, 
  rv.duration_months, 
  rv.renewable
ORDER BY country ASC
