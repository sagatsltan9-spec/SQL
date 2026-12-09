-- 1. Барлық абоненттердің тізімін көру
SELECT * FROM subscribers;

-- 2. Барлық тарифтерді және олардың бағасын көру
SELECT tariff_name, monthly_fee, internet_gb, minutes_cnt 
FROM tariffs;

-- 3. Тек белсенді (is_active = TRUE) тарифтерді шығару
SELECT tariff_name, monthly_fee, internet_gb 
FROM tariffs 
WHERE is_active = TRUE;

-- 4. Филиалдардың орналасқан қалалары мен атауларын көру
SELECT branch_name, city, phone 
FROM branches;

-- 5. Қызметкерлердің аты-жөні мен лауазымын (позициясын) шығару
SELECT first_name, last_name, position, salary 
FROM employees;

-- 6. Барлық SIM-карталардың күйін (status) тексеру
SELECT sim_id, phone_number, status, activation_date 
FROM sim_cards;

-- 7. Айлық шоттардың ішінен төленбегендерін (`Unpaid`) табу
SELECT invoice_id, subscriber_id, billing_month, total_amount, status 
FROM invoices 
WHERE status = 'Unpaid';

-- 8. Қосымша қызмет пакеттерінің тізімі мен бағасын көру
SELECT package_name, price, description 
FROM service_packages;

-- 9. Төлемдер тарихын көрсету (қай клиент қанша аթа төледі)
SELECT payment_id, subscriber_id, amount, payment_method, payment_date 
FROM payments;

-- 10. Абоненттердің шағымдарын (complaints) көру
SELECT complaint_id, subscriber_id, complaint_text, status, created_at 
FROM complaints;