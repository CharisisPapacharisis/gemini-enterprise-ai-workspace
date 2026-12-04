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
WHERE LOWER(supplier_name) = LOWER(@supplier_name)
GROUP BY
    supplier_name,
    reporting_month
ORDER BY
    reporting_month;