-- 1. Выгрузка всех платежей для анализа распределения и поиска выбросов (метод IQR)
SELECT 
    payment_value AS value
FROM payments;

-- 2. Расчет конверсии заказов в оставленные отзывы (для биномиальной модели)
SELECT 
    o.order_id,
    r.review_id
FROM orders o 
LEFT JOIN reviews r USING(order_id);

-- 3. Подготовка данных для A/B-теста: сравнение чеков по способам оплаты (Cards vs Boleto)
SELECT 
    payment_value AS value,
    payment_type AS type
FROM payments;

-- 4. Выгрузка данных для факторного анализа оценок: даты заказа, доставки и рейтинг
SELECT 
    o.order_purchase_timestamp AS timestamp,
    o.order_delivered_customer_date AS del_date,
    r.review_score AS score
FROM orders o
JOIN reviews r USING(order_id)
WHERE o.order_delivered_customer_date IS NOT NULL;
