-- phpMyAdmin SQL Dump
-- version 4.9.0.1
-- https://www.phpmyadmin.net/
--
-- Máy chủ: sql100.infinityfree.com
-- Thời gian đã tạo: Th5 19, 2026 lúc 02:44 AM
-- Phiên bản máy phục vụ: 11.4.10-MariaDB
-- Phiên bản PHP: 7.2.22

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
SET AUTOCOMMIT = 0;
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Cơ sở dữ liệu: `if0_40415703_baoduongxe_db`
--

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `baoduong`
--

CREATE TABLE `baoduong` (
  `id` int(11) NOT NULL,
  `xe_id` int(11) DEFAULT NULL,
  `user_id` int(11) DEFAULT NULL,
  `ngaybaoduong` date DEFAULT NULL,
  `noidung` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `noibaoduong` varchar(255) DEFAULT NULL,
  `diachibaoduong` varchar(255) DEFAULT NULL,
  `chiphi` float DEFAULT NULL,
  `file_dinhkem` varchar(255) DEFAULT NULL,
  `km_lucdo` int(11) DEFAULT NULL,
  `km_tieptheo` int(11) DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `baoduong`
--

INSERT INTO `baoduong` (`id`, `xe_id`, `user_id`, `ngaybaoduong`, `noidung`, `noibaoduong`, `diachibaoduong`, `chiphi`, `file_dinhkem`, `km_lucdo`, `km_tieptheo`) VALUES
(11, 8, 1, '2025-12-09', 'Thay bơm xăng, lọc nhớt', 'Sửa xe Phường Hố Nai', 'Phường Hố Nai', 650000, NULL, 0, 0),
(12, 6, 2, '2025-12-13', 'Xạc bình xe do hơn 7 ngày không chạy', 'Sửa xe Hậu', 'Phường Hố Nai', 25000, '1767150304_695492e045a78.png', 0, 0),
(13, 5, 1, '2025-06-03', 'Bảo dưỡng xe định kỳ', 'AutoBen', 'Biên Hòa ', 3985000, NULL, 162868, 172000),
(22, 5, 1, '2026-01-03', 'Khắc phục cản sau do xe máy tông', 'Gara ô tô', 'UBND xã cũ', 650000, '1767579668_695b20145e1a7.jpg', 0, 0),
(23, 5, 1, '2026-01-31', 'Thay nhớt 600K, thay lốp xe 2400k, công thay nhớt 70k', 'Gara Thái Hòa', 'Phường Hố Nai', 3070000, NULL, 170000, 175000),
(24, 6, 2, '2026-01-31', 'Thay nhớt định kỳ', 'Xử xe Hậu', 'Phường Hố Nai', 0, NULL, 0, 0),
(25, 14, 1, '2026-03-01', 'Thay ruột xe', 'Sửa xe Hậu', 'Phường Hố Nai', 60000, NULL, 0, 0);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `meetings`
--

CREATE TABLE `meetings` (
  `id` int(11) NOT NULL,
  `ngayhop` datetime NOT NULL,
  `tieude` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `diadiem` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `nguoithamgia` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `thuky` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `noidung` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `ngaytao` timestamp NULL DEFAULT current_timestamp(),
  `ngaycapnhat` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Đang đổ dữ liệu cho bảng `meetings`
--

INSERT INTO `meetings` (`id`, `ngayhop`, `tieude`, `diadiem`, `nguoithamgia`, `thuky`, `noidung`, `ngaytao`, `ngaycapnhat`) VALUES
(2, '2026-03-26 00:00:00', 'Chuyển đổi số tại NHG', 'Công ty SAP Initex', 'SAP, NHG, ASC: Anh Tín, Anh Tùng, Anh Đức, Luận, Như, Hiền, Ninh', 'Đồng Duy Ninh', '<p>Anh Tùng: cần đánh giá nhu cầu tại node nào để triển khai, đồng thời làm ra sản phẩm để gắn vào 1 đơn vị, ngoài ra cần phải cân nhắc việc đánh đổi những tồn tại đang có.</p><p>Cần phải ra 1 bức tranh tổng thể kèm thời gian, lộ trình thực hiện 5 – 10 năm. Không nên nóng vội trong việc triển khai.</p><p>Ví dụ như CRM, không phù hợp với nhu cầu thực tế các trường</p><p>Xây dựng trục chính cho bộ máy</p><p>Cân nhắc việc xây dựng cấu trúc dữ liệu thời điểm hiện tại “thời kỳ AI”, đồng thời bức tranh tổng thể này phải thực hiện liên tục, không ảnh hưởng đến việc thay đổi nhân sự.</p><p>Anh Tín: cần phất tích nhu cầu cần bao nhiêu application từng loại, cho ĐH, K12</p><p>Các trường mới gia nhập dùng nhiều loại app, nhưng đều kết nối vào hệ thống phần mềm được.</p><p>Anh Tùng: Cần có quy trình chuẩn về điều hành bên trên áp xuống các đơn vị</p><p>Ví dụ vấn đề quản lý tài sản, có thể áp dụng cho bất kỳ 1 đơn vị nào</p><p>Việc tái cấu trúc tập đoàn không ảnh hưởng tới hệ thống phần mềm.</p><p>Làm sao xây dựng 1 hệ thống, quy trình khuôn khổ.</p><p>Sau khi team nội bộ đánh giá xong, cần mời đơn vị ngoài vào đánh giá để lắng nghe kết quả và ra quyết định.</p><p>Việc điều chỉnh quy trình cần có ban dự án phê chuẩn, không dựa vào 1 cá nhân nào quyết định.</p><p>Anh Tín: cần landscape lại cho các loại application, làm ra bộ thiết kế quy trình chuẩn (offline, online)</p><p>Quy hoạch lại các app tại ĐH, K12.</p><p>Đưa quy trình xuống trường: trên tập đoàn là hạt nhân, dưới trường là các GAP, phân tích các đặc điểm đặc trưng của GAP.</p><p>Ưu điểm: </p><p>+Có nhân sự đang triển khai các hệ thống, có chuyên gia tư vấn</p><p>+Nhu cầu cần tái cấu trúc của NHG (phải đi theo hướng nào, thì kế hoạch theo đó)</p><p>+Nhu cầu cần chuyển đổi số NHG</p><p>+Nguồn lực sắp tới có thêm công ty công nghệ triển khai</p><p>Đề xuất: </p><p>+Rà soát các app, quy trình cho ĐH, K12</p><p>+Đưa ra các kế hoạch triển khai</p>', '2026-03-27 08:52:49', '2026-04-08 01:44:04'),
(6, '2026-05-12 00:00:00', 'Họp tuần Ban B3 - Định hướng của Intranet NHG', '', 'B3', '', '<p>Google Chrome hiện đang là một hệ điều hành</p><p>Định hướng xây dựng system an Action, System of Decription</p><p>Xây dựng Intranet như một OS, là nơi mọi người vào, muốn giải pháp gì thì có cái đó, chưa có thì tạo ra</p><p>định hướng nhu cầu các hệ thống EMS, Bravo với intranet là gì, sử dụng gì</p><p>mỗi tab của chrome sẽ là 1 application chạy</p><p>Scan sẽ là B3 chủ động trên mảng chuyển đổi số</p><p>đặt mua H100 hoặc thuê, liên hệ CMC hợp đồng với chính sách dài hạn và chi phí đảm bảo lâu dài.</p><p><br></p><p><br></p><p><br></p>', '2026-05-12 03:34:48', '2026-05-12 03:34:48'),
(3, '2026-03-27 00:00:00', 'Triển khai dự án chuyển đổi số', '', 'An Bình, Ninh Đồng', 'Ninh', '<h3>Anh Khánh</h3><p>Khó nhất là dưa dữ liệu từ bron lên silver</p><p>Đang nghĩ tới chuyện dùng May AI để đưa lên silver</p><p><br></p><h3>Anh Sung</h3><p>Tìm cách dùng AI đề chuyển tự động lên hệ thống</p><p>Chấp nhận dùng tiền để mua thời gian thực hiện</p><p>Sau khi đã lên được dữ liệu datalake thì có thể dùng được AI hết</p><p><br></p><p><br></p><p><br></p>', '2026-03-27 08:56:54', '2026-03-27 09:04:26'),
(4, '2026-03-30 00:00:00', 'HSU - Họp thống nhất sử dụng 1Office', 'Online Team', 'Thầy Nhựt HT, Phòng CNTT, B3, anh Trung Huỳnh ', 'Đồng Duy Ninh', '<p>Vẫn triển khai tách 1Office thì ảnh hưởng gì đến gì, nếu tiếp tục xài thì có gì sai không?</p><p>Phân hệ tài liệu chưa xem trực tiếp trên hệ thống:</p><p>Cấp tài khoản để truy cập hệ thống HSU, bất cập khi truy cập đối với lãnh đạo \"không thuận tiện\"</p><p>Việc quản lý toàn diện có thể xem trực tiếp phí trường hoặc đưa về Dataware house để quản lý</p><p>Thầy Nhựt, nhà trường sẽ làm tờ trình báo cáo xin ý kiến tới Chủ tịch, chị Trinh đánh giá và cho ý kiến việc tiếp tục 1Office</p><p><br></p><p><br></p>', '2026-03-30 02:25:09', '2026-04-08 01:37:02'),
(5, '2026-04-07 00:00:00', 'Giới thiệu giải pháp quản lý ngân sách tại Đại học quốc gia HCM', 'Nhà điều hành VNU HCM', 'Ban Tài chính VNU HCM, SAP Intinex', 'Đồng Duy Ninh', '<p><strong>Nội dung tổng hợp:</strong></p><h3><strong>1/ Các mục cần thực hiện</strong></h3><p>- Gửi tài liệu và tóm tắt đề xuất cho ông Thuận</p><p>- Khám phá mô hình hợp tác giữa các bên để phát triển sản phẩm</p><p>- Tìm kiếm cơ hội tài trợ giáo dục quốc tế để xây dựng hệ thống cho ngành giáo dục Việt Nam</p><h3><strong>2/ Tổng quan dự án VNU Hà Nội</strong></h3><p>- Dự án VNU Hà Nội tập trung vào lập kế hoạch và quản lý ngân sách trên toàn mạng lưới trường đại học</p><p>- Hệ thống sẽ quản lý 12 trường và các cơ sở khác trong VNU</p><p>- Dự án yêu cầu quản lý ngân sách toàn diện bao gồm báo cáo cam kết, dự báo theo hạng mục và phát hành đơn đặt hàng</p><p>- Yêu cầu chính là duy trì hệ thống độc lập của các đơn vị thành viên trong khi thực hiện giám sát ngân sách tập trung</p><h3><strong>3/ Các tính năng của Hệ thống Quản lý Ngân sách SAP</strong></h3><p>- **Hệ thống ngân sách bốn giá trị**: Giá trị Kế hoạch, Cam kết, Thực tế và Dự báo để theo dõi tài chính toàn diện</p><p>- **Báo cáo thời gian thực**: Hệ thống cung cấp cập nhật dữ liệu ngay lập tức dựa trên các quy trình có thể cấu hình</p><p>- **Cảnh báo tự động**: Hệ thống tự động thông báo khi chi tiêu đạt 80-90% ngưỡng ngân sách được phân bổ</p><p>- **Lập kế hoạch đa phiên bản**: Khả năng quản lý và so sánh nhiều phiên bản kế hoạch và ngân sách</p><p>- **Linh hoạt** Phân bổ ngân sách: Ngân sách có thể được phân bổ trong suốt năm với theo dõi hàng tháng</p><p>- Kiểm soát tài chính: Tự động chặn giao dịch khi vi phạm quy định tài chính</p><p>- Tính năng tiêu chuẩn: Bảng điều khiển, báo cáo và công cụ phân tích được tích hợp trong hệ thống cơ bản</p><h3><strong>4/ Kiến trúc và tích hợp hệ thống</strong></h3><p><br></p><p>- Nền tảng được thiết kế theo mô hình công ty mẹ/công ty con với tương tác hai chiều</p><p>- Quản lý ngân sách được phân bổ từ VNU đến tất cả các đơn vị thành viên</p><p>- Có hai chế độ triển khai: tự chủ (dữ liệu độc lập) và tích hợp (chuẩn hóa với việc truyền dữ liệu VNU)</p><p>- Hệ thống tích hợp với các hệ thống kế toán, quản lý sinh viên, EMS, CMS</p><p>- Không yêu cầu thay đổi cơ sở hạ tầng hoặc buộc phải thống nhất các hệ thống thành viên hiện có</p><p>- Sẽ không ảnh hưởng đến các hệ thống kế toán hiện có của thành viên</p><h3><strong>5/ Tình hình hiện tại và thách thức</strong></h3><p>- Hiện nay, việc áp dụng SAP trong lĩnh vực giáo dục Việt Nam còn hạn chế</p><p>- Hầu hết các trường học Việt Nam sử dụng các hệ thống được phát triển trong nước</p><p>- Các phòng tài chính thường sử dụng MISA, IFAC và các công cụ khác</p><p>- Một số cơ sở đang thử nghiệm với Oracle, NetSuite</p><p>- Các công cụ hiện có như MISA và IFAC không đáp ứng đủ nhu cầu quản lý tài chính và nghiên cứu quy mô đại học</p><p>- Các báo cáo tiêu chuẩn không đủ cho việc ra quyết định của lãnh đạo quy mô</p><p>- Các trường đại học hàng đầu thế giới sử dụng SAP để quản lý giáo dục</p><h3><strong>6/ Khả năng quản lý dự án</strong></h3><p>- Hỗ trợ cả dự án đầu tư và dự án nghiên cứu</p><p>- Quản lý mua hàng toàn diện tích hợp với lập kế hoạch ngân sách</p><p>- Quản lý tài sản bao gồm kho lưu trữ và công cụ</p><p>- Có năm loại phân tích khác nhau (thường sử dụng ba loại)</p><p>- Phân tích trung tâm chi phí chuyên biệt để theo dõi dự án</p><p><br></p><h3><strong>7/ Bảo mật dữ liệu và kiểm soát truy cập</strong></h3><p>- **Quyền sở hữu dữ liệu**: Tính năng quan trọng của SAP vượt xa quyền hạn người dùng cơ bản</p><p>- Ví dụ: Các nhóm khác nhau sử dụng cùng một chức năng đặt hàng chỉ thấy dữ liệu của riêng họ, trong khi người quản lý thấy dữ liệu của cả hai nhóm</p><p>- Tất cả dữ liệu đầu vào được phân tách và kiểm soát ở cấp độ cơ sở dữ liệu</p><h3><strong>8/ Kinh nghiệm quốc tế được tham khảo</strong></h3><p>- NUS Singapore là trường hợp nghiên cứu - người dùng SAP lâu năm với hệ thống quản lý dự án nghiên cứu chuyên biệt</p><p>- Các dự án hợp tác với SUTD Singapore được đề cập</p><p>- Hợp tác với Nhóm SAP Toàn cầu, ưu tiên lĩnh vực giáo dục</p><h3><strong>9/ Mô hình hợp tác OEM</strong></h3><p>- Tập đoàn Nguyễn Hoàng có quan hệ đối tác SAP OEM (Nhà sản xuất thiết bị gốc)</p><p>- Mô hình OEM so với Vinfast mua động cơ BMW - có thể xây dựng trên nền tảng cốt lõi của SAP với thương hiệu riêng</p><p>- Khác với mô hình đại lý bán lẻ tiêu chuẩn (FPT, CMC)</p><p>- Cho phép tùy chỉnh trong khi vẫn duy trì các tiêu chuẩn \"Thực tiễn tốt nhất\" của SAP</p><p>- Giải pháp bao gồm SAP OEM cho DMS, ERP và các hệ thống doanh nghiệp khác</p><h3><strong>10/ Tầm nhìn chiến lược</strong></h3><p>- Mục tiêu của Tập đoàn Nguyễn Hoàng: Thay đổi hoàn toàn việc triển khai chương trình SAP trong toàn bộ hệ thống giáo dục Việt Nam</p><p>- Được mô tả là dự án dài hạn</p><p>- Đẩy mạnh hỗ trợ việc áp dụng SAP trong các trường học Việt Nam bắt đầu từ năm nay</p><p>- Tầm nhìn tạo ra giải pháp nền tảng cho ngành giáo dục Việt Nam</p><p>- Nhấn mạnh vào bản địa hóa và kiến ​​thức chuyên môn cùng với lợi thế nền tảng nước ngoài</p><p>- Tiềm năng mở rộng ra ngoài lĩnh vực giáo dục sang chuỗi cung ứng, nông nghiệp, du lịch</p><h3><strong>11/ Phương pháp hợp tác</strong></h3><p>- Ưu tiên phát triển sản phẩm hợp tác hơn là mua một lần</p><p>- Mô hình đăng ký được ưu tiên hơn so với mua một lần do có AI và khả năng tạo ra giá trị liên tục</p><p>- Quan tâm đến việc xây dựng giải pháp có thể được tài trợ bởi các tổ chức quốc tế để áp dụng rộng rãi hơn trong hệ thống giáo dục Việt Nam</p><p>- Ngân sách dự án vượt quá 1.000 tỷ VND, bao gồm cả đầu tư phần cứng và phần mềm</p><h3><strong>12/ Báo cáo và Tùy chỉnh</strong></h3><p>- Cung cấp các báo cáo tiêu chuẩn, có khả năng tùy chỉnh</p><p>- Người dùng có thể xây dựng báo cáo riêng và cấu hình phân phối tự động</p><p>- Báo cáo được gửi tự động dựa trên lịch trình đã cấu hình</p><p>- Thiết kế cấu trúc tổ chức linh hoạt cho phân tích đa chiều</p>', '2026-04-08 01:20:30', '2026-04-08 01:38:57');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `tickets`
--

CREATE TABLE `tickets` (
  `id` int(11) NOT NULL,
  `ticket_code` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `ticket_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `attachment` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `request_type` enum('Nâng cấp','Báo lỗi','Hướng dẫn') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `system_type` enum('EMS ASC','1Office','Bravo') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_by` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `followers` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `repeat_count` int(11) DEFAULT 0,
  `created_at` timestamp NULL DEFAULT current_timestamp()
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Đang đổ dữ liệu cho bảng `tickets`
--

INSERT INTO `tickets` (`id`, `ticket_code`, `ticket_name`, `description`, `attachment`, `request_type`, `system_type`, `created_by`, `followers`, `repeat_count`, `created_at`) VALUES
(3, 'TK202600003', 'Phối hợp kiểm tra bất thường liên quan đến hóa đơn trên EMS và M-Invoic', '1. Ghi nhận trường hợp hóa đơn phát hành ngoài thời điểm thao tác\r\nTheo phản ánh từ người dùng, sau khi kết thúc giờ làm việc và tắt máy vào lúc 17:39:47 ngày 15/04/2026, đến sáng ngày 16/04/2026, người dùng phát hiện một số hóa đơn đã được phát hành lên hệ thống M-Invoice. Thông tin các hóa đơn liên quan được đính kèm theo email.\r\n\r\nPhía GDU đã tiến hành rà soát nhật ký truy cập hệ thống cũng như lịch sử thao tác chức năng, tuy nhiên đến thời điểm hiện tại chưa ghi nhận thao tác thủ công tương ứng. Thông tin log liên quan cũng được gửi kèm để các bên cùng đối chiếu.', '', 'Nâng cấp', 'EMS ASC', 'Đồng Duy Ninh', NULL, 0, '2026-04-16 04:29:45');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `ticket_comments`
--

CREATE TABLE `ticket_comments` (
  `id` int(11) NOT NULL,
  `ticket_id` int(11) NOT NULL,
  `user_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `comment` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `attachment` varchar(255) DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Đang đổ dữ liệu cho bảng `ticket_comments`
--

INSERT INTO `ticket_comments` (`id`, `ticket_id`, `user_name`, `comment`, `created_at`, `attachment`) VALUES
(4, 3, 'ninhdong', 'xin chào', '2026-04-16 07:13:38', '');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `ticket_reactions`
--

CREATE TABLE `ticket_reactions` (
  `id` int(11) NOT NULL,
  `ticket_comment_id` int(11) NOT NULL,
  `user_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `reaction_type` enum('like','love','haha','wow','sad','angry') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp()
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `tintuc`
--

CREATE TABLE `tintuc` (
  `id` int(11) NOT NULL,
  `tieude` varchar(255) DEFAULT NULL,
  `mota` text DEFAULT NULL,
  `noidung` longtext DEFAULT NULL,
  `hinhanh` varchar(255) DEFAULT NULL,
  `ngaydang` datetime DEFAULT current_timestamp(),
  `tacgia` varchar(255) DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `tintuc`
--

INSERT INTO `tintuc` (`id`, `tieude`, `mota`, `noidung`, `hinhanh`, `ngaydang`, `tacgia`) VALUES
(14, 'Toyota có loại pin cực xịn, ngành xe điện sắp bị đảo lộn?', 'Toyota gây chú ý khi công bố lộ trình pin thể rắn mới, đặt mục tiêu giữ tới 90% dung lượng sau 40 năm sử dụng, vượt xa chuẩn pin lithium-ion hiện nay vốn chỉ được bảo hành khoảng 8-10 năm. ', 'Tại Japan Mobility Show, hãng giới thiệu roadmap phát triển và cho biết tuổi thọ pin dự kiến gấp gần 2,7 lần tuổi thọ trung bình một chiếc ô tô tại Mỹ. Lãnh đạo bộ phận trung hòa carbon Keiji Kaita thừa nhận chi phí ban đầu cao, nhưng tin rằng độ bền cực lớn sẽ bù lại. \r\nToyota đã bắt tay các “ông lớn” vật liệu như Idemitsu Kosan, Sumitomo Metal Mining để chủ động nguồn điện giải, cathode. Pin thể rắn được kỳ vọng giúp xe nhẹ hơn, an toàn hơn, giảm rác thải pin và có thể được ưu tiên triển khai trên xe thể thao điện hóa Lexus trước, sau đó là xe hybrid; nếu thành công, công nghệ này có thể đảo lộn trật tự thị trường xe điện trong giai đoạn 2027–2028.', 'tintuc_1763601217_7266.png', '2025-11-19 17:13:37', 'https://soha.vn/toyota-co-loai-pin-cuc-xin-nganh-xe-dien-sap-bi-dao-lon-19825112000470209.htm'),
(11, 'Những hãng xe Trung Quốc đóng cửa đại lý trước khó khăn tài chính, khách hàng bơ vơ', 'Thị trường xe điện và xe hybrid còn rất nhiều tiềm năng, nhưng chính ở giai đoạn cạnh tranh khốc liệt này, những cam kết sau bán rõ ràng và được thực thi mới là chìa khóa bảo vệ lợi ích của người dùng một cách dài hạn.', 'Từ đầu năm 2025, làn sóng thắt chặt tài chính và chạy đua chiết khấu trong ngành ô tô Trung Quốc đã không còn là câu chuyện trong sổ tay chiến lược mà chuyển thành những biến cố rất cụ thể ở kênh bán lẻ: đại lý đóng cửa, trung tâm dịch vụ tạm ngưng hoạt động, khách hàng bối rối về bảo hành. Bức tranh này hiện rõ trước hết tại Thái Lan, thị trường EV lớn nhất Đông Nam Á, nơi một thương hiệu Trung Quốc từng vào sớm là Neta hụt nhịp trước điều kiện ưu đãi ràng buộc sản xuất nội địa và dòng tiền hạn chế. ', 'tintuc_1763372647_7817.png', '2025-11-17 01:44:07', 'https://soha.vn/'),
(15, 'Hai chiếc xe máy \'siêu phẩm\' của Honda lăm le xô đổ kỷ lục đấu giá triệu đô', 'Sàn đấu giá Mecum tháng 1/2026 sắp chứng kiến khoảnh khắc lịch sử khi hai mẫu xe máy Honda được dự báo sẽ phá vỡ mốc giá trị 1 triệu USD, đánh dấu sự trỗi dậy của mô tô Nhật Bản trong giới sưu tầm.', 'Trong nhiều thập kỷ, những chiếc mô tô Nhật Bản thường bị xem nhẹ trên các sàn đấu giá quốc tế so với các thương hiệu Âu - Mỹ. Phải đến năm 2009, một chiếc xe Nhật mới lần đầu tiên vượt mốc 100.000 USD.\r\n\r\nTuy nhiên, gió đã đổi chiều. Với vị thế là nhà sản xuất xe máy lớn nhất thế giới từ năm 1959, Honda đang dần được giới sưu tầm nhìn nhận đúng với tầm vóc lịch sử của mình. Tại phiên đấu giá Mecum Las Vegas diễn ra vào ngày 31/1/2026 tới đây, hai ứng cử viên sáng giá của hãng xe Nhật Bản được kỳ vọng sẽ làm nên chuyện lớn, thậm chí phá vỡ kỷ lục 1,32 triệu USD của chiếc Cyclone V-twin trước đó.\r\nSự thay đổi trong thị hiếu sưu tầm\r\nSự kiện đấu giá sắp tới không chỉ là cuộc chơi của những con số, mà còn phản ánh sự chuyển dịch trong tư duy của giới sưu tầm. Tác giả bài viết đã đưa ra một so sánh đầy trăn trở với dòng xe Curtiss V-twin của Mỹ.\r\n\r\nDù Glenn Curtiss là người tiên phong với những kỷ lục tốc độ từ đầu thế kỷ 20, nhưng các mẫu xe của ông vẫn chưa nhận được mức giá tương xứng trên sàn đấu giá. Ngược lại, Honda, với tư cách là gã khổng lồ đã định hình lại bộ mặt giao thông hai bánh toàn cầu, đang ngày càng khẳng định vị thế.\r\n\r\nNgày 31/1/2026 sẽ là thời điểm của sự thật. Nếu hai chiếc xe này phá vỡ các kỷ lục, đó sẽ là lời khẳng định đanh thép rằng những cỗ máy đến từ Nhật Bản đã chính thức bước vào ngôi đền huyền thoại của giới sưu tầm xe cổ, sánh ngang với những Vincent hay Harley-Davidson đắt giá nhất lịch sử.', 'tintuc_1768184911_1314.webp', '2026-01-11 18:28:31', 'https://soha.vn/hai-chiec-xe-may-sieu-pham-cua-honda-lam-le-xo-do-ky-luc-dau-gia-trieu-do-1982601191055538.htm'),
(16, 'Toyota Vios: Mẫu sedan hạng B duy nhất lọt Top 10 xe bán chạy năm 2025', 'Toyota Vios trở thành mẫu sedan hạng B duy nhất lọt Top 10 xe bán chạy năm 2025, trong bối cảnh xe gầm cao và xe điện áp đảo thị trường.', 'Kết thúc năm 2025, Toyota Vios đạt doanh số 13.424 xe, đứng vị trí thứ 10 trong bảng xếp hạng. Nếu nhìn lại giai đoạn 2020 - 2022, khi mẫu xe này thường xuyên giữ ngôi vương với doanh số vượt ngưỡng 20.000 xe mỗi năm, có thể thấy vị thế của Vios đã bị thu hẹp đáng kể.\r\n\r\nTuy nhiên, sự cô độc của Vios trong danh sách năm nay lại mang một ý nghĩa khác. Trong khi các đối thủ trực tiếp như Hyundai Accent hay Honda City vốn từng bám đuổi rất sát nay đã văng khỏi Top 10, Vios vẫn giữ được vùng an toàn nhất định để tồn tại.\r\nĐối với những người thường xuyên di chuyển đường dài hoặc sống ở các khu vực tỉnh lẻ, nơi hạ tầng trạm sạc xe điện chưa thực sự đồng bộ, một chiếc xe xăng như Vios vẫn mang lại sự chủ động và tin cậy tuyệt đối.\r\n\r\nDù đề cao tính thực dụng, nhưng Toyota cũng đã có những điều chỉnh kịp thời để Vios không trở nên lạc hậu. Phiên bản 2025 tiếp tục duy trì vẻ ngoài thời trang, hiện đại với những đường nét chau chuốt, phù hợp cho cả mục đích công việc lẫn phục vụ gia đình.\r\n\r\nViệc tích hợp các tính năng an toàn hiện đại trong gói Toyota Safety Sense cũng giúp mẫu xe này xóa bỏ định kiến \"nghèo nàn trang bị” của các đời trước. Điều này giúp Vios vừa giữ chân được tệp khách hàng cũ, vừa thuyết phục được những người trẻ mua xe lần đầu cần một phương tiện vừa đẹp, vừa kinh tế nhưng vẫn đủ dùng.\r\n\r\nTuy nhiên, sự xuất hiện đơn độc của Vios trong Top 10 cho thấy sự thoái trào của dòng sedan gầm thấp. Sự vươn lên mạnh mẽ của các mẫu SUV đô thị và xe điện hạng A, B cho thấy thị hiếu người Việt đang dịch chuyển sang sự đa dụng và công nghệ xanh.\r\n\r\nVios đang ở trong cuộc chiến phòng ngự, nơi dòng xe phải tận dụng tất cả những uy tín về thương hiệu và sự thực dụng để chống lại sức ép từ những dòng xe mới. Dù không còn ở thời kỳ đỉnh cao, nhưng Toyota Vios vẫn là một tượng đài khó bị thay thế hoàn toàn trong tương lai gần.', 'tintuc_1768889992_6288.jpg', '2026-01-19 22:19:52', 'https://soha.vn/toyota-vios-mau-sedan-hang-b-duy-nhat-lot-top-10-xe-ban-chay-nam-2025-198260120112133355.htm');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `username` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `password` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `email` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `dienthoai` varchar(20) DEFAULT NULL,
  `fullname` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `role` varchar(50) NOT NULL DEFAULT 'user'
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Đang đổ dữ liệu cho bảng `users`
--

INSERT INTO `users` (`id`, `username`, `password`, `email`, `dienthoai`, `fullname`, `created_at`, `role`) VALUES
(1, 'ninhdong', '$2y$10$BNIRUqnu79ekAivz.fRdweUk8ImsqUuKRIQPKzpJcadyFxWQmWKmy', 'dongduyninh@gmail.com', '0902833553', 'Đồng Duy Ninh', '2025-11-16 19:29:41', 'admin'),
(2, 'hangnguyen', '$2y$10$5jmzkvepYH6dDRkuMaSN0.NFqt/tJB2CFAMl8PFPr9T/lkxYSB7ly', 'hangnguyen@gmail.com', '0907568647', 'Nguyễn Thị Hằng', '2025-11-18 18:58:34', 'user'),
(5, 'admin', '$2y$10$2EAW4J7O9wuHu/PRbPw0kO1VmbJSo16QUdyNyZHnTHaZMNnJ9cEwi', 'admin@gmail.com', '0907568647', 'admin', '2025-11-19 00:58:41', 'user');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `xe`
--

CREATE TABLE `xe` (
  `id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `tenxe` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `bienso` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `loaixe` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `namsx` int(11) DEFAULT NULL,
  `hinhanh` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `ngaytao` date DEFAULT NULL,
  `ngaycapnhat` datetime DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Đang đổ dữ liệu cho bảng `xe`
--

INSERT INTO `xe` (`id`, `user_id`, `tenxe`, `bienso`, `loaixe`, `namsx`, `hinhanh`, `ngaytao`, `ngaycapnhat`) VALUES
(8, 1, 'Vision 2022', '60H1.23456', 'Xe máy', 2022, NULL, '2025-11-18', '2025-12-09 18:17:00'),
(5, 1, 'Xe ô tô Cruze', '60A169.58', 'Ô tô', 2014, '1767945030_xe.jpg', '2025-11-17', '2026-01-08 23:50:30'),
(6, 2, 'Xe SH Mode', '60A1.211.01', 'Xe máy', 2022, '1768188540_1768188501_xe hda.jpg', '2025-11-18', '2026-01-11 19:29:00'),
(10, 1, 'Ablade 2011 Thái', '60B8055.52', 'Xe máy', 2011, '1767945047_xe.jpg', '2025-11-19', '2026-01-08 23:50:47'),
(15, 1, 'Xe đạp Ân', '88888', 'Xe đạp', 2025, NULL, '2026-03-03', '2026-03-03 17:49:36'),
(14, 1, 'Xe đạp Ben', '99999', 'Xe đạp', 2000, NULL, '2026-03-03', '2026-03-03 17:40:17');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `ytuongs`
--

CREATE TABLE `ytuongs` (
  `id` int(11) NOT NULL,
  `tenytuong` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `mota` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `linhvuc` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `mucdokhathi` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `tacgia` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `ngaytao` date DEFAULT curdate(),
  `nguoitao` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Đang đổ dữ liệu cho bảng `ytuongs`
--

INSERT INTO `ytuongs` (`id`, `tenytuong`, `mota`, `linhvuc`, `mucdokhathi`, `tacgia`, `ngaytao`, `nguoitao`) VALUES
(1, 'Tạo gian hàng, trang web quản lý bán hàng có thể truy xuất nguồn gốc', 'Tạo gian hàng, trang web quản lý bán hàng có thể truy xuất nguồn gốc', 'Nông sản, Trồng trọt', 'Trung bình', 'Đồng Duy Ninh', '2026-03-26', NULL),
(2, 'Tạo website thu âm cuộc họp và xuất báo cáo nội dung họp', 'Tạo website thu âm cuộc họp và xuất báo cáo nội dung họp', 'Văn phòng, CNTT', 'Cao', 'Đồng Duy Ninh', '2026-03-26', NULL),
(4, 'Thu không khí trong sạch tại nơi này chuyển sang khác', 'Ví dụ không khí tại Đà lạt trong sạch, rồi mang đến HCM sử dụng\r\n\r\nNhư phòng trọ, nhà có diện tích nhỏ, không lưu thông không khí tốt\r\nNhư trong tầng hầm, hầm trú ẩn', 'Sức khỏe', 'Thấp', 'Đồng Duy Ninh', '2026-04-06', NULL),
(5, 'Tương lai của công nghệ AI sẽ cần gì', 'Những ngành nghề sẽ là xu hướng: Năng lượng, Chíp xử lý, phần cứng\r\n', 'CNTT', 'Cao', 'Anh Sung', '2026-05-11', NULL);

--
-- Chỉ mục cho các bảng đã đổ
--

--
-- Chỉ mục cho bảng `baoduong`
--
ALTER TABLE `baoduong`
  ADD PRIMARY KEY (`id`);

--
-- Chỉ mục cho bảng `meetings`
--
ALTER TABLE `meetings`
  ADD PRIMARY KEY (`id`);

--
-- Chỉ mục cho bảng `tickets`
--
ALTER TABLE `tickets`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `ticket_code` (`ticket_code`);

--
-- Chỉ mục cho bảng `ticket_comments`
--
ALTER TABLE `ticket_comments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `ticket_id` (`ticket_id`);

--
-- Chỉ mục cho bảng `ticket_reactions`
--
ALTER TABLE `ticket_reactions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `ticket_comment_id` (`ticket_comment_id`);

--
-- Chỉ mục cho bảng `tintuc`
--
ALTER TABLE `tintuc`
  ADD PRIMARY KEY (`id`);

--
-- Chỉ mục cho bảng `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Chỉ mục cho bảng `xe`
--
ALTER TABLE `xe`
  ADD PRIMARY KEY (`id`);

--
-- Chỉ mục cho bảng `ytuongs`
--
ALTER TABLE `ytuongs`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT cho các bảng đã đổ
--

--
-- AUTO_INCREMENT cho bảng `baoduong`
--
ALTER TABLE `baoduong`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=26;

--
-- AUTO_INCREMENT cho bảng `meetings`
--
ALTER TABLE `meetings`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT cho bảng `tickets`
--
ALTER TABLE `tickets`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT cho bảng `ticket_comments`
--
ALTER TABLE `ticket_comments`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT cho bảng `ticket_reactions`
--
ALTER TABLE `ticket_reactions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT cho bảng `tintuc`
--
ALTER TABLE `tintuc`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT cho bảng `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT cho bảng `xe`
--
ALTER TABLE `xe`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT cho bảng `ytuongs`
--
ALTER TABLE `ytuongs`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
