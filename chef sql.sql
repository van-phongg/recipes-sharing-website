-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Máy chủ: 127.0.0.1
-- Thời gian đã tạo: Th5 30, 2026 lúc 07:52 AM
-- Phiên bản máy phục vụ: 10.4.32-MariaDB
-- Phiên bản PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Cơ sở dữ liệu: `chef`
--

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `accounts`
--

CREATE TABLE `accounts` (
  `idAccount` int(11) NOT NULL,
  `email` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `role` enum('USER','POSTER') NOT NULL DEFAULT 'USER'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `accounts`
--

INSERT INTO `accounts` (`idAccount`, `email`, `password`, `name`, `role`) VALUES
(1, 'poster@gmail.com', '123456', 'Hà Anh', 'POSTER'),
(2, 'user@gmail.com', '123456', 'Nuyen', 'USER'),
(3, 'chef@gmail.com', '123456', 'Bin', 'POSTER'),
(4, 'vanphongg1904@gmail.com', '123456', 'Tuấn', 'USER'),
(5, 'phong@gmail.com', '123456', 'Phong', 'USER'),
(6, 'vanphongg1101@gmail.com', '123456', 'Khánh', 'USER'),
(7, 'bin@gmail.com', '123456', 'Hạ', 'POSTER');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `category`
--

CREATE TABLE `category` (
  `idCategory` int(11) NOT NULL,
  `nameCategory` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `category`
--

INSERT INTO `category` (`idCategory`, `nameCategory`) VALUES
(3, 'Baking'),
(1, 'Chicken'),
(6, 'Comfort Food'),
(2, 'Dessert'),
(7, 'Gluten Free'),
(4, 'Italian'),
(5, 'Slow Cooker');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `comments`
--

CREATE TABLE `comments` (
  `idComment` int(11) NOT NULL,
  `idPost` int(11) NOT NULL,
  `idAccount` int(11) NOT NULL,
  `content` text NOT NULL,
  `createdAt` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `comments`
--

INSERT INTO `comments` (`idComment`, `idPost`, `idAccount`, `content`, `createdAt`) VALUES
(10, 61, 5, 'good, nice', '2026-05-18 09:00:46'),
(11, 47, 4, 'Tôi nghĩ nên cho thêm tiêu', '2026-05-30 05:45:32'),
(12, 54, 4, 'Thêm kem có được không?', '2026-05-30 05:45:45'),
(13, 50, 4, 'bạn có thể nói rõ hơn được không về cách đánh trứng', '2026-05-30 05:46:04'),
(14, 61, 4, 'làm sao để đánh bông kem', '2026-05-30 05:46:17'),
(15, 52, 4, 'tôi đã thử làm và hơi tốn time', '2026-05-30 05:46:39'),
(16, 47, 4, 'Rất ngon và dễ làm', '2026-05-30 05:46:55'),
(17, 58, 4, 'rất hữu ích', '2026-05-30 05:47:03'),
(18, 45, 4, 'món này ok', '2026-05-30 05:47:19');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `postlikes`
--

CREATE TABLE `postlikes` (
  `idPost` int(11) NOT NULL,
  `idAccount` int(11) NOT NULL,
  `createdAt` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `postlikes`
--

INSERT INTO `postlikes` (`idPost`, `idAccount`, `createdAt`) VALUES
(45, 4, '2026-05-30 05:44:51'),
(46, 2, '2026-05-21 13:55:57'),
(46, 4, '2026-05-30 05:47:58'),
(47, 2, '2026-05-18 13:31:03'),
(47, 4, '2026-05-30 05:44:45'),
(47, 5, '2026-05-18 09:00:21'),
(48, 4, '2026-05-30 05:48:10'),
(50, 5, '2026-05-18 09:00:19'),
(51, 4, '2026-05-30 05:48:09'),
(52, 5, '2026-05-18 09:00:28'),
(53, 4, '2026-05-30 05:44:53'),
(54, 4, '2026-05-30 05:44:49'),
(55, 4, '2026-05-30 05:44:46'),
(55, 5, '2026-05-18 09:00:25'),
(56, 4, '2026-05-30 05:44:48'),
(57, 5, '2026-05-18 09:00:18'),
(58, 4, '2026-05-30 05:48:05'),
(60, 4, '2026-05-30 05:48:02'),
(61, 5, '2026-05-18 09:00:16');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `posts`
--

CREATE TABLE `posts` (
  `idPost` int(11) NOT NULL,
  `title` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `categoryId` int(11) DEFAULT NULL,
  `level` enum('easy','medium','hard') DEFAULT 'easy',
  `servings` int(11) DEFAULT NULL,
  `prepTime` int(11) DEFAULT NULL,
  `cookTime` int(11) DEFAULT NULL,
  `calories` int(11) DEFAULT NULL,
  `carbs` float DEFAULT NULL,
  `fat` float DEFAULT NULL,
  `protein` float DEFAULT NULL,
  `idAccount` int(11) DEFAULT NULL,
  `status` enum('pending','approved','rejected') DEFAULT 'pending'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `posts`
--

INSERT INTO `posts` (`idPost`, `title`, `description`, `image`, `categoryId`, `level`, `servings`, `prepTime`, `cookTime`, `calories`, `carbs`, `fat`, `protein`, `idAccount`, `status`) VALUES
(45, 'Bechamel', 'Nếu coi ẩm thực Pháp là một bản giao hưởng tinh tế, thì Bechamel chính là một trong những nốt nhạc nền quan trọng. Đây là loại sốt trắng, mượt mà, được xem là “mẹ của các loại sốt” (mother sauces) trong ẩm thực cổ điển phương Tây.', 'http://localhost/Chef/BE/uploads/img_6a0abc74e2ea95.02557424.jpg', 1, 'hard', 2, 14, 45, 37, 6, 7, 6, 2, 'approved'),
(46, 'Crème Brûlée', 'Crème Brûlée (phát âm tiếng Pháp: [kʁɛm bʁy.le]) nghĩa là “kem bị đốt cháy”. Đây là món tráng miệng nổi tiếng của Pháp gồm lớp kem trứng mềm mịn bên dưới và lớp caramel giòn tan được đốt cháy trên bề mặt.', 'http://localhost/Chef/BE/uploads/img_6a0abf9cd4bab4.32555979.jpg', 1, 'medium', 2, 45, 29, 34, 13, 55, 45, 2, 'approved'),
(47, 'Panna Cotta', 'Tươi ngon mát lành tới từng tế bào', 'http://localhost/Chef/BE/uploads/img_6a0ac12e8218c1.69285675.jpg', 2, 'medium', 4, 56, 99, 4, 2, 67, 7, 2, 'approved'),
(48, 'Pesto Sauce', 'Pesto nổi tiếng nhờ hương vị tươi mới, béo ngậy và rất dễ kết hợp với các món ăn khác.', 'http://localhost/Chef/BE/uploads/img_6a0ac2ca7a0749.91939201.jpg', 6, 'medium', 5, 0, 0, 6, 58, 5, 97, 2, 'approved'),
(50, 'Focaccia', 'BÁNH MÌ FOCACCIA VỚI OLIVE, CÀ CHUA VÀ HƯƠNG THẢO', 'http://localhost/Chef/BE/uploads/img_6a0ac5b5499cc0.45451204.jpg', 1, 'easy', 7, 76, 33, 45, 13, 4, 28, 2, 'approved'),
(51, 'ARRABBIATA SAUCE', 'Arrabbiata sauce là một loại sốt cà chua cay truyền thống của Ý, có nguồn gốc từ vùng Lazio, đặc biệt là ở Rome. Tên gọi “Arrabbiata” trong tiếng Ý có nghĩa là “giận dữ”', 'http://localhost/Chef/BE/uploads/img_6a0ac6dc7e6a20.71020067.jpg', 3, 'medium', 3, 12, 24, 1, 5, 35, 76, 5, 'approved'),
(52, 'Onion Ring', 'Có những món ăn tưởng chừng đơn giản nhưng lại khiến người ta nhớ mãi – onion ring (hành tây chiên giòn) chính là một trong số đó.', 'http://localhost/Chef/BE/uploads/img_6a0ac7ebf04a16.54969377.jpg', 1, 'hard', 5, 34, 45, 43, 5, 34, 23, 5, 'approved'),
(53, 'Tonkatsu', 'Khi nhắc đến ẩm thực Nhật Bản, người ta thường nghĩ ngay đến sushi, sashimi hay ramen. Nhưng nếu bạn từng một lần cắn vào miếng Tonkatsu – miếng thịt heo chiên xù giòn rụm vàng ruộm – bạn sẽ hiểu tại sao món ăn này lại được yêu thích đến vậy, không chỉ ở Nhật mà trên khắp thế giới.', 'http://localhost/Chef/BE/uploads/img_6a0ac8ed5d3e30.76617345.jpg', 5, 'hard', 1, 5, 76, 2, 4, 55, 67, 5, 'approved'),
(54, 'Mushroom', 'Sốt nấm là loại sốt kem béo ngậy, thơm ngon, thường dùng để ăn kèm với bít tết, gà nướng, mì Ý hoặc khoai tây nghiền.', 'http://localhost/Chef/BE/uploads/img_6a0acb921afad1.49265365.jpg', 7, 'easy', 2, 6, 23, 56, 5, 35, 4, 5, 'approved'),
(55, 'Tartar Sauce', 'Tartar sauce là một loại sốt kem béo, chua nhẹ, thường được dùng để ăn kèm với hải sản chiên giòn như cá tẩm bột chiên (fish & chips), tôm chiên xù, hoặc thậm chí phết lên bánh mì kẹp cá.', 'http://localhost/Chef/BE/uploads/img_6a0acc78681a31.47487906.jpg', 2, 'easy', 9, 4, 56, 11, 19, 1, 4, 5, 'approved'),
(56, 'Chowder Soup', 'Chowder là một loại súp kem đặc (thick soup) nổi tiếng trong ẩm thực phương Tây, đặc biệt là ở Mỹ và Canada. Món súp này thường có kết cấu sánh mịn, nấu từ kem (cream) hoặc sữa (milk), kết hợp với khoai tây, hành tây, cần tây, bơ và thường có hải sản hoặc thịt xông khói.', 'http://localhost/Chef/BE/uploads/img_6a0acdb5409b87.75028620.jpg', 5, 'hard', 1, 44, 32, 3, 4, 45, 75, 5, 'approved'),
(57, 'BBQ Sauce', 'Là một loại nước sốt nổi tiếng, thường được dùng để ướp, phết, hoặc chấm trong các món nướng. Với hương vị đặc trưng pha trộn giữa vị ngọt, chua, cay và mặn, sốt BBQ là “linh hồn” của nhiều món ăn, đặc biệt là trong ẩm thực Mỹ.', 'http://localhost/Chef/BE/uploads/img_6a0ace70681125.89885422.jpg', 2, 'easy', 13, 54, 76, 45, 5, 84, 65, 5, 'approved'),
(58, 'Chimichurri Sauce', 'Là một loại sốt đặc trưng của ẩm thực Nam Mỹ, đặc biệt phổ biến tại Argentina và Uruguay. Đây là loại sốt mang hương vị tươi mới, cay nhẹ và thơm lừng nhờ các loại thảo mộc, được sử dụng chủ yếu để ăn kèm với thịt nướng, rau củ và bánh mì.', 'http://localhost/Chef/BE/uploads/img_6a0acf2ac37116.63662569.jpg', 3, 'medium', 7, 5, 34, 56, 21, 110, 223, 5, 'approved'),
(60, 'MISO', 'GIA VỊ LÊN MEN NHỎ BÉ NHƯNG ĐẦY SỨC MẠNH', 'http://localhost/Chef/BE/uploads/img_6a0ad0c3656402.42564762.jpg', 1, 'easy', 3, 34, 1, 55, 23, 456, 5, 5, 'approved'),
(61, 'Yuhada Hiaud', 'Nhắc đến ẩm thực Ý, nhiều người sẽ nghĩ ngay đến pizza hay pasta. Thế nhưng, có một món ăn vừa quen thuộc vừa sang trọng, mang hương vị đặc trưng của Ý, đó chính là lasagna. Đây không chỉ là món ăn, mà còn là một phần văn hóa, gắn liền với sự ấm áp của những bữa ăn gia đình.', 'http://localhost/Chef/BE/uploads/img_6a0ad1941fd902.10219598.jpg', 3, 'medium', 4, 76, 34, 5, 64, 67, 57, 5, 'approved'),
(66, 'Chocolate', 'Một món đến từ pháo', 'http://localhost/Chef/BE/uploads/img_6a1a77b9dbed74.57673601.jpg', 3, 'medium', 2, 34, 45, 3, 5, 3, 56, 3, 'pending'),
(67, 'Cring Chese', NULL, 'http://localhost/Chef/BE/uploads/img_6a1a787ab2eaf0.52043228.jpg', 5, 'hard', 4, 5, 33, 56, 566, 45, 2, 3, 'pending'),
(68, 'Rice and egg', 'Mang lại hương vị tuổi thơ', 'http://localhost/Chef/BE/uploads/img_6a1a7917125a50.42296221.jpg', 6, 'easy', 11, 45, 87, 66, 46, 33, 335, 3, 'pending');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `postsaves`
--

CREATE TABLE `postsaves` (
  `idPost` int(11) NOT NULL,
  `idAccount` int(11) NOT NULL,
  `savedAt` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `postsaves`
--

INSERT INTO `postsaves` (`idPost`, `idAccount`, `savedAt`) VALUES
(45, 4, '2026-05-30 05:44:42'),
(46, 4, '2026-05-30 05:44:39'),
(56, 4, '2026-05-30 05:44:33');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `post_tags`
--

CREATE TABLE `post_tags` (
  `idPost` int(11) NOT NULL,
  `idTag` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `post_tags`
--

INSERT INTO `post_tags` (`idPost`, `idTag`) VALUES
(45, 27),
(46, 28),
(46, 29),
(47, 30),
(47, 31),
(47, 32),
(48, 33),
(48, 34),
(50, 35),
(51, 36),
(51, 37),
(52, 38),
(52, 39),
(53, 40),
(53, 41),
(53, 42),
(54, 43),
(54, 44),
(54, 45),
(55, 46),
(55, 47),
(56, 48),
(56, 49),
(57, 50),
(57, 51),
(57, 52),
(58, 53),
(58, 54),
(60, 58),
(60, 59),
(60, 60),
(61, 61),
(61, 62),
(66, 44),
(67, 68),
(67, 69),
(68, 7),
(68, 70);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `steps`
--

CREATE TABLE `steps` (
  `idStep` int(11) NOT NULL,
  `idPost` int(11) NOT NULL,
  `stepOrder` int(11) NOT NULL,
  `ingredients` text DEFAULT NULL,
  `prepared_ingredients` text DEFAULT NULL,
  `instruction` text NOT NULL,
  `image` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `steps`
--

INSERT INTO `steps` (`idStep`, `idPost`, `stepOrder`, `ingredients`, `prepared_ingredients`, `instruction`, `image`) VALUES
(49, 45, 1, 'Bơ (butter)', '40g bơ lạt\n40g bột mì đa dụng', 'Làm roux: Cho bơ vào nồi, đun chảy trên lửa vừa. Khi bơ sôi nhẹ, cho bột mì vào, khuấy liên tục khoảng 1–2 phút cho đến khi hỗn hợp dậy mùi thơm và sánh mịn (không để roux bị vàng nâu).', 'http://localhost/Chef/BE/uploads/img_6a0abc75015c06.98825006.jpg'),
(50, 45, 2, 'Bột mì (flour)', '500ml sữa tươi không đường (ấm)\n1 nhúm muối', 'Thêm sữa: Rót từ từ sữa ấm vào roux, vừa rót vừa khuấy bằng phới lồng để không bị vón cục.', 'http://localhost/Chef/BE/uploads/img_6a0abc7502c871.80442056.jpg'),
(51, 45, 3, 'Sữa (milk)', '1 ít bột nhục đậu khấu (nutmeg), (tùy chọn)\nMột ít tiêu trắng xay', 'Nấu sốt: Tiếp tục khuấy cho đến khi hỗn hợp đặc lại và mịn.', 'http://localhost/Chef/BE/uploads/img_6a0abc7504dca0.25645724.jpg'),
(52, 46, 1, 'Whipping Cream', '1/2 thìa cafe muối\n0.2 game tiieeu\n3g bột nở (backing soda', 'Nhiều tài liệu ghi nhận Crème Brûlée có nguồn gốc từ Pháp, nhưng cũng có tranh cãi rằng nó có thể xuất hiện ở Anh hoặc Tây Ban Nha từ thế kỷ 17', 'http://localhost/Chef/BE/uploads/img_6a0abf9ce13067.40205077.jpg'),
(53, 46, 2, 'Lòng đỏ trứng gà', '500ml kem tươi\n100g lòng đỏ trứng (khoảng 5 lòng đỏ)', 'Lần đầu tiên được ghi chép trong sách nấu ăn Pháp vào năm 1691 bởi đầu bếp François Massialot.', 'http://localhost/Chef/BE/uploads/img_6a0abf9cebf1b0.16405349.jpg'),
(54, 46, 3, 'Đường', '80-100g đường', 'Crème Brûlée từng được bình chọn là món tráng miệng quyến rũ nhất thế giới.\nNhiều nhà hàng cao cấp thường phục vụ Crème Brûlée với rượu tráng miệng như Sauternes hoặc Moscato', 'http://localhost/Chef/BE/uploads/img_6a0abf9ceacc27.92538194.jpg'),
(55, 46, 4, '1 thìa cà phê vani', '0.6g matcha\n8g socola', 'Ngoài vị vanilla cổ điển, Crème Brûlée còn có thể:\nThêm matcha (trà xanh)\nHương vị cà phê, sô-cô-la\nInfuse với lavender, vỏ cam, quế\nDùng đường nâu thay đường trắng để có vị caramel đậm đà hơn', 'http://localhost/Chef/BE/uploads/img_6a0abf9ce84623.77976715.jpg'),
(56, 46, 5, 'Bơ Anchol', '30g moza\n15g carot xay nhuyễn', 'Lúc ăn, bạn dùng muỗng nhỏ đập nhẹ lớp caramel, nó sẽ vỡ giòn rụm, sau đó xúc từng lớp kem trứng béo mịn ở dưới, cảm giác giòn béo mịn ngọt thanh hoà quyện trong miệng.', 'http://localhost/Chef/BE/uploads/img_6a0abf9ce403f6.34415902.jpg'),
(57, 46, 6, 'Soda táo', 'lá bạc hà cắt nhỏ\n0.1g quế', 'Topping: Một lớp đường mỏng trên mặt, sau đó dùng đèn khò đốt cháy để tạo lớp caramel giòn.', 'http://localhost/Chef/BE/uploads/img_6a0abf9cebcd68.78434557.jpg'),
(58, 46, 7, 'Nấm trufue', '3g nước lọc\n4g gnit', 'Các lỗi thường gặp\nMặt bánh bị nứt: Do nướng ở nhiệt độ quá cao.\nBánh bị rỗ tổ ong: Do khuấy trứng mạnh tay tạo bọt khí, hoặc lò nướng nhiệt cao.\nBánh không đông: Thiếu thời gian nướng hoặc tỉ lệ kem-trứng không đúng.', 'http://localhost/Chef/BE/uploads/img_6a0abf9ce654b3.00332437.jpg'),
(59, 47, 1, '250ml whipping cream\n250ml sữa tươi không đường', '60g đường', 'Ngâm gelatin:\nNếu dùng bột gelatin: Hòa gelatin với 2-3 thìa canh nước lạnh, để nở trong 5-10 phút.\nNếu dùng lá gelatin: Ngâm trong nước lạnh khoảng 10 phút cho mềm, vắt ráo nước.\nCho whipping cream, sữa tươi và đường vào nồi.', 'http://localhost/Chef/BE/uploads/img_6a0ac12ea34309.50522009.jpg'),
(60, 47, 2, '5g gelatin (hoặc 2 lá gelatin)\n1-2 thìa cà phê tinh chất vani', '', 'Nấu hỗn hợp sữa và kem:\nCho whipping cream, sữa tươi và đường vào nồi.\nĐun lửa nhỏ, khuấy đều đến khi đường tan hết (không để sôi).\nHòa gelatin:\nTắt bếp, cho gelatin đã ngâm vào khuấy đều đến khi tan hết.\nThêm tinh chất vani, khuấy đều.\nLọc và rót khuôn:\nLọc hỗn hợp qua rây để mịn hơn.\nRót vào ly hoặc khuôn, để nguội bớt rồi cho vào tủ lạnh 4-6 tiếng đến khi đông.\nHoàn thành:\nKhi panna cotta đã đông, có thể dùng kèm sốt trái cây (dâu, xoài, chanh dây) hoặc caramel tùy thích.', 'http://localhost/Chef/BE/uploads/img_6a0ac12eacdad3.75572693.jpg'),
(61, 48, 1, 'Húng quế tươi (Basil)\nHạt thông (Pine nuts)\nTỏi\nPhô mai Parmesan\nPhô mai Parmesan', 'Húng quế tươi: 2 chén (khoảng 50g)\nHạt thông: 1/4 chén (hoặc hạt óc chó nếu không có).\nPhô mai Parmesan bào: 1/4 chén.\nTỏi: 2 tép.', 'Dùng cối và chày (cách truyền thống):\n• Giã nhỏ tỏi và muối trước.\n• Thêm hạt thông, giã nhuyễn.\n• Tiếp tục thêm lá húng quế, giã đều đến khi lá nhuyễn.\n• Thêm phô mai Parmesan và dầu ô liu từ từ vào, vừa giã vừa trộn.', 'http://localhost/Chef/BE/uploads/img_6a0ac2ca82b4d8.69858046.jpg'),
(62, 48, 2, '', 'Tiêu', '2. Dùng máy xay:\n• Cho tất cả nguyên liệu (trừ dầu ô liu) vào máy xay.\n• Xay đến khi nguyên liệu nhuyễn mịn, từ từ đổ dầu ô liu vào cho đến khi đạt độ sệt mong muốn.\n\nBảo quản:\n• Đổ một lớp dầu ô liu lên bề mặt pesto để tránh bị oxy hóa.\n• Bảo quản trong hũ kín, giữ trong tủ lạnh được khoảng 1 tuần, hoặc đông lạnh trong 1 tháng.', 'http://localhost/Chef/BE/uploads/img_6a0ac2ca857df4.45441797.jpg'),
(67, 50, 1, '1 gói men nở khô (khoảng 7g)\n1 muỗng canh đường\n1 muỗng cà phê muối\n75g olive (xanh hoặc đen, có thể bỏ hạt)', '1 muỗng canh lá hương thảo khô (hoặc 1-2 nhánh lá hương thảo tươi, băm nhỏ nếu muốn)', 'Trộn bột:\n• Trong một âu lớn, trộn bột, men nở khô, đường và muối.\n• Tạo một lỗ ở giữa, rót từ từ nước ấm vào, dùng thìa gỗ (hoặc spatula) trộn đều.\nNhào bột:\n• Khi bột bắt đầu kết dính, thêm 1 muỗng canh dầu olive.\n• Chuyển bột ra bàn, nhồi khoảng 10 phút đến khi khối bột dẻo mịn, không dính tay.\n• Nếu bột quá ướt, có thể rắc thêm chút bột khô, nhưng đừng cho quá nhiều để tránh bánh bị khô cứng.', 'http://localhost/Chef/BE/uploads/img_6a0ac5b55ae042.19878747.jpg'),
(68, 50, 2, '220-230ml nước ấm (khoảng 38-40°C)', '', 'Tạo hình và ủ lần 2:\n• Lấy bột ra, ấn nhẹ cho xẹp bớt khí.\n• Cán bột hoặc dùng tay dàn bột thành hình chữ nhật (hoặc tròn) dày khoảng 1.5 - 2cm.\n• Đặt miếng bột lên khay nướng đã lót giấy nến hoặc quét dầu.\n• Dùng đầu ngón tay ấn nhẹ khắp bề mặt bột để tạo các vết lõm.\n• Rải đều olive, cà chua và lá hương thảo lên trên. Rưới muỗng canh dầu olive còn lại lên bề mặt.\n• Đậy khăn ẩm hoặc màng bọc, để bột nghỉ thêm 30-45 phút (hoặc đến khi nở thêm).\nNướng bánh:\n• Làm nóng lò ở 200°C.\n• Nướng bánh khoảng 20-25 phút, đến khi bề mặt vàng nâu và có mùi thơm đặc trưng.\n• Lấy bánh ra, để nguội bớt trên rack trước khi cắt và thưởng thức.', 'http://localhost/Chef/BE/uploads/img_6a0ac5b561a223.84292122.jpg'),
(69, 51, 1, 'Dầu olive: 3 muỗng canh\nTỏi: 3 tép (băm nhuyễn)\nCà chua hộp (hoặc cà chua tươi xay nhuyễn): 400g', 'Ớt khô (hoặc ớt tươi): 1 - 2 quả (tùy mức độ cay mong muốn)', 'Phi thơm tỏi và ớt\n• Bắc chảo lên bếp, cho dầu olive vào đun nóng.\n• Cho tỏi băm và ớt vào phi thơm với lửa nhỏ để tỏi không bị cháy, giúp dầu olive hấp thụ hết hương vị cay nồng.', 'http://localhost/Chef/BE/uploads/img_6a0ac6dc86e318.15292661.jpg'),
(70, 51, 2, 'Đường (tùy chọn): 1/2 muỗng cà phê (để cân bằng vị chua)\nLá húng quế hoặc mùi tây (tùy chọn): 1 ít (băm nhỏ)', 'Phô mai Parmesan (tùy chọn): để rắc lên trên khi dùng với mì\nTiêu: 1/2 muỗng cà phê', 'Nấu sốt cà chua\n• Thêm cà chua xay nhuyễn vào chảo, khuấy đều.\n• Nêm muối, tiêu, và đường (nếu cần), đun với lửa nhỏ khoảng 15 - 20 phút cho sốt sánh lại.\n\nHoàn thiện sốt\n• Khi sốt đạt độ sánh mong muốn, cho thêm lá húng quế hoặc mùi tây vào khuấy đều rồi tắt bếp.\n• Nếu dùng với mì, trộn sốt trực tiếp với mì penne đã luộc chín, rắc thêm phô mai Parmesan lên trên để tăng hương vị.', 'http://localhost/Chef/BE/uploads/img_6a0ac6dc888f78.93767848.jpg'),
(71, 52, 1, 'Hành tây lớn: 2 củ\nMuối: ½ muỗng cà phê\nBia hoặc nước có ga: 100ml (có thể thay bằng nước)', 'Bột chiên giòn: 100g', 'Sơ chế hành tây:\nCắt hành thành khoanh tròn dày khoảng 0.5–1cm. Nhẹ nhàng tách các vòng hành ra riêng từng cái.\nChuẩn bị bột ướt:\nTrong tô, trộn bộ chiên giòn + muối + tiêu + paprika. Thêm trứng và bia vào, đánh đều cho đến khi hỗn hợp mịn và sệt.\nNhúng hành:\nPhủ hành qua bột mì, tiếp đó. Nhúng từng vòng hành vào bột ướt, để bột bám đều.', 'http://localhost/Chef/BE/uploads/img_6a0ac7ec0418a4.34833426.jpg'),
(72, 52, 2, 'Dầu ăn: để chiên ngập\nPaprika (ớt bột ngọt): ½ muỗng cà phê (tuỳ chọn, tạo màu đẹp)', '', 'Chiên:\nĐun nóng dầu ăn (170–180°C), thả hành vào chiên đến khi vàng đều. Vớt ra để lên giấy thấm dầu.', 'http://localhost/Chef/BE/uploads/img_6a0ac7ec051409.40530018.jpg'),
(73, 53, 1, 'Táo\nBơ\n359ml nước\n1/2 trứng', 'Thịt xông khói 32g', 'Các phiên bản nổi bật\n• New England Clam Chowder: phiên bản nổi tiếng nhất, có màu trắng ngà từ kem sữa, mịn mượt, béo thơm.\n• Manhattan Clam Chowder: khác biệt hoàn toàn với nước súp màu đỏ, dùng cà chua thay vì kem sữa. Hương vị nhẹ hơn, thiên về hướng thanh mát.\n• Rhode Island Style: trong, không kem sữa, chỉ dùng nước nghêu làm nền – thích hợp với người không thích béo.', 'http://localhost/Chef/BE/uploads/img_6a0ac8ed6502a2.57315880.jpg'),
(74, 53, 2, 'Hành tây', 'Khsue', 'Vì sự cân bằng tuyệt vời giữa vị biển tươi – vị béo dịu – vị ngọt tự nhiên từ rau củ và nghêu. Chỉ cần một thìa súp nóng, bạn sẽ cảm nhận được độ mềm mượt trượt qua lưỡi, để lại hậu vị đầy ấm áp. Vào những ngày mưa lạnh, không gì an ủi tinh thần tốt hơn một chén clam chowder nghi ngút khói.\n\nĂn kèm với gì ngon nhất?\n• Bánh mì giòn nướng bơ tỏi hoặc crackers (bánh quy mặn) là lựa chọn hoàn hảo.\n• Có nơi còn rắc thêm bột ớt paprika hoặc tí tiêu đen để tăng hương vị.\n• Nếu cầu kỳ hơn, bạn có thể phục vụ trong một ổ bánh mì tròn khoét ruột, vừa độc đáo vừa ấm bụng.', 'http://localhost/Chef/BE/uploads/img_6a0ac8ed659d67.33313109.jpg'),
(75, 54, 1, '200g nấm tươi (nấm mỡ, nấm portobello…)\n1 muỗng canh bơ lạt\n1 muỗng canh bơ lạt\n1/2 củ hành tây (băm nhỏ)\n2 tép tỏi (băm nhuyễn)\n100ml rượu vang trắng (hoặc nước dùng gà/bò)\n150ml kem tươi (heavy cream)\n1/2 muỗng cà phê tiêu đen', '1/2 muỗng cà phê lá thyme hoặc parsley (tùy chọn)', '• Làm nóng chảo với dầu ô liu và bơ.\n• Cho hành tây vào phi thơm, sau đó thêm tỏi băm.\n• Cho nấm vào, xào lửa vừa đến khi nấm chín mềm và hơi cháy cạnh.\n\n• Đổ rượu vang trắng vào, đun nhỏ lửa cho rượu bay hơi, giúp tăng độ đậm đà cho sốt.\n\n• Đổ kem tươi vào chảo, khuấy đều.\n• Đun nhỏ lửa khoảng 3-5 phút cho sốt sệt lại.\n\n• Thêm tiêu đen và lá thyme (nếu có).\n• Tắt bếp, rưới sốt lên bít tết, thịt gà nướng hoặc mì Ý.', 'http://localhost/Chef/BE/uploads/img_6a0acb9222fb34.83389182.jpg'),
(76, 55, 1, '150g sốt mayonnaise\n1 thìa cà phê mù tạt Dijon (hoặc mù tạt vàng)\n1 thìa canh dưa chuột muối (gherkin) băm nhỏ\n1 thìa canh hành tây băm nhỏ\n1 thìa cà phê nụ bạch hoa (capers) băm nhỏ (tùy chọn)\n1 thìa canh nước cốt chanh (hoặc giấm táo)\n1/4 thìa cà phê tiêu đen xay\n1 thìa canh rau mùi tây hoặc thì là băm nhỏ', '', 'Chuẩn bị nguyên liệu: Băm nhỏ dưa chuột muối, hành tây, nụ bạch hoa (nếu dùng) và rau mùi tây.\nTrộn sốt: Trong một bát, trộn đều mayonnaise, mù tạt, nước cốt chanh, muối, tiêu.\nThêm thành phần giòn: Cho dưa chuột muối, hành tây và nụ bạch hoa vào, khuấy đều.\nHoàn thiện: Thêm rau mùi tây vào, nêm nếm lại theo khẩu vị.\nBảo quản: Cho sốt vào hũ kín, bảo quản trong tủ lạnh từ 3-5 ngày.', 'http://localhost/Chef/BE/uploads/img_6a0acc787312c0.76486676.jpg'),
(77, 56, 1, 'Ớt đỏ (roasted red peppers)\nHạnh nhân hoặc hạt phỉ\nCà chua\nTỏi\nDầu olive\nGiấm rượu vang đỏ', '1/2 cốc sữa tươi không đường', 'Nướng ớt và cà chua: Nướng trên bếp hoặc trong lò cho đến khi cháy sém vỏ, sau đó bóc vỏ.\nXay nhuyễn: Cho ớt, cà chua, hạnh nhân, tỏi, bánh mì, và gia vị vào máy xay.\nThêm dầu olive và giấm: Xay tiếp để hỗn hợp mịn và sánh lại.\nNếm và điều chỉnh: Thêm muối, tiêu, hoặc giấm tùy khẩu vị.\nLưu ý:\n• Độ đặc: Nếu sốt quá đặc, có thể thêm một ít nước.\n• Tùy chỉnh nguyên liệu: Có thể thay hạnh nhân bằng hạt điều hoặc bỏ bánh mì nếu muốn sốt không chứa gluten.', 'http://localhost/Chef/BE/uploads/img_6a0acdb548cfe4.22389157.jpg'),
(78, 57, 1, '1 chén ketchup\n1/4 chén giấm táo\n1/4 chén mật ong hoặc đường nâu\n1 thìa canh sốt Worcestershire\n1 thìa canh smoked paprika\n1/2 thìa cà phê bột tỏi\nỚt bột hoặc tương ớt (tùy chọn).', '', 'Trộn tất cả nguyên liệu trong một nồi nhỏ.\nĐun ở lửa nhỏ, khuấy đều tay trong 10-15 phút đến khi hỗn hợp sệt lại.\nNếm thử và điều chỉnh gia vị theo ý thích.\nĐể nguội, cho vào lọ kín và bảo quản trong tủ lạnh (dùng trong 2-3 tuần)', 'http://localhost/Chef/BE/uploads/img_6a0ace70717d41.38695929.jpg'),
(79, 58, 1, 'Mùi tây tươi (parsley): 1 bó nhỏ (khoảng 1 chén, băm nhỏ).\nOregano tươi (hoặc khô): 1 muỗng cà phê.\nTỏi: 3-4 tép, băm nhỏ.\nỚt bột (paprika) hoặc ớt tươi: 1-2 trái, tùy khẩu vị.\nDầu olive: 1/3 chén.\nGiấm rượu vang đỏ: 2-3 muỗng canh.', 'Nước cốt chanh (tùy chọn): 1 muỗng canh.\nMuối và tiêu đen: Tùy khẩu vị.', 'Băm nhỏ mùi tây và tỏi. Nếu dùng ớt tươi, cắt nhỏ ớt.\nTrộn nguyên liệu:\nCho tất cả vào một bát: mùi tây, oregano, tỏi, ớt bột, muối và tiêu.\nThêm chất lỏng:\nĐổ dầu olive, giấm rượu vang đỏ và nước cốt chanh (nếu thích) vào. Trộn đều để sốt hòa quyện.\nĐiều chỉnh hương vị:\n• Nếm thử và thêm muối, giấm hoặc dầu olive nếu cần.\nBảo quản:\n• Để trong hộp kín, bảo quản trong tủ lạnh 2-3 ngày.', 'http://localhost/Chef/BE/uploads/img_6a0acf2ad0e7f9.30456379.jpg'),
(81, 60, 1, '100g bơ mềm\n25g shiro miso\nchanh/yuzu\n1 tbsp miso\ntỏi gừng', 'Miso 1 – dấm 1 – dầu 2 – đường 0.5 – chút gừng bào.', '1) Đừng đun sôi miso quá lâu\n\nNhiệt cao phá mùi và enzyme → miso nên cho vào cuối cùng khi tắt bếp.\n\n2) Hòa tan miso trước khi cho vào nồi\n\nMúc miso vào muôi → cho nước nóng vào → khuấy tan → rồi mới đổ vào nồi để tránh bị vón.\n\n3) Nêm theo lớp – đừng cho quá tay\n\nĐộ mặn của miso gần như muối, nhưng vị “giàu” hơn nhiều.\nDùng 1 muỗng nhỏ là đủ làm thay đổi cả nồi soup.\n\n4) Miso ướp thịt giúp giữ ẩm cực tốt', 'http://localhost/Chef/BE/uploads/img_6a0ad0c372aa28.03566695.jpg'),
(82, 61, 1, 'Đường cát trắng: 600 g\nMuối i-ốt: 160 g\nMù tạt xanh: 10 g\nSữa đặc có đường: 100 g\nPhô mai bò cười: 4 pcs\nCải xanh: 50 g\nCủ riềng: 80 g\nNước + đá lạnh: 100 g\nBột chanh Knorr: 45 g', 'Lá chanh Thái: 50 pcs', '1. Cho toàn bộ nguyên liệu vào cối xay.\n2. Xay nhuyễn vừa phải (không quá mịn để giữ độ sánh và mùi vị tươi).\n3. Cho hỗn hợp vào hũ, bảo quản trong ngăn mát tủ lạnh.\n\nCông thức này dùng để làm sốt chấm hải sản, nướng, lẩu… vị chua cay mặn ngọt hài hòa, đặc trưng kiểu Thái.', 'http://localhost/Chef/BE/uploads/img_6a0ad194543ee3.59896659.jpg'),
(87, 66, 1, '2 quả trứng\n234gam bột mỳ', '2/3 lòng đỏ', 'Trộn bột, độ cứng 70%\nCho trứng vào âu, đánh hỗn hợp đến khi thấy bông', 'http://localhost/Chef/BE/uploads/img_6a1a77b9ee9639.69522459.jpg'),
(88, 67, 1, '2g hành\n5g tiêu\n25ml nước lọc\n3 quả trứng', '1/2 thìa nước cốt tranh trộn với nước lọc', 'Nấu mỳ ở nhiệt độ 80\nSau khi mỳ đạt, không còn bột ở lõi vớt ra để ráo nước', 'http://localhost/Chef/BE/uploads/img_6a1a787ab90873.61117301.jpg'),
(89, 68, 1, '500g thịt bò\n3g muối\n5g tiêu', 'lòng đỏ chín 30%', 'Cần nấu cơm trước 2 tiếng\nCho hỗn hợp đã chuẩn bị vào tô', 'http://localhost/Chef/BE/uploads/img_6a1a791717c930.77769786.jpg');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `tags`
--

CREATE TABLE `tags` (
  `idTag` int(11) NOT NULL,
  `tagName` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `tags`
--

INSERT INTO `tags` (`idTag`, `tagName`) VALUES
(8, '#Bacon'),
(15, '#Cheese'),
(14, '#Creamy'),
(12, '#Dressing'),
(9, '#French'),
(13, '#Rice'),
(11, '#Salad'),
(10, '#Vegetarian'),
(6, '66yyuuu'),
(34, 'achiko'),
(67, 'achilo'),
(40, 'amthuc'),
(35, 'banhmy'),
(30, 'bef'),
(45, 'bo'),
(4, 'Breakfast'),
(47, 'cacbornara'),
(16, 'camen'),
(55, 'chale'),
(23, 'chalody'),
(56, 'chalotte'),
(32, 'chetk'),
(29, 'cream'),
(39, 'deuwwa'),
(5, 'Dinner'),
(7, 'egg'),
(48, 'frank'),
(1, 'Healthy'),
(57, 'hniwa'),
(62, 'jiew'),
(59, 'kadiado'),
(44, 'kem'),
(28, 'kemchay'),
(38, 'khoaitay'),
(49, 'kodike'),
(54, 'mahu'),
(41, 'maki'),
(22, 'mandya'),
(20, 'matcha'),
(52, 'mekia'),
(17, 'milk'),
(58, 'misosh'),
(43, 'nam'),
(69, 'Nui'),
(53, 'okaury'),
(61, 'okiqe'),
(31, 'pana'),
(21, 'panacota'),
(2, 'Quick & Easy'),
(64, 'ren'),
(70, 'rice'),
(26, 'rrrrr'),
(50, 'ruouvang'),
(51, 'sakira'),
(46, 'sapa'),
(27, 'sauces'),
(42, 'shack'),
(19, 'soccola'),
(68, 'Spakiti'),
(3, 'Spicy'),
(18, 'suggar'),
(33, 'sura'),
(36, 'tamato'),
(66, 'tank'),
(63, 'treking'),
(25, 'tt6tttt'),
(24, 'uuuuu'),
(60, 'weqqi'),
(37, 'yamato'),
(65, 'yue');

--
-- Chỉ mục cho các bảng đã đổ
--

--
-- Chỉ mục cho bảng `accounts`
--
ALTER TABLE `accounts`
  ADD PRIMARY KEY (`idAccount`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Chỉ mục cho bảng `category`
--
ALTER TABLE `category`
  ADD PRIMARY KEY (`idCategory`),
  ADD UNIQUE KEY `nameCategory` (`nameCategory`);

--
-- Chỉ mục cho bảng `comments`
--
ALTER TABLE `comments`
  ADD PRIMARY KEY (`idComment`),
  ADD KEY `idPost` (`idPost`),
  ADD KEY `idAccount` (`idAccount`);

--
-- Chỉ mục cho bảng `postlikes`
--
ALTER TABLE `postlikes`
  ADD PRIMARY KEY (`idPost`,`idAccount`),
  ADD KEY `idAccount` (`idAccount`);

--
-- Chỉ mục cho bảng `posts`
--
ALTER TABLE `posts`
  ADD PRIMARY KEY (`idPost`),
  ADD KEY `categoryId` (`categoryId`),
  ADD KEY `idAccount` (`idAccount`);

--
-- Chỉ mục cho bảng `postsaves`
--
ALTER TABLE `postsaves`
  ADD PRIMARY KEY (`idPost`,`idAccount`),
  ADD KEY `idAccount` (`idAccount`);

--
-- Chỉ mục cho bảng `post_tags`
--
ALTER TABLE `post_tags`
  ADD PRIMARY KEY (`idPost`,`idTag`),
  ADD KEY `idTag` (`idTag`);

--
-- Chỉ mục cho bảng `steps`
--
ALTER TABLE `steps`
  ADD PRIMARY KEY (`idStep`),
  ADD KEY `idPost` (`idPost`);

--
-- Chỉ mục cho bảng `tags`
--
ALTER TABLE `tags`
  ADD PRIMARY KEY (`idTag`),
  ADD UNIQUE KEY `tagName` (`tagName`);

--
-- AUTO_INCREMENT cho các bảng đã đổ
--

--
-- AUTO_INCREMENT cho bảng `accounts`
--
ALTER TABLE `accounts`
  MODIFY `idAccount` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT cho bảng `category`
--
ALTER TABLE `category`
  MODIFY `idCategory` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT cho bảng `comments`
--
ALTER TABLE `comments`
  MODIFY `idComment` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT cho bảng `posts`
--
ALTER TABLE `posts`
  MODIFY `idPost` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=69;

--
-- AUTO_INCREMENT cho bảng `steps`
--
ALTER TABLE `steps`
  MODIFY `idStep` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=90;

--
-- AUTO_INCREMENT cho bảng `tags`
--
ALTER TABLE `tags`
  MODIFY `idTag` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=71;

--
-- Các ràng buộc cho các bảng đã đổ
--

--
-- Các ràng buộc cho bảng `comments`
--
ALTER TABLE `comments`
  ADD CONSTRAINT `comments_ibfk_1` FOREIGN KEY (`idPost`) REFERENCES `posts` (`idPost`) ON DELETE CASCADE,
  ADD CONSTRAINT `comments_ibfk_2` FOREIGN KEY (`idAccount`) REFERENCES `accounts` (`idAccount`) ON DELETE CASCADE;

--
-- Các ràng buộc cho bảng `postlikes`
--
ALTER TABLE `postlikes`
  ADD CONSTRAINT `postlikes_ibfk_1` FOREIGN KEY (`idPost`) REFERENCES `posts` (`idPost`) ON DELETE CASCADE,
  ADD CONSTRAINT `postlikes_ibfk_2` FOREIGN KEY (`idAccount`) REFERENCES `accounts` (`idAccount`) ON DELETE CASCADE;

--
-- Các ràng buộc cho bảng `posts`
--
ALTER TABLE `posts`
  ADD CONSTRAINT `posts_ibfk_1` FOREIGN KEY (`categoryId`) REFERENCES `category` (`idCategory`) ON DELETE SET NULL,
  ADD CONSTRAINT `posts_ibfk_2` FOREIGN KEY (`idAccount`) REFERENCES `accounts` (`idAccount`) ON DELETE CASCADE;

--
-- Các ràng buộc cho bảng `postsaves`
--
ALTER TABLE `postsaves`
  ADD CONSTRAINT `postsaves_ibfk_1` FOREIGN KEY (`idPost`) REFERENCES `posts` (`idPost`) ON DELETE CASCADE,
  ADD CONSTRAINT `postsaves_ibfk_2` FOREIGN KEY (`idAccount`) REFERENCES `accounts` (`idAccount`) ON DELETE CASCADE;

--
-- Các ràng buộc cho bảng `post_tags`
--
ALTER TABLE `post_tags`
  ADD CONSTRAINT `post_tags_ibfk_1` FOREIGN KEY (`idPost`) REFERENCES `posts` (`idPost`) ON DELETE CASCADE,
  ADD CONSTRAINT `post_tags_ibfk_2` FOREIGN KEY (`idTag`) REFERENCES `tags` (`idTag`) ON DELETE CASCADE;

--
-- Các ràng buộc cho bảng `steps`
--
ALTER TABLE `steps`
  ADD CONSTRAINT `steps_ibfk_1` FOREIGN KEY (`idPost`) REFERENCES `posts` (`idPost`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
