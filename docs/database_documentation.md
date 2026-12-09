# Database Documentation: Telecommunication Management System (`telecom_db`)

## 1. Жалпы архитектура (Database Architecture)
`telecom_db` деректер базасы 3-ші нормалды формаға (3NF) келтірілген **15 өзара байланысқан кестеден** тұрады. Бұл деректердің қайталануын (redundancy) болдырмауға және жаңарту/өшіру кезінде ақпараттың тұтастығын сақтауға мүмкіндік береді.

---

## 2. Кестелердің егжей-тегжейлі сипаттамасы (Tables Specification)

### А. Ұйымдық құрылым және персонал
1. **`branches` (Филиалдар):** Компанияның қалалардағы кеңселері туралы ақпарат.
   * *Негізгі бағандар:* `branch_id` (PK), `branch_name`, `city`, `address`, `phone`.
2. **`employees` (Қызметкерлер):** Филиалдарда жұмыс істейтін мамандар.
   * *Негізгі бағандар:* `employee_id` (PK), `branch_id` (FK -> `branches`), `first_name`, `last_name`, `position`, `hire_date`, `salary`.

### Б. Абоненттер және нөмірлік қор
3. **`subscribers` (Абоненттер):** Жеке тұлғалар — байланыс қызметін тұтынушылар.
   * *Негізгі бағандар:* `subscriber_id` (PK), `first_name`, `last_name`, `iin` (UNIQUE, 12 таңба), `phone_number` (UNIQUE), `email`, `address`, `registration_date`.
4. **`sim_cards` (SIM-карталар):** Абоненттерге берілген физикалық/электронды SIM-карталар.
   * *Негізгі бағандар:* `sim_id` (PK), `subscriber_id` (FK -> `subscribers`), `iccid` (UNIQUE), `phone_number` (UNIQUE), `status`, `activation_date`.

### В. Тарифтер мен жазылымдар
5. **`tariffs` (Тарифтер):** Қолданыстағы тарифтік жоспарлар каталогы.
   * *Негізгі бағандар:* `tariff_id` (PK), `tariff_name`, `monthly_fee`, `internet_gb`, `minutes_cnt`, `sms_cnt`, `is_active`.
6. **`subscriptions` (Жазылымдар):** Абонент пен тариф арасындағы байланыс.
   * *Негізгі бағандар:* `subscription_id` (PK), `subscriber_id` (FK), `tariff_id` (FK), `start_date`, `end_date`, `status`.
7. **`tariff_history` (Тариф тарихы):** Абоненттің бір тарифтен екінші тарифке ауысу журналы.
   * *Негізгі бағандар:* `history_id` (PK), `subscriber_id` (FK), `old_tariff_id` (FK), `new_tariff_id` (FK), `change_date`.

### Г. Трафик және қызметтерді тұтыну
8. **`calls` (Қоңыраулар):** Шығыс қоңыраулар детализациясы.
   * *Негізгі бағандар:* `call_id` (PK), `subscriber_id` (FK), `call_date`, `duration_seconds`, `call_type` (`Local`, `Intercity`, `International`).
9. **`sms_usage` (SMS қолданысы):** Жіберілген SMS хабарламалар тізімі.
   * *Негізгі бағандар:* `sms_id` (PK), `subscriber_id` (FK), `sms_date`, `recipient_number`.
10. **`internet_usage` (Интернет трафик):** Мобильді интернет сессиялары.
    * *Негізгі бағандар:* `usage_id` (PK), `subscriber_id` (FK), `session_date`, `megabytes_used`.
11. **`service_packages` (Қосымша пакеттер):** Бір реттік немесе қосымша опциялар (+10 GB, Роуминг).
    * *Негізгі бағандар:* `package_id` (PK), `package_name`, `price`, `description`.
12. **`subscriber_packages` (Сатып алынған пакеттер):** Абоненттердің қосқан қосымша қызметтері.
    * *Негізгі бағандар:* `sub_package_id` (PK), `subscriber_id` (FK), `package_id` (FK), `purchase_date`.

### Д. Биллинг, төлемдер және қолдау қызметі
13. **`invoices` (Айлық шоттар):** Абоненттерге есептелген ай сайынғы төлем түбіртектері.
    * *Негізгі бағандар:* `invoice_id` (PK), `subscriber_id` (FK), `billing_month`, `total_amount`, `due_date`, `status` (`Paid`, `Unpaid`, `Overdue`).
14. **`payments` (Төлемдер):** Клиенттердің шоттарды өтеу транзакциялары.
    * *Негізгі бағандар:* `payment_id` (PK), `subscriber_id` (FK), `invoice_id` (FK), `amount`, `payment_date`, `payment_method`.
15. **`complaints` (Шағымдар):** Техникалық немесе қаржылық сұрақтар бойынша өтініштер.
    * *Негізгі бағандар:* `complaint_id` (PK), `subscriber_id` (FK), `employee_id` (FK), `complaint_text`, `status`, `created_at`.

---

## 3. Деректер тұтастығы және сілтемелік ережелер (Integrity & Constraints)
* **Каскадты өшіру (`ON DELETE CASCADE`):** Абонент жүйеден өшірілген жағдайда оның SIM-карталары, трафик тарихы, шоттары және төлемдері автоматты түрде жойылады.
* **Шектеулі өшіру (`ON DELETE RESTRICT`):** Егер тарифке кем дегенде бір абонент қосылып тұрса, ол тарифті `tariffs` кестесінен өшіруге тыйым салынады.
* **Деректерді тексеру (`CHECK`):**
  * ЖСН (`iin`) қатаң түрде 12 цифрдан тұруы тиіс (`^[0-9]{12}$`).
  * Телефон нөмірлері халықаралық қазақстандық форматқа сай болуы шарт (`^\+7[0-9]{10}$`).
  * Бағалар, жалақы, қоңырау ұзақтығы және интернет трафик мәндері нөлден төмен болмауы қадағаланады.

## 4. Өнімділікті оңтайландыру (Indexing Strategy)
Үлкен көлемдегі деректермен жылдам жұмыс істеу үшін келесі индекстер құрылған:
* `idx_subscribers_phone` — нөмір бойынша абонентті лезде іздеу үшін;
* `idx_calls_subscriber_date` және `idx_internet_subscriber_date` — айлық биллинг кезінде әр абоненттің трафигін жылдам есептеу үшін;
* `idx_invoices_billing_month` — айлар бойынша қаржылық есептерді сүзуді жеделдету үшін.