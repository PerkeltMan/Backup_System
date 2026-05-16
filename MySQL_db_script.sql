-- Database: xxxxxxxxxxxx
--

-- --------------------------------------------------------

--
-- Table structure for table `Clients`
--

CREATE TABLE `Clients` (
  `ClientID` int(11) NOT NULL,
  `ClientName` varchar(50) NOT NULL,
  `Description` text NOT NULL,
  `ClientUniqueGUID` char(36) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_czech_ci;

-- --------------------------------------------------------

--
-- Table structure for table `ConfigAssignments`
--

CREATE TABLE `ConfigAssignments` (
  `ConfigAssignmentID` int(11) NOT NULL,
  `ClientID` int(11) DEFAULT NULL CHECK (`ClientID` is not null and `GroupID` is null or `ClientID` is null and `GroupID` is not null),
  `GroupID` int(11) DEFAULT NULL CHECK (`ClientID` is not null and `GroupID` is null or `ClientID` is null and `GroupID` is not null),
  `ConfigID` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_czech_ci;

-- --------------------------------------------------------

--
-- Table structure for table `Configurations`
--

CREATE TABLE `Configurations` (
  `ConfigurationID` int(11) NOT NULL,
  `ConfigName` varchar(50) DEFAULT NULL,
  `Method` varchar(20) DEFAULT NULL CHECK (`Method` in ('Full','Differential','Incremental')),
  `Timing` varchar(15) DEFAULT NULL,
  `PackageSize` tinyint(4) DEFAULT NULL,
  `PackageCount` tinyint(4) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_czech_ci;

-- --------------------------------------------------------

--
-- Table structure for table `GroupClient`
--

CREATE TABLE `GroupClient` (
  `GroupClientID` int(11) NOT NULL,
  `GroupID` int(11) NOT NULL,
  `ClientID` int(11) NOT NULL,
  `Active` tinyint(1) DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_czech_ci;

-- --------------------------------------------------------

--
-- Table structure for table `Groups`
--

CREATE TABLE `Groups` (
  `GroupID` int(11) NOT NULL,
  `GroupName` varchar(50) DEFAULT NULL,
  `Description` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_czech_ci;

-- --------------------------------------------------------

--
-- Table structure for table `Log`
--

CREATE TABLE `Log` (
  `LogID` int(11) NOT NULL,
  `ConfigAssignmentID` int(11) NOT NULL,
  `StartTime` datetime DEFAULT NULL,
  `Succesfull` tinyint(1) DEFAULT 1,
  `ErrorMessage` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_czech_ci;

-- --------------------------------------------------------

--
-- Table structure for table `Paths`
--

CREATE TABLE `Paths` (
  `PathID` int(11) NOT NULL,
  `PathType` varchar(6) DEFAULT NULL CHECK (`PathType` in ('Source','Target')),
  `Path` varchar(500) DEFAULT NULL,
  `ConfigID` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_czech_ci;

-- --------------------------------------------------------

--
-- Table structure for table `Users`
--

CREATE TABLE `Users` (
  `UserID` int(11) NOT NULL,
  `Username` varchar(50) NOT NULL,
  `PasswordHash` varchar(512) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_czech_ci;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `Clients`
--
ALTER TABLE `Clients`
  ADD PRIMARY KEY (`ClientID`),
  ADD UNIQUE KEY `ClientUniqueGUID` (`ClientUniqueGUID`);

--
-- Indexes for table `ConfigAssignments`
--
ALTER TABLE `ConfigAssignments`
  ADD PRIMARY KEY (`ConfigAssignmentID`),
  ADD UNIQUE KEY `ClientID` (`ClientID`,`ConfigID`),
  ADD UNIQUE KEY `GroupID` (`GroupID`,`ConfigID`),
  ADD KEY `fk_Config` (`ConfigID`);

--
-- Indexes for table `Configurations`
--
ALTER TABLE `Configurations`
  ADD PRIMARY KEY (`ConfigurationID`);

--
-- Indexes for table `GroupClient`
--
ALTER TABLE `GroupClient`
  ADD PRIMARY KEY (`GroupClientID`),
  ADD KEY `fk_GroupsAndClientsGroup` (`GroupID`),
  ADD KEY `fk_GroupsAndClientsClient` (`ClientID`);

--
-- Indexes for table `Groups`
--
ALTER TABLE `Groups`
  ADD PRIMARY KEY (`GroupID`);

--
-- Indexes for table `Log`
--
ALTER TABLE `Log`
  ADD PRIMARY KEY (`LogID`),
  ADD KEY `fk_LogConfigAssignment` (`ConfigAssignmentID`);

--
-- Indexes for table `Paths`
--
ALTER TABLE `Paths`
  ADD PRIMARY KEY (`PathID`),
  ADD KEY `fk_PathConfig` (`ConfigID`);

--
-- Indexes for table `Users`
--
ALTER TABLE `Users`
  ADD PRIMARY KEY (`UserID`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `Clients`
--
ALTER TABLE `Clients`
  MODIFY `ClientID` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `ConfigAssignments`
--
ALTER TABLE `ConfigAssignments`
  MODIFY `ConfigAssignmentID` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `Configurations`
--
ALTER TABLE `Configurations`
  MODIFY `ConfigurationID` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `GroupClient`
--
ALTER TABLE `GroupClient`
  MODIFY `GroupClientID` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `Groups`
--
ALTER TABLE `Groups`
  MODIFY `GroupID` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `Log`
--
ALTER TABLE `Log`
  MODIFY `LogID` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `Paths`
--
ALTER TABLE `Paths`
  MODIFY `PathID` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `Users`
--
ALTER TABLE `Users`
  MODIFY `UserID` int(11) NOT NULL AUTO_INCREMENT;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `ConfigAssignments`
--
ALTER TABLE `ConfigAssignments`
  ADD CONSTRAINT `fk_Config` FOREIGN KEY (`ConfigID`) REFERENCES `Configurations` (`ConfigurationID`),
  ADD CONSTRAINT `fk_ConfigAssignmentGroup` FOREIGN KEY (`GroupID`) REFERENCES `Groups` (`GroupID`),
  ADD CONSTRAINT `fk_ConfigAssignmentsClient` FOREIGN KEY (`ClientID`) REFERENCES `Clients` (`ClientID`);

--
-- Constraints for table `GroupClient`
--
ALTER TABLE `GroupClient`
  ADD CONSTRAINT `fk_GroupsAndClientsClient` FOREIGN KEY (`ClientID`) REFERENCES `Clients` (`ClientID`),
  ADD CONSTRAINT `fk_GroupsAndClientsGroup` FOREIGN KEY (`GroupID`) REFERENCES `Groups` (`GroupID`);

--
-- Constraints for table `Log`
--
ALTER TABLE `Log`
  ADD CONSTRAINT `fk_LogConfigAssignment` FOREIGN KEY (`ConfigAssignmentID`) REFERENCES `ConfigAssignments` (`ConfigAssignmentID`);

--
-- Constraints for table `Paths`
--
ALTER TABLE `Paths`
  ADD CONSTRAINT `fk_PathConfig` FOREIGN KEY (`ConfigID`) REFERENCES `Configurations` (`ConfigurationID`);
COMMIT;
