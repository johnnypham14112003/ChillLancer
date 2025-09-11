USE ChillLancerDb;
GO

DELETE FROM Certifications;
DELETE FROM AccountLanguages;
DELETE FROM Educations;
DELETE FROM Processes;
DELETE FROM ProposalSkills;
--DELETE FROM ProposalImages;
DELETE FROM Proposals;
DELETE FROM ProjectSkills;
DELETE FROM Projects;
DELETE FROM Transactions;
DELETE FROM Packages;
DELETE FROM RateCodes;
DELETE FROM Accounts;

INSERT INTO Packages(Id, Code, [Name], [Description], Price, DayDuration ,[Status]) VALUES
(NEWID(), 'FREE', N'Free Package', N'Basic Package for New Users.', 0, 30, 'Active'),
(NEWID(), 'BASIC', N'Basic Package', N'Package for new freelancers.', ABS(CHECKSUM(NEWID())) % 6 + 5, 30, 'Active'),
(NEWID(), 'PRO', N'Professional Package', N'Package for experienced freelancers.', ABS(CHECKSUM(NEWID())) % 10 + 10, 180, 'Active'),
(NEWID(), 'PREMIUM', N'Premium Package', N'The ultimate package for professional freelancers.', ABS(CHECKSUM(NEWID())) % 6 + 15, 365, 'Active');

INSERT INTO RateCodes(Id, Code, [Description], [Type], [Percentage], [Status]) VALUES
(NEWID(), 'ChillFee', 'System Operating Fee', 'Operating Fee', '3.00', 'Active'),
(NEWID(), 'Chill' + LEFT(NEWID(), 8), N'Exciting summer sale!', 'Promotion', ROUND(RAND() * (25.99 - 5.00) + 5.00, 2), 'Active'),
(NEWID(), 'Chill' + LEFT(NEWID(), 8), N'Discount for new members!', 'Promotion', ROUND(RAND() * (25.99 - 5.00) + 5.00, 2), 'Active'),
(NEWID(), 'Chill' + LEFT(NEWID(), 8), N'Special Holiday Offers!', 'Promotion', ROUND(RAND() * (25.99 - 5.00) + 5.00, 2), 'Active'),
(NEWID(), 'Chill' + LEFT(NEWID(), 8), N'Discount for VIP customers!', 'Promotion', ROUND(RAND() * (25.99 - 5.00) + 5.00, 2), 'Active'),
(NEWID(), 'Chill' + LEFT(NEWID(), 8), N'New Year Promotion!', 'Promotion', ROUND(RAND() * (25.99 - 5.00) + 5.00, 2), 'Active'),
(NEWID(), 'Chill' + LEFT(NEWID(), 8), N'Freelancer Offers This Month!', 'Promotion', ROUND(RAND() * (25.99 - 5.00) + 5.00, 2), 'Active'),

-- Expired Codes
(NEWID(), 'Chill' + LEFT(NEWID(), 8), N'Winter Sale (expired)', 'Promotion', ROUND(RAND() * (25.99 - 5.00) + 5.00, 2), 'Expired'),
(NEWID(), 'Chill' + LEFT(NEWID(), 8), N'Loyalty Offer (Expired)', 'Promotion', ROUND(RAND() * (25.99 - 5.00) + 5.00, 2), 'Expired'),
(NEWID(), 'Chill' + LEFT(NEWID(), 8), N'Giảm giá cho freelancer cũ (hết hạn)', 'Promotion', ROUND(RAND() * (25.99 - 5.00) + 5.00, 2), 'Expired'),
(NEWID(), 'Chill' + LEFT(NEWID(), 8), N'Flash Sale 24h (hết hạn)', 'Promotion', ROUND(RAND() * (25.99 - 5.00) + 5.00, 2), 'Expired'),
(NEWID(), 'Chill' + LEFT(NEWID(), 8), N'Khuyến mãi hè 2024 (hết hạn)', 'Promotion', ROUND(RAND() * (25.99 - 5.00) + 5.00, 2), 'Expired'),
(NEWID(), 'Chill' + LEFT(NEWID(), 8), N'Freelancer Day Discount Offer (expired)', 'Promotion', ROUND(RAND() * (25.99 - 5.00) + 5.00, 2), 'Expired'),
(NEWID(), 'Chill' + LEFT(NEWID(), 8), N'Black Friday Deal (expired)', 'Promotion', ROUND(RAND() * (25.99 - 5.00) + 5.00, 2), 'Expired'),
(NEWID(), 'Chill' + LEFT(NEWID(), 8), N'Cyber Monday Discount (hết hạn)', 'Promotion', ROUND(RAND() * (25.99 - 5.00) + 5.00, 2), 'Expired'),
(NEWID(), 'Chill' + LEFT(NEWID(), 8), N'Freelancer Birthday (expired)', 'Promotion', ROUND(RAND() * (25.99 - 5.00) + 5.00, 2), 'Expired');

