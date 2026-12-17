
-- Date range of the dataset
SELECT 
    MIN(`date`), MAX(`date`)
FROM
    retailsense_staging2;

-- Largest single item quantity and the hihest price
SELECT 
    MAX(quantity), MAX(price)
FROM
    retailsense_staging2;

-- Top10 Best selling products by revenue
SELECT 
    `description`, SUM(quantity * price) AS total_revenue
FROM
    retailsense_staging2
GROUP BY `description`
ORDER BY 2 DESC;

-- Top10 Customers
SELECT 
    CustomerID, SUM(quantity * price) AS total_spent
FROM
    retailsense_staging2
WHERE
    CustomerID IS NOT NULL
GROUP BY CustomerID
ORDER BY 2 DESC;

-- Monthly rolling total revenue
With Rolling_Total as(
select substring(`date`,1,7) as `month`,
Sum(quantity * price) as monthly_revenue
from retailsense_staging2
where  `date` is not null
group by `month`
order by 1 asc
)
select 
`month`, 
monthly_revenue,
sum(monthly_revenue)over(order by `month`) as rolling_total
from rolling_total;

-- Top 5 products per year
With Product_year as(
Select `description`,
year(`date`) as sales_year,
Sum(quantity * price) as total_revenue
from retailsense_staging2
where `date` is not null
Group by `description`, year(`date`)
),
Product_Year_Rank as (
select *,
Dense_rank()over(partition by sales_year order by total_revenue desc)
as ranking from product_year
)
select*
from Product_Year_Rank
where ranking <=5;








