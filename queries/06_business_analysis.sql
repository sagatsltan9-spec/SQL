-- 1. ARPU (Average Revenue Per User - Орташа абоненттік табыс)
-- Абоненттердің шоттары бойынша орташа айлық төлем сомасын есептеу
SELECT ROUND(AVG(total_amount), 2) AS arpu_amount
FROM invoices;

-- 2. Ең танымал тарифтер (Most Popular Tariffs)
-- Қай тарифке қанша белсенді абонент тіркелгенін анықтау
SELECT 
    t.tariff_name, 
    t.monthly_fee, 
    t.internet_gb, 
    COUNT(subs.subscriber_id) AS active_subscribers
FROM tariffs t
JOIN subscriptions subs ON t.tariff_id = subs.tariff_id
WHERE subs.status = 'Active'
GROUP BY t.tariff_id, t.tariff_name, t.monthly_fee, t.internet_gb
ORDER BY active_subscribers DESC;

-- 3. Интернетті (гигабайтты) ең көп тұтынатын абоненттер (Top Internet Consumers)
SELECT 
    s.first_name, 
    s.last_name, 
    s.phone_number, 
    SUM(iu.megabytes_used) AS total_mb,
    ROUND(SUM(iu.megabytes_used) / 1024, 2) AS total_gb
FROM subscribers s
JOIN internet_usage iu ON s.subscriber_id = iu.subscriber_id
GROUP BY s.subscriber_id, s.first_name, s.last_name, s.phone_number
ORDER BY total_mb DESC
LIMIT 5;

-- 4. Компанияның ай сайынғы жалпы түсімі (Total Monthly Revenue / Биллинг бойынша)
SELECT 
    billing_month, 
    COUNT(invoice_id) AS total_invoices,
    SUM(total_amount) AS total_billed_amount,
    SUM(CASE WHEN status = 'Paid' THEN total_amount ELSE 0 END) AS collected_revenue
FROM invoices
GROUP BY billing_month
ORDER BY billing_month DESC;

-- 5. Ең ұзақ телефон қоңырауларын жасайтын абоненттердің рейтингі
SELECT 
    s.first_name, 
    s.last_name, 
    c.call_type, 
    c.duration_seconds, 
    c.call_date
FROM calls c
JOIN subscribers s ON c.subscriber_id = s.subscriber_id
ORDER BY c.duration_seconds DESC
LIMIT 5;

-- 6. Төленбеген шоттары бар абоненттердің жалпы берешегі (Debt Analysis)
SELECT 
    COUNT(invoice_id) AS unpaid_invoices_count,
    SUM(total_amount) AS total_debt_amount
FROM invoices
WHERE status = 'Unpaid';

-- 7. Қосымша қызмет пакеттерін (+10GB, Роуминг т.б.) ең көп сатып алатын қызметтер рейтингі
SELECT 
    sp.package_name, 
    sp.price, 
    COUNT(sub_p.subscriber_id) AS purchased_count,
    SUM(sp.price) AS total_package_revenue
FROM service_packages sp
LEFT JOIN subscriber_packages sub_p ON sp.package_id = sub_p.package_id
GROUP BY sp.package_id, sp.package_name, sp.price
ORDER BY purchased_count DESC;

-- 8. Филиалдар бойынша қызметкерлер саны мен олардың орташа жалақысы
SELECT 
    b.branch_name, 
    b.city, 
    COUNT(e.employee_id) AS employee_count,
    ROUND(AVG(e.salary), 2) AS avg_branch_salary
FROM branches b
LEFT JOIN employees e ON b.branch_id = e.branch_id
GROUP BY b.branch_id, b.branch_name, b.city;