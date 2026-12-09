-- 1. Филиалдар (branches)
CREATE TABLE branches (
    branch_id SERIAL PRIMARY KEY,
    branch_name VARCHAR(100) NOT NULL,
    city VARCHAR(50) NOT NULL,
    address TEXT,
    phone VARCHAR(20)
);

-- 2. Қызметкерлер (employees)
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    branch_id INT REFERENCES branches(branch_id) ON DELETE SET NULL,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    position VARCHAR(100),
    hire_date DATE,
    salary NUMERIC(10, 2)
);

-- 3. Абоненттер (subscribers)
CREATE TABLE subscribers (
    subscriber_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    iin VARCHAR(12) UNIQUE NOT NULL,
    phone_number VARCHAR(20) UNIQUE NOT NULL,
    email VARCHAR(100),
    address TEXT,
    registration_date DATE DEFAULT CURRENT_DATE
);

-- 4. Тарифтер (tariffs)
CREATE TABLE tariffs (
    tariff_id SERIAL PRIMARY KEY,
    tariff_name VARCHAR(100) NOT NULL,
    monthly_fee NUMERIC(10, 2) NOT NULL,
    internet_gb INT NOT NULL,
    minutes_cnt INT NOT NULL,
    sms_cnt INT NOT NULL,
    is_active BOOLEAN DEFAULT TRUE
);

-- 5. SIM-карталар (sim_cards)
CREATE TABLE sim_cards (
    sim_id SERIAL PRIMARY KEY,
    subscriber_id INT REFERENCES subscribers(subscriber_id) ON DELETE CASCADE,
    iccid VARCHAR(20) UNIQUE NOT NULL,
    phone_number VARCHAR(20) UNIQUE NOT NULL,
    status VARCHAR(20) DEFAULT 'Active',
    activation_date DATE DEFAULT CURRENT_DATE
);

-- 6. Жазылымдар (subscriptions)
CREATE TABLE subscriptions (
    subscription_id SERIAL PRIMARY KEY,
    subscriber_id INT REFERENCES subscribers(subscriber_id) ON DELETE CASCADE,
    tariff_id INT REFERENCES tariffs(tariff_id) ON DELETE RESTRICT,
    start_date DATE DEFAULT CURRENT_DATE,
    end_date DATE,
    status VARCHAR(20) DEFAULT 'Active'
);

-- 7. Тариф тарихы (tariff_history)
CREATE TABLE tariff_history (
    history_id SERIAL PRIMARY KEY,
    subscriber_id INT REFERENCES subscribers(subscriber_id) ON DELETE CASCADE,
    old_tariff_id INT REFERENCES tariffs(tariff_id),
    new_tariff_id INT REFERENCES tariffs(tariff_id),
    change_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 8. Қоңыраулар (calls)
CREATE TABLE calls (
    call_id SERIAL PRIMARY KEY,
    subscriber_id INT REFERENCES subscribers(subscriber_id) ON DELETE CASCADE,
    call_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    duration_seconds INT NOT NULL,
    call_type VARCHAR(20)
);

-- 9. SMS қолданысы (sms_usage)
CREATE TABLE sms_usage (
    sms_id SERIAL PRIMARY KEY,
    subscriber_id INT REFERENCES subscribers(subscriber_id) ON DELETE CASCADE,
    sms_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    recipient_number VARCHAR(20)
);

-- 10. Интернет трафик (internet_usage)
CREATE TABLE internet_usage (
    usage_id SERIAL PRIMARY KEY,
    subscriber_id INT REFERENCES subscribers(subscriber_id) ON DELETE CASCADE,
    session_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    megabytes_used NUMERIC(10, 2) NOT NULL
);

-- 11. Қосымша қызмет пакеттері (service_packages)
CREATE TABLE service_packages (
    package_id SERIAL PRIMARY KEY,
    package_name VARCHAR(100) NOT NULL,
    price NUMERIC(10, 2) NOT NULL,
    description TEXT
);

-- 12. Абоненттің қосымша пакеттері (subscriber_packages)
CREATE TABLE subscriber_packages (
    sub_package_id SERIAL PRIMARY KEY,
    subscriber_id INT REFERENCES subscribers(subscriber_id) ON DELETE CASCADE,
    package_id INT REFERENCES service_packages(package_id) ON DELETE CASCADE,
    purchase_date DATE DEFAULT CURRENT_DATE
);

-- 13. Айлық шоттар (invoices)
CREATE TABLE invoices (
    invoice_id SERIAL PRIMARY KEY,
    subscriber_id INT REFERENCES subscribers(subscriber_id) ON DELETE CASCADE,
    billing_month VARCHAR(7) NOT NULL,
    total_amount NUMERIC(10, 2) NOT NULL,
    due_date DATE,
    status VARCHAR(20) DEFAULT 'Unpaid'
);

-- 14. Төлемдер (payments)
CREATE TABLE payments (
    payment_id SERIAL PRIMARY KEY,
    subscriber_id INT REFERENCES subscribers(subscriber_id) ON DELETE CASCADE,
    invoice_id INT REFERENCES invoices(invoice_id) ON DELETE SET NULL,
    amount NUMERIC(10, 2) NOT NULL,
    payment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    payment_method VARCHAR(50)
);

-- 15. Шағымдар (complaints)
CREATE TABLE complaints (
    complaint_id SERIAL PRIMARY KEY,
    subscriber_id INT REFERENCES subscribers(subscriber_id) ON DELETE CASCADE,
    employee_id INT REFERENCES employees(employee_id) ON DELETE SET NULL,
    complaint_text TEXT NOT NULL,
    status VARCHAR(20) DEFAULT 'Open',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);