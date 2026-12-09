-- 1. UPDATE: Белгілі бір абоненттің электронды поштасы мен мекенжайын жаңарту
UPDATE subscribers
SET email = 'azamat.new@gmail.com', address = 'Алматы қ., Достық даңғылы, 150'
WHERE subscriber_id = 1;

-- 2. UPDATE: Тарифтің ай сайынғы төлемін белгіленген пайызға өзгерту (мысалы, Start тарифін қымбаттату)
UPDATE tariffs
SET monthly_fee = 2190.00
WHERE tariff_name LIKE '%Start%';

-- 3. UPDATE: Белгілі бір шоттың статусын 'Unpaid'-тан 'Paid'-қа ауыстыру (Төленді деп белгілеу)
UPDATE invoices
SET status = 'Paid'
WHERE invoice_id = 1;

-- 4. CASE OPERATOR: Тарифтердің бағасына қарап олардың деңгейін (Санат / Category) шартты түрде анықтау
SELECT tariff_name, monthly_fee,
    CASE 
        WHEN monthly_fee < 3000 THEN 'Эконом'
        WHEN monthly_fee BETWEEN 3000 AND 6000 THEN 'Стандарт'
        ELSE 'Премиум / Бизнес'
    END AS tariff_category
FROM tariffs;

-- 5. CASE OPERATOR: Интернет трафигінің көлеміне байланысты абоненттерге бағалау беру
SELECT s.first_name, s.last_name, SUM(iu.megabytes_used) AS total_mb,
    CASE 
        WHEN SUM(iu.megabytes_used) > 10000 THEN 'Белсенді интернет қолданушы'
        WHEN SUM(iu.megabytes_used) BETWEEN 2000 AND 10000 THEN 'Орташа қолданушы'
        ELSE 'Аз тұтынушы'
    END AS user_activity_type
FROM subscribers s
JOIN internet_usage iu ON s.subscriber_id = iu.subscriber_id
GROUP BY s.subscriber_id, s.first_name, s.last_name;

-- 6. CASE OPERATOR: Шоттардың статусын қазақша түсіндірмемен шығару
SELECT invoice_id, subscriber_id, total_amount, status,
    CASE 
        WHEN status = 'Paid' THEN 'Төленген'
        WHEN status = 'Unpaid' THEN 'Төленмеген'
        ELSE 'Мерзімі өткен'
    END AS status_description
FROM invoices;

-- 7. DELETE: Статусы 'Cancelled' (жойылған) немесе мерзімі өтіп кеткен ескі жазылымдарды өшіру
DELETE FROM subscriptions
WHERE status = 'Cancelled';

-- 8. DELETE: Белгілі бір мерзімнен бұрын жасалған және жабылған ескі шағымдарды тазарту
DELETE FROM complaints
WHERE status = 'Closed' AND created_at < '2026-01-01';

-- 9. DELETE: Ешқандай байланысы жоқ немесе қате енгізілген уақытша төлемдерді жою
DELETE FROM payments
WHERE amount <= 0;

-- 10. Тексеру: Өзгерістерден кейінгі абоненттердің тізімін көру
SELECT subscriber_id, first_name, last_name, email, address 
FROM subscribers 
ORDER BY subscriber_id;