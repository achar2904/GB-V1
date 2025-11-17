-- Prompt Boss Dashboard database schema
-- ใช้กับ SQLite หรือฐานข้อมูลที่รองรับ SQL มาตรฐาน

PRAGMA foreign_keys = ON;

CREATE TABLE IF NOT EXISTS users (
    id            INTEGER PRIMARY KEY AUTOINCREMENT,
    user_code     TEXT NOT NULL UNIQUE,
    full_name     TEXT NOT NULL,
    group_name    TEXT NOT NULL,
    status        TEXT NOT NULL DEFAULT 'active',
    updated_at    TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS deposits (
    id             INTEGER PRIMARY KEY AUTOINCREMENT,
    reference_no   TEXT NOT NULL UNIQUE,
    user_id        INTEGER NOT NULL,
    channel        TEXT NOT NULL,
    bank_name      TEXT NOT NULL,
    amount         REAL NOT NULL,
    status         TEXT NOT NULL DEFAULT 'pending',
    created_at     TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS withdrawals (
    id             INTEGER PRIMARY KEY AUTOINCREMENT,
    request_no     TEXT NOT NULL UNIQUE,
    user_id        INTEGER NOT NULL,
    destination_bank TEXT NOT NULL,
    amount         REAL NOT NULL,
    approver       TEXT,
    status         TEXT NOT NULL DEFAULT 'pending',
    created_at     TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS activity_logs (
    id          INTEGER PRIMARY KEY AUTOINCREMENT,
    event_time  TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
    actor       TEXT NOT NULL,
    action      TEXT NOT NULL,
    description TEXT
);

-- ตัวอย่างข้อมูลเริ่มต้น
INSERT INTO users (user_code, full_name, group_name, status) VALUES
    ('U00123', 'วรัญญา นิลจันทร์', 'VIP A', 'active'),
    ('U00977', 'ศุภณัฐ ศิริชัย', 'Standard', 'suspended'),
    ('U10555', 'มัณฑนา สิทธิชัย', 'Premium', 'active')
ON CONFLICT(user_code) DO NOTHING;

INSERT INTO deposits (reference_no, user_id, channel, bank_name, amount, status) VALUES
    ('DP-98221', 1, 'Mobile Banking', 'กรุงไทย', 35000, 'success'),
    ('DP-98245', 1, 'PromptPay', 'กรุงเทพ', 5200, 'success'),
    ('DP-98290', 2, 'Counter', 'กสิกรไทย', 82400, 'pending')
ON CONFLICT(reference_no) DO NOTHING;

INSERT INTO withdrawals (request_no, user_id, destination_bank, amount, approver, status) VALUES
    ('WD-44112', 3, 'SCB', 55000, 'เอมรินทร์', 'processing'),
    ('WD-44123', 1, 'Krungthai', 22500, 'ชิตชนก', 'success'),
    ('WD-44128', 2, 'Bangkok Bank', 50500, NULL, 'pending')
ON CONFLICT(request_no) DO NOTHING;

INSERT INTO activity_logs (actor, action, description) VALUES
    ('ชิตชนก', 'ปรับวงเงิน', 'เพิ่มวงเงินถอนของ U10555 เป็น 150,000'),
    ('เอมรินทร์', 'ส่งออกไฟล์', 'ดาวน์โหลดรายงาน Time Attendance'),
    ('ระบบ', 'บล็อกผู้ใช้', 'U00977 ล็อกอินผิด 4 ครั้ง');

-- ตัวอย่างการเพิ่มข้อมูล
-- INSERT INTO users (user_code, full_name, group_name, status)
-- VALUES ('U20001', 'ธนกฤต สุวรรณ', 'Premium', 'active');

-- ตัวอย่างการลบข้อมูล
-- DELETE FROM deposits WHERE reference_no = 'DP-98221';
