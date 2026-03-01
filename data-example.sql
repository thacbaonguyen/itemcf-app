use itemcf;

CREATE TABLE users (
    id   INT          NOT NULL AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    PRIMARY KEY (id)
);

CREATE TABLE products (

    id   INT          NOT NULL AUTO_INCREMENT,
    name VARCHAR(200) NOT NULL,
    PRIMARY KEY (id)
);

CREATE TABLE reviews (
    id         INT  NOT NULL AUTO_INCREMENT,
    content    TEXT,
    rating     INT  NOT NULL CHECK (rating BETWEEN 1 AND 5),
    user_id    INT  NOT NULL,
    product_id INT  NOT NULL,
    PRIMARY KEY (id),
    INDEX idx_reviews_product (product_id),
    INDEX idx_reviews_user    (user_id)
);

CREATE TABLE orders (
    id         INT NOT NULL AUTO_INCREMENT,
    user_id    INT NOT NULL,
    product_id INT NOT NULL,
    PRIMARY KEY (id),
    INDEX idx_orders_user    (user_id),
    INDEX idx_orders_product (product_id)
);

CREATE TABLE wishlists (
    id      INT NOT NULL AUTO_INCREMENT,
    user_id INT NOT NULL,
    PRIMARY KEY (id),
    INDEX idx_wishlists_user (user_id)
);

CREATE TABLE wishlist_products (
    id           INT NOT NULL AUTO_INCREMENT,
    product_id   INT NOT NULL,
    wish_list_id INT NOT NULL,
    PRIMARY KEY (id),
    INDEX idx_wlp_wishlist (wish_list_id),
    INDEX idx_wlp_product  (product_id)
);

CREATE TABLE product_similarity (
    pid1  INT    NOT NULL,
    pid2  INT    NOT NULL,
    score DOUBLE NOT NULL,
    PRIMARY KEY (pid1, pid2),
    INDEX idx_pid1_score (pid1, score DESC)
);

INSERT INTO users (name) VALUES
('An Nguyen'),
('Binh Tran'),
('Chi Le'),
('Dung Pham'),
('Em Hoang'),
('Phong Vu'),
('Giang Do'),
('Hoa Nguyen'),
('Hung Bui'),
('Lan Thi'),
('Mai Vo'),
('Nam Dang'),
('Oanh Ly'),
('Phuong Cao'),
('Quynh Dinh'),
('Son Thai'),
('Thu Ngo'),
('Tien Luong'),
('Uyen Trinh'),
('Van Phan');

INSERT INTO products (name) VALUES
('Laptop Dell XPS 15'),           -- 1
('Laptop MacBook Pro 14'),        -- 2
('Chuột không dây Logitech MX'),  -- 3
('Bàn phím cơ Keychron K2'),      -- 4
('Màn hình LG 27inch 4K'),        -- 5
('iPhone 15 Pro'),                -- 6
('Samsung Galaxy S24'),           -- 7
('Tai nghe AirPods Pro'),         -- 8
('Sạc dự phòng Anker 20000mAh'), -- 9
('Ốp lưng MagSafe iPhone'),       -- 10
('Áo thun nam basic trắng'),      -- 11
('Quần jeans nam slim fit'),      -- 12
('Áo sơ mi nam kẻ sọc'),         -- 13
('Giày sneaker nam Nike'),        -- 14
('Dép sandal nam Adidas'),        -- 15
('Váy hoa nữ dáng A'),           -- 16
('Áo blouse nữ tay dài'),        -- 17
('Quần culottes nữ'),             -- 18
('Giày cao gót nữ 7cm'),         -- 19
('Túi xách nữ da PU'); 

