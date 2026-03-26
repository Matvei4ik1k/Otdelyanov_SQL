USE [master]
GO
CREATE DATABASE [OfficeAssetManagement] 
GO
USE [OfficeAssetManagement]
GO
/****** Object:  Table [dbo].[AssetCategories]    Script Date: 29.01.2026 10:35:18 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[AssetCategories](
	[CategoryID] [int] IDENTITY(1,1) NOT NULL,
	[CategoryName] [nvarchar](50) NOT NULL,
 CONSTRAINT [PK__AssetCat__19093A2B1A722902] PRIMARY KEY CLUSTERED 
(
	[CategoryID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Assets]    Script Date: 29.01.2026 10:35:18 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Assets](
	[AssetID] [int] IDENTITY(1,1) NOT NULL,
	[AssetName] [nvarchar](100) NOT NULL,
	[CategoryID] [int] NOT NULL,
	[SerialNumber] [nvarchar](50) NOT NULL,
	[PurchaseDate] [date] NOT NULL,
	[Cost] [decimal](10, 2) NOT NULL,
	[Status] [nvarchar](20) NOT NULL,
	[AssignedTo] [int] NOT NULL,
	[DepartmentID] [int] NOT NULL,
 CONSTRAINT [PK__Assets__434923725E357365] PRIMARY KEY CLUSTERED 
(
	[AssetID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[AssetTransfers]    Script Date: 29.01.2026 10:35:18 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[AssetTransfers](
	[TransferID] [int] IDENTITY(1,1) NOT NULL,
	[AssetID] [int] NOT NULL,
	[FromDepartmentID] [int] NOT NULL,
	[ToDepartmentID] [int] NOT NULL,
	[TransferDate] [datetime] NOT NULL,
	[TransferredBy] [int] NOT NULL,
 CONSTRAINT [PK__AssetTra__95490171863A774B] PRIMARY KEY CLUSTERED 
(
	[TransferID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Departments]    Script Date: 29.01.2026 10:35:18 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Departments](
	[DepartmentID] [int] IDENTITY(1,1) NOT NULL,
	[DepartmentName] [nvarchar](100) NOT NULL,
 CONSTRAINT [PK__Departme__B2079BCD469FBAAC] PRIMARY KEY CLUSTERED 
(
	[DepartmentID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Employees]    Script Date: 29.01.2026 10:35:18 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Employees](
	[EmployeeID] [int] IDENTITY(1,1) NOT NULL,
	[FirstName] [nvarchar](50) NOT NULL,
	[LastName] [nvarchar](50) NOT NULL,
	[PositionID] [int] NOT NULL,
	[DepartmentID] [int] NOT NULL,
	[HireDate] [date] NOT NULL,
 CONSTRAINT [PK__Employee__7AD04FF19A73E86C] PRIMARY KEY CLUSTERED 
(
	[EmployeeID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Positions]    Script Date: 29.01.2026 10:35:18 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Positions](
	[PositionID] [int] IDENTITY(1,1) NOT NULL,
	[PositionName] [nvarchar](50) NOT NULL,
 CONSTRAINT [PK__Position__60BB9A5954EA2B5E] PRIMARY KEY CLUSTERED 
(
	[PositionID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
SET IDENTITY_INSERT [dbo].[AssetCategories] ON 
GO
INSERT [dbo].[AssetCategories] ([CategoryID], [CategoryName]) VALUES (1, N'Компьютеры')
GO
INSERT [dbo].[AssetCategories] ([CategoryID], [CategoryName]) VALUES (2, N'Принтеры')
GO
INSERT [dbo].[AssetCategories] ([CategoryID], [CategoryName]) VALUES (3, N'Мебель')
GO
INSERT [dbo].[AssetCategories] ([CategoryID], [CategoryName]) VALUES (4, N'Сетевое оборудование')
GO
INSERT [dbo].[AssetCategories] ([CategoryID], [CategoryName]) VALUES (5, N'Телефоны')
GO
SET IDENTITY_INSERT [dbo].[AssetCategories] OFF
GO
SET IDENTITY_INSERT [dbo].[Assets] ON 
GO
INSERT [dbo].[Assets] ([AssetID], [AssetName], [CategoryID], [SerialNumber], [PurchaseDate], [Cost], [Status], [AssignedTo], [DepartmentID]) VALUES (1, N'Dell Inspiron 15', 1, N'SN123456', CAST(N'2025-12-11' AS Date), CAST(700.00 AS Decimal(10, 2)), N'В эксплуатации', 1, 1)
GO
INSERT [dbo].[Assets] ([AssetID], [AssetName], [CategoryID], [SerialNumber], [PurchaseDate], [Cost], [Status], [AssignedTo], [DepartmentID]) VALUES (2, N'HP LaserJet P1102', 2, N'SN654321', CAST(N'2025-11-10' AS Date), CAST(150.00 AS Decimal(10, 2)), N'В эксплуатации', 1, 2)
GO
INSERT [dbo].[Assets] ([AssetID], [AssetName], [CategoryID], [SerialNumber], [PurchaseDate], [Cost], [Status], [AssignedTo], [DepartmentID]) VALUES (3, N'Офисный стол', 3, N'SN789012', CAST(N'2025-10-09' AS Date), CAST(200.00 AS Decimal(10, 2)), N'В эксплуатации', 4, 4)
GO
INSERT [dbo].[Assets] ([AssetID], [AssetName], [CategoryID], [SerialNumber], [PurchaseDate], [Cost], [Status], [AssignedTo], [DepartmentID]) VALUES (4, N'Сетевой коммутатор', 4, N'SN345678', CAST(N'2026-09-08' AS Date), CAST(300.00 AS Decimal(10, 2)), N'В эксплуатации', 3, 1)
GO
INSERT [dbo].[Assets] ([AssetID], [AssetName], [CategoryID], [SerialNumber], [PurchaseDate], [Cost], [Status], [AssignedTo], [DepartmentID]) VALUES (5, N'Мобильный телефон Samsung', 5, N'SN987654', CAST(N'2026-08-07' AS Date), CAST(400.00 AS Decimal(10, 2)), N'В эксплуатации', 2, 2)
GO
SET IDENTITY_INSERT [dbo].[Assets] OFF
GO
SET IDENTITY_INSERT [dbo].[AssetTransfers] ON 
GO
INSERT [dbo].[AssetTransfers] ([TransferID], [AssetID], [FromDepartmentID], [ToDepartmentID], [TransferDate], [TransferredBy]) VALUES (1, 1, 4, 1, CAST(N'2026-11-01T00:00:00.000' AS DateTime), 3)
GO
INSERT [dbo].[AssetTransfers] ([TransferID], [AssetID], [FromDepartmentID], [ToDepartmentID], [TransferDate], [TransferredBy]) VALUES (2, 3, 4, 4, CAST(N'2026-12-02T00:00:00.000' AS DateTime), 4)
GO
INSERT [dbo].[AssetTransfers] ([TransferID], [AssetID], [FromDepartmentID], [ToDepartmentID], [TransferDate], [TransferredBy]) VALUES (3, 5, 2, 1, CAST(N'2025-11-03T00:00:00.000' AS DateTime), 2)
GO
SET IDENTITY_INSERT [dbo].[AssetTransfers] OFF
GO
SET IDENTITY_INSERT [dbo].[Departments] ON 
GO
INSERT [dbo].[Departments] ([DepartmentID], [DepartmentName]) VALUES (1, N'ИТ-отдел')
GO
INSERT [dbo].[Departments] ([DepartmentID], [DepartmentName]) VALUES (2, N'Финансовый отдел')
GO
INSERT [dbo].[Departments] ([DepartmentID], [DepartmentName]) VALUES (3, N'Отдел продаж')
GO
INSERT [dbo].[Departments] ([DepartmentID], [DepartmentName]) VALUES (4, N'Административный отдел')
GO
INSERT [dbo].[Departments] ([DepartmentID], [DepartmentName]) VALUES (5, N'Обслуживание')
GO
SET IDENTITY_INSERT [dbo].[Departments] OFF
GO
SET IDENTITY_INSERT [dbo].[Employees] ON 
GO
INSERT [dbo].[Employees] ([EmployeeID], [FirstName], [LastName], [PositionID], [DepartmentID], [HireDate]) VALUES (1, N'Иван', N'Иванов', 1, 1, CAST(N'2025-12-11' AS Date))
GO
INSERT [dbo].[Employees] ([EmployeeID], [FirstName], [LastName], [PositionID], [DepartmentID], [HireDate]) VALUES (2, N'Мария', N'Петрова', 2, 2, CAST(N'2025-11-10' AS Date))
GO
INSERT [dbo].[Employees] ([EmployeeID], [FirstName], [LastName], [PositionID], [DepartmentID], [HireDate]) VALUES (3, N'Алексей', N'Смирнов', 3, 3, CAST(N'2026-10-09' AS Date))
GO
INSERT [dbo].[Employees] ([EmployeeID], [FirstName], [LastName], [PositionID], [DepartmentID], [HireDate]) VALUES (4, N'Ольга', N'Кузнецова', 4, 4, CAST(N'2026-09-08' AS Date))
GO
INSERT [dbo].[Employees] ([EmployeeID], [FirstName], [LastName], [PositionID], [DepartmentID], [HireDate]) VALUES (5, N'Дмитрий', N'Лебедев', 5, 5, CAST(N'2025-08-07' AS Date))
GO
SET IDENTITY_INSERT [dbo].[Employees] OFF
GO
SET IDENTITY_INSERT [dbo].[Positions] ON 
GO
INSERT [dbo].[Positions] ([PositionID], [PositionName]) VALUES (1, N'Инженер')
GO
INSERT [dbo].[Positions] ([PositionID], [PositionName]) VALUES (2, N'Бухгалтер')
GO
INSERT [dbo].[Positions] ([PositionID], [PositionName]) VALUES (3, N'Менеджер')
GO
INSERT [dbo].[Positions] ([PositionID], [PositionName]) VALUES (4, N'Администратор')
GO
INSERT [dbo].[Positions] ([PositionID], [PositionName]) VALUES (5, N'Техник')
GO
SET IDENTITY_INSERT [dbo].[Positions] OFF
GO
ALTER TABLE [dbo].[Assets]  WITH CHECK ADD  CONSTRAINT [FK__Assets__Assigned__4222D4EF] FOREIGN KEY([AssignedTo])
REFERENCES [dbo].[Employees] ([EmployeeID])
GO
ALTER TABLE [dbo].[Assets] CHECK CONSTRAINT [FK__Assets__Assigned__4222D4EF]
GO
ALTER TABLE [dbo].[Assets]  WITH CHECK ADD  CONSTRAINT [FK__Assets__Category__412EB0B6] FOREIGN KEY([CategoryID])
REFERENCES [dbo].[AssetCategories] ([CategoryID])
GO
ALTER TABLE [dbo].[Assets] CHECK CONSTRAINT [FK__Assets__Category__412EB0B6]
GO
ALTER TABLE [dbo].[Assets]  WITH CHECK ADD  CONSTRAINT [FK__Assets__Departme__4316F928] FOREIGN KEY([DepartmentID])
REFERENCES [dbo].[Departments] ([DepartmentID])
GO
ALTER TABLE [dbo].[Assets] CHECK CONSTRAINT [FK__Assets__Departme__4316F928]
GO
ALTER TABLE [dbo].[AssetTransfers]  WITH CHECK ADD  CONSTRAINT [FK__AssetTran__Asset__45F365D3] FOREIGN KEY([AssetID])
REFERENCES [dbo].[Assets] ([AssetID])
GO
ALTER TABLE [dbo].[AssetTransfers] CHECK CONSTRAINT [FK__AssetTran__Asset__45F365D3]
GO
ALTER TABLE [dbo].[AssetTransfers]  WITH CHECK ADD  CONSTRAINT [FK__AssetTran__FromD__46E78A0C] FOREIGN KEY([FromDepartmentID])
REFERENCES [dbo].[Departments] ([DepartmentID])
GO
ALTER TABLE [dbo].[AssetTransfers] CHECK CONSTRAINT [FK__AssetTran__FromD__46E78A0C]
GO
ALTER TABLE [dbo].[AssetTransfers]  WITH CHECK ADD  CONSTRAINT [FK__AssetTran__ToDep__47DBAE45] FOREIGN KEY([ToDepartmentID])
REFERENCES [dbo].[Departments] ([DepartmentID])
GO
ALTER TABLE [dbo].[AssetTransfers] CHECK CONSTRAINT [FK__AssetTran__ToDep__47DBAE45]
GO
ALTER TABLE [dbo].[AssetTransfers]  WITH CHECK ADD  CONSTRAINT [FK__AssetTran__Trans__48CFD27E] FOREIGN KEY([TransferredBy])
REFERENCES [dbo].[Employees] ([EmployeeID])
GO
ALTER TABLE [dbo].[AssetTransfers] CHECK CONSTRAINT [FK__AssetTran__Trans__48CFD27E]
GO
ALTER TABLE [dbo].[Employees]  WITH CHECK ADD  CONSTRAINT [FK__Employees__Depar__3C69FB99] FOREIGN KEY([DepartmentID])
REFERENCES [dbo].[Departments] ([DepartmentID])
GO
ALTER TABLE [dbo].[Employees] CHECK CONSTRAINT [FK__Employees__Depar__3C69FB99]
GO
ALTER TABLE [dbo].[Employees]  WITH CHECK ADD  CONSTRAINT [FK__Employees__Posit__3B75D760] FOREIGN KEY([PositionID])
REFERENCES [dbo].[Positions] ([PositionID])
GO
ALTER TABLE [dbo].[Employees] CHECK CONSTRAINT [FK__Employees__Posit__3B75D760]
GO
USE [master]
GO
ALTER DATABASE [OfficeAssetManagement] SET  READ_WRITE 
GO
