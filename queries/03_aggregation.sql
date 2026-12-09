-- 1. Жүйедегі жалпы абоненттер санын анықтау
SELECT COUNT(*) AS total_subscribers 
FROM subscribers;

-- 2. Барлық тарифтердің орташа ай сайынғы төлемін (AVG) және ең қымбат бағасын (MAX) табу
SELECT 
    ROUND(AVG(monthly_fee), 2) AS average_monthly_fee,
    MAX(monthly_fee) AS max_tariff_fee,
    MIN(monthly_fee) AS min_tariff_fee
FROM tariffs;

-- 3. Әр тарифке қанша абонент тіркелгенін санау (Тарифтердің танымалдылығы)
SELECT t.tariff_name, COUNT(s.subscriber_id) AS subscriber_count
FROM tariffs t
LEFT JOIN subscriptions s ON t.tariff_id = s.tariff_id
GROUP BY t.tariff_name
ORDER BY subscriber_count DESC;

-- 4. Әр абоненттің жұмсаған жалпы интернет трафигін (Мегабайтпен) есептеу
SELECT s.first_name, s.last_name, SUM(iu.megabytes_used) AS total_megabytes
FROM subscribers s
JOIN internet_usage iu ON s.subscriber_id = iu.subscriber_id
GROUP BY s.subscriber_id, s.first_name, s.last_name
ORDER BY total_megabytes DESC;

-- 5. Қызметкерлердің орташа жалақысын және жалпы жалақы фондын есептеу
SELECT 
    COUNT(employee_id) AS total_employees,
    ROUND(AVG(salary), 2) AS avg_salary,
    SUM(salary) AS total_salary_fund
FROM employees;

-- 6. Төленген шоттардың жалпы сомасын (Revenue) анықтау
SELECT SUM(total_amount) AS total_paid_revenue
FROM invoices
WHERE status = 'Paid';

-- 7. Әр абоненттің жасаған қоңырауларының жалпы ұзақтығын (секундпен) табу
SELECT s.first_name, s.last_name, SUM(c.duration_seconds) AS total_call_duration_sec
FROM subscribers s
JOIN calls c ON s.subscriber_id = c.subscriber_id
GROUP BY s.subscriber_id, s.first_name, s.last_name
ORDER BY total_call_duration_sec DESC;

-- 8. Қалалар бойынша филиалдар санын санау
SELECT city, COUNT(branch_id) AS branch_count
FROM branches
GROUP BY city;

-- 9. Шағымдардың статустары бойынша санын топтастырып көрсету (мысалы, қаншасы Open, қаншасы Closed)
SELECT status, COUNT(complaint_id) AS complaint_count
FROM complaints
GROUP BY status;

-- 10. Жалпы интернет трафигі 5000 МБ-тан асатын абоненттерді сүзу (HAVING қолдану)
SELECT s.first_name, s.last_name, SUM(iu.megabytes_used) AS total_mb
FROM subscribers s
JOIN internet_usage iu ON s.subscriber_id = iu.subscriber_id
GROUP BY s.subscriber_id, s.first_name, s.last_name
HAVING SUM(iu.megabytes_used) > 5000
ORDER BY total_mb DESC;