INSERT INTO reviews (content, rating, user_id, product_id) VALUES
('Laptop rất mạnh, pin trâu', 5, 1, 1),
('Màn hình đẹp, bàn phím tốt', 4, 1, 2),
('Chuột cầm rất vừa tay', 5, 1, 3),
('Bàn phím gõ sướng', 4, 1, 4),
('Dùng làm việc rất ổn', 5, 2, 1),
('MacBook mượt mà, ổn định', 5, 2, 2),
('Màn hình sắc nét', 4, 2, 5),
('Dell XPS build chất lượng', 4, 3, 1),
('Chuột Logitech dùng lâu không mỏi', 5, 3, 3),
('Màn 4K rất đẹp', 5, 3, 5),
('MacBook pin 12 tiếng, tuyệt', 5, 4, 2),
('Bàn phím cơ gõ rất thích', 4, 4, 4),
('Chuột nhẹ kết nối ổn', 4, 4, 3),
('Laptop Dell chạy mát', 4, 5, 1),
('Màn hình LG rất sắc', 5, 5, 5),
('Bàn phím Keychron đáng tiền', 5, 5, 4),
('Dell XPS gaming nhẹ ổn', 3, 6, 1),
('MacBook thiết kế sang', 4, 6, 2),
('Chuột kết nối Bluetooth tốt', 4, 6, 3),
('Màn hình rộng làm việc thoải mái', 5, 7, 5),
('Bàn phím cơ switch brown êm', 4, 7, 4),
('iPhone 15 Pro camera siêu đẹp', 5, 6, 6),
('AirPods Pro tiếng hay', 5, 6, 8),
('Samsung S24 màn hình đẹp', 5, 7, 7),
('Sạc dự phòng Anker đủ dùng cả ngày', 4, 7, 9),
('iPhone chụp ảnh cực nét', 5, 8, 6),
('AirPods chống ồn tốt', 4, 8, 8),
('Ốp lưng MagSafe tiện dụng', 4, 8, 10),
('S24 Ultra sắc nét', 4, 9, 7),
('Sạc dự phòng đầy 3 lần', 5, 9, 9),
('iPhone 15 Pro mượt', 4, 9, 6),
('AirPods Pro 2 cải thiện nhiều', 5, 10, 8),
('iPhone 15 Pro titanium nhẹ', 5, 10, 6),
('Ốp MagSafe gắn chắc', 4, 10, 10),
('Samsung pin 5000mAh trâu', 5, 11, 7),
('Anker sạc nhanh ổn định', 4, 11, 9),
('AirPods kết nối nhanh', 4, 11, 8),
('iPhone 15 giá cao nhưng xứng', 4, 12, 6),
('S24 Android mượt mà', 4, 12, 7),
('Anker sạc 65W rất nhanh', 5, 12, 9),
('AirPods Pro transparency mode tốt', 5, 13, 8),
('Ốp lưng đẹp bảo vệ tốt', 3, 13, 10),
('Samsung camera 200MP', 5, 13, 7),
('Áo thun chất cotton mát', 5, 1, 11),
('Quần jeans đứng form đẹp', 4, 1, 12),
('Áo sơ mi mặc đi làm ổn', 4, 2, 13),
('Sneaker Nike đế êm', 5, 2, 14),
('Áo thun basic mặc được nhiều kiểu', 4, 14, 11),
('Quần jeans slim vừa vặn', 5, 14, 12),
('Sandal Adidas nhẹ thoáng', 4, 14, 15),
('Áo sơ mi kẻ sọc lịch sự', 5, 15, 13),
('Giày Nike chạy bộ tốt', 5, 15, 14),
('Áo thun thoáng mặc mùa hè', 4, 15, 11),
('Quần jeans wash nhạt đẹp', 4, 16, 12),
('Dép Adidas siêu nhẹ', 5, 16, 15),
('Nike Air Force trắng classic', 5, 16, 14),
('Áo sơ mi cotton không nhăn', 4, 17, 13),
('Áo thun oversized trendy', 5, 17, 11),
('Sandal đi biển thoải mái', 4, 17, 15),
('Váy hoa xinh, chất vải mềm', 5, 3, 16),
('Áo blouse thanh lịch', 4, 3, 17),
('Quần culottes mặc đi làm đẹp', 5, 4, 18),
('Giày cao gót êm chân', 4, 4, 19),
('Váy dáng A che khuyết điểm tốt', 5, 18, 16),
('Áo blouse tay dài che nắng', 4, 18, 17),
('Túi xách da PU bền đẹp', 5, 18, 20),
('Quần culottes thoải mái', 4, 19, 18),
('Cao gót 7cm không mỏi chân', 4, 19, 19),
('Váy hoa mặc đi tiệc được', 5, 19, 16),
('Túi xách nhiều ngăn tiện', 4, 20, 20),
('Áo blouse phối được nhiều đồ', 5, 20, 17),
('Giày cao gót da PU đẹp', 4, 20, 19);

