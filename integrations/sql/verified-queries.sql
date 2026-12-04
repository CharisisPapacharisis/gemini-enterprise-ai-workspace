-- Query 1 — Revenue and gross margin by customer
WITH sales AS (
    SELECT
        c.customer_name,
        t.quantity * t.unit_price_eur
            * (1 - t.discount_pct / 100) AS net_sales,
        t.quantity * t.unit_cost_eur AS cogs
    FROM `nrg_analytics.sales_transactions` t
    JOIN `nrg_analytics.customers` c
        ON t.customer_id = c.customer_id
)

SELECT
    customer_name,
    ROUND(SUM(net_sales), 2) AS net_revenue_eur,
    ROUND(SUM(net_sales - cogs), 2) AS gross_profit_eur,
    ROUND(
        100 * SAFE_DIVIDE(
            SUM(net_sales - cogs),
            SUM(net_sales)
        ),
        2
    ) AS gross_margin_pct
FROM sales
GROUP BY customer_name
ORDER BY net_revenue_eur DESC;

--Query 2 — Transaction-level gross margin exceptions
WITH transaction_metrics AS (
    SELECT
        t.transaction_id,
        t.transaction_date,
        c.customer_name,
        p.product_name,
        t.discount_pct,
        t.quantity * t.unit_price_eur
            * (1 - t.discount_pct / 100) AS net_sales,
        t.quantity * t.unit_cost_eur AS cogs
    FROM `nrg_analytics.sales_transactions` t
    JOIN `nrg_analytics.customers` c
        ON t.customer_id = c.customer_id
    JOIN `nrg_analytics.products` p
        ON t.product_id = p.product_id
)

SELECT
    transaction_id,
    transaction_date,
    customer_name,
    product_name,
    discount_pct,
    ROUND(net_sales, 2) AS net_sales_eur,
    ROUND(
        100 * SAFE_DIVIDE(net_sales - cogs, net_sales),
        2
    ) AS gross_margin_pct
FROM transaction_metrics
WHERE SAFE_DIVIDE(net_sales - cogs, net_sales) < 0.18
ORDER BY gross_margin_pct;

--Query 3 — Monthly supplier performance
SELECT
    supplier_name,
    reporting_month,
    SUM(orders_delivered) AS delivered_orders,
    ROUND(
        100 * SAFE_DIVIDE(
            SUM(orders_on_time),
            SUM(orders_delivered)
        ),
        2
    ) AS on_time_delivery_pct,
    ROUND(
        100 * SAFE_DIVIDE(
            SUM(defective_units),
            SUM(units_received)
        ),
        2
    ) AS defect_rate_pct
FROM `nrg_analytics.supplier_performance`
GROUP BY
    supplier_name,
    reporting_month
ORDER BY
    supplier_name,
    reporting_month;