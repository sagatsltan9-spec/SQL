-- 1. Ай сайынғы абоненттік төлемі 3000 теңгеден жоғары және интернет көлемі 30 ГБ-тан көп тарифтерді табу
SELECT tariff_name, monthly_fee, internet_gb, minutes_cnt 
FROM tariffs 
WHERE monthly_fee > 3000 AND internet_gb >= 30;

-- 2. Телефон нөмірі белгілі бір кодпен басталатын (мысалы, Beeline кодтары: +7775 немесе +7771) абоненттерді сүзу
SELECT first_name, last_name, phone_number, address 
FROM subscribers 
WHERE phone_number LIKE '+777%';

-- 3. Белгілі бір уақыт аралығында (мысалы, 2026 жылдың наурыз айында) тіркелген абоненттерді табу
SELECT first_name, last_name, phone_number, registration_date 
FROM subscribers 
WHERE registration_date BETWEEN '2026-03-01' AND '2026-03-31'
ORDER BY registration_date;

-- 4. Жалақысы 200 000 мен 280 000 теңге аралығындағы қызметкерлерді шығару
SELECT first_name, last_name, position, salary 
FROM employees 
WHERE salary BETWEEN 200000 AND 250000;

-- 5. Статусы 'Unpaid' (төленбеген) немесе 'Overdue' (мерзімі өткен) шоттарды сүзу
SELECT invoice_id, subscriber_id, billing_month, total_amount, status 
FROM invoices 
WHERE status IN ('Unpaid', 'Overdue');

-- 6. Түрлері 'Intercity' (қалааралық) немесе 'International' (халықаралық) болатын ұзақ қоңырауларды табу
SELECT call_id, subscriber_id, duration_seconds, call_type, call_date 
FROM calls 
WHERE call_type IN ('Intercity', 'International')
ORDER BY duration_seconds DESC;

-- 7. Мекенжайында 'Алматы' сөзі бар абоненттерді іздеу (мәтін бойынша сүзгі)
SELECT first_name, last_name, phone_number, address 
FROM subscribers 
WHERE address LIKE '%Алматы%';

-- 8. Белсенді емес немесе бұғатталған ('Blocked', 'Expired') SIM-карталарды шығару
SELECT sim_id, subscriber_id, phone_number, status, activation_date 
FROM sim_cards 
WHERE status != 'Active';

-- 9. 2000 мегабайттан (2 ГБ) артық интернет трафигін жұмсаған сессияларды сүзу
SELECT usage_id, subscriber_id, megabytes_used, session_date 
FROM internet_usage 
WHERE megabytes_used > 2000
ORDER BY megabytes_used DESC;

-- 10. Шағымдардың ішінен статусы әлі шешілмеген ('Open' немесе 'In Progress') жағдайларды табу
SELECT complaint_id, subscriber_id, complaint_text, status, created_at 
FROM complaints 
WHERE status IN ('Open', 'In Progress')
ORDER BY created_at DESC;