INSERT INTO orders (user_id, product_id) VALUES
(1, 1), (1, 3),
(2, 2), (2, 5),
(3, 1), (3, 5),
(4, 2), (4, 4),
(5, 1), (5, 4), (5, 5),
(6, 1), (6, 2),
(7, 4), (7, 5),
(6,  6), (6,  8),
(7,  7), (7,  9),
(8,  6), (8,  8), (8, 10),
(9,  7), (9,  9),
(10, 6), (10, 8),
(11, 7), (11, 9),
(12, 6), (12, 7),
(13, 8), (13, 10),
(1,  11), (1,  12),
(2,  13), (2,  14),
(14, 11), (14, 12), (14, 15),
(15, 13), (15, 14),
(16, 12), (16, 14), (16, 15),
(17, 11), (17, 13),
(3,  16), (3,  17),
(4,  18), (4,  19),
(18, 16), (18, 17), (18, 20),
(19, 16), (19, 18), (19, 19),
(20, 17), (20, 19), (20, 20);

INSERT INTO wishlists (user_id) VALUES
(1),(2),(3),(4),(5),(6),(7),(8),(9),(10),
(11),(12),(13),(14),(15),(16),(17),(18),(19),(20);

INSERT INTO wishlist_products (product_id, wish_list_id) VALUES
(2, 1), (4, 1), (5, 1),
-- User 2 wishlist
(1, 2), (3, 2), (4, 2),
-- User 3 wishlist
(2, 3), (3, 3), (18, 3),
-- User 4 wishlist
(1, 4), (5, 4), (16, 4),
-- User 5 wishlist
(2, 5), (3, 5),
-- User 6 wishlist
(7, 6), (9, 6), (3, 6),
-- User 7 wishlist
(6, 7), (8, 7), (10, 7),
-- User 8 wishlist
(7, 8), (9, 8),
-- User 9 wishlist
(6, 9), (8, 9), (10, 9),
-- User 10 wishlist
(7, 10), (9, 10),
-- User 11 wishlist
(6, 11), (10, 11),
-- User 12 wishlist
(8, 12), (10, 12),
-- User 13 wishlist
(6, 13), (9, 13),
-- User 14 wishlist
(13, 14), (14, 14),
-- User 15 wishlist
(11, 15), (12, 15), (15, 15),
-- User 16 wishlist
(11, 16), (13, 16),
-- User 17 wishlist
(12, 17), (14, 17), (15, 17),
-- User 18 wishlist
(18, 18), (19, 18),
-- User 19 wishlist
(17, 19), (20, 19),
-- User 20 wishlist
(16, 20), (18, 20);

SELECT * FROM product_similarity WHERE pid1 = 11 ORDER BY score DESC;