INSERT INTO Accounts(Id, NameTag, FullName, Email, [Password], Favorited, Liked, Dislike, IsVerified, JoinedDate, [Role], [Status]) VALUES
(NEWID(), 'admin', N'Administrator', 'admin@chilllancer.com', '12345', 0, 0, 0, 0, '2025-3-11', 'Admin', 'Created'),
(NEWID(), 'staff', N'Staff', 'staff@chilllancer.com', '12345', 0, 0, 0, 0, '2025-3-11', 'Staff', 'Created'),
(NEWID(), 'employer', N'Employer', 'employer@gmail.com', '12345', 0, 0, 0, 0, '2025-3-11', 'Customer', 'Created'),
(NEWID(), 'freelancer', N'Freelancer', 'freelancer@gmail.com', '12345', 0, 0, 0, 0, '2025-3-11', 'Customer', 'Created'),
(NEWID(), 'johnnypham14112003', N'Phạm Huy Hoàng', 'johnnypham14112003@gmail.com', '14112003', 0, 0, 0, 0, '2025-3-11', 'Customer', 'Created'),

(NEWID(), 'annguyen', N'Nguyễn Văn An', 'annguyen@gmail.com', '12345', 0, 0, 0, 0, '2025-3-11', 'Customer', 'Created'),
(NEWID(), 'hatran', N'Trần Thu Hà', 'hatran@gmail.com', '12345', 0, 0, 0, 0, '2025-3-11', 'Customer', 'Created'),
(NEWID(), 'minhle', N'Lê Hoàng Minh', 'minhle@gmail.com', '12345', 0, 0, 0, 0, '2025-3-11', 'Customer', 'Created'),
(NEWID(), 'thuypham', N'Phạm Thu Thủy', 'thuypham@gmail.com', '12345', 0, 0, 0, 0, '2025-3-11', 'Customer', 'Created'),
(NEWID(), 'tuanngo', N'Ngô Đức Tuấn', 'tuanngo@gmail.com', '12345', 0, 0, 0, 0, '2025-3-11', 'Customer', 'Created'),
(NEWID(), 'lannguyen', N'Nguyễn Thị Lan', 'lannguyen@gmail.com', '12345', 0, 0, 0, 0, '2025-3-11', 'Customer', 'Created'),
(NEWID(), 'danhtrinh', N'Trịnh Công Danh', 'danhtrinh@gmail.com', '12345', 0, 0, 0, 0, '2025-3-11', 'Customer', 'Created'),
(NEWID(), 'diemle', N'Lê Thị Diễm', 'diemle@gmail.com', '12345', 0, 0, 0, 0, '2025-3-11', 'Customer', 'Created'),
(NEWID(), 'baohoang', N'Hoàng Quốc Bảo', 'baohoang@gmail.com', '12345', 0, 0, 0, 0, '2025-3-11', 'Customer', 'Created'),
(NEWID(), 'vantruong', N'Trương Thị Vân', 'vantruong@gmail.com', '12345', 0, 0, 0, 0, '2025-3-11', 'Customer', 'Created'),
(NEWID(), 'ducdo', N'Đỗ Minh Đức', 'ducdo@gmail.com', '12345', 0, 0, 0, 0, '2025-3-11', 'Customer', 'Created'),
(NEWID(), 'mynguyen', N'Nguyễn Thị Mỹ', 'mynguyen@gmail.com', '12345', 0, 0, 0, 0, '2025-3-11', 'Customer', 'Created'),
(NEWID(), 'tuanle', N'Lê Anh Tuấn', 'tuanle@gmail.com', '12345', 0, 0, 0, 0, '2025-3-11', 'Customer', 'Created'),
(NEWID(), 'phuongtran', N'Trần Thị Phương', 'phuongtran@gmail.com', '12345', 0, 0, 0, 0, '2025-3-11', 'Customer', 'Created'),
(NEWID(), 'haingo', N'Ngô Văn Hải', 'haingo@gmail.com', '12345', 0, 0, 0, 0, '2025-3-11', 'Customer', 'Created'),
(NEWID(), 'thanhnguyen', N'Nguyễn Thị Thanh', 'thanhnguyen@gmail.com', '12345', 0, 0, 0, 0, '2025-3-11', 'Customer', 'Created'),
(NEWID(), 'baotran', N'Trần Quốc Bảo', 'baotran@gmail.com', '12345', 0, 0, 0, 0, '2025-3-11', 'Customer', 'Created'),
(NEWID(), 'hongle', N'Lê Thị Hồng', 'hongle@gmail.com', '12345', 0, 0, 0, 0, '2025-3-11', 'Customer', 'Created'),
(NEWID(), 'minhdo', N'Đỗ Văn Minh', 'minhdo@gmail.com', '12345', 0, 0, 0, 0, '2025-3-11', 'Customer', 'Created'),
(NEWID(), 'nganguyen', N'Nguyễn Thị Nga', 'nganguyen@gmail.com', '12345', 0, 0, 0, 0, '2025-3-11', 'Customer', 'Created');

