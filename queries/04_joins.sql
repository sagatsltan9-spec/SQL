-- 1. Абоненттер мен оларға тиесілі SIM-карталардың нөмірлерін біріктіріп шығару (INNER JOIN)
SELECT s.first_name, s.last_name, sc.phone_number, sc.status AS sim_status, sc.activation_date
FROM subscribers s
JOIN sim_cards sc ON s.subscriber_id = sc.subscriber_id;

-- 2. Әр абоненттің аты-жөні мен олардың қазіргі тарифтік жоспарын көрсету
SELECT s.first_name, s.last_name, t.tariff_name, t.monthly_fee, sub.start_date
FROM subscribers s
JOIN subscriptions sub ON s.subscriber_id = sub.subscriber_id
JOIN tariffs t ON sub.tariff_id = t.tariff_id;

-- 3. Барлық абоненттерді және олардың тарифтерін шығару (Тариф алмағандар болса да көрсету - LEFT JOIN)
SELECT s.first_name, s.last_name, t.tariff_name
FROM subscribers s
LEFT JOIN subscriptions sub ON s.subscriber_id = sub.subscriber_id
LEFT JOIN tariffs t ON sub.tariff_id = t.tariff_id;

-- 4. Қызметкерлер мен олар жұмыс істейтін филиалдардың атауларын шығару
SELECT e.first_name, e.last_name, e.position, b.branch_name, b.city
FROM employees e
JOIN branches b ON e.branch_id = b.branch_id;

-- 5. Абоненттердің айлық шоттары мен олардың төлем статустарын біріктіру
SELECT s.first_name, s.last_name, i.billing_month, i.total_amount, i.status AS invoice_status
FROM invoices i
JOIN subscribers s ON i.subscriber_id = s.subscriber_id;

-- 6. Төлем жасаған абоненттердің тізімі мен төлем әдістерін көрсету
SELECT s.first_name, s.last_name, p.amount, p.payment_method, p.payment_date
FROM payments p
JOIN subscribers s ON p.subscriber_id = s.subscriber_id;

-- 7. Абоненттердің шағымдары мен оларды қарап жатқан қызметкерлердің аты-жөнін шығару
SELECT s.first_name AS subscriber_name, c.complaint_text, c.status AS complaint_status, 
       e.first_name AS employee_name, e.position
FROM complaints c
JOIN subscribers s ON c.subscriber_id = s.subscriber_id
LEFT JOIN employees e ON c.employee_id = e.employee_id;

-- 8. Абоненттердің қандай қосымша қызмет пакеттерін (+10GB, Роуминг т.б.) сатып алғанын көру
SELECT s.first_name, s.last_name, sp.package_name, sp.price, sub_p.purchase_date
FROM subscriber_packages sub_p
JOIN subscribers s ON sub_p.subscriber_id = s.subscriber_id
JOIN service_packages sp ON sub_p.package_id = sp.package_id;

-- 9. Абоненттердің жасаған қоңыраулары мен олардың ұзақтығын шығару
SELECT s.first_name, s.last_name, c.duration_seconds, c.call_type, c.call_date
FROM calls c
JOIN subscribers s ON c.subscriber_id = s.subscriber_id;

-- 10. Абоненттердің жұмсаған интернет сессиялары мен олардың көлемін көрсету
SELECT s.first_name, s.last_name, iu.megabytes_used, iu.session_date
FROM internet_usage iu
JOIN subscribers s ON iu.subscriber_id = s.subscriber_id
ORDER BY iu.megabytes_used DESC;