INSERT INTO orders (user_id, product_id) VALUES
(1,  6),  -- user1:  Dell XPS → iPhone 15 Pro
(1,  8),  -- user1:  Dell XPS → AirPods Pro
(2,  6),  -- user2:  MacBook  → iPhone 15 Pro
(2,  9),  -- user2:  MacBook  → Sạc dự phòng
(3,  7),  -- user3:  Dell XPS → Samsung S24
(3,  9),  -- user3:  Dell XPS → Sạc dự phòng
(4,  8),  -- user4:  MacBook  → AirPods Pro
(4,  10), -- user4:  MacBook  → Ốp lưng
(5,  6),  -- user5:  Dell XPS → iPhone 15 Pro
(5,  8),  -- user5:  Dell XPS → AirPods Pro
(6,  3),  -- user6:  iPhone   → Chuột Logitech
(6,  4),  -- user6:  iPhone   → Bàn phím Keychron
(7,  6),  -- user7:  Màn hình → iPhone 15 Pro
(7,  8),  -- user7:  Màn hình → AirPods Pro
(1,  13), -- user1:  Dell XPS → Áo sơ mi
(2,  11), -- user2:  MacBook  → Áo thun
(2,  14), -- user2:  MacBook  → Giày Nike
(3,  12), -- user3:  Dell XPS → Quần jeans
(4,  13), -- user4:  MacBook  → Áo sơ mi
(5,  11), -- user5:  Dell XPS → Áo thun
(5,  15), -- user5:  Dell XPS → Dép Adidas
(6,  11), -- user6:  laptop   → Áo thun
(7,  14), -- user7:  Màn hình → Giày Nike
(8,  11), -- user8:  iPhone   → Áo thun
(8,  14), -- user8:  iPhone   → Giày Nike
(9,  12), -- user9:  Samsung  → Quần jeans
(9,  15), -- user9:  Samsung  → Dép Adidas
(10, 11), -- user10: iPhone   → Áo thun
(10, 13), -- user10: iPhone   → Áo sơ mi
(11, 14), -- user11: Samsung  → Giày Nike
(11, 15), -- user11: Samsung  → Dép Adidas
(12, 12), -- user12: iPhone   → Quần jeans
(12, 13), -- user12: iPhone   → Áo sơ mi
(13, 11), -- user13: AirPods  → Áo thun
(13, 14), -- user13: AirPods  → Giày Nike
(8,  16), -- user8:  iPhone   → Váy hoa
(8,  20), -- user8:  iPhone   → Túi xách
(9,  17), -- user9:  Samsung  → Áo blouse
(10, 19), -- user10: iPhone   → Giày cao gót
(10, 20), -- user10: iPhone   → Túi xách
(11, 16), -- user11: Samsung  → Váy hoa
(12, 18), -- user12: iPhone   → Quần culottes
(13, 17), -- user13: AirPods  → Áo blouse
(13, 20), -- user13: AirPods  → Túi xách
(3,  16), -- user3:  Dell XPS → Váy hoa  (đã có từ trước)
(3,  20), -- user3:  Dell XPS → Túi xách
(4,  17), -- user4:  MacBook  → Áo blouse (đã có từ trước)
(4,  20), -- user4:  MacBook  → Túi xách
(6,  17), -- user6:  laptop   → Áo blouse
(7,  19), -- user7:  Màn hình → Giày cao gót
(14, 16), -- user14: Quần jeans → Váy hoa
(14, 20), -- user14: Giày Nike  → Túi xách
(15, 17), -- user15: Áo sơ mi  → Áo blouse
(15, 19), -- user15: Giày Nike  → Giày cao gót
(16, 17), -- user16: Quần jeans → Áo blouse
(16, 18), -- user16: Dép Adidas → Quần culottes
(17, 16), -- user17: Áo thun   → Váy hoa
(17, 19), -- user17: Dép Adidas → Giày cao gót
(18, 11), -- user18: Váy hoa   → Áo thun nam
(18, 14), -- user18: Váy hoa   → Giày Nike
(19, 12), -- user19: Váy hoa   → Quần jeans
(19, 13), -- user19: Giày cao gót → Áo sơ mi
(20, 11), -- user20: Túi xách  → Áo thun
(20, 15), -- user20: Túi xách  → Dép Adidas
(1,  16), -- user1: mua Nhóm A+B+C+D
(1,  20),
(2,  17),
(2,  7),
(3,  6),
(3,  14),
(4,  6),
(4,  15),
(5,  7),
(5,  17),
(6,  16),
(6,  19),
(7,  12),
(7,  17);

