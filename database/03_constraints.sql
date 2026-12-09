-- Есеп 1: Барлық белсенді тарифтерді шығару
SELECT tariff_name, monthly_fee, internet_gb, minutes_cnt 
FROM tariffs 
WHERE is_active = TRUE;

-- Есеп 2: Абоненттердің толық аты-жөні мен телефон нөмірлері
SELECT first_name, last_name, phone_number, registration_date 
FROM subscribers;

-- Есеп 3: Әр абоненттің қай тарифте отырғанын анықтау
SELECT s.first_name, s.last_name, t.tariff_name, sub.start_date, sub.status
FROM subscriptions sub
JOIN subscribers s ON sub.subscriber_id = s.subscriber_id
JOIN tariffs t ON sub.tariff_id = t.tariff_id;

-- Есеп 4: Төленбеген шоттарды (invoices) табу
SELECT s.first_name, s.last_name, i.billing_month, i.total_amount, i.status
FROM invoices i
JOIN subscribers s ON i.subscriber_id = s.subscriber_id
WHERE i.status = 'Unpaid';

-- Есеп 5: Ең ұзақ болған телефон қоңырауларын көру
SELECT s.first_name, s.last_name, c.duration_seconds, c.call_type, c.call_date
FROM calls c
JOIN subscribers s ON c.subscriber_id = s.subscriber_id
ORDER BY c.duration_seconds DESC;

-- Есеп 6: Интернетті ең көп тұтынған абоненттерді анықтау
SELECT s.first_name, s.last_name, SUM(iu.megabytes_used) AS total_mb
FROM subscribers s
JOIN internet_usage iu ON s.subscriber_id = iu.subscriber_id
GROUP BY s.subscriber_id, s.first_name, s.last_name
ORDER BY total_mb DESC;

-- Есеп 7: Әр тарифке қанша абонент тіркелгенін санау (Ең танымал тарифтер)
SELECT t.tariff_name, COUNT(sub.subscriber_id) AS subscriber_count
FROM tariffs t
LEFT JOIN subscriptions sub ON t.tariff_id = sub.tariff_id
GROUP BY t.tariff_name
ORDER BY subscriber_count DESC;

-- Есеп 8: Төлемдер тарихын тексеру
SELECT s.first_name, s.last_name, p.amount, p.payment_method, p.payment_date
FROM payments p
JOIN subscribers s ON p.subscriber_id = s.subscriber_id;

-- Есеп 9: Қызметкерлер мен олардың филиалдарын шығару
SELECT e.first_name, e.last_name, e.position, b.branch_name, b.city
FROM employees e
JOIN branches b ON e.branch_id = b.branch_id;

-- Есеп 10: Абоненттердің шағымдарын және олардың күйін (status) тексеру
SELECT s.first_name, s.last_name, c.complaint_text, c.status, c.created_at
FROM complaints c
JOIN subscribers s ON c.subscriber_id = s.subscriber_id;