INSERT INTO Projects(Id, Title, Budget, Duration, [Status], CategoryId, EmployerId) VALUES
(newid(), 'Project ' + LEFT(NEWID(), 8) , ABS(CHECKSUM(NEWID())) % 10000 + 1000, ABS(CHECKSUM(NEWID())) % 365 + 1, 'Created',(SELECT TOP 1 Id FROM Categories ORDER BY NEWID()),(SELECT TOP 1 Id FROM Accounts WHERE [Role] = 'Customer' AND Email != 'johnnypham14112003@gmail.com' ORDER BY NEWID())),
(newid(), 'Project ' + LEFT(NEWID(), 8) , ABS(CHECKSUM(NEWID())) % 10000 + 1000, ABS(CHECKSUM(NEWID())) % 365 + 1, 'Created',(SELECT TOP 1 Id FROM Categories ORDER BY NEWID()),(SELECT TOP 1 Id FROM Accounts WHERE [Role] = 'Customer' AND Email != 'johnnypham14112003@gmail.com' ORDER BY NEWID())),
(newid(), 'Project ' + LEFT(NEWID(), 8) , ABS(CHECKSUM(NEWID())) % 10000 + 1000, ABS(CHECKSUM(NEWID())) % 365 + 1, 'Created',(SELECT TOP 1 Id FROM Categories ORDER BY NEWID()),(SELECT TOP 1 Id FROM Accounts WHERE [Role] = 'Customer' AND Email != 'johnnypham14112003@gmail.com' ORDER BY NEWID())),
(newid(), 'Project ' + LEFT(NEWID(), 8) , ABS(CHECKSUM(NEWID())) % 10000 + 1000, ABS(CHECKSUM(NEWID())) % 365 + 1, 'Created',(SELECT TOP 1 Id FROM Categories ORDER BY NEWID()),(SELECT TOP 1 Id FROM Accounts WHERE [Role] = 'Customer' AND Email != 'johnnypham14112003@gmail.com' ORDER BY NEWID())),
(newid(), 'Project ' + LEFT(NEWID(), 8) , ABS(CHECKSUM(NEWID())) % 10000 + 1000, ABS(CHECKSUM(NEWID())) % 365 + 1, 'Created',(SELECT TOP 1 Id FROM Categories ORDER BY NEWID()),(SELECT TOP 1 Id FROM Accounts WHERE [Role] = 'Customer' AND Email != 'johnnypham14112003@gmail.com' ORDER BY NEWID())),
(newid(), 'Project ' + LEFT(NEWID(), 8) , ABS(CHECKSUM(NEWID())) % 10000 + 1000, ABS(CHECKSUM(NEWID())) % 365 + 1, 'Created',(SELECT TOP 1 Id FROM Categories ORDER BY NEWID()),(SELECT TOP 1 Id FROM Accounts WHERE [Role] = 'Customer' AND Email != 'johnnypham14112003@gmail.com' ORDER BY NEWID())),
(newid(), 'Project ' + LEFT(NEWID(), 8) , ABS(CHECKSUM(NEWID())) % 10000 + 1000, ABS(CHECKSUM(NEWID())) % 365 + 1, 'Created',(SELECT TOP 1 Id FROM Categories ORDER BY NEWID()),(SELECT TOP 1 Id FROM Accounts WHERE [Role] = 'Customer' AND Email != 'johnnypham14112003@gmail.com' ORDER BY NEWID())),
(newid(), 'Project ' + LEFT(NEWID(), 8) , ABS(CHECKSUM(NEWID())) % 10000 + 1000, ABS(CHECKSUM(NEWID())) % 365 + 1, 'Created',(SELECT TOP 1 Id FROM Categories ORDER BY NEWID()),(SELECT TOP 1 Id FROM Accounts WHERE [Role] = 'Customer' AND Email != 'johnnypham14112003@gmail.com' ORDER BY NEWID())),
(newid(), 'Project ' + LEFT(NEWID(), 8) , ABS(CHECKSUM(NEWID())) % 10000 + 1000, ABS(CHECKSUM(NEWID())) % 365 + 1, 'Created',(SELECT TOP 1 Id FROM Categories ORDER BY NEWID()),(SELECT TOP 1 Id FROM Accounts WHERE [Role] = 'Customer' AND Email != 'johnnypham14112003@gmail.com' ORDER BY NEWID())),
(newid(), 'Project ' + LEFT(NEWID(), 8) , ABS(CHECKSUM(NEWID())) % 10000 + 1000, ABS(CHECKSUM(NEWID())) % 365 + 1, 'Created',(SELECT TOP 1 Id FROM Categories ORDER BY NEWID()),(SELECT TOP 1 Id FROM Accounts WHERE [Role] = 'Customer' AND Email != 'johnnypham14112003@gmail.com' ORDER BY NEWID())),
(newid(), 'Project ' + LEFT(NEWID(), 8) , ABS(CHECKSUM(NEWID())) % 10000 + 1000, ABS(CHECKSUM(NEWID())) % 365 + 1, 'Created',(SELECT TOP 1 Id FROM Categories ORDER BY NEWID()),(SELECT TOP 1 Id FROM Accounts WHERE [Role] = 'Customer' AND Email != 'johnnypham14112003@gmail.com' ORDER BY NEWID())),
(newid(), 'Project ' + LEFT(NEWID(), 8) , ABS(CHECKSUM(NEWID())) % 10000 + 1000, ABS(CHECKSUM(NEWID())) % 365 + 1, 'Created',(SELECT TOP 1 Id FROM Categories ORDER BY NEWID()),(SELECT TOP 1 Id FROM Accounts WHERE [Role] = 'Customer' AND Email != 'johnnypham14112003@gmail.com' ORDER BY NEWID())),
(newid(), 'Project ' + LEFT(NEWID(), 8) , ABS(CHECKSUM(NEWID())) % 10000 + 1000, ABS(CHECKSUM(NEWID())) % 365 + 1, 'Created',(SELECT TOP 1 Id FROM Categories ORDER BY NEWID()),(SELECT TOP 1 Id FROM Accounts WHERE [Role] = 'Customer' AND Email != 'johnnypham14112003@gmail.com' ORDER BY NEWID())),
(newid(), 'Project ' + LEFT(NEWID(), 8) , ABS(CHECKSUM(NEWID())) % 10000 + 1000, ABS(CHECKSUM(NEWID())) % 365 + 1, 'Created',(SELECT TOP 1 Id FROM Categories ORDER BY NEWID()),(SELECT TOP 1 Id FROM Accounts WHERE [Role] = 'Customer' AND Email != 'johnnypham14112003@gmail.com' ORDER BY NEWID())),
(newid(), 'Project ' + LEFT(NEWID(), 8) , ABS(CHECKSUM(NEWID())) % 10000 + 1000, ABS(CHECKSUM(NEWID())) % 365 + 1, 'Created',(SELECT TOP 1 Id FROM Categories ORDER BY NEWID()),(SELECT TOP 1 Id FROM Accounts WHERE [Role] = 'Customer' AND Email != 'johnnypham14112003@gmail.com' ORDER BY NEWID())),
(newid(), 'Project ' + LEFT(NEWID(), 8) , ABS(CHECKSUM(NEWID())) % 10000 + 1000, ABS(CHECKSUM(NEWID())) % 365 + 1, 'Created',(SELECT TOP 1 Id FROM Categories ORDER BY NEWID()),(SELECT TOP 1 Id FROM Accounts WHERE [Role] = 'Customer' AND Email != 'johnnypham14112003@gmail.com' ORDER BY NEWID())),
(newid(), 'Project ' + LEFT(NEWID(), 8) , ABS(CHECKSUM(NEWID())) % 10000 + 1000, ABS(CHECKSUM(NEWID())) % 365 + 1, 'Created',(SELECT TOP 1 Id FROM Categories ORDER BY NEWID()),(SELECT TOP 1 Id FROM Accounts WHERE [Role] = 'Customer' AND Email != 'johnnypham14112003@gmail.com' ORDER BY NEWID())),
(newid(), 'Project ' + LEFT(NEWID(), 8) , ABS(CHECKSUM(NEWID())) % 10000 + 1000, ABS(CHECKSUM(NEWID())) % 365 + 1, 'Created',(SELECT TOP 1 Id FROM Categories ORDER BY NEWID()),(SELECT TOP 1 Id FROM Accounts WHERE [Role] = 'Customer' AND Email != 'johnnypham14112003@gmail.com' ORDER BY NEWID())),
(newid(), 'Project ' + LEFT(NEWID(), 8) , ABS(CHECKSUM(NEWID())) % 10000 + 1000, ABS(CHECKSUM(NEWID())) % 365 + 1, 'Created',(SELECT TOP 1 Id FROM Categories ORDER BY NEWID()),(SELECT TOP 1 Id FROM Accounts WHERE [Role] = 'Customer' AND Email != 'johnnypham14112003@gmail.com' ORDER BY NEWID())),
(newid(), 'Project ' + LEFT(NEWID(), 8) , ABS(CHECKSUM(NEWID())) % 10000 + 1000, ABS(CHECKSUM(NEWID())) % 365 + 1, 'Created',(SELECT TOP 1 Id FROM Categories ORDER BY NEWID()),(SELECT TOP 1 Id FROM Accounts WHERE [Role] = 'Customer' AND Email != 'johnnypham14112003@gmail.com' ORDER BY NEWID())),
(newid(), 'Project ' + LEFT(NEWID(), 8) , ABS(CHECKSUM(NEWID())) % 10000 + 1000, ABS(CHECKSUM(NEWID())) % 365 + 1, 'Created',(SELECT TOP 1 Id FROM Categories ORDER BY NEWID()),(SELECT TOP 1 Id FROM Accounts WHERE [Role] = 'Customer' AND Email != 'johnnypham14112003@gmail.com' ORDER BY NEWID())),
(newid(), 'Project ' + LEFT(NEWID(), 8) , ABS(CHECKSUM(NEWID())) % 10000 + 1000, ABS(CHECKSUM(NEWID())) % 365 + 1, 'Created',(SELECT TOP 1 Id FROM Categories ORDER BY NEWID()),(SELECT TOP 1 Id FROM Accounts WHERE [Role] = 'Customer' AND Email != 'johnnypham14112003@gmail.com' ORDER BY NEWID())),
(newid(), 'Project ' + LEFT(NEWID(), 8) , ABS(CHECKSUM(NEWID())) % 10000 + 1000, ABS(CHECKSUM(NEWID())) % 365 + 1, 'Created',(SELECT TOP 1 Id FROM Categories ORDER BY NEWID()),(SELECT TOP 1 Id FROM Accounts WHERE [Role] = 'Customer' AND Email != 'johnnypham14112003@gmail.com' ORDER BY NEWID())),
(newid(), 'Project ' + LEFT(NEWID(), 8) , ABS(CHECKSUM(NEWID())) % 10000 + 1000, ABS(CHECKSUM(NEWID())) % 365 + 1, 'Created',(SELECT TOP 1 Id FROM Categories ORDER BY NEWID()),(SELECT TOP 1 Id FROM Accounts WHERE [Role] = 'Customer' AND Email != 'johnnypham14112003@gmail.com' ORDER BY NEWID())),
(newid(), 'Project ' + LEFT(NEWID(), 8) , ABS(CHECKSUM(NEWID())) % 10000 + 1000, ABS(CHECKSUM(NEWID())) % 365 + 1, 'Created',(SELECT TOP 1 Id FROM Categories ORDER BY NEWID()),(SELECT TOP 1 Id FROM Accounts WHERE [Role] = 'Customer' AND Email != 'johnnypham14112003@gmail.com' ORDER BY NEWID()));
--