INSERT INTO reviews (content, rating, user_id, product_id) VALUES
('iPhone chụp đẹp dùng với MacBook rất tiện', 5, 1, 6),
('AirPods kết nối MacBook mượt', 5, 1, 8),
('Áo sơ mi đi làm rất lịch sự', 4, 1, 13),
('Váy đẹp mua tặng người thân', 4, 1, 16),
('Samsung chụp đẹp', 4, 2, 7),
('Áo thun chất lượng tốt', 4, 2, 11),
('Giày Nike bền đẹp', 5, 2, 14),
('Áo blouse thanh lịch', 4, 2, 17),
('iPhone dùng với MacBook rất hợp', 5, 3, 6),
('Quần jeans đứng form', 4, 3, 12),
('Túi xách da đẹp', 4, 3, 20),
('AirPods Pro tiếng hay', 5, 4, 8),
('Ốp lưng đẹp chắc', 4, 4, 10),
('Áo sơ mi vải mát', 5, 4, 13),
('Túi xách đựng được nhiều', 4, 4, 20),
('iPhone 15 Pro chụp night mode đẹp', 5, 5, 6),
('AirPods Pro chống ồn tốt', 5, 5, 8),
('Áo thun mặc thoải mái', 4, 5, 11),
('Dép Adidas nhẹ êm', 4, 5, 15),
('Áo blouse nữ đẹp mua tặng', 4, 5, 17),
('Chuột Logitech dùng với laptop rất ổn', 5, 6, 3),
('Bàn phím cơ gõ thích', 4, 6, 4),
('Áo thun form đẹp', 4, 6, 11),
('Váy hoa mặc dịp lễ đẹp', 5, 6, 16),
('Giày cao gót thanh lịch', 4, 6, 19),
('iPhone 15 Pro dùng kèm màn hình ngoài tốt', 5, 7, 6),
('AirPods Pro khi làm việc rất tiện', 4, 7, 8),
('Giày Nike chạy bộ ổn', 5, 7, 14),
('Áo blouse đẹp', 4, 7, 17),
('Áo thun cotton mát mặc hè', 5, 8, 11),
('Giày Nike Air đế êm', 5, 8, 14),
('Váy hoa dáng A che khuyết điểm', 5, 8, 16),
('Túi xách nhiều ngăn tiện', 4, 8, 20),
('Quần jeans slim đứng dáng', 5, 9, 12),
('Dép Adidas đi biển thoải mái', 4, 9, 15),
('Áo blouse phối đồ dễ', 4, 9, 17),
('Áo thun basic phối được nhiều kiểu', 4, 10, 11),
('Áo sơ mi đi làm lịch sự', 4, 10, 13),
('Giày cao gót 7cm đi cả ngày không mỏi', 5, 10, 19),
('Túi xách da PU bền', 4, 10, 20),
('Giày Nike chạy bộ tốt', 5, 11, 14),
('Dép Adidas nhẹ', 4, 11, 15),
('Váy hoa mặc đi chơi xinh', 5, 11, 16),
('Quần jeans wash đẹp', 4, 12, 12),
('Áo sơ mi không nhăn', 4, 12, 13),
('Quần culottes mặc đi làm ổn', 4, 12, 18),
('Áo thun oversized trendy', 5, 13, 11),
('Giày Nike classic trắng đẹp', 5, 13, 14),
('Áo blouse tay dài che nắng tốt', 4, 13, 17),
('Túi xách gọn nhẹ', 4, 13, 20),
('Váy hoa chất vải mềm mát', 5, 14, 16),
('Túi xách da đẹp bền', 4, 14, 20),
('Áo blouse thanh lịch đi làm', 5, 15, 17),
('Giày cao gót không đau chân', 4, 15, 19),
('Áo blouse phối jeans đẹp', 4, 16, 17),
('Quần culottes thoải mái', 5, 16, 18),
('Váy hoa mặc đi tiệc được', 5, 17, 16),
('Giày cao gót sang trọng', 4, 17, 19),
('Áo thun nam chất cotton tốt', 4, 18, 11),
('Giày Nike đế êm chạy bộ', 5, 18, 14),
('Quần jeans nam đứng form', 4, 19, 12),
('Áo sơ mi nam lịch sự', 4, 19, 13),

