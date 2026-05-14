-- Зөвхөн username, age баганыг харуулна
SELECT username, age FROM users;

-- 50-аас дээш настай бүх хэрэглэгчийг харуулна
SELECT * FROM users WHERE age > 50;

-- username-д 'linda' агуулсан хэрэглэгчдийг хайна (том/жижэг үсэг хамаагүй)
-- % тэмдэг = ямар ч тэмдэгт байж болно гэсэн утга
SELECT * FROM users WHERE username LIKE '%linda%';

-- 20-30 насны эмэгтэй хэрэглэгчдийг шүүнэ (AND = хоёр нөхцөл хоёулаа биелэх ёстой)
SELECT * FROM users WHERE age >= 20 AND age <= 30 AND gender = 'F';

-- Насаар нь буурах дарааллаар эрэмбэлж, зөвхөн эхний 10-ийг авна
SELECT * FROM users ORDER BY age DESC LIMIT 10;
-- id=5 хэрэглэгчийн bio-г тодорхой утгаар солино
UPDATE users SET bio = 'bi medeellin sand durtai' WHERE id = 5;

-- ⚠️ WHERE байхгүй = БҮГДИЙН насыг 1-ээр нэмнэ (аюултай!)
UPDATE users SET age = age + 1;

-- bio нь NULL (хоосон) байгаа хэрэглэгчдэд утга оноох
-- IS NULL гэж бичих ёстой, = NULL буруу!
UPDATE users SET bio = 'medeelel baihgvi' WHERE bio IS NULL;
-- id=10 хэрэглэгчийг устгана
DELETE FROM users WHERE id = 10;

-- 18-аас доош настай хэрэглэгчдийг устгана
DELETE FROM users WHERE age < 18;

-- ⛔ WHERE байхгүй = ХҮСНЭГТИЙН БҮХ ӨГӨГДЛИЙГ устгана! Маш аюултай!
-- Шинэ хэрэглэгч нэмнэ (багануудын дараалал, утгуудын дараалал таарч байх ёстой)
INSERT INTO users (username, password, gender, age, bio)
VALUES ('sql_master', 'password123', 'M', 25, 'SQL bol huch chadal');* FROM bank_transactions t WHERE t.balance = (  SELECT MIN(balance)  FROM bank_transactions) ORDER BY t.transaction_date DESC LIMIT 1;
   -- Эмэгтэй хэрэглэгчдийн тоог тоолно
SELECT COUNT(*) FROM users WHERE gender = 'F';

-- Давхардалгүй өөр өөр насны тоог тоолно
SELECT COUNT(DISTINCT age) FROM users;

-- Гүйлгээний хамгийн бага ба хамгийн их дүнг нэгэн зэрэг харуулна
SELECT MIN(amount), MAX(amount) FROM bank_transactions;

-- 'a' үсгээр эхэлсэн хэрэглэгчдийн тоо
SELECT COUNT(*) FROM users WHERE username LIKE 'a%';

-- user_id=101 хэрэглэгчийн нийт хийсэн гүйлгээний нийлбэр дүн
SELECT SUM(amount) FROM bank_transactions WHERE user_id = 101;

-- 30-аас дээш настай хэрэглэгчдийн дундаж нас
SELECT AVG(age) FROM users WHERE age > 30;

-- ⚠️ bio=NULL буруу бичилт! IS NULL гэж заавал бичих ёстой
-- Энэ query үр дүн буцаахгүй (0 мөр)
SELECT COUNT(*) FROM users WHERE bio = NULL;

-- 'withdraw' гүйлгээнүүдийг дүнгээр өсөх дарааллаар эрэмбэлж, хамгийн бага 5-ийг харуулна
SELECT * FROM bank_transactions
WHERE transaction_type = 'withdraw'
ORDER BY amount ASC LIMIT 5;

-- 'J' үсгээр эхэлсэн, 18-аас дээш настай эрэгтэй хэрэглэгчдийн дундаж нас
SELECT AVG(age) FROM users
WHERE username LIKE 'J%' AND age > 18 AND gender = 'M';

-- Тодорхой нэртэй гүйлгээний тоо болон нийт дүнг нэгэн зэрэг харуулна
SELECT COUNT(*), SUM(amount) FROM bank_transactions
WHERE description = 'Automated transaction #1000';

-- 20-40 насны хэрэглэгчдийн хамгийн их насыг 'oldes_young_adult' нэрээр харуулна
-- BETWEEN = >= 20 AND <= 40 гэсэнтэй адил
SELECT MAX(age) AS oldes_young_adult FROM users WHERE age BETWEEN 20 AND 40;

-- 2024 оны 1-р сараас хойш хийсэн 'deposit' гүйлгээний нийт дүн
SELECT SUM(amount) FROM bank_transactions
WHERE transaction_type = 'deposit' AND transaction_date >= '2024-01-01';

-- Гүйлгээний хүснэгтэд хэдэн өөр хэрэглэгч байгааг тоолно (давхардалгүй)
SELECT COUNT(DISTINCT user_id) FROM bank_transactions;

-- ⚠️ '%_99' ба '%_01' хоёуланд нь нийцэх username байхгүй тул үр дүн 0 байх магадлалтай
-- _ тэмдэг = яг 1 ямар нэгэн тэмдэгт
SELECT COUNT(*) FROM users WHERE username LIKE '%_99' AND username LIKE '%_01';

-- Хамгийн бага үлдэгдэлтэй үеийн хамгийн сүүлийн 1 гүйлгээг харуулна
-- Subquery дотор MIN(balance)-г олж, гадна WHERE-р шүүнэ
SELECT * FROM bank_transactions t
WHERE t.balance = (SELECT MIN(balance) FROM bank_transactions)
ORDER BY t.transaction_date DESC
LIMIT 1;

ТэмдэгтУтга%Ямар ч тоотой тэмдэгт (LIKE-д хэрэглэнэ)_Яг 1 тэмдэгт (LIKE-д хэрэглэнэ)IS NULLУтгагүй мөрийг шалгана (= NULL буруу!)DISTINCTДавхардлыг хаснаBETWEEN a AND b>= a AND <= b -тэй адилASБаганад өөр нэр өгнө (alias)⚠️ WHERE-гүй UPDATE/DELETEБүх өгөгдөлд нөлөөлнө — болгоомжтой!