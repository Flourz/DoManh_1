-- phpMyAdmin SQL Dump
-- version 5.2.2
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Aug 27, 2025 at 11:38 AM
-- Server version: 8.4.3
-- PHP Version: 8.3.16

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `toan_thang`
--

-- --------------------------------------------------------

--
-- Table structure for table `danh_gia`
--

CREATE TABLE `danh_gia` (
  `id_danh_gia` int UNSIGNED NOT NULL,
  `id_user` int UNSIGNED NOT NULL,
  `ten_danh_gia` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `danh_gia` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `danh_gia_binh_luan` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `id_san_pham` int UNSIGNED NOT NULL,
  `id_don_hang` bigint UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `don_hang`
--

CREATE TABLE `don_hang` (
  `id_don_hang` int UNSIGNED NOT NULL,
  `id_user` int UNSIGNED NOT NULL,
  `ten_nguoi_nhan` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `sdt` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `dia_chi_nhan` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `ghi_chu` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `tong_tien` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `hinh_thuc_thanh_toan` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `trang_thai` enum('Đang xử lý','Đã xác nhận','Đã hoàn thành','Đã hủy') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Đang xử lý',
  `hoa_don` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `props` json DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `khuyen_mai`
--

CREATE TABLE `khuyen_mai` (
  `id_khuyen_mai` int UNSIGNED NOT NULL,
  `ten_khuyen_mai` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `gia_tri_khuyen_mai` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `khuyen_mai`
--

INSERT INTO `khuyen_mai` (`id_khuyen_mai`, `ten_khuyen_mai`, `gia_tri_khuyen_mai`) VALUES
(1, 'Không khuyễn mãi', '0'),
(2, 'Ngày lễ', '5'),
(3, 'Mới ra mắt', '10'),
(4, 'Sale cuối năm', '15'),
(5, 'Tri ân', '20');

-- --------------------------------------------------------

--
-- Table structure for table `loai_san_pham`
--

CREATE TABLE `loai_san_pham` (
  `id_loai_san_pham` int UNSIGNED NOT NULL,
  `ten_loai_san_pham` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `loai_san_pham`
--

INSERT INTO `loai_san_pham` (`id_loai_san_pham`, `ten_loai_san_pham`, `created_at`, `updated_at`) VALUES
(1, 'Áo thun', '2025-08-25 19:03:39', '2025-08-25 19:03:53'),
(2, 'Áo sơ mi', '2025-08-25 19:03:39', '2025-08-25 19:03:53'),
(3, 'Áo khoác', '2025-08-25 19:03:39', '2025-08-25 19:03:53'),
(4, 'Áo polo', '2025-08-25 19:03:39', '2025-08-25 19:03:53'),
(5, 'Quần âu', '2025-08-25 19:03:39', '2025-08-25 19:03:53'),
(6, 'Quần đùi', '2025-08-25 19:03:39', '2025-08-25 19:03:53'),
(7, 'Quần baggy', '2025-08-25 19:03:39', '2025-08-25 19:03:53'),
(8, 'Quần jean', '2025-08-25 19:03:39', '2025-08-25 19:03:53');

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int UNSIGNED NOT NULL,
  `migration` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '2025_05_01_000001_create_phan_quyen_table', 1),
(2, '2025_05_01_000002_create_users_table', 1),
(3, '2025_05_01_000003_create_thuong_hieu_table', 1),
(4, '2025_05_01_000004_create_loai_san_pham_table', 1),
(5, '2025_05_01_000005_create_khuyen_mai_table', 1),
(6, '2025_05_01_000006_create_san_pham_table', 1),
(7, '2025_05_01_000007_create_danh_gia_table', 1),
(8, '2025_05_01_000008_create_don_hang_table', 1),
(9, '2025_05_01_000009_create_sessions_table', 1);

-- --------------------------------------------------------

--
-- Table structure for table `phan_quyen`
--

CREATE TABLE `phan_quyen` (
  `id_phan_quyen` int UNSIGNED NOT NULL,
  `ten_phan_quyen` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `phan_quyen`
--

INSERT INTO `phan_quyen` (`id_phan_quyen`, `ten_phan_quyen`) VALUES
(1, 'Quản trị viên'),
(2, 'Người dùng');

-- --------------------------------------------------------

--
-- Table structure for table `san_pham`
--

CREATE TABLE `san_pham` (
  `id_san_pham` int UNSIGNED NOT NULL,
  `ten_san_pham` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `ten_loai_san_pham` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `ten_thuong_hieu` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `mo_ta` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `don_gia` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `so_luong` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `hinh_anh_1` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `hinh_anh_2` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `hinh_anh_3` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `hinh_anh_4` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `ten_khuyen_mai` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `so_luong_mua` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `san_pham`
--

INSERT INTO `san_pham` (`id_san_pham`, `ten_san_pham`, `ten_loai_san_pham`, `ten_thuong_hieu`, `mo_ta`, `don_gia`, `so_luong`, `hinh_anh_1`, `hinh_anh_2`, `hinh_anh_3`, `hinh_anh_4`, `ten_khuyen_mai`, `so_luong_mua`, `created_at`, `updated_at`) VALUES
(1, 'Áo Thun Nam Cotton 220GSM', 'Áo thun', 'Coolmate', '<p>Sở hữu nhiều tính năng nổi bật từ chất liệu tới màu sắc, áo thun nam cotton 220GSM Coolmate chính là sự lựa chọn hoàn hảo cho chàng mỗi khi trời nóng nực. Cùng tìm hiểu ngay những lý do bạn nên sở hữu ngay ít nhất 1 chiếc áo này trong tủ đồ của mình nhé.</p><p><img src=\"https://mcdn.coolmate.me/image/August2023/mceclip0_98.jpg\"></p><h2>Đặc điểm nổi bật Áo thun nam Cotton 220gsm</h2><h3>1. Thiết kế basic tinh tế dễ mặc</h3><p>Kiểu dáng áo thun cổ tròn cơ bản, thiết kế tinh tế nhưng không lỗi mốt, là sự lựa chọn tuyệt vời cho nam giới. Thiết kế tối giản dễ mặc, dễ phối với nhiều phong cách, phù hợp với nhiều dáng người.</p><p><img src=\"https://mcdn.coolmate.me/image/August2023/mceclip1_87.jpg\"></p><h3>2. Chất liệu 100% cotton cao cấp</h3><p><a href=\"https://www.coolmate.me/post/vai-cotton-la-gi\">Chất liệu cotton</a> cao cấp thấm hút, khô thoáng, mang lại cảm giác mềm mại và thoáng mát tối đa cho làn da. Đặc biệt, trọng lượng 220gsm (220gr/m2) dày dặn, chắc tay, mặc cực thích, tránh bai giãn khi sử dụng lâu dài.</p><p><img src=\"https://mcdn.coolmate.me/image/August2023/mceclip2_50.jpg\"></p><h3>3. Nhiều màu sắc lựa chọn</h3><p>12 màu sắc cơ bản dễ lựa chọn cho nam giới, giúp chàng thay đổi màu sắc hằng ngày theo ý muốn, thêm nhiều phong cách outfit đa dạng hơn, bớt sự nhàm chán.</p><p><img src=\"https://mcdn.coolmate.me/image/September2023/mceclip0_79.jpg\"></p><p><img src=\"https://mcdn.coolmate.me/image/August2023/mceclip3_82.jpg\"></p><p><img src=\"https://mcdn.coolmate.me/image/August2023/mceclip4_90.jpg\"></p>', '180000', '100', '2aad4938be2b04f6771e1d3d13485ce6.png', '2aad4938be2b04f6771e1d3d13485ce6.png', '2aad4938be2b04f6771e1d3d13485ce6.png', '2aad4938be2b04f6771e1d3d13485ce6.png', 'Ngày lễ', '0', '2025-08-25 23:50:16', '2025-08-26 00:50:16'),
(2, 'Áo thun HADES WOLF SYMBOL TEE', 'Áo thun', 'Hades', '<p>◤THÔNG TIN CHI TIẾT VỀ Áo thun HA.DES WOLF SYMBOL TEE unisex form rộng tay lỡ basic 2 màu đen trắng</p><p>- Chất liệu: Cotton</p><p>- Màu sắc: Trắng - Đen</p><p>- Xuất xứ: Việt Nam</p><p>- Size: M L XL (Form rộng - Phù hợp với vóc dáng của cả Nam và Nữ)</p><p>KÍCH CỠ:</p><p>• Size M : &lt; 1m65, &lt; 60kg</p><p>• Size L : 1m65 - 1m75, 60 - 70kg</p><p>• Size XL: &gt;1m75, 70 - 85kg</p><p>&nbsp;</p><p>LƯU Ý!!:</p><p>+ Bảng size chỉ mang tính tương đối khoảng 80 - 90%, tùy vào sở thích các bạn muốn mặc vừa hay rộng nữa.</p><p>+ Hình ảnh có thể giống nhau nhưng chất vải và đường may làm nên chất lượng bạn nhé!</p><p>+ Inbox shop ngay bay giờ để được tư vấn chi tiết về sản phẩm</p><p>+ BẢO HÀNH 1 THÁNG cho sản phẩm bằng hóa đơn mua hàng.</p><p>&nbsp;</p><p>Áo thun nam – Áo thun nữ – Áo thun unisex – Áo thun tay lỡ form rộng</p><p>Các anh chàng đẹp trai và các cô nàng xinh gái ơi.</p><p>RING VỀ NGAY chiếc Áo thun HA.DES WOLF SYMBOL TEE unisex form rộng tay lỡ basic 2 màu đen trắng UNISEX #áothunnam form rộng cực thoải mái này nhé!</p><p>Unisex – Phong cách thời trang đường phố cá tính khuấy đảo năm 2019, được nhiều ngôi sao US-UK, K-Pop và Sơn Tùng lựa chọn.</p><p>&nbsp;</p><p>Gợi ý một số cách mix đồ Unisex cực chất:</p><p>• Áo thun tay lỡ + Quần jogger túi hộp</p><p>• Áo thun tay lỡ + Quần short 2v vline</p><p>• Áo thun tay lỡ + Quần short kaki paint</p><p>&nbsp;</p><p>✔ Valu Store cam kết: Áo thun HADES WOLF SYMBOL TEE unisex form rộng tay lỡ basic 2 màu đen trắng</p><p>• Luôn cung cấp sản phẩm chất lượng, đúng như hình ảnh và thông tin đăng tải với mức giá tiết kiệm.</p><p>• Nhanh chóng giải đáp các thắc mắc, cung cấp thông tin chính xác về các vấn đề liên quan đến sản phẩm, đơn hàng và cửa hàng.</p><p>• Hoàn tiền 100% cho những đơn hàng bị lỗi do nhà sản xuất.</p><p>&nbsp;</p><p>HƯỚNG DẪN ĐẶT HÀNG</p><p>Lần lượt chọn phân loại hàng (Màu, Size) rồi thêm vào giỏ hàng những sản phẩm muốn đặt, sau đó nhấn MUA NGAY và điền thông tin thanh toán.</p><p>SHIP COD TOÀN QUỐC</p><p>+ Mời các bạn ghé thăm gian hàng của shop tại https://shopee.vn/valustore để xem thêm các mẫu áo thun, áo sơ mi và quần short mới nhất ạ.</p><p>+ Cảm ơn bạn đã mua sắm tại Valu Store. Chúc bạn ngày càng đẹp và chọn được chiếc áo thật ưng ý nhé!</p><p>Quần jogger nữ</p><p>&nbsp;</p><p>▪ ▪ ▪ ▪ ▪ ▪</p><p>HASHTAG:</p><p>#valustore #aothun #aothunnam #aothunnu #aothundep #aothunin #aothuntaylo #formrong #unisex #oversize #ao #revodich #hanquoc #hades #woft #tee #t-shirt</p>', '170000', '100', 'd40e3943c6dd40611d717c56b1868a4b.png', 'd40e3943c6dd40611d717c56b1868a4b.png', 'd40e3943c6dd40611d717c56b1868a4b.png', 'd40e3943c6dd40611d717c56b1868a4b.png', 'Ngày lễ', '0', '2025-08-25 23:50:16', '2025-08-26 00:50:16'),
(3, 'Áo Thun Trơn N7 Newseven', 'Áo thun', 'New Seven', '<p>Thông tin sản phẩm Áo Thun Trơn N7 Newseven phông trơn nam nữ :</p><p>- Hàng chuẩn N7 sản xuất, tem mác chuẩn chính hãng.</p><p>- Chất liệu: thun cotton compact 95%, 5% spandex co giãn 4 chiều, vải mềm, vải mịn, thoáng mát, không xù lông.</p><p>- Đường may chuẩn chỉnh, tỉ mỉ, chắc chắn.</p><p>- Mặc ở nhà, mặc đi chơi hoặc khi vận động thể thao. Phù hợp khi mix đồ với nhiều loại.</p><p>- Thiết kế hiện đại, trẻ trung, năng động. Dễ phối đồ.</p><p>&nbsp;</p><p>Thông số chọn size:</p><p>Size M: 1m50-1m60 (45-65kg)</p><p>Size L: 1m55-1m70 (&lt;70kg)</p><p>Size XL: 1m68- 1m80 (&lt;80kg)</p><p>Size 2XL: 1m75- 1m85 (&lt;100kg)</p><p>(Bảng trên chỉ mang tính chất tham khảo, chọn mặc fom vừa vặn thoải mái, lên xuống size tuỳ theo sở thích ăn mặc của bạn)</p><p>&nbsp;</p><p>Hướng dẫn sử dụng sản phẩm Áo Thun Trơn N7 Newseven phông trơn nam nữ :</p><p>- Nhớ lộn trái áo khi giặt và không giặt ngâm</p><p>- Không giặt máy trong 10 ngày đầu</p><p>- Không sử dụng thuốc tẩy</p><p>- Khi phơi lộn trái và không phơi trực tiếp dưới ánh nắng mặt trời</p><p>&nbsp;</p><p>CHÚNG TÔI XIN CAM KẾT:</p><p>Áo Thun Trơn N7 Newseven phông trơn nam nữ:</p><p>Đảm bảo vải chuẩn cotton compact 95%, 5% spandex 4 chiều chất lượng .</p><p>Hàng có sẵn, giao hàng ngay khi nhận được đơn đặt hàng .</p><p>Hoàn tiền 100% nếu sản phẩm lỗi, nhầm hoặc không giống với mô tả.</p><p>Chấp nhận đổi hàng khi size không vừa (vui lòng nhắn tin riêng cho shop).</p><p>Giao hàng toàn quốc, thanh toán khi nhận hàng.</p><p>Hỗ trợ đổi trả theo quy định của Shopee .</p><p>&nbsp;</p><p>1. Điều kiện áp dụng đổi sản phẩm (trong vòng 07 ngày kể từ khi nhận sản phẩm)</p><p>- Hàng hoá vẫn còn mới nguyên tem mác, chưa qua sử dụng.</p><p>- Hàng hoá bị lỗi hoặc hư hỏng do vận chuyển hoặc do nhà sản xuất</p><p>&nbsp;</p><p>2. Trường hợp không đủ điều kiện áp dụng chính sách:</p><p>- Quá 07 ngày kể từ khi Quý khách nhận hàng từ shopee.</p><p>- Gửi lại hàng không đúng mẫu mã, không phải sản phẩm của N7.</p><p>- Không thích, không hợp, đặt nhầm mã, nhầm màu, yêu cầu kiểm tra hàng trước khi thanh toán.</p><p>&nbsp;</p><p>Do màn hình và điều kiện ánh sáng khác nhau, màu sắc thực tế của sản phẩm có thể chênh lệch khoảng 5-10%</p><p>&nbsp;</p><p>Chúng tôi không chịu trách nhiệm trong trường hợp quý khách chọn nhầm màu sắc, hoa văn, kích thước; bên cạnh đó các vấn đề khiếm khuyết nhỏ không đáng kể hay độ lệch màu ít giữa sản phẩm thực tế và hình ảnh minh họa sẽ không gây ảnh hưởng đến vấn đề chất lượng...</p><p>&nbsp;</p><p>Hàng giá rẻ sẽ có chất lượng kém, xin đừng so sánh với sản phẩm chất lượng cao của chúng tôi. Trong trường hợp nhận được các sản phẩm có vấn đề không đáng kể ví dụ như bề mặt hơi bẩn có thể hết sau khi giặt, có chỉ thừa.... chúng tôi hy vọng bạn có thể tự mình giải quyết các vấn đề đó. Nếu bạn là người cầu toàn và sẽ bận tâm về các vấn đề đó, mong bạn cân nhắc cẩn thận trước khi đặt sản phẩm.</p><p>&nbsp;</p><p>NẾU CÂN NẶNG CỦA BẠN QUÁ CỠ - XIN ĐỪNG CHỌN MUA SẢN PHẨM NÀY - CHỌN KÍCH CỠ SAI SẼ KHIẾN BẠN CẢM THẤY KHÔNG HÀI LÒNG VÀ ĐƯA RA PHẢN HỒI TIÊU CỰC.</p><p>&nbsp;</p><p>#aothun #unisex #freesize #taylo #ao #thun #inhinh #hanquoc #formrong #streetwear #aothununisex #aothuntaylo #aophong #oversize #aounisex #aothuntron #n7</p>', '100000', '100', 'a9a5615b3dc6c8c0c4ee7d36897841b7.png', 'a9a5615b3dc6c8c0c4ee7d36897841b7.png', 'a9a5615b3dc6c8c0c4ee7d36897841b7.png', 'a9a5615b3dc6c8c0c4ee7d36897841b7.png', 'Ngày lễ', '0', '2025-08-25 23:50:16', '2025-08-26 00:50:16'),
(4, 'Áo Thun unisex SAIGON', 'Áo thun', 'Saigon Swagger', '<p>Áo Thun unisex SAIGON Phông Phượt Du Lịch Gia Đình Lớp Rộng Tay Dài Lỡ Cotton JOIESODAM</p><p>&nbsp;</p><p>✔️ Xuất xứ: Áo may mặc và in ấn tại Việt Nam</p><p>✔️ Thương hiệu: JOIESODAM</p><p>✔️ Form áo : Áo Thun Nam/Nữ Tay Lỡ - Áo Phông Unisex</p><p>✔️ Size Áo : Size rộng form Unisex Âu/Mỹ</p><p>✔️ Chất vải: thun Cotton co dãn 2 chiều không nhão, chảy, co rút theo tiêu chuẩn quốc tế khi giặt.</p><p>✔️ Cổ áo bo Rip chống giãn, lót cổ không nhão khi mặc.</p><p>✔️ Tay áo với độ dài đặc biệt giúp tạo nên phong cách riêng của JOIESODAM</p><p>✔️ Hình in: shop sử dụng in công nghệ True HD MAX mực dẻo mềm và mực Mỹ nên không gây kích ứng da, dẻo, mềm, KHÔNG BONG TRÓC.</p><p>✔️ Màu áo: Đa dạng màu sắc với hơn 12 màu áo ( Trắng, Đen, Hồng, Xanh Ngọc - Aqua Blue, Trắng Ngà - Ivory, Xám, Vàng, Vàng Cát - Sand, Xanh, Đỏ...).</p><p>✔️ Hình ảnh sản phẩm được chụp thực trong Studio</p><p>✔️ Size áo được mặc thực tế trên 14 người mẫu giúp bạn lựa chọn size áo chính xác nhất</p><p>&nbsp;</p><p>QUY ĐỊNH ĐỔI TRẢ SẢN PHẨM</p><p>*Điều kiện áp dụng (trong vòng 07 ngày kể từ khi nhận sản phẩm):</p><p>✔️ Khách hàng quay clip khi mở hàng.</p><p>✔️ Hàng hóa bị lỗi hoặc hư hỏng từ nhà sản xuất.</p><p>✔️ Hàng không đúng mẫu mã, kiểu dáng, kích thước như quý khách đặt hàng.</p><p>✔️ Không đủ số lượng, không đủ bộ như trong đơn hàng.</p><p>*Trường hợp không được chấp nhận đổi trả:</p><p>✔️ Quá 07 ngày kể từ khi Qúy khách nhận hàng.</p><p>✔️ Gửi lại hàng không đúng mẫu mã, không phải sản phẩm của sốp.</p><p>✔️ Đặt hàng do khách nhầm lẫn: Đặt nhầm size, nhầm màu, nhầm mẫu, muốn thay đổi size, đổi màu. Sản phẩm sau khi đã nhận hàng chỉ được thay đổi size áo 01 lần - Không áp dụng cho sản phẩm mua trong chương trình sale hay ưu đãi.</p><p>✔️ Sản phẩm đã qua sử dụng, mặc thử, dùng thử.</p><p>&nbsp;</p><p>&nbsp;</p><p>✪ Do màn hình và điều kiện ánh sáng khác nhau, màu sắc thực tế của sản phẩm có thể chênh lệch khoảng 5% so với màn hình điện thoại của bạn.</p><p>✪ Sản phẩm được đóng gói Hộp Giấy hoặc Túi Zip chống nước tùy theo mùa Nắng/Mưa để đảm bảo chống ẩm cho sản phẩm.</p><p>✪ Nếu còn thắc mắc về sản phẩm, đừng ngần ngại, hãy nhắn tin cho sốp để được tư vấn ngay nhé ạ!</p><p>&nbsp;</p><p>#aothun #aothunnam #aothunnu #aothuntaylo #áothunin #aounisex #aothununisex #aothunformrong #aotaylo #aothunfit #aothununisex #aolocalbrand #aophongnam #aophongnu#aothunnamnu #aomvr #aothunmvr #aothunkak #aothunmaverick#JOIENGUYEN</p>', '250000', '100', '153b429e1859040d76d118a0aed28c42.png', '153b429e1859040d76d118a0aed28c42.png', '153b429e1859040d76d118a0aed28c42.png', '153b429e1859040d76d118a0aed28c42.png', 'Ngày lễ', '0', '2025-08-25 23:50:16', '2025-08-26 00:50:16'),
(5, 'Áo sơ mi SWE RED BUTTON SHIRT - BLACK', 'Áo sơ mi', 'SWE', '<p>| SWE® | RED BUTTON SHIRT<br>COLOR: BLACK<br>MATERIAL: COTTON 100%<br>SIZE: S/M/L/XL<br><br>RED BUTTON SHIRT - Chiếc áo sơ mi mới vừa được nhà SWE cho ra mắt vào dịp tết 2024 với 2 phối màu đen và kem. Điểm nhấn của chiếc áo nằm ở các họa tiết được thêu ngay phần cổ áo và logo SWE được thêu ở ngực trái. Phần nút áo đặc biệt với 1 nút màu đỏ khác màu với các nút còn lại để tượng trưng cho sự may mắn trong năm mới.<br><br>Áo sơ mi SWE được sử dụng vải Kaki COTTON 100%, định lượng 275gsm, form áo rộng rãi và thoải mái nên rất dễ dàng phối đồ, chất lượng các bạn có thể hoàn toàn yên tâm với sản phẩm nhà SWE.<br><br>Form áo được Fit size theo form và tiêu chuẩn tương đối của người Việt Nam, nếu bạn đang cân nhắc giữa hai size, nên chọn size lớn hơn.<br>Size S: Chiều cao dưới 1m65, cân nặng dưới 55kg<br>Size M: Chiều cao từ 1m65 - 1m75, cân nặng dưới 65kg<br>Size L: Chiều cao từ 1m75 - 1m85, cân nặng dưới 90kg<br>Size XL: Chiều cao từ 1m85 trở lên, cân nặng dưới 120kg<br><br>Các bạn vui lòng tham khảo bảng size chart trước khi đặt hàng.<br>* Lưu ý: Hạn chế sử dụng máy sấy nhiệt cao để giữ form áo.<br>NOW AVAILABLE ONLINE &amp; IN - STORE</p>', '380000', '100', 'e83309b5d723fec66c3602ffb0972a27.png', 'e83309b5d723fec66c3602ffb0972a27.png', 'e83309b5d723fec66c3602ffb0972a27.png', 'e83309b5d723fec66c3602ffb0972a27.png', 'Ngày lễ', '0', '2025-08-25 23:50:16', '2025-08-26 00:50:16'),
(6, 'Áo Sơ Mi Cộc Tay Unisex', 'Áo sơ mi', 'Teelab', '<blockquote><h3>Fit</h3><p>Relaxed fit for a comfortable, breathable feel</p><p>Short sleeves for a light and casual style</p><p>Standard length, easy to wear tucked or untucked</p></blockquote><blockquote><h3>Material</h3><p>Premium linen blend, lightweight, airy, and moisture-wicking</p><p>Smooth texture with a natural white tone for a clean, fresh look</p></blockquote><blockquote><h3>Design Details</h3><p>Full button-down front</p><p>Classic pointed collar</p><p>“teelab Alter” embroidery on the chest for a refined signature touch</p></blockquote>', '230000', '100', 'd507f5e7b5f91fe72063fdf591aebfa8.png', 'd507f5e7b5f91fe72063fdf591aebfa8.png', 'd507f5e7b5f91fe72063fdf591aebfa8.png', 'd507f5e7b5f91fe72063fdf591aebfa8.png', 'Ngày lễ', '0', '2025-08-25 23:50:16', '2025-08-26 00:50:16'),
(7, 'Áo Sơ Mi Lụa Dài Tay Form Rộng', 'Áo sơ mi', 'Jbaggy', '<p><strong>ÁO SƠ MI FORM RỘNG VẢI LỤA – JS0101</strong></p><p>•<strong>Chất liệu:</strong> Lụa cao cấp mềm mại, thoáng mát, ít nhăn.</p><p>•<strong>Kiểu dáng:</strong> Form rộng thư giãn, tạo vẻ ngoài thanh lịch và phóng khoáng.</p><p>•<strong>Thiết kế:</strong> Cổ áo truyền thống, tay dài basic, dễ phối đồ.</p><p>•<strong>Màu sắc:</strong> Đen, Trắng</p><p>•<strong>Ứng dụng:</strong> Phù hợp đi làm, đi chơi, sự kiện, phong cách tối giản.</p><p>🛒 Mua tại website giá ưu đãi, hỗ trợ đổi size nhanh chóng, tiện lợi tận nhà!</p><p><strong>Mã sản phẩm:</strong> JS0101 | <strong>Sản xuất tại Việt Nam</strong></p><figure class=\"image\"><img src=\"https://jbagy.me/wp-content/uploads/2025/01/2-2.jpg\"></figure><figure class=\"image\"><img src=\"https://jbagy.me/wp-content/uploads/2025/01/3-2.jpg\"></figure>', '250000', '100', 'c2e68e3327e6733440fb516dc83b4613.png', 'c2e68e3327e6733440fb516dc83b4613.png', 'c2e68e3327e6733440fb516dc83b4613.png', 'c2e68e3327e6733440fb516dc83b4613.png', 'Ngày lễ', '0', '2025-08-25 23:50:16', '2025-08-26 00:50:16'),
(8, 'Áo Sơ Mi Levents Striped Boxy Shirt', 'Áo sơ mi', 'Levents', '<p><img src=\"https://down-vn.img.susercontent.com/file/sg-11134202-7rfi6-m31w4pcqpwc768\" srcset=\"https://down-vn.img.susercontent.com/file/sg-11134202-7rfi6-m31w4pcqpwc768@resize_w875_nl 1x, https://down-vn.img.susercontent.com/file/sg-11134202-7rfi6-m31w4pcqpwc768@resize_w1750_nl 2x\" sizes=\"100vw\" width=\"875\"></p><p><img src=\"https://down-vn.img.susercontent.com/file/sg-11134202-7rfi9-m31w4qdx4mwpf3\" srcset=\"https://down-vn.img.susercontent.com/file/sg-11134202-7rfi9-m31w4qdx4mwpf3@resize_w875_nl 1x, https://down-vn.img.susercontent.com/file/sg-11134202-7rfi9-m31w4qdx4mwpf3@resize_w1750_nl 2x\" sizes=\"100vw\" width=\"875\"></p><p><img src=\"https://down-vn.img.susercontent.com/file/sg-11134202-7rfgs-m31w4rfnleyhec\" srcset=\"https://down-vn.img.susercontent.com/file/sg-11134202-7rfgs-m31w4rfnleyhec@resize_w875_nl 1x, https://down-vn.img.susercontent.com/file/sg-11134202-7rfgs-m31w4rfnleyhec@resize_w1750_nl 2x\" sizes=\"100vw\" width=\"875\"></p><p><img src=\"https://down-vn.img.susercontent.com/file/sg-11134202-7rfgn-m31w4s1kpc9za3\" srcset=\"https://down-vn.img.susercontent.com/file/sg-11134202-7rfgn-m31w4s1kpc9za3@resize_w875_nl 1x, https://down-vn.img.susercontent.com/file/sg-11134202-7rfgn-m31w4s1kpc9za3@resize_w1750_nl 2x\" sizes=\"100vw\" width=\"875\"></p><p><br>&nbsp;</p>', '480000', '100', '418b83a63f1825ec0c2bebcc96b533b1.png', '418b83a63f1825ec0c2bebcc96b533b1.png', '418b83a63f1825ec0c2bebcc96b533b1.png', '418b83a63f1825ec0c2bebcc96b533b1.png', 'Ngày lễ', '0', '2025-08-25 23:50:16', '2025-08-26 00:50:16'),
(9, 'Áo khoác Coolmate,', 'Áo khoác', 'Coolmate', '<ul><li><img src=\"https://n7media.coolmate.me//uploads/January2025/mceclip4_30.png?aio=w-80\" alt=\"Trượt nước\">Trượt nước<img src=\"https://n7media.coolmate.me//uploads/January2025/mceclip11_81.png?aio=w-80\" alt=\"Chống UV\">Chống UV<img src=\"https://n7media.coolmate.me//uploads/January2025/mceclip8_9.png?aio=w-80\" alt=\"Siêu nhẹ\">Siêu nhẹ</li></ul><h4>Mã sản phẩm JKZ933</h4><h4>Chất liệu 100% Polyester</h4><h4>Kiểu dáng Regular fit</h4><h4>Phù hợp Mặc hàng ngày</h4><p>Dùng trong thời tiết mưa gió hoặc</p><h4>Tính năng Logo có in phản quang</h4><ul><li>* Proudly Made In Vietnam</li></ul><p><img src=\"https://mcdn.coolmate.me/image/March2025/ao-khoac-nam-daily-wear-thumb-1.png\" alt=\"Áo Khoác Nam có mũ Daily Wear\"></p><h2>Áo Khoác Daily Wear Có Mũ - Nhẹ Tênh Bảo Vệ, Chống UV &amp; Trượt Nước</h2><p><strong>Áo Khoác Nam có mũ Daily Wear </strong>từ Coolmate là người bạn đồng hành lý tưởng, mang đến sự bảo vệ toàn diện và cảm giác thoải mái tối đa cho mọi hoạt động hàng ngày.&nbsp;</p><p>Chiếc áo này được chế tác từ <strong>100%</strong><a href=\"https://www.coolmate.me/post/vai-polyester-la-gi\"><strong> Polyester</strong></a> cao cấp, tạo nên một bề mặt vải siêu nhẹ, mỏng và cực kỳ thoáng mát, giúp bạn luôn dễ chịu ngay cả khi vận động. Chất liệu này còn đảm bảo khả năng nhanh khô vượt trội, độ bền màu cao và giữ phom dáng ấn tượng sau nhiều lần giặt.&nbsp;</p><p><img src=\"https://mcdn.coolmate.me/image/October2023/mceclip2_88.jpg\" alt=\"Áo khoác daily wear tiện lợi\"></p><p>Không chỉ vậy, áo còn tích hợp công nghệ <strong>chống tia UV,</strong> ngăn chặn đến 99% tác hại của ánh nắng mặt trời, và <strong>công nghệ trượt nước (Water Repellent)</strong> theo tiêu chuẩn AATCC 22-2005, giúp nước dễ dàng trượt đi và duy trì khả năng chống thấm tốt ngay cả sau 30 lần giặt.&nbsp;</p><p><img src=\"https://mcdn.coolmate.me/image/July2025/cong-nghe-hien-dai.jpg\" alt=\"Công nghệ hiện đại\"></p><p>Cảm giác khi mặc chiếc áo khoác này là sự nhẹ nhàng, dễ chịu và an tâm trước những thay đổi thời tiết bất chợt.</p><p><br>&nbsp;</p>', '420000', '100', '6796013d333069b86b2b201285ba4d7b.png', '6796013d333069b86b2b201285ba4d7b.png', '6796013d333069b86b2b201285ba4d7b.png', '6796013d333069b86b2b201285ba4d7b.png', 'Mới ra mắt', '0', '2025-08-25 23:50:16', '2025-08-26 00:50:16'),
(10, 'Áo khoác AQUILINE LEATHER JACKET', 'Áo khoác', 'Hades', '<h2><strong>THÔNG TIN</strong></h2><p>• Áo khoác da khoá kéo zip full thân<br>• Cổ áo sơ mi<br>• Các chi tiết rả trước và sau tạo các mảng màu tương phản<br>• Các chi tiết chữ được thêu nổi ở mặt&nbsp;trước và sau áo<br>• Khoá kéo zip phía sau hai tay áo<br>• Chất liệu: Da PU</p><p>&nbsp;</p><p><strong>Lưu ý:</strong>&nbsp;Màu sắc sản phẩm có thể khác trên ảnh do điều kiện ánh sáng khi chụp.</p><p>&nbsp;</p><p><strong>MODEL:</strong>&nbsp;1m82, 85-71-91 mặc size L</p><p>&nbsp;</p><p>Vận chuyển từ 2-3 ngày.&nbsp;<br>Thiết kế và sản xuất bởi HADES.<br><br><strong>HƯỚNG DẪN BẢO QUẢN</strong><br>- Nên sử dụng nước giặt (nói KHÔNG với thuốc tẩy).<br>- Giặt ở nhiệt độ bình thường.<br>- Tuyệt đối không sấy khô, giặt khô.<br>- Ủi bằng hơi nước. Nếu sử dụng bàn ủi thường, nên lót một lớp vải mỏng lên trên áo trước khi ủi.<br>- Phơi và bảo quản ở nơi thoáng mát, tránh ẩm, tránh nóng<br>- Nên lộn trái mặt trong quần áo khi giặt để giữ được độ bền của chất liệu in cũng như sản phẩm được tốt nhất.</p>', '950000', '100', '46e24dff18ca25cc8bc062f3c4ed4439.png', '46e24dff18ca25cc8bc062f3c4ed4439.png', '46e24dff18ca25cc8bc062f3c4ed4439.png', '46e24dff18ca25cc8bc062f3c4ed4439.png', 'Mới ra mắt', '0', '2025-08-25 23:50:16', '2025-08-26 00:50:16'),
(11, 'Áo khoác  SWE FUTURA JACKET - BLACK', 'Áo khoác', 'SWE', '<p>| SWE® | FUTURA JACKET<br>COLOR: BLACK<br>MATERIAL: POLYESTER 100%<br>SIZE: S/M/L<br><br>FUTURA JACKET - Chiếc áo khoác dù được thiết kế theo phong cách đơn giản nhưng cũng đầy cá tính với điểm nhấn nằm ở các đường line màu trắng kem được may uốn lượn xung quanh áo. Logo SWE được thêu tinh tế phía bên tay trái kèm phần đầu khóa kéo được đúc logo SWE sắc nét.<br><br>Áo khoác SWE được sử dụng vải POLYESTER 100%, định lượng 110gsm, nên chất lượng các bạn có thể hoàn toàn yên tâm với sản phẩm nhà SWE.<br><br>Form áo được Fit size theo form và tiêu chuẩn tương đối của người Việt Nam, nếu bạn đang cân nhắc giữa hai size, nên chọn size lớn hơn.<br>Size S: Chiều cao dưới 1m65, cân nặng dưới 55kg<br>Size M: Chiều cao từ 1m65 - 1m75, cân nặng dưới 65kg<br>Size L: Chiều cao từ 1m75 - 1m85, cân nặng dưới 90kg<br><br>Các bạn vui lòng tham khảo bảng size chart trước khi đặt hàng.<br>* Lưu ý: Hạn chế sử dụng máy sấy nhiệt cao để giữ form áo.<br>NOW AVAILABLE ONLINE &amp; IN - STORE</p><p><img src=\"https://file.hstatic.net/1000344185/file/z5842587054358_04ebf6c486a8a055f2cb0e7585c14cb6_grande.jpg\"></p>', '560000', '100', 'de3331717a68e2e0587140f612d0325c.png', 'de3331717a68e2e0587140f612d0325c.png', 'de3331717a68e2e0587140f612d0325c.png', 'de3331717a68e2e0587140f612d0325c.png', 'Mới ra mắt', '0', '2025-08-25 23:50:16', '2025-08-26 00:50:16'),
(12, 'Áo khoác Unisex Academy Colorific Varsity AK114', 'Áo khoác', 'Teelab', '<p><strong>Áo khoác Unisex Academy Colorific Varsity AK114</strong> mang phong cách varsity trẻ trung, hiện đại, phù hợp cho cả nam và nữ. Thiết kế nổi bật với form rộng vừa phải, mang lại cảm giác thoải mái và dễ phối đồ. Áo được làm từ chất liệu vải dày dặn, mềm mại, giữ ấm tốt nhưng vẫn thoáng khí, thích hợp mặc trong nhiều điều kiện thời tiết. Phần tay áo phối màu cùng logo thêu tinh tế trên ngực và lưng giúp áo trở nên cá tính, tạo điểm nhấn thời trang riêng biệt. Đây là lựa chọn hoàn hảo cho những bạn trẻ yêu thích phong cách đường phố, năng động và muốn thể hiện cá tính tự tin trong các hoạt động thường ngày hay khi đi chơi, dạo phố.</p>', '330000', '100', 'd476fed002e2e333dd3cd60fd015db42.png', 'd476fed002e2e333dd3cd60fd015db42.png', 'd476fed002e2e333dd3cd60fd015db42.png', 'd476fed002e2e333dd3cd60fd015db42.png', 'Mới ra mắt', '0', '2025-08-25 23:50:16', '2025-08-26 00:50:16'),
(13, 'Áo Polo NEWSEVEN', 'Áo polo', 'New Seven', '<p>our service</p><p>1- We provide high-quality products.</p><p>2- You will buy directly from the Chinese factory.</p><p>3- We can provide you with direct transportation and design the latest styles.</p><p>4- We also accept DIY custom styles, please feel free to contact us. Thank you.</p><p>5- If you want to buy in bulk, please send an email to us, we will give you the best price!</p><p>6- Please make sure that your name, address, postal code, etc. are correct and complete.</p><p>7- Please allow us time to talk with you, don\'t raise disputes first.</p><p>About chromatic aberration</p><p>Due to the limitations of photography and the settings of the monitor, there will be inevitable differences in color. I hope you can &nbsp; understand it well. Thank you!</p><p>Thank you for your support and wish you a happy online shopping.</p><p>1- We provide high-quality products.</p><p>2- You will buy directly from the Chinese factory.</p><p>3- We can provide you with direct transportation and design the latest styles.</p><p>4- We also accept DIY custom styles, please feel free to contact us. Thank you.</p><p>5- If you want to buy in bulk, please send an email to us, we will give you the best price!</p><p>6- Please make sure that your name, address, postal code, etc. are correct and complete.</p><p>7- Please allow us time to talk with you, don\'t raise disputes first.</p><p>About chromatic aberration</p><p>Due to the limitations of photography and the settings of the monitor, there will be inevitable differences in color. I hope you can understand it well. Thank you!</p><p>Thank you for your support and wish you a happy online shopping.</p><ul><li><img src=\"https://img.lazcdn.com/g/p/152e0dd8a7f50590fa2fd940970b23c7.png_2200x2200q80.png_.webp\"><img src=\"https://img.lazcdn.com/g/p/8e1900d190e2c0d402368d9d41df51a1.jpg_2200x2200q80.jpg_.webp\"></li></ul>', '189000', '100', 'd4f8c1121a63b43716242e3a6e4e81a6.png', 'd4f8c1121a63b43716242e3a6e4e81a6.png', 'd4f8c1121a63b43716242e3a6e4e81a6.png', 'd4f8c1121a63b43716242e3a6e4e81a6.png', 'Mới ra mắt', '0', '2025-08-25 23:50:16', '2025-08-26 00:50:16'),
(14, 'Áo Polo SAIGON unisex', 'Áo polo', 'Saigon Swagger', '<p>▪️Chất thun cotton mịn mát, không nóng, form unisex nên nam nữ mặc đều đẹp nhé 😍</p><p>▪️Size: M, L, XL</p><p>▪️Mẫu nam và nữ đều mặc sz XL form rộng như hình, khách ib shop để được tư vấn size hoặc tham khảo thêm bảng size</p><p>&nbsp;</p><p>🍂 Bảng SIZE: Quần / Áo form châu Âu rộng rộng nhé các cậu</p><p>(Bảng size mang tính chất tham khảo và phù hợp 80-90% sở thích các cậu ạ. Các bạn muốn chọn size phù hợp các bạn inbox cho shop nhé ^^)</p><p>Bảng SIZE</p><p>-Size M: dưới 55kg, Cao dưới 1m60</p><p>-Size L: từ 56 - 65kg , Cao 1m61 - 1m70</p><p>-Size XL: từ 65- 83kg, Cao : 1m71 trở lên</p><p>&nbsp;</p><p>‼️Ngập tràn mẫu mới ‼️</p><p>▪️Nhận THU HỘ ( ship COD ) toàn quốc</p><p>▪️Hình Shop chụp, đảm bảo mặc lên form đẹp như ảnh</p>', '168000', '100', '147de9d8e8e6eb140683ce15e0328866.png', '147de9d8e8e6eb140683ce15e0328866.png', '147de9d8e8e6eb140683ce15e0328866.png', '147de9d8e8e6eb140683ce15e0328866.png', 'Mới ra mắt', '0', '2025-08-25 23:50:16', '2025-08-26 00:50:16'),
(15, 'Áo polo nam cao cấp vải Cotton', 'Áo polo', 'Jbaggy', '<p><img src=\"https://down-vn.img.susercontent.com/file/vn-11134208-7ra0g-m6i0ybx9e2bc52\" srcset=\"https://down-vn.img.susercontent.com/file/vn-11134208-7ra0g-m6i0ybx9e2bc52@resize_w875_nl 1x, https://down-vn.img.susercontent.com/file/vn-11134208-7ra0g-m6i0ybx9e2bc52@resize_w1750_nl 2x\" sizes=\"100vw\" width=\"875\"></p><p>&nbsp;</p><p><img src=\"https://down-vn.img.susercontent.com/file/vn-11134208-7ra0g-m6i0ybx9fgvsf1\" srcset=\"https://down-vn.img.susercontent.com/file/vn-11134208-7ra0g-m6i0ybx9fgvsf1@resize_w875_nl 1x, https://down-vn.img.susercontent.com/file/vn-11134208-7ra0g-m6i0ybx9fgvsf1@resize_w1750_nl 2x\" sizes=\"100vw\" width=\"875\"></p><p><br>&nbsp;</p>', '175000', '100', '31f007aed06cb642928784a065b40aed.png', '31f007aed06cb642928784a065b40aed.png', '31f007aed06cb642928784a065b40aed.png', '31f007aed06cb642928784a065b40aed.png', 'Mới ra mắt', '0', '2025-08-25 23:50:16', '2025-08-26 00:50:16'),
(16, 'Áo polo STRIPLE BLACK', 'Áo polo', 'Levents', '<p>+&nbsp;LEVENTS® STRIPLE POLO/ BLACK</p><p>COLOR: BLACK</p><p>MATERIAL: 100% COTTON&nbsp;</p><p>SIZE: 1/2/3/4</p><p>_________________________</p><p>Form áo được Fit size theo form và tiêu chuẩn tương đối của người Việt Nam, nếu bạn đang cân nhắc giữa hai size, nên chọn size lớn hơn.<br>size 0 : Dưới 1m65, Cân Nặng Dưới 55 kg<br>Size 1 : Chiều Cao Từ 1m65 , Cân Nặng trên 55 kg<br>Size 2 : Chiều Cao từ 1m65-&nbsp; 1 m 72, Cân Nặng Dưới 65 kg<br>Size 3 : Chiều Cao từ 1m70-&nbsp; 1m77 , Câng Nặng Dưới 80 kg<br>Size 4 :&nbsp;Chiều&nbsp;Cao Trên 1m72, Cân Nặng dưới 95kg</p><p><img src=\"https://file.hstatic.net/1000378196/file/z2898818113844_659c998ef485094e4548c88d382ee78c_08ef1c32e7d24aff8281d1e64bfdcca4_grande.jpg\"></p>', '420000', '100', 'ce3dc9dc878fb1cd46e7278dbf281d0a.png', 'ce3dc9dc878fb1cd46e7278dbf281d0a.png', 'ce3dc9dc878fb1cd46e7278dbf281d0a.png', 'ce3dc9dc878fb1cd46e7278dbf281d0a.png', 'Mới ra mắt', '0', '2025-08-25 23:50:16', '2025-08-26 00:50:16'),
(17, 'Quần Âu Nam ECC Warp Pants', 'Quần âu', 'Coolmate', '<ul><li><img src=\"https://n7media.coolmate.me/uploads/January2024/mceclip15_84.png?aio=w-80\" alt=\"Thấm hút\">Thấm hút<img src=\"https://n7media.coolmate.me/uploads/January2024/mceclip4_19.png?aio=w-80\" alt=\"Chống UV\">Chống UV<img src=\"https://n7media.coolmate.me/uploads/January2024/mceclip6_26.png?aio=w-80\" alt=\"Co giãn\">Co giãn<img src=\"https://n7media.coolmate.me/uploads/January2024/mceclip14_57.png?aio=w-80\" alt=\"Siêu nhẹ\">Siêu nhẹ</li></ul><h4>Mã sản phẩm PAZ863</h4><h4>- Chất liệu 100% Polyester PTT Microfiber, dệt kim Warp Knit giúp vải co giãn dễ dàng vận động, giữ form tốt hơn Polyester thông thường</h4><h4>- Sợi Microfiber mềm mịn, được xử lí hoàn thiện vải thấm hút, nhanh khô và thoáng khí</h4><h4>- Vải có khả năng chống tia UVA/UVB &gt;95%</h4><h4>- Dáng Slim Fit thon gọn</h4><h4>- Người mẫu: 178cm - 75kg, mặc quần XL</h4><h4>- Tự hào sản xuất tại Việt Nam</h4><ul><li>* Proudly Made In Vietnam</li></ul><p><img src=\"https://mcdn.coolmate.me/image/June2024/24CMCW.QD003.2D.4.png\" alt=\"Quần Dài Nam ECC Warp Pants dáng Slim\"></p><p><img src=\"https://mcdn.coolmate.me/image/June2024/mceclip0_24.jpg\"></p><p><img src=\"https://mcdn.coolmate.me/image/June2024/mceclip1_75.jpg\"></p><p><img src=\"https://mcdn.coolmate.me/image/June2024/mceclip2_64.jpg\"></p>', '450000', '100', '6dabf220225c5ec223d0d4d531bec10d.png', '6dabf220225c5ec223d0d4d531bec10d.png', '6dabf220225c5ec223d0d4d531bec10d.png', '6dabf220225c5ec223d0d4d531bec10d.png', 'Sale cuối năm', '0', '2025-08-25 23:50:16', '2025-08-26 00:50:16'),
(18, 'Quần Âu Đen 9QAUB531DEN', 'Quần âu', 'Saigon Swagger', '<p><img src=\"https://file.hstatic.net/200000053174/file/coupon__1__80da231988ce457eb4d0feed6ccf9cba.png?v=394\" alt=\"Áo thun nam -  Cream\"><strong>ƯU ĐÃI ĐẶC BIỆT</strong></p><p>&nbsp;</p><ul><li>Mua đơn nguyên giá <strong>699K </strong>: TẶNG 01 Boxer/ Tất/ Dây Lưng trị giá 199K</li><li>Mua đơn nguyên giá <strong>999K </strong>: TẶNG 01 Áo Polo/ Áo Tshirt/ Quần Đùi Gió/ Áo Ba Lỗ bất kỳ</li><li>Mua đơn nguyên giá <strong>1.499K </strong>: TẶNG 01 Áo Sơ Mi/ Dây Lưng bất kỳ</li><li><strong>Lưu Ý: </strong>CT Quà tặng <strong>KHÔNG </strong>áp dụng đối với <strong>Bộ Vest, Giày và các chương trình ưu đãi khác.</strong></li></ul><p>&nbsp;</p><p>&nbsp;</p><p><strong>Chất liệu</strong>: 96% Polyester và 4% Spandex</p><p><strong>Kiểu dáng:</strong>&nbsp;Form Bodyfit&nbsp;ôm vừa giúp tôn dáng</p><p><strong>Thiết kế:</strong>&nbsp;Cạp thường với phần đỉa quần hợp thắt lưng</p><p><strong>Ưu điểm:&nbsp;</strong>Co giãn cao, mềm mại, khô nhanh, ít&nbsp;bám bụi, thoáng khí</p><h3>&nbsp;</h3><ul><li><img src=\"https://product.hstatic.net/200000053174/product/9qaub531den__3__26ee0e2d328f4c63a0f8e6f518969f39_master.jpg\" alt=\" Quần Âu Đen Chống Nhăn, Co Giãn, Chống Bám Bẩn 9QAUB531DEN \"></li><li><img src=\"https://product.hstatic.net/200000053174/product/9qaub531den__2__e38a7ac69bb04206b8a6c66e8c56fcae_master.jpg\" alt=\" Quần Âu Đen Chống Nhăn, Co Giãn, Chống Bám Bẩn 9QAUB531DEN \"></li></ul><p>&nbsp;</p>', '450000', '100', '6ab21e61f63a1d7c10faa6e48f15d651.png', '6ab21e61f63a1d7c10faa6e48f15d651.png', '6ab21e61f63a1d7c10faa6e48f15d651.png', '6ab21e61f63a1d7c10faa6e48f15d651.png', 'Sale cuối năm', '0', '2025-08-25 23:50:16', '2025-08-26 00:50:16'),
(19, 'Quần Âu Textured Straight-Leg Trousers PS105', 'Quần âu', 'Teelab', '<p><strong>Quần Âu Textured Straight-Leg Trousers PS105</strong> được thiết kế theo form ống đứng (straight-leg) giúp tạo cảm giác cân đối và tôn dáng. Sản phẩm sử dụng chất liệu vải dệt họa tiết (textured fabric) cao cấp với thành phần <strong>65% polyester, 32% rayon và 3% spandex</strong>, mang đến độ bền cao, co giãn nhẹ, thoải mái khi di chuyển. Độ dày vải khoảng <strong>280gsm</strong>, thích hợp mặc quanh năm, đặc biệt phù hợp trong môi trường công sở hoặc sự kiện trang trọng. Quần có chiều dài trung bình <strong>100cm</strong>, gấu ống rộng <strong>20cm</strong>, với 2 túi trước và 2 túi sau tiện lợi. Màu sắc trung tính (đen, xám, navy) dễ phối cùng sơ mi, áo polo hay áo khoác blazer. Đây là lựa chọn hoàn hảo cho những ai tìm kiếm sự lịch lãm, chỉn chu mà vẫn đảm bảo sự thoải mái trong cả ngày dài.</p>', '280000', '100', '7e8c64556d7b96390ce8b5479d8a8c1d.png', '7e8c64556d7b96390ce8b5479d8a8c1d.png', '7e8c64556d7b96390ce8b5479d8a8c1d.png', '7e8c64556d7b96390ce8b5479d8a8c1d.png', 'Sale cuối năm', '0', '2025-08-25 23:50:16', '2025-08-26 00:50:16'),
(20, 'Quần âu AirSense', 'Quần âu', 'Levents', '<p>Mã sản phẩm: 482891</p><p>&nbsp;</p><p><strong>Điểm nổi bật</strong></p><p><img src=\"https://image.uniqlo.com/UQ/ST3/vn/imagesgoods/447780/feature/vngoods_447780_feature1.jpg\" alt=\"Dòng quần cao cấp này sở hữu chất vải độc đáo do Toray và vận động viên gôn chuyên nghiệp Adam Scott chung tay phát triển, giúp giảm trọng lượng sản phẩm, co giãn tốt và nhanh khô.\"></p><p>Dòng quần cao cấp này sở hữu chất vải độc đáo do Toray và vận động viên gôn chuyên nghiệp Adam Scott chung tay phát triển, giúp giảm trọng lượng sản phẩm, co giãn tốt và nhanh khô.</p><p><img src=\"https://image.uniqlo.com/UQ/ST3/vn/imagesgoods/447780/feature/vngoods_447780_feature2.jpg\" alt=\"Chống nhăn hiệu quả, dễ bảo quản. *Quần giữ phom tốt sau khi giặt.\"></p><p>Chống nhăn hiệu quả, dễ bảo quản. *Quần giữ phom tốt sau khi giặt.</p><p><img src=\"https://image.uniqlo.com/UQ/ST3/vn/imagesgoods/447780/feature/vngoods_447780_feature3.jpg\" alt=\"Lớp vải bên trong túi quần và lớp lót lưng quần thoáng khí.\"></p><p>Lớp vải bên trong túi quần và lớp lót lưng quần thoáng khí.</p><p>&nbsp;</p><p><strong>Chi tiết</strong></p><p>Quần đa năng, phù hợp với trang phục công sở và chơi gôn.</p><p>- Những hình ảnh sản phẩm có thể bao gồm Những màu không có sẵn.</p><p>Mã sản phẩm 482891,470551,470031,462617,457610,447780</p><p>Xin lưu ý mã số nhận diện của sản phẩm có thể có sự khác biệt, kể cả khi đó là cùng một mặt hàng.</p><p>&nbsp;</p><p><strong>Chất liệu / Cách chăm sóc</strong></p><p>Vải</p><p>100% Polyeste</p><p>Hướng dẫn giặt</p><p>Giặt máy nước lạnh, giặt nhẹ, Không giặt khô, Không sấy khô</p>', '300000', '100', 'bff32308cc5e689b0bebcfa5ca4ea3f8.png', 'bff32308cc5e689b0bebcfa5ca4ea3f8.png', 'bff32308cc5e689b0bebcfa5ca4ea3f8.png', 'bff32308cc5e689b0bebcfa5ca4ea3f8.png', 'Sale cuối năm', '0', '2025-08-25 23:50:16', '2025-08-26 00:50:16'),
(21, 'HADES Blackout Distress Wash Jean Shorts', 'Quần đùi', 'Hades', '<p>HADES BLACKOUT DISTRESS WASH JEAN SHORTS</p><p>&nbsp;</p><p>Mô tả sản phẩm:</p><p>• Quần jeans lửng thiết kế unisex, độ dài qua gối, ống rộng</p><p>• Quần được xử lý wash tạo hiệu ứng riêng biệt</p><p>• Chi tiết rách ở 2 gối</p><p>• Nổi bật với graphic được thêu ở mặt sau</p><p>• Có 2 túi trước và 2 túi sau quần</p><p>• Tag da HADES và nameplate inox trang trí</p><p>• Chất liệu: Jean</p><p>&nbsp;</p><p>Lưu ý: Màu sắc sản phẩm có thể khác trên ảnh do điều kiện ánh sáng khi chụp.</p><p>Thiết kế và sản xuất bởi HADES.</p><p>&nbsp;</p><p>CHÍNH SÁCH BẢO HÀNH | ĐỔI TRẢ</p><p>&nbsp;</p><p>HADES hiện đang áp dụng chính sách bảo hành và đổi trả như sau:</p><p>- Trong vòng 03 ngày kể từ ngày nhận hàng, HADES hỗ trợ bạn đổi size, không nhận đổi màu/đổi sản phẩm.</p><p>- Sản phẩm đổi trả phải còn mới nguyên, chưa sử dụng, chưa giặt ủi, nguyên tem, tags và có hoá đơn đi kèm.</p><p>- Tất cả sản phẩm chỉ được chấp nhận hỗ trợ đổi một lần.</p><p>&nbsp;</p><p>* Lưu ý:</p><p>- Các sản phẩm nằm trong các chương trình ưu đãi, giảm giá sẽ không chấp nhận đổi trả.</p><p>- Đổi hàng trong trường hợp bị lỗi từ nhà sản xuất, giao nhầm hàng trong vòng 1 tháng.</p><p>&nbsp;</p><p>HƯỚNG DẪN BẢO QUẢN</p><p>- Khuyến khích giặt tay bằng nước ấm ở nhiệt độ vừa phải để giữ chất lượng vải và form sản phẩm hoặc giặt khô đối với sản phẩm có chất liệu đặc biệt.</p><p>- Không sử dụng nước tẩy, thuốc tẩy, bột giặt có chất tẩy mạnh.</p><p>- Không vắt, vò, vặn hoặc ngâm sản phẩm.</p><p>- Nên giặt nhẹ đối với các sản phẩm có đính kết.</p><p>- Không giặt chung sản phẩm màu trắng với các sản phẩm khác màu tránh tình trạng loang màu.</p><p>- Giữ thói quen sử dụng nước xả vải để sợi vải luôn được bảo vệ và tránh tình trạng vải bị sờn do bột giặt.</p><p>- Phơi sản phẩm ở những nơi thoáng mát và hạn chế tiếp xúc trực tiếp với ánh năng mặt trời.</p><p>- Nên sử dụng bàn ủi hơi ở nhiệt độ thấp, không ủi trực tiếp lên các phụ kiện đá tránh phụ kiện bị oxi hoá, ủi mặt trái sản phẩm.</p>', '670000', '100', '14881b8b3c1833902638ba4e9794c59f.png', '14881b8b3c1833902638ba4e9794c59f.png', '14881b8b3c1833902638ba4e9794c59f.png', '14881b8b3c1833902638ba4e9794c59f.png', 'Sale cuối năm', '0', '2025-08-25 23:50:16', '2025-08-26 00:50:16'),
(22, 'Quần đùi NEWSEVEN Streamlined Short', 'Quần đùi', 'New Seven', '<p><img src=\"https://down-vn.img.susercontent.com/file/vn-11134208-7ra0g-majpvy5zfc0cc6\" srcset=\"https://down-vn.img.susercontent.com/file/vn-11134208-7ra0g-majpvy5zfc0cc6@resize_w875_nl 1x, https://down-vn.img.susercontent.com/file/vn-11134208-7ra0g-majpvy5zfc0cc6@resize_w1750_nl 2x\" sizes=\"100vw\" width=\"875\"></p><p><img src=\"https://down-vn.img.susercontent.com/file/vn-11134208-7r98o-lvckrk2yprvo8a\" srcset=\"https://down-vn.img.susercontent.com/file/vn-11134208-7r98o-lvckrk2yprvo8a@resize_w875_nl 1x, https://down-vn.img.susercontent.com/file/vn-11134208-7r98o-lvckrk2yprvo8a@resize_w1750_nl 2x\" sizes=\"100vw\" width=\"875\"></p><p>&nbsp;</p><p><img src=\"https://down-vn.img.susercontent.com/file/vn-11134208-7r98o-lvckrk2ysl0k49\" srcset=\"https://down-vn.img.susercontent.com/file/vn-11134208-7r98o-lvckrk2ysl0k49@resize_w875_nl 1x, https://down-vn.img.susercontent.com/file/vn-11134208-7r98o-lvckrk2ysl0k49@resize_w1750_nl 2x\" sizes=\"100vw\" width=\"875\"></p><p>Thông tin sản phẩm: Quần short NEWSEVEN Streamlined Short QS.307</p><p>- Hàng chuẩn NEWSEVEN sản xuất, tem mác chuẩn chính hãng.</p><p>- Chất liệu: Nỉ ép 2 da.</p><p>- Kiểu dáng: Quần short.</p><p>- 5 màu: Đen, Trắng, Nâu, Be xám.</p><p>&nbsp;</p><p>ĐẶC TÍNH NỔI BẬT CỦA SẢN PHẨM</p><p>- Đường may chuẩn chỉnh, tỉ mỉ, chắc chắn.</p><p>- Phù hợp khi mix đồ với nhiều loại: Mặc ở nhà, mặc đi chơi hoặc khi vận động thể thao.</p><p>- Vải đã xử lí chống co rút.</p><p>- Chống co rút ở mức độ dưới 3% (Dưới 2cm - 3cm), giặt sấy thoải mái không lo bị co.</p><p>- Đổi trả 1:1 cho khách hàng nếu sản phẩm co quá 2cm - 3cm.</p><p>Giải quyết được các vấn đề của khách hàng đang gặp phải:</p><p>- Sản phẩm giặt xong co tới 5-7cm mất form.</p><p>- Sản phẩm giặt xong bị xuống màu.</p><p>&nbsp;</p><p>HƯỚNG DẪN SỬ DỤNG SẢN PHẨM</p><p>- Nhớ lộn trái quần khi giặt và không giặt ngâm.</p><p>- Không giặt máy trong 10 ngày đầu.</p><p>- Không sử dụng thuốc tẩy.</p><p>- Khi phơi lộn trái và không phơi trực tiếp dưới ánh nắng mặt trời.</p><p>&nbsp;</p><p>CHÚNG TÔI XIN CAM KẾT:</p><p>Quần short NEWSEVEN Streamlined Short QS.307</p><p>Đảm bảo vải nỉ ép hai da chất lượng .</p><p>Hàng có sẵn, giao hàng ngay khi nhận được đơn đặt hàng.</p><p>Hoàn tiền 100% nếu sản phẩm lỗi, nhầm hoặc không giống với mô tả.</p><p>Chấp nhận đổi hàng khi size không vừa (vui lòng nhắn tin riêng cho shop).</p><p>Giao hàng toàn quốc, thanh toán khi nhận hàng.</p><p>Hỗ trợ đổi trả theo quy định của Shopee .</p><p>&nbsp;</p><p>1. Điều kiện áp dụng đổi sản phẩm (trong vòng 07 ngày kể từ khi nhận sản phẩm)</p><p>- Hàng hoá vẫn còn mới nguyên tem mác, chưa qua sử dụng.</p><p>- Hàng hoá bị lỗi hoặc hư hỏng do vận chuyển hoặc do nhà sản xuất.</p><p>&nbsp;</p><p>2. Trường hợp không đủ điều kiện áp dụng chính sách:</p><p>- Quá 07 ngày kể từ khi Quý khách nhận hàng từ shopee.</p><p>- Gửi lại hàng không đúng mẫu mã, không phải sản phẩm của Newseven.</p><p>- Không thích, không hợp, đặt nhầm mã, nhầm màu, yêu cầu kiểm tra hàng trước khi thanh toán.</p><p>&nbsp;</p><p>Do màn hình và điều kiện ánh sáng khác nhau, màu sắc thực tế của sản phẩm có thể chênh lệch khoảng 5-10%</p><p>&nbsp;</p><p>Chúng tôi không chịu trách nhiệm trong trường hợp quý khách chọn nhầm màu sắc, hoa văn, kích thước; bên cạnh đó các vấn đề khiếm khuyết nhỏ không đáng kể hay độ lệch màu ít giữa sản phẩm thực tế và hình ảnh minh họa sẽ không gây ảnh hưởng đến vấn đề chất lượng...</p><p>&nbsp;</p><p>Hàng giá rẻ sẽ có chất lượng kém, xin đừng so sánh với sản phẩm chất lượng cao của chúng tôi. Trong trường hợp nhận được các sản phẩm có vấn đề không đáng kể ví dụ như bề mặt hơi bẩn có thể hết sau khi giặt, có chỉ thừa.... chúng tôi hy vọng bạn có thể tự mình giải quyết các vấn đề đó. Nếu bạn là người cầu toàn và sẽ bận tâm về các vấn đề đó, mong bạn cân nhắc cẩn thận trước khi đặt sản phẩm.</p><p>&nbsp;</p><p>NẾU CÂN NẶNG CỦA BẠN QUÁ CỠ - XIN ĐỪNG CHỌN MUA SẢN PHẨM NÀY - CHỌN KÍCH CỠ SAI SẼ KHIẾN BẠN CẢM THẤY KHÔNG HÀI LÒNG VÀ ĐƯA RA PHẢN HỒI TIÊU CỰC.</p><p>#quanshort #quanshortnam #quanshortnu #quanduinam #quanduinu #quanduiunisex #quanshortunisex #n7 #newseven #shortni2da #shortbasic #shorttron #quanshortbasic #quanshortden</p>', '150000', '100', 'e19e595dd5d2a9d3e1f6086537846efa.png', 'e19e595dd5d2a9d3e1f6086537846efa.png', 'e19e595dd5d2a9d3e1f6086537846efa.png', 'e19e595dd5d2a9d3e1f6086537846efa.png', 'Sale cuối năm', '0', '2025-08-25 23:50:16', '2025-08-26 00:50:16'),
(23, 'Quần đùi  SWE BAGGY CARGO SHORTS - BLACK', 'Quần đùi', 'SWE', '<p>| SWE® | BAGGY CARGO SHORTS<br>COLOR: BLACK<br>MATERIAL: COTTON 100%<br>SIZE: S/M/L<br><br>BAGGY CARGO SHORTS - Những chiếc quần BAGGY SHORTS đang trở thành xu hướng hiện nay bởi sự thoải mái và kiểu dáng trendy. Nắm bắt điều đó nhà SWE đã cho ra mắt BAGGY CARGO SHORTS với điểm nhấn ở phần túi hộp được đặt 2 bên ống quần, giúp bạn mang theo được nhiều vật dụng khi ra đường. Phần lưng và ống quần được may dây rút để bạn có thể điều chỉnh phù hợp với tỉ lệ cơ thể.<br><br>Quần baggy shorts SWE được sử dụng vải KAKI COTTON 100%, định lượng 215gsm, thiết kế form baggy nên chất lượng các bạn có thể hoàn toàn yên tâm với sản phẩm nhà SWE.<br><br>Form quần được Fit size theo form và tiêu chuẩn tương đối của người Việt Nam, nếu bạn đang cân nhắc giữa hai size, nên chọn size lớn hơn.<br>Size S: Chiều cao dưới 1m65, cân nặng dưới 55kg<br>Size M: Chiều cao từ 1m65 - 1m75, cân nặng dưới 65kg<br>Size L: Chiều cao từ 1m75 - 1m85, cân nặng dưới 90kg<br><br>Các bạn vui lòng tham khảo bảng size chart trước khi đặt hàng.<br>* Lưu ý: Hạn chế sử dụng máy sấy nhiệt cao để giữ form quần<br>NOW AVAILABLE ONLINE &amp; IN - STORE</p><p><img src=\"https://file.hstatic.net/1000344185/file/baggy-cargo_ad3fb59bb8ec4574add5c678288c7699_grande.jpg\"></p>', '480000', '100', '77cc5f4caf1f9b28f74b82ae9d07d80c.png', '77cc5f4caf1f9b28f74b82ae9d07d80c.png', '77cc5f4caf1f9b28f74b82ae9d07d80c.png', '77cc5f4caf1f9b28f74b82ae9d07d80c.png', 'Sale cuối năm', '0', '2025-08-25 23:50:16', '2025-08-26 00:50:16'),
(24, 'Quần đùi ống rộng Whose Studio', 'Quần đùi', 'Jbaggy', '<p>Thông tin sản phẩm</p><p>Chất liệu: short jeans cao cấp</p><p>Form: Ống suông siêu to, thùng thình rộng rãi, form thiết kế để cả nam và nữ đều mặc được</p><p>Size: S M L XL XXL Quần có màu sắc cực kì trendy xu hướng thời trang mặc từ năm này qua năm nọ không lo lỗi mốt Hỗ trợ đổi size nếu không mặc vừa ! Lưu ý đọc kĩ bảng quy đổi size để tránh việc đổi trả làm mất thời gian của các bạn Cảm ơn quý khách đã tin tưởng ủng hộ, thân ái ❤</p><p>&nbsp;</p><p>- Thông số chọn size:</p><p>Size S : 1m5-1m6 (45-50kg)</p><p>Size M: 1m6-1m68 (50-58kg)</p><p>Size L: 1m68- 1m75 (60-68kg)</p><p>Size XL: 1m75- 1m80 (68kg-75kg)</p><p>Sz XXL : 1m80-1m85 ( 75-80kg)</p><p>&nbsp;</p><p>* Bảng size chỉ mang tính chất tham khảo dựa trên tỷ lệ cơ thể chuẩn, khách hoàn toàn có thể chọn lên hoặc xuống size tuỳ thuộc vào sở thích và form dáng của mình, khách có thể inbox trước với shop để được tư vấn chính xác hơn.</p><p>&nbsp;</p><p>Hướng dẫn sử dụng:</p><p>-Lần đầu nên giặt tay, giặt riêng</p><p>-Khi phơi lộn trái sp, không ngâm</p><p>-Không dùng thuốc tẩy</p><p>&nbsp;</p><p>SHOP CAM KẾT</p><p>-Sản phẩm 100% là ảnh thật do mẫu bên shop tự chụp</p><p>-Sản phẩm được kiểm tra kỹ lưỡng trước kho giao, và tư vấn nhiệt tình trước khi gói hàng cho khách</p><p>-Hoàn tiền nếu mẫu sai với mô tả</p><p>-Chấp nhận đổi hàng khi không vừa size</p><p>-Hỗ trợ đổi trả theo quy định shopee</p><p>&nbsp;</p><p>Lưu ý: Khách nhận hàng gặp bất kì vấn đề nào liên hệ ngay lại với shop, bên mình phản hồi sớm nhất có thể, đừng vội đánh giá 1 sao nhé</p><p>&nbsp;</p><p>#localbrand #unisex #quanongrong #baggy #shortjeans #aothun #aoboxy</p>', '160000', '100', 'a8f3a81f8728d7d2b994c05a6d6f577b.png', 'a8f3a81f8728d7d2b994c05a6d6f577b.png', 'a8f3a81f8728d7d2b994c05a6d6f577b.png', 'a8f3a81f8728d7d2b994c05a6d6f577b.png', 'Sale cuối năm', '0', '2025-08-25 23:50:16', '2025-08-26 00:50:16'),
(25, 'Quần baggy Nam siêu nhẹ', 'Quần baggy', 'Coolmate', '<ul><li><img src=\"https://n7media.coolmate.me/uploads/January2024/mceclip14_57.png?aio=w-80\" alt=\"Siêu nhẹ\">Siêu nhẹ<img src=\"https://n7media.coolmate.me/uploads/January2024/mceclip6_26.png?aio=w-80\" alt=\"Co giãn\">Co giãn<img src=\"https://n7media.coolmate.me/uploads/January2024/mceclip17_68.png?aio=w-80\" alt=\"Thoáng mát\">Thoáng mát<img src=\"https://n7media.coolmate.me/uploads/January2024/mceclip3_12.png?aio=w-80\" alt=\"Chống nhăn\">Chống nhăn</li></ul><h4>Mã sản phẩm JEZ867</h4><h4>- Chất liệu Denim 8.5 Oz mỏng nhẹ</h4><h4>- Thành phần: 98% cotton + 2% Spandex</h4><h4>- Vải Denim được wash trước khi may, không rút và hạn chế ra màu sau khi giặt</h4><h4>- Dáng Straight rộng phóng thoáng, thoải mái, không thùng thình</h4><h4>- Người mẫu: 182 cm - 77 kg, mặc áo XL, quần size 32</h4><h4>- Tự hào sản xuất tại Việt Nam</h4><h4>- Lưu ý: Sản phẩm vẫn sẽ bạc màu sau một thời gian dài sử dụng theo tính chất tự nhiên</h4><ul><li>* Proudly Made In Vietnam</li></ul><p><img src=\"https://mcdn.coolmate.me/image/January2024/23CMCW.JE006.s1.png\" alt=\"Quần Jeans Nam siêu nhẹ\"></p><h2>Quần Jeans Nam Siêu Nhẹ - Nhẹ Bẫng &amp; Co Giãn Vượt Trội</h2><p>Quần Jeans Nam Siêu Nhẹ Coolmate phá vỡ mọi định kiến về sự nặng nề, mang đến trải nghiệm thoải mái và linh hoạt chưa từng có. Sản phẩm sử dụng chất liệu <a href=\"https://www.coolmate.me/post/phan-biet-giua-quan-jean-va-denim-su-khac-biet-toi-tu-dau\">Denim</a> 8.5 Oz, nhẹ hơn đến 30% so với jeans thông thường, kết hợp thành phần 98% <a href=\"https://www.coolmate.me/post/mau-ao-thun-cotton-nam-394\">Cotton</a> tự nhiên và 2% Spandex.</p><p><img src=\"https://mcdn.coolmate.me/image/January2025/quan-jeans-nam-dang-straight-sieu-nhe-listing-3.jpg\" alt=\"\"></p><p>Sợi Cotton đảm bảo sự thoáng mát, thấm hút tốt, trong khi&nbsp;<a href=\"https://www.coolmate.me/post/spandex-la-gi\">vải Spandex</a> tăng cường độ co giãn linh hoạt, giúp quần dễ dàng ôm theo mọi chuyển động. Vải đã được xử lý wash kỹ lưỡng để chống co rút và hạn chế ra màu.</p><figure class=\"image\"><img src=\"https://mcdn.coolmate.me/image/January2025/quan-jeans-nam-dang-straight-sieu-nhe-listing-7.jpg\"></figure><p>Công nghệ Laser Marking hiện đại còn tạo ra các hiệu ứng sờn bạc tự nhiên, tăng thêm vẻ ngoài \"chất\" cho sản phẩm. Cảm giác khi mặc là sự mềm mại, nhẹ bẫng, hoàn toàn không gây bí bách hay gò bó.</p><figure class=\"image\"><img src=\"https://mcdn.coolmate.me/image/January2025/quan-jeans-nam-dang-straight-sieu-nhe-listing-9.jpg\"></figure><h2>Dáng Straight Ống Đứng Thoải Mái</h2><p>Quần sở hữu phom dáng Straight (ống đứng) kinh điển, với thiết kế suông rộng vừa phải từ đùi xuống mắt cá chân. Kiểu dáng này không chỉ mang lại cảm giác thoải mái, phóng khoáng mà còn phù hợp với nhiều vóc dáng của nam giới.</p><p><strong>Thiết kế 5 túi truyền thống: </strong>Đảm bảo tính tiện dụng và giữ nguyên vẻ đẹp cổ điển của một chiếc quần jeans.</p><p><strong>Hiệu ứng sờn bạc tự nhiên: </strong>Được tạo bằng công nghệ Laser Marking, mang lại điểm nhấn thẩm mỹ tinh tế và thời thượng.</p><p><strong>Chất liệu co giãn:</strong> Sự kết hợp của dáng Straight và vải co giãn cho phép bạn vận động dễ dàng trong mọi hoạt động.</p><p><img src=\"https://mcdn.coolmate.me/image/January2025/quan-jeans-nam-dang-straight-sieu-nhe-listing-15.jpg\" alt=\"\"></p><p><strong>&gt;&gt; Xem thêm: </strong><a href=\"https://www.coolmate.me/post/8-kieu-quan-jeans-nam-pho-bien-danh-cho-nam-gioi-1969\">Các Loại Quần Jean Nam Phổ Biến &amp; Cách Chọn Quần Phù Hợp 2025</a></p><h2>Linh Hoạt Cho Mọi Phong Cách</h2><p><strong>Môi trường năng động: </strong>Hoàn hảo để mặc đi làm, đi học, mang lại vẻ ngoài chỉn chu nhưng vẫn cực kỳ thoải mái.</p><p><strong>Dạo phố &amp; gặp gỡ:</strong> Dễ dàng phối cùng áo thun, sơ mi để tạo nên những bộ outfit trẻ trung, cá tính khi đi chơi, cà phê.</p><p><strong>Du lịch và di chuyển: </strong>Đặc tính siêu nhẹ, ít nhăn và linh hoạt khiến chiếc quần này trở thành người bạn đồng hành lý tưởng.</p><figure class=\"image\"><img src=\"https://mcdn.coolmate.me/image/January2025/quan-jeans-nam-dang-straight-sieu-nhe-listing-13.jpg\"></figure><p><strong>&gt;&gt; Xem thêm:</strong> <a href=\"https://www.coolmate.me/post/quan-jeans-nam-han-quoc-phoi-do-cho-chang\">11 cách phối quần jeans nam Hàn Quốc đi học, đi làm cực đẹp</a></p><h2>Bí Quyết Giữ Sản Phẩm Bền Đẹp</h2><p>Hạn chế giặt chiếc quần jeans của bạn thường xuyên để giữ màu và phom dáng nguyên bản được lâu nhất.</p><p>Luôn lộn trái quần trước khi giặt và phơi để bảo vệ bề mặt vải cũng như các hiệu ứng sờn bạc.</p><p>Sử dụng nước lạnh khi giặt và phơi khô tự nhiên, tránh sấy bằng máy để quần không bị co rút và bền hơn.</p><p><strong>&gt;&gt; Xem thêm:</strong> <a href=\"https://www.coolmate.me/post/nhung-sai-lam-khi-giat-quan-jeans-va-cach-giat-bao-quan-quan-tot-nhat\">Sai lầm khi giặt quần jean &amp; cách giặt đúng chuẩn</a></p>', '400000', '100', '8485ce9747647db670f4ac773d9d4055.png', '8485ce9747647db670f4ac773d9d4055.png', '8485ce9747647db670f4ac773d9d4055.png', '8485ce9747647db670f4ac773d9d4055.png', 'Tri ân', '0', '2025-08-25 23:50:16', '2025-08-26 00:50:16');
INSERT INTO `san_pham` (`id_san_pham`, `ten_san_pham`, `ten_loai_san_pham`, `ten_thuong_hieu`, `mo_ta`, `don_gia`, `so_luong`, `hinh_anh_1`, `hinh_anh_2`, `hinh_anh_3`, `hinh_anh_4`, `ten_khuyen_mai`, `so_luong_mua`, `created_at`, `updated_at`) VALUES
(26, 'Quần baggy Wide Straight Jean Bootcut Denim', 'Quần baggy', 'Jbaggy', '<p>New Collection - Wide Straight Jean</p><p>Một sản phẩm mới trong BST Denim của JBAGY với sự cải tiến về vải, mang sự thoải mái, tinh tế hơn cho những sản phẩm Denim.</p><p>- Vải denim dệt từ 100% cotton, trọng lượng nhẹ.</p><p><img src=\"https://down-vn.img.susercontent.com/file/vn-11134208-7ras8-mb3n9lwrb6ocd0\" srcset=\"https://down-vn.img.susercontent.com/file/vn-11134208-7ras8-mb3n9lwrb6ocd0@resize_w875_nl 1x, https://down-vn.img.susercontent.com/file/vn-11134208-7ras8-mb3n9lwrb6ocd0@resize_w1750_nl 2x\" sizes=\"100vw\" width=\"875\"></p><p>- Kiểu dáng rộng, suông thẳng</p><p><img src=\"https://down-vn.img.susercontent.com/file/vn-11134208-7ra0g-m9zm0ji3u45e7f\" srcset=\"https://down-vn.img.susercontent.com/file/vn-11134208-7ra0g-m9zm0ji3u45e7f@resize_w875_nl 1x, https://down-vn.img.susercontent.com/file/vn-11134208-7ra0g-m9zm0ji3u45e7f@resize_w1750_nl 2x\" sizes=\"100vw\" width=\"875\"><br>&nbsp;</p>', '290000', '100', 'cde440dbe448ea7371f74646dcc5b906.png', 'cde440dbe448ea7371f74646dcc5b906.png', 'cde440dbe448ea7371f74646dcc5b906.png', 'cde440dbe448ea7371f74646dcc5b906.png', 'Tri ân', '0', '2025-08-25 23:50:16', '2025-08-26 00:50:16'),
(27, 'Quần baggy Wash Dơ Unisex', 'Quần baggy', 'SWE', '<p>SWE® | PANEL FADE JEANS</p><p>MÀU SẮC: ACID BLACK</p><p>CHẤT LIỆU: DENIM</p><p>KÍCH THƯỚC: S/M/L/XL</p><p>&nbsp;</p><p>PANEL FADE JEANS - Chiếc quần jeans mới được thiết kế theo phong cách bụi bặm với điểm nhấn nằm ở những chi tiết đắp vải + xử lý mài rách ở mặt trước, mặt sau rất bắt mắt. Quần được xử lý acid wash&nbsp;+ phun coated kèm phẩy sơn tạo hiệu ứng ấn tượng. Phần túi sau đặc biệt được thiết kế double layer - 1 bên được phá rách.</p><p>&nbsp;</p><p>Quần SWE được sử dụng vải denim cotton 100%, định lượng 13 Oz, thiết kế form BAGGY JEANS nên chất lượng các bạn có thể hoàn toàn yên tâm với sản phẩm nhà SWE.</p><p>&nbsp;</p><p>Form quần được Fit size theo form và tiêu chuẩn tương đối của người Việt Nam, nếu bạn đang cân nhắc giữa hai size, nên chọn size lớn hơn.</p><p>&nbsp;</p><p>Size S: Chiều cao dưới 1m65, cân nặng dưới 55kg</p><p>Size M: Chiều cao từ 1m65 - 1m75, cân nặng dưới 65kg</p><p>Size L: Chiều cao từ 1m75 - 1m85, cân nặng dưới 90kg</p><p>Size XL: Chiều cao từ 1m85 trở lên, cân nặng dưới 120kg</p><p>&nbsp;</p><p>Các bạn vui lòng tham khảo bảng size chart trước khi đặt hàng.</p><p>* Lưu ý: Hạn chế sử dụng máy sấy nhiệt cao để giữ form quần</p><p>NOW AVAILABLE ONLINE &amp; IN - STORE</p><p>&nbsp;Hướng&nbsp;dẫn&nbsp;sử&nbsp;dụng&nbsp;sản&nbsp;phẩm&nbsp;SWE:&nbsp;</p><p>-&nbsp;Không&nbsp;sử&nbsp;dụng&nbsp;hóa&nbsp;chất&nbsp;tẩy,</p><p>-&nbsp;Giặt&nbsp;đồ&nbsp;ở&nbsp;nhiệt&nbsp;độ&nbsp;thường.</p><p>-&nbsp;Hạn&nbsp;chế&nbsp;sử&nbsp;dụng&nbsp;bàn&nbsp;ủi,&nbsp;mấy&nbsp;sấy&nbsp;ở&nbsp;nhiệt&nbsp;độ&nbsp;cao.</p><p>Chính&nbsp;sách&nbsp;điều&nbsp;kiện&nbsp;đổi&nbsp;trả&nbsp;hàng&nbsp;của&nbsp;SWE.</p><p>-&nbsp;Chỉ&nbsp;nhận&nbsp;đổi&nbsp;trả&nbsp;trong&nbsp;trường&nbsp;hợp&nbsp;lỗi&nbsp;sản&nbsp;phẩm&nbsp;do&nbsp;nhà&nbsp;sản&nbsp;xuất&nbsp;(dây&nbsp;kéo,&nbsp;nút,&nbsp;đường&nbsp;chỉ,&nbsp;hình&nbsp;in...)&nbsp;giao&nbsp;nhầm&nbsp;sản&nbsp;phẩm,&nbsp;yêu&nbsp;cầu&nbsp;đổi&nbsp;size</p><p>-&nbsp;Sản&nbsp;phẩm&nbsp;đổi&nbsp;chưa&nbsp;qua&nbsp;sử&nbsp;dụng,&nbsp;không&nbsp;mùi,&nbsp;không&nbsp;bẩn,&nbsp;không&nbsp;nhàu&nbsp;nát,&nbsp;nguyên&nbsp;tag&nbsp;và&nbsp;các&nbsp;quà&nbsp;tặng&nbsp;kèm&nbsp;theo&nbsp;(nếu&nbsp;có)</p><p>-&nbsp;Sản&nbsp;phẩm&nbsp;đổi&nbsp;phải&nbsp;có&nbsp;giá&nbsp;tương&nbsp;đương&nbsp;hoặc&nbsp;cao&nbsp;hơn&nbsp;sản&nbsp;phẩm&nbsp;trước.&nbsp;Khách&nbsp;vui&nbsp;lòng&nbsp;thanh&nbsp;toán&nbsp;chi&nbsp;phí&nbsp;chênh&nbsp;lệch&nbsp;của&nbsp;sản&nbsp;phẩm&nbsp;(nếu&nbsp;có)</p><p>*&nbsp;Lưu&nbsp;ý&nbsp;:&nbsp;Khách&nbsp;vui&nbsp;lòng&nbsp;kiểm&nbsp;tra&nbsp;kĩ&nbsp;sản&nbsp;phẩm&nbsp;cần&nbsp;đổi&nbsp;và&nbsp;chính&nbsp;sách&nbsp;đổi&nbsp;trả&nbsp;hàng&nbsp;hóa&nbsp;tại&nbsp;SWE.&nbsp;Bắt&nbsp;buộc&nbsp;cung&nbsp;cấp&nbsp;video&nbsp;unbox&nbsp;cho&nbsp;nhân&nbsp;viên&nbsp;trong&nbsp;vòng&nbsp;ba&nbsp;ngày&nbsp;kể&nbsp;từ&nbsp;ngày&nbsp;nhận&nbsp;kiện&nbsp;hàng.&nbsp;</p><p>*&nbsp;Tất&nbsp;cả&nbsp;các&nbsp;hoá&nbsp;đơn&nbsp;trên&nbsp;500.000vnđ&nbsp;sẽ&nbsp;được&nbsp;tặng&nbsp;1&nbsp;túi&nbsp;vải&nbsp;không&nbsp;dệt&nbsp;từ&nbsp;SWE&nbsp;ạ</p><p>#aokhoac&nbsp;#aokhoat&nbsp;#swesg&nbsp;#localbrand&nbsp;#swevn&nbsp;#aogio&nbsp;#aotrumdau&nbsp;#aothun&nbsp;#aophong&nbsp;#swe&nbsp;#quanongrong&nbsp;#quantuihop&nbsp;#aopolo&nbsp;#aonam&nbsp;#aonu&nbsp;#aounisex&nbsp;#thoitrang&nbsp;#freestyle&nbsp;#tee&nbsp;#tshirt&nbsp;#khoachoodie&nbsp;#khoacthethao #hoodie #hoodienam #hoodienu</p><p>&nbsp;</p><p>* LƯU Ý: Hạn chế sử dụng máy giặt sấy nhiệt độ cao để giữ form áo.</p><p>&nbsp;</p><p>NOW AVAILABLE ONLINE &amp; IN -STORE</p>', '750000', '100', 'b40ae6c5aa6dc1b5fe0b9c6ded936bd2.png', 'b40ae6c5aa6dc1b5fe0b9c6ded936bd2.png', 'b40ae6c5aa6dc1b5fe0b9c6ded936bd2.png', 'b40ae6c5aa6dc1b5fe0b9c6ded936bd2.png', 'Tri ân', '0', '2025-08-25 23:50:16', '2025-08-26 00:50:16'),
(28, 'Quần Baggy Ống Cong Phối Màu Form Rộng', 'Quần baggy', 'New Seven', '<p>Thông tin sản phẩm: Quần Jean Ống Cong Phối Màu Form Rộng NEWSEVEN NQD.439</p><p>- Hàng chuẩn NEWSEVEN sản xuất, tem mác chuẩn chính hãng.</p><p>- Chất liệu: Vải denim wash phối màu</p><p>- Kiểu dáng: Form rộng, ống cong</p><p>&nbsp;</p><p><img src=\"https://down-vn.img.susercontent.com/file/vn-11134208-7ras8-mdn30q7umisxc6\" srcset=\"https://down-vn.img.susercontent.com/file/vn-11134208-7ras8-mdn30q7umisxc6@resize_w875_nl 1x, https://down-vn.img.susercontent.com/file/vn-11134208-7ras8-mdn30q7umisxc6@resize_w1750_nl 2x\" sizes=\"100vw\" width=\"875\"></p><p>Hướng dẫn sử dụng sản phẩm</p><p>- Nhớ lộn trái áo/quần khi giặt và không giặt ngâm</p><p>- Hạn chế giặt máy trong 10 ngày đầu</p><p>- Không sử dụng thuốc tẩy</p><p>- Khi phơi lộn trái và không phơi trực tiếp dưới ánh nắng mặt trời</p>', '290000', '100', 'a06294e0e204dfff3357a6afbf6a5900.png', 'a06294e0e204dfff3357a6afbf6a5900.png', 'a06294e0e204dfff3357a6afbf6a5900.png', 'a06294e0e204dfff3357a6afbf6a5900.png', 'Tri ân', '0', '2025-08-25 23:50:16', '2025-08-26 00:50:16'),
(29, 'Quần Jean HADES ASTRAL DENIM PANTS', 'Quần jean', 'Hades', '<p>HADES ASTRAL DENIM PANTS</p><p>&nbsp;</p><p>Mô tả sản phẩm:</p><p>• Quần denim baggy fit</p><p>• Wash loang tự nhiên tạo hiệu ứng worn-out</p><p>• Đường cắt uốn cong độc đáo ở thân quần trước và sau</p><p>• 2 túi xéo trước, 2 túi hộp có nắp sau lưng</p><p>• Logo HADES&nbsp;in ở bên phải túi quần sau&nbsp;</p><p>• Chất liệu: Denim&nbsp;</p><p>&nbsp;</p><p>Lưu ý: Màu sắc sản phẩm có thể khác trên ảnh do điều kiện ánh sáng khi chụp.</p><p>Thiết kế và sản xuất bởi HADES.</p><p>&nbsp;</p><p>CHÍNH SÁCH BẢO HÀNH | ĐỔI TRẢ</p><p>&nbsp;</p><p>HADES hiện đang áp dụng chính sách bảo hành và đổi trả như sau:</p><p>&nbsp;</p><p>- Trong vòng 03 ngày kể từ ngày nhận hàng, HADES hỗ trợ bạn đổi size, không nhận đổi màu/đổi sản phẩm.</p><p>- Sản phẩm đổi trả phải còn mới nguyên, chưa sử dụng, chưa giặt ủi, nguyên tem, tags và có hoá đơn đi kèm.</p><p>- Tất cả sản phẩm chỉ được chấp nhận hỗ trợ đổi một lần.</p><p>&nbsp;</p><p>* Lưu ý:</p><p>- Các sản phẩm nằm trong các chương trình ưu đãi, giảm giá sẽ không chấp nhận đổi trả.</p><p>- Miễn phí đổi hàng trong trường hợp bị lỗi từ nhà sản xuất, giao nhầm hàng trong vòng 1 tháng.</p><p>&nbsp;</p><p>HƯỚNG DẪN BẢO QUẢN</p><p>&nbsp;</p><p>- Khuyến khích giặt tay bằng nước ấm ở nhiệt độ vừa phải để giữ chất lượng vải và form sản phẩm hoặc giặt khô đối với sản phẩm có chất liệu đặc biệt.</p><p>- Không sử dụng nước tẩy, thuốc tẩy, bột giặt có chất tẩy mạnh.</p><p>- Không vắt, vò, vặn hoặc ngâm sản phẩm.</p><p>- Nên giặt nhẹ đối với các sản phẩm có đính kết.</p><p>- Không giặt chung sản phẩm màu trắng với các sản phẩm khác màu tránh tình trạng loang màu.</p><p>- Giữ thói quen sử dụng nước xả vải để sợi vải luôn được bảo vệ và tránh tình trạng vải bị sờn do bột giặt.</p><p>- Phơi sản phẩm ở những nơi thoáng mát và hạn chế tiếp xúc trực tiếp với ánh năng mặt trời.</p><p>- Nên sử dụng bàn ủi hơi ở nhiệt độ thấp, không ủi trực tiếp lên các phụ kiện đá tránh phụ kiện bị oxy hoá, ủi mặt trái sản phẩm.</p><p>&nbsp;</p><p>VỀ THƯƠNG HIỆU</p><p>&nbsp;</p><p>HADES - Thương hiệu thời trang Streetwear dẫn lối phong cách Gen Z với định vị phá cách, phong cách, khác biệt theo mọi cách.</p>', '920000', '100', '035d4d3f8b8e9c30d10a47b929b12510.png', '035d4d3f8b8e9c30d10a47b929b12510.png', '035d4d3f8b8e9c30d10a47b929b12510.png', '035d4d3f8b8e9c30d10a47b929b12510.png', 'Tri ân', '0', '2025-08-25 23:50:16', '2025-08-26 00:50:16'),
(30, 'Quần Jeans Wash Ống Cong Streetstyle Unisex', 'Quần jean', 'Saigon Swagger', '<p>Tên sản phẩm: [SẢN PHẨM MỚI] Quần Jeans Wash Ống Rộng Streetstyle Unisex Thiết Kế Đai Siết Eo | SSSTORE.Aesthetic</p><p>Size: S, M, L, XL</p><p>Form: Unisex Nam, Nữ</p><p><img src=\"https://down-vn.img.susercontent.com/file/vn-11134208-7ras8-mbew1c3123fcaf\" srcset=\"https://down-vn.img.susercontent.com/file/vn-11134208-7ras8-mbew1c3123fcaf@resize_w875_nl 1x, https://down-vn.img.susercontent.com/file/vn-11134208-7ras8-mbew1c3123fcaf@resize_w1750_nl 2x\" sizes=\"100vw\" width=\"875\"></p><p>&nbsp;</p><p>ĐIỂM NỔI BẬT:</p><p>- Khác biệt: Đây là sản phẩm có đai siết eo khắc phục eo bé vừa thẩm mỹ vừa tiết kiệm thời gian fix eo. Ngoài ra sản phẩm được thiết kế 2 đai quần khách có thể gắng thêm các phụ kiện, nơ, thắc lưng tuỳ thích vừa lạ mắt vừa nổi bật cho outfit.</p><p><img src=\"https://down-vn.img.susercontent.com/file/vn-11134208-7ras8-mbew1c30to0o10\" srcset=\"https://down-vn.img.susercontent.com/file/vn-11134208-7ras8-mbew1c30to0o10@resize_w875_nl 1x, https://down-vn.img.susercontent.com/file/vn-11134208-7ras8-mbew1c30to0o10@resize_w1750_nl 2x\" sizes=\"100vw\" width=\"875\"></p><p><img src=\"https://down-vn.img.susercontent.com/file/vn-11134208-7ras8-mbew1c30v2l440\" srcset=\"https://down-vn.img.susercontent.com/file/vn-11134208-7ras8-mbew1c30v2l440@resize_w875_nl 1x, https://down-vn.img.susercontent.com/file/vn-11134208-7ras8-mbew1c30v2l440@resize_w1750_nl 2x\" sizes=\"100vw\" width=\"875\"></p><p>CHI TIẾT</p><p>- Chi Tiết Wash xanh tạo điểm nhấn cá tính cho chiếc quần.</p><p>️- Thời trang &amp; tiện dụng: Có thể mặc đi học, đi chơi, chụp ảnh OOTD, dạo phố...</p><p>️- Chất liệu denim: Mềm, không thô cứng, mặc thoải mái cả ngày.</p><p>️- Dễ phối đồ - Phù hợp 4 mùa: Chỉ cần thêm áo phông basic hoặc áo thun ôm cực kỳ cá tính.</p><p><img src=\"https://down-vn.img.susercontent.com/file/vn-11134208-7ras8-mbgc8zspbi0k56\" srcset=\"https://down-vn.img.susercontent.com/file/vn-11134208-7ras8-mbgc8zspbi0k56@resize_w875_nl 1x, https://down-vn.img.susercontent.com/file/vn-11134208-7ras8-mbgc8zspbi0k56@resize_w1750_nl 2x\" sizes=\"100vw\" width=\"875\"></p><p><img src=\"https://down-vn.img.susercontent.com/file/vn-11134208-7ras8-mbgc8ztt9vjo8d\" srcset=\"https://down-vn.img.susercontent.com/file/vn-11134208-7ras8-mbgc8ztt9vjo8d@resize_w875_nl 1x, https://down-vn.img.susercontent.com/file/vn-11134208-7ras8-mbgc8ztt9vjo8d@resize_w1750_nl 2x\" sizes=\"100vw\" width=\"875\"></p><p><img src=\"https://down-vn.img.susercontent.com/file/vn-11134208-7ras8-mbgc8zspcwl015\" srcset=\"https://down-vn.img.susercontent.com/file/vn-11134208-7ras8-mbgc8zspcwl015@resize_w875_nl 1x, https://down-vn.img.susercontent.com/file/vn-11134208-7ras8-mbgc8zspcwl015@resize_w1750_nl 2x\" sizes=\"100vw\" width=\"875\"></p><p><img src=\"https://down-vn.img.susercontent.com/file/vn-11134208-7ras8-mbgc8zspeb5g4b\" srcset=\"https://down-vn.img.susercontent.com/file/vn-11134208-7ras8-mbgc8zspeb5g4b@resize_w875_nl 1x, https://down-vn.img.susercontent.com/file/vn-11134208-7ras8-mbgc8zspeb5g4b@resize_w1750_nl 2x\" sizes=\"100vw\" width=\"875\"></p><p>&nbsp;</p>', '300000', '100', 'babe7b1a58b7b0d342a847970dab1d6f.png', 'babe7b1a58b7b0d342a847970dab1d6f.png', 'babe7b1a58b7b0d342a847970dab1d6f.png', 'babe7b1a58b7b0d342a847970dab1d6f.png', 'Tri ân', '0', '2025-08-25 23:50:16', '2025-08-26 00:50:16'),
(31, 'Quần Jeans Denim Ống Rộng', 'Quần jean', 'Teelab', '<p>Thông tin sản phẩm:</p><p>- Chất liệu: Denim</p><p>- Form: Oversize</p><p>- Màu sắc: Đen/Trắng/Be/Đen wash/Xanh wash</p><p>- Thiết kế: Thêu</p><p><img src=\"https://down-vn.img.susercontent.com/file/vn-11134208-7ras8-mdebsi8dhphbc3\" srcset=\"https://down-vn.img.susercontent.com/file/vn-11134208-7ras8-mdebsi8dhphbc3@resize_w875_nl 1x, https://down-vn.img.susercontent.com/file/vn-11134208-7ras8-mdebsi8dhphbc3@resize_w1750_nl 2x\" sizes=\"100vw\" width=\"875\"></p><p><img src=\"https://down-vn.img.susercontent.com/file/vn-11134208-7ras8-mdebsi9rfov021\" srcset=\"https://down-vn.img.susercontent.com/file/vn-11134208-7ras8-mdebsi9rfov021@resize_w875_nl 1x, https://down-vn.img.susercontent.com/file/vn-11134208-7ras8-mdebsi9rfov021@resize_w1750_nl 2x\" sizes=\"100vw\" width=\"875\"></p><p>Về TEELAB:</p><p>&nbsp;</p><p>You will never be younger than you are at this very moment “Enjoy Your Youth!”</p><p>&nbsp;</p><p>Không chỉ là thời trang, TEELAB còn là “phòng thí nghiệm” của tuổi trẻ - nơi nghiên cứu và cho ra đời năng lượng mang tên “Youth”. Chúng mình luôn muốn tạo nên những trải nghiệm vui vẻ, năng động và trẻ trung.</p><p>Lấy cảm hứng từ giới trẻ, sáng tạo liên tục, bắt kịp xu hướng và phát triển đa dạng các dòng sản phẩm là cách mà chúng mình hoạt động để tạo nên phong cách sống hằng ngày của bạn. Mục tiêu của TEELAB là cung cấp các sản phẩm thời trang chất lượng cao với giá thành hợp lý.</p><p>Chẳng còn thời gian để loay hoay nữa đâu youngers ơi! Hãy nhanh chân bắt lấy những những khoảnh khắc tuyệt vời của tuổi trẻ. TEELAB đã sẵn sàng trải nghiệm cùng bạn!</p><p>&nbsp;</p><p>“Enjoy Your Youth”, now!</p><p><img src=\"https://down-vn.img.susercontent.com/file/vn-11134208-7ras8-mdr61xtnszzj3d\" srcset=\"https://down-vn.img.susercontent.com/file/vn-11134208-7ras8-mdr61xtnszzj3d@resize_w875_nl 1x, https://down-vn.img.susercontent.com/file/vn-11134208-7ras8-mdr61xtnszzj3d@resize_w1750_nl 2x\" sizes=\"100vw\" width=\"875\"></p><p>----</p><p>Hướng dẫn sử dụng sản phẩm Teelab:</p><p>- Ngâm áo vào NƯỚC LẠNH có pha giấm hoặc phèn chua từ trong 2 tiếng đồng hồ</p><p>- Giặt ở nhiệt độ bình thường, với đồ có màu tương tự.</p><p>- Không dùng hóa chất tẩy.</p><p>- Hạn chế sử dụng máy sấy và ủi (nếu có) thì ở nhiệt độ thích hợp.</p><p>&nbsp;</p><p>Chính sách bảo hành:</p><p>- Miễn phí đổi hàng cho khách mua ở TEELAB trong trường hợp bị lỗi từ nhà sản xuất, giao nhầm hàng, bị hư hỏng trong quá trình vận chuyển hàng.</p><p>- Sản phẩm đổi trong thời gian 3 ngày kể từ ngày nhận hàng</p><p>- Sản phẩm còn mới nguyên tem, tags và mang theo hoá đơn mua hàng, sản phẩm chưa giặt và không dơ bẩn, hư hỏng bởi những tác nhân bên ngoài cửa hàng sau khi mua hàng.</p>', '300000', '100', 'c0e072515ba7c17184f7f10e65a2591c.png', 'c0e072515ba7c17184f7f10e65a2591c.png', 'c0e072515ba7c17184f7f10e65a2591c.png', 'c0e072515ba7c17184f7f10e65a2591c.png', 'Tri ân', '0', '2025-08-25 23:50:16', '2025-08-26 00:50:16'),
(32, 'Quần Jeans Levents Straight Washed', 'Quần jean', 'Levents', '<h2>MÔ TẢ SẢN PHẨM</h2><p><img src=\"https://down-vn.img.susercontent.com/file/vn-11134208-7ras8-m0wsii267hgv89\" srcset=\"https://down-vn.img.susercontent.com/file/vn-11134208-7ras8-m0wsii267hgv89@resize_w875_nl 1x, https://down-vn.img.susercontent.com/file/vn-11134208-7ras8-m0wsii267hgv89@resize_w1750_nl 2x\" sizes=\"100vw\" width=\"875\"></p><p><img src=\"https://down-vn.img.susercontent.com/file/vn-11134208-7ras8-m0wsii26aalrb8\" srcset=\"https://down-vn.img.susercontent.com/file/vn-11134208-7ras8-m0wsii26aalrb8@resize_w875_nl 1x, https://down-vn.img.susercontent.com/file/vn-11134208-7ras8-m0wsii26aalrb8@resize_w1750_nl 2x\" sizes=\"100vw\" width=\"875\"></p><p><img src=\"https://down-vn.img.susercontent.com/file/vn-11134208-7ras8-m0wsii26bp67b0\" srcset=\"https://down-vn.img.susercontent.com/file/vn-11134208-7ras8-m0wsii26bp67b0@resize_w875_nl 1x, https://down-vn.img.susercontent.com/file/vn-11134208-7ras8-m0wsii26bp67b0@resize_w1750_nl 2x\" sizes=\"100vw\" width=\"875\"></p><p><img src=\"https://down-vn.img.susercontent.com/file/vn-11134208-7ras8-m0wsii26d3qnd4\" srcset=\"https://down-vn.img.susercontent.com/file/vn-11134208-7ras8-m0wsii26d3qnd4@resize_w875_nl 1x, https://down-vn.img.susercontent.com/file/vn-11134208-7ras8-m0wsii26d3qnd4@resize_w1750_nl 2x\" sizes=\"100vw\" width=\"875\"></p>', '640000', '100', 'ad68e3ec84590de55ebe994382ebc47e.png', 'ad68e3ec84590de55ebe994382ebc47e.png', 'ad68e3ec84590de55ebe994382ebc47e.png', 'ad68e3ec84590de55ebe994382ebc47e.png', 'Tri ân', '0', '2025-08-25 23:50:16', '2025-08-26 00:50:16');

-- --------------------------------------------------------

--
-- Table structure for table `sessions`
--

CREATE TABLE `sessions` (
  `id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` int UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_agent` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `payload` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_activity` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sessions`
--

INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('ptRXat7bYyS1xWbSndLA5w6i2QO77oViut0uapgl', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'YTo2OntzOjY6Il90b2tlbiI7czo0MDoiVzk1RDIxajR4RU03VHBPeVBrTW5KZENuUGpmTFh6bGt6ajZReHBJYSI7czo1OiJjaGVjayI7czoxOiIyIjtzOjk6Il9wcmV2aW91cyI7YToxOntzOjM6InVybCI7czozMjoiaHR0cDovLzEyNy4wLjAuMTo4MDAwL2F1dGgvbG9naW4iO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX1zOjg6Imdpb19oYW5nIjthOjA6e31zOjg6IkRhbmdOaGFwIjtpOjI7fQ==', 1756294700);

-- --------------------------------------------------------

--
-- Table structure for table `thuong_hieu`
--

CREATE TABLE `thuong_hieu` (
  `id_thuong_hieu` int UNSIGNED NOT NULL,
  `ten_thuong_hieu` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `thuong_hieu`
--

INSERT INTO `thuong_hieu` (`id_thuong_hieu`, `ten_thuong_hieu`) VALUES
(1, 'Coolmate'),
(2, 'Hades'),
(3, 'New Seven'),
(4, 'Saigon Swagger'),
(5, 'SWE'),
(6, 'Teelab'),
(7, 'Jbaggy'),
(8, 'Levents');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int UNSIGNED NOT NULL,
  `ten_nguoi_dung` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `sdt` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `ten_dang_nhap` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `password` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `id_phan_quyen` int UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `ten_nguoi_dung`, `email`, `sdt`, `ten_dang_nhap`, `password`, `id_phan_quyen`) VALUES
(1, 'Admin', 'admin@gmail.com', '0123456789', 'admin', '$2y$10$uXdVA13qRBr8hpfIY09PI.C8Xi0voRmWHVpgZXCqqko.GoL.CCoV.', 1),
(2, 'Nguyễn Văn A', 'user1@gmail.com', '0123456788', 'user1', '$2y$10$K5nVCSnuJa6zVVvAnbzOMODv5eTaWKAUPyik09eBwEBc57vQj9Jvm', 2),
(3, 'Nguyễn Văn B', 'user2@gmail.com', '0123456787', 'user2', '$2y$10$VhTPr09OB2diyrKzt.LKW..NJ4fAoSLm4rjFarGytqR6ceyKYuuee', 2),
(4, 'Nguyễn Văn C', 'user3@gmail.com', '0123456786', 'user3', '$2y$10$xAeyCeJ2HamZQJU.o.eDuuIlEUQF3H0P2kg8TlDKHnxEfuod4xCE6', 2);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `danh_gia`
--
ALTER TABLE `danh_gia`
  ADD PRIMARY KEY (`id_danh_gia`),
  ADD KEY `danh_gia_id_user_foreign` (`id_user`),
  ADD KEY `danh_gia_id_san_pham_foreign` (`id_san_pham`);

--
-- Indexes for table `don_hang`
--
ALTER TABLE `don_hang`
  ADD PRIMARY KEY (`id_don_hang`),
  ADD KEY `don_hang_id_user_foreign` (`id_user`);

--
-- Indexes for table `khuyen_mai`
--
ALTER TABLE `khuyen_mai`
  ADD PRIMARY KEY (`id_khuyen_mai`);

--
-- Indexes for table `loai_san_pham`
--
ALTER TABLE `loai_san_pham`
  ADD PRIMARY KEY (`id_loai_san_pham`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `phan_quyen`
--
ALTER TABLE `phan_quyen`
  ADD PRIMARY KEY (`id_phan_quyen`);

--
-- Indexes for table `san_pham`
--
ALTER TABLE `san_pham`
  ADD PRIMARY KEY (`id_san_pham`);

--
-- Indexes for table `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_last_activity_index` (`user_id`,`last_activity`);

--
-- Indexes for table `thuong_hieu`
--
ALTER TABLE `thuong_hieu`
  ADD PRIMARY KEY (`id_thuong_hieu`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`),
  ADD UNIQUE KEY `users_ten_dang_nhap_unique` (`ten_dang_nhap`),
  ADD KEY `users_id_phan_quyen_foreign` (`id_phan_quyen`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `danh_gia`
--
ALTER TABLE `danh_gia`
  MODIFY `id_danh_gia` int UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `don_hang`
--
ALTER TABLE `don_hang`
  MODIFY `id_don_hang` int UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `khuyen_mai`
--
ALTER TABLE `khuyen_mai`
  MODIFY `id_khuyen_mai` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `loai_san_pham`
--
ALTER TABLE `loai_san_pham`
  MODIFY `id_loai_san_pham` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `phan_quyen`
--
ALTER TABLE `phan_quyen`
  MODIFY `id_phan_quyen` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `san_pham`
--
ALTER TABLE `san_pham`
  MODIFY `id_san_pham` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=33;

--
-- AUTO_INCREMENT for table `thuong_hieu`
--
ALTER TABLE `thuong_hieu`
  MODIFY `id_thuong_hieu` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `danh_gia`
--
ALTER TABLE `danh_gia`
  ADD CONSTRAINT `danh_gia_id_san_pham_foreign` FOREIGN KEY (`id_san_pham`) REFERENCES `san_pham` (`id_san_pham`) ON DELETE CASCADE,
  ADD CONSTRAINT `danh_gia_id_user_foreign` FOREIGN KEY (`id_user`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `don_hang`
--
ALTER TABLE `don_hang`
  ADD CONSTRAINT `don_hang_id_user_foreign` FOREIGN KEY (`id_user`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `sessions`
--
ALTER TABLE `sessions`
  ADD CONSTRAINT `sessions_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `users`
--
ALTER TABLE `users`
  ADD CONSTRAINT `users_id_phan_quyen_foreign` FOREIGN KEY (`id_phan_quyen`) REFERENCES `phan_quyen` (`id_phan_quyen`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