('Áo thun basic mặc được nhiều kiểu', 4, 20, 11),
('Dép Adidas nhẹ thoáng', 4, 20, 15);


INSERT INTO wishlist_products (product_id, wish_list_id) VALUES

(7,  1),  -- Samsung S24
(11, 1),  -- Áo thun nam
(17, 1),  -- Áo blouse (mua tặng)
(6,  2),  -- iPhone 15 Pro
(8,  2),  -- AirPods
(16, 2),  -- Váy hoa (mua tặng)
(19, 2),  -- Giày cao gót (mua tặng)
(4,  3),  -- Bàn phím
(13, 3),  -- Áo sơ mi
(15, 3),  -- Dép Adidas
(6,  4),  -- iPhone
(11, 4),  -- Áo thun nam
(18, 4),  -- Quần culottes
(6,  5),  -- iPhone
(10, 5),  -- Ốp lưng
(16, 5),  -- Váy hoa
(20, 5),  -- Túi xách
(1,  6),  -- Dell XPS
(5,  6),  -- Màn hình LG
(18, 6),  -- Quần culottes
(20, 6),  -- Túi xách
(3,  7),  -- Chuột Logitech
(9,  7),  -- Sạc dự phòng
(11, 7),  -- Áo thun
(15, 7),  -- Dép Adidas
(1,  8),  -- Dell XPS
(2,  8),  -- MacBook
(12, 8),  -- Quần jeans
(17, 8),  -- Áo blouse
(6,  9),  -- iPhone
(10, 9),  -- Ốp lưng
(16, 9),  -- Váy hoa
(19, 9),  -- Giày cao gót
(1,  10), -- Dell XPS
(4,  10), -- Bàn phím
(12, 10), -- Quần jeans
(15, 10), -- Dép Adidas
(2,  11), -- MacBook
(5,  11), -- Màn hình
(17, 11), -- Áo blouse
(18, 11), -- Quần culottes
(6,  12), -- iPhone
(9,  12), -- Sạc dự phòng
(11, 12), -- Áo thun
(14, 12), -- Giày Nike
(1,  13), -- Dell XPS
(3,  13), -- Chuột
(16, 13), -- Váy hoa
(19, 13), -- Giày cao gót
(6,  14), -- iPhone
(8,  14), -- AirPods
(17, 14), -- Áo blouse
(19, 14), -- Giày cao gót
(1,  15), -- Dell XPS
(6,  15), -- iPhone
(9,  15), -- Sạc dự phòng
(20, 15), -- Túi xách
(2,  16), -- MacBook
(7,  16), -- Samsung
(19, 16), -- Giày cao gót
(20, 16), -- Túi xách
(6,  17), -- iPhone
(8,  17), -- AirPods
(18, 17), -- Quần culottes
(20, 17), -- Túi xách
(1,  18), -- Dell XPS
(6,  18), -- iPhone
(12, 18), -- Quần jeans
(15, 18), -- Dép Adidas
(2,  19), -- MacBook
(7,  19), -- Samsung
(11, 19), -- Áo thun
(14, 19), -- Giày Nike
(1,  20), -- Dell XPS
(6,  20), -- iPhone
(12, 20), -- Quần jeans
(13, 20); -- Áo sơ mi