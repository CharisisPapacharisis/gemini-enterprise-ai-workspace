
BEGIN TRANSACTION;

DELETE FROM `nrg_analytics.sales_transactions`
WHERE TRUE;

DELETE FROM `nrg_analytics.supplier_performance`
WHERE TRUE;

DELETE FROM `nrg_analytics.customers`
WHERE TRUE;

DELETE FROM `nrg_analytics.products`
WHERE TRUE;

INSERT INTO `nrg_analytics.customers`
(
    customer_id,
    customer_name,
    country
)
VALUES
    ('CUST-001', 'Arctic Stores', 'Sweden'),
    ('CUST-002', 'Baltic Commerce', 'Finland'),
    ('CUST-003', 'Alpine Retail', 'Germany');

INSERT INTO `nrg_analytics.products`
(
    product_id,
    product_name,
    category,
    list_price_eur
)
VALUES
    ('PRD-101', 'NRG SmartHub Pro', 'Smart Home', 299),
    ('PRD-102', 'AirPure X2', 'Air Purification', 449),
    ('PRD-103', 'EcoWash 700', 'Home Appliances', 699),
    ('PRD-104', 'HomeSense Kit', 'Smart Home', 199),
    ('PRD-105', 'EnergyMonitor', 'Energy Management', 149);

INSERT INTO `nrg_analytics.sales_transactions`
(
    transaction_id,
    transaction_date,
    customer_id,
    product_id,
    quantity,
    unit_price_eur,
    discount_pct,
    unit_cost_eur
)
VALUES
    ('TXN-001', DATE '2026-09-05', 'CUST-001', 'PRD-101',
        500, 299, 10, 180),

    ('TXN-002', DATE '2026-09-12', 'CUST-002', 'PRD-103',
        200, 699, 15, 450),

    ('TXN-003', DATE '2026-09-18', 'CUST-003', 'PRD-102',
        350, 449, 20, 280),

    ('TXN-004', DATE '2026-09-25', 'CUST-001', 'PRD-104',
        400, 199, 10, 120),

    ('TXN-005', DATE '2026-10-04', 'CUST-002', 'PRD-105',
        800, 149, 5, 85),

    ('TXN-006', DATE '2026-10-09', 'CUST-003', 'PRD-102',
        500, 449, 25, 300),

    ('TXN-007', DATE '2026-10-16', 'CUST-001', 'PRD-101',
        750, 299, 15, 180),

    ('TXN-008', DATE '2026-10-22', 'CUST-002', 'PRD-103',
        300, 699, 20, 460),

    ('TXN-009', DATE '2026-10-28', 'CUST-003', 'PRD-105',
        450, 149, 10, 85),

    ('TXN-010', DATE '2026-11-03', 'CUST-001', 'PRD-104',
        600, 199, 15, 120),

    ('TXN-011', DATE '2026-11-08', 'CUST-002', 'PRD-103',
        400, 699, 30, 470),

    ('TXN-012', DATE '2026-11-12', 'CUST-003', 'PRD-102',
        700, 449, 10, 280),

    ('TXN-013', DATE '2026-11-16', 'CUST-001', 'PRD-101',
        1000, 299, 25, 195),

    ('TXN-014', DATE '2026-11-20', 'CUST-002', 'PRD-105',
        1200, 149, 15, 85),

    ('TXN-015', DATE '2026-11-25', 'CUST-003', 'PRD-102',
        600, 449, 35, 285);

INSERT INTO `nrg_analytics.supplier_performance`
(
    supplier_id,
    supplier_name,
    reporting_month,
    orders_delivered,
    orders_on_time,
    defective_units,
    units_received
)
VALUES
    ('SUP-001', 'NorthSupply', DATE '2026-09-01',
        80, 68, 42, 2500),

    ('SUP-001', 'NorthSupply', DATE '2026-10-01',
        100, 72, 65, 3200),

    ('SUP-001', 'NorthSupply', DATE '2026-11-01',
        120, 67, 110, 3800),

    ('SUP-002', 'Baltic Logistics', DATE '2026-09-01',
        90, 86, 10, 3000),

    ('SUP-002', 'Baltic Logistics', DATE '2026-10-01',
        110, 106, 12, 3400),

    ('SUP-002', 'Baltic Logistics', DATE '2026-11-01',
        130, 125, 14, 4200);

COMMIT TRANSACTION;
