-- ScholarGrid Campus Reference Database (SQLite Dump)
-- Total Records: 1047 across 9 BCNF Tables + 4 Views + 5 Indexes + 1 Trigger

BEGIN TRANSACTION;
CREATE TABLE classrooms (
    room_id VARCHAR(15) PRIMARY KEY NOT NULL,
    building VARCHAR(60) NOT NULL,
    room_number INTEGER NOT NULL,
    capacity INTEGER NOT NULL CHECK (capacity > 0),
    room_type VARCHAR(40) NOT NULL
);
INSERT INTO "classrooms" VALUES('LH-101','Turing Computing Block',101,75,'Interactive Lecture Hall');
INSERT INTO "classrooms" VALUES('LH-102','Turing Computing Block',102,75,'Interactive Lecture Hall');
INSERT INTO "classrooms" VALUES('DB-LAB1','Turing Computing Block',204,42,'Relational & NoSQL Lab');
INSERT INTO "classrooms" VALUES('SYS-LAB','Turing Computing Block',206,42,'OS & Kernel Lab');
INSERT INTO "classrooms" VALUES('LH-201','Maxwell Circuit Wing',201,68,'Smart Classroom');
INSERT INTO "classrooms" VALUES('VLSI-01','Maxwell Circuit Wing',212,36,'Chip Design Lab');
INSERT INTO "classrooms" VALUES('AI-POD1','Shannon Analytics Pavilion',301,84,'Data Science Arena');
INSERT INTO "classrooms" VALUES('GPU-LAB','Shannon Analytics Pavilion',308,38,'HPC & Neural Lab');
INSERT INTO "classrooms" VALUES('LH-401','Watt Dynamics Hall',104,60,'CAD & Modeling Hall');
INSERT INTO "classrooms" VALUES('THM-LAB','Watt Dynamics Hall',115,32,'Thermal Fluids Lab');
INSERT INTO "classrooms" VALUES('LH-501','Visvesvaraya Block',106,65,'Structural Hall');
INSERT INTO "classrooms" VALUES('GEO-LAB','Visvesvaraya Block',114,30,'Soil & Geo Lab');
INSERT INTO "classrooms" VALUES('LH-601','Mechatronics Foundry',201,56,'Control Systems Room');
INSERT INTO "classrooms" VALUES('ROS-LAB','Mechatronics Foundry',209,34,'Autonomous Robotics Lab');
INSERT INTO "classrooms" VALUES('LH-701','Mendel BioSciences Wing',103,52,'Bio Seminar Room');
INSERT INTO "classrooms" VALUES('GEN-LAB','Mendel BioSciences Wing',111,28,'Sequencing Lab');
INSERT INTO "classrooms" VALUES('ST-801','Corbusier Design Studio',101,48,'Architecture Studio I');
INSERT INTO "classrooms" VALUES('ST-802','Corbusier Design Studio',203,48,'Spatial Planning Studio');
INSERT INTO "classrooms" VALUES('AUD-01','Central Convention Hall',100,320,'Main Auditorium');
INSERT INTO "classrooms" VALUES('SEM-02','Knowledge Resource Center',304,110,'Research Seminar Hall');
CREATE TABLE courses (
    course_code VARCHAR(15) PRIMARY KEY NOT NULL,
    title VARCHAR(100) NOT NULL,
    dept_id INTEGER NOT NULL,
    credits INTEGER NOT NULL CHECK (credits BETWEEN 1 AND 5),
    recommended_sem INTEGER NOT NULL CHECK (recommended_sem BETWEEN 1 AND 8),
    FOREIGN KEY (dept_id) REFERENCES departments(dept_id) ON UPDATE CASCADE
);
INSERT INTO "courses" VALUES('26ECSC101','Data Structures & Algorithms',1,4,2);
INSERT INTO "courses" VALUES('26ECSC102','Discrete Mathematical Structures',1,4,2);
INSERT INTO "courses" VALUES('26ECSC201','Database Management System',1,4,3);
INSERT INTO "courses" VALUES('26ECSC202','Operating Systems Principles',1,4,3);
INSERT INTO "courses" VALUES('26ECSC301','Computer Networks & Protocols',1,3,5);
INSERT INTO "courses" VALUES('26ECSC401','Distributed Database Systems',1,4,7);
INSERT INTO "courses" VALUES('26EECE101','Digital Logic Design',2,4,2);
INSERT INTO "courses" VALUES('26EECE102','Signals & Systems',2,4,3);
INSERT INTO "courses" VALUES('26EECE201','Microcontrollers & Embedded IoT',2,4,4);
INSERT INTO "courses" VALUES('26EECE202','Analog Communication Systems',2,3,4);
INSERT INTO "courses" VALUES('26EECE301','CMOS VLSI Design',2,4,6);
INSERT INTO "courses" VALUES('26EECE401','Wireless 5G Networks',2,3,7);
INSERT INTO "courses" VALUES('26EADS101','Linear Algebra for Data Science',3,4,2);
INSERT INTO "courses" VALUES('26EADS102','Probability & Statistical Inference',3,4,3);
INSERT INTO "courses" VALUES('26EADS201','Machine Learning Foundations',3,4,4);
INSERT INTO "courses" VALUES('26EADS202','Data Mining & Warehousing',3,3,5);
INSERT INTO "courses" VALUES('26EADS301','Deep Learning Architectures',3,4,6);
INSERT INTO "courses" VALUES('26EADS401','Big Data & NoSQL Analytics',3,4,7);
INSERT INTO "courses" VALUES('26EMEC101','Engineering Mechanics',4,4,2);
INSERT INTO "courses" VALUES('26EMEC102','Engineering Thermodynamics',4,4,3);
INSERT INTO "courses" VALUES('26EMEC201','Fluid Mechanics & Machinery',4,4,4);
INSERT INTO "courses" VALUES('26EMEC202','Kinematics of Machines',4,3,4);
INSERT INTO "courses" VALUES('26EMEC301','Finite Element Analysis',4,4,6);
INSERT INTO "courses" VALUES('26EMEC401','Additive Manufacturing Systems',4,3,7);
INSERT INTO "courses" VALUES('26ECIV101','Strength of Materials',5,4,2);
INSERT INTO "courses" VALUES('26ECIV102','Surveying & Geomatics',5,3,3);
INSERT INTO "courses" VALUES('26ECIV201','Structural Analysis',5,4,4);
INSERT INTO "courses" VALUES('26ECIV202','Geotechnical Engineering',5,4,5);
INSERT INTO "courses" VALUES('26ECIV301','Transportation Planning',5,3,6);
INSERT INTO "courses" VALUES('26ECIV401','Smart Urban Infrastructure',5,3,7);
INSERT INTO "courses" VALUES('26EROB101','Sensors & Actuators',6,4,2);
INSERT INTO "courses" VALUES('26EROB102','Control Systems Engineering',6,4,3);
INSERT INTO "courses" VALUES('26EROB201','Robot Kinematics & Dynamics',6,4,4);
INSERT INTO "courses" VALUES('26EROB202','Embedded ROS Programming',6,4,5);
INSERT INTO "courses" VALUES('26EROB301','Autonomous Perception & SLAM',6,4,6);
INSERT INTO "courses" VALUES('26EROB401','Human-Robot Interaction',6,3,7);
INSERT INTO "courses" VALUES('26EBIO101','Cell Biology & Genetics',7,4,2);
INSERT INTO "courses" VALUES('26EBIO102','Biochemistry & Metabolism',7,4,3);
INSERT INTO "courses" VALUES('26EBIO201','Molecular Biology Techniques',7,4,4);
INSERT INTO "courses" VALUES('26EBIO202','Bioinformatics & Genomics',7,4,5);
INSERT INTO "courses" VALUES('26EBIO301','Bioprocess Engineering',7,3,6);
INSERT INTO "courses" VALUES('26EBIO401','Computational Systems Biology',7,4,7);
INSERT INTO "courses" VALUES('26EARC101','Architectural Design Studio I',8,4,2);
INSERT INTO "courses" VALUES('26EARC102','History of Built Environment',8,3,3);
INSERT INTO "courses" VALUES('26EARC201','Building Construction & Materials',8,4,4);
INSERT INTO "courses" VALUES('26EARC202','Climatology & Green Buildings',8,3,5);
INSERT INTO "courses" VALUES('26EARC301','Urban Design & Spatial Planning',8,4,6);
INSERT INTO "courses" VALUES('26EARC401','Parametric Architectural Systems',8,4,7);
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY NOT NULL,
    dept_code VARCHAR(10) UNIQUE NOT NULL,
    dept_name VARCHAR(80) NOT NULL,
    building VARCHAR(60) NOT NULL,
    annual_budget INTEGER NOT NULL CHECK (annual_budget > 0),
    established_year INTEGER NOT NULL CHECK (established_year >= 1947)
);
INSERT INTO "departments" VALUES(1,'CSE','Computer Science & Engineering','Turing Computing Block',4800000,1986);
INSERT INTO "departments" VALUES(2,'ECE','Electronics & Communication','Maxwell Circuit Wing',3950000,1984);
INSERT INTO "departments" VALUES(3,'AIDS','AI & Data Science','Shannon Analytics Pavilion',4550000,2021);
INSERT INTO "departments" VALUES(4,'MECH','Mechanical Engineering','Watt Dynamics Hall',3550000,1968);
INSERT INTO "departments" VALUES(5,'CIVIL','Civil & Environmental Engg','Visvesvaraya Block',3150000,1962);
INSERT INTO "departments" VALUES(6,'ROBO','Robotics & Autonomous Systems','Mechatronics Foundry',4100000,2020);
INSERT INTO "departments" VALUES(7,'BIOT','Biotechnology & Genomics','Mendel BioSciences Wing',3250000,2005);
INSERT INTO "departments" VALUES(8,'ARCH','Architecture & Urban Design','Corbusier Design Studio',2900000,1996);
CREATE TABLE enrollments (
    enrollment_id INTEGER PRIMARY KEY NOT NULL,
    student_id INTEGER NOT NULL,
    section_id INTEGER NOT NULL,
    classes_held INTEGER NOT NULL CHECK (classes_held > 0),
    classes_attended INTEGER NOT NULL CHECK (classes_attended >= 0 AND classes_attended <= classes_held),
    isa1 INTEGER NOT NULL CHECK (isa1 BETWEEN 0 AND 20),
    isa2 INTEGER NOT NULL CHECK (isa2 BETWEEN 0 AND 20),
    tw_sl INTEGER NOT NULL CHECK (tw_sl BETWEEN 0 AND 10),
    esa INTEGER NOT NULL CHECK (esa BETWEEN 0 AND 50),
    total_marks INTEGER NOT NULL CHECK (total_marks BETWEEN 0 AND 100),
    grade VARCHAR(2) NOT NULL,
    grade_points INTEGER NOT NULL CHECK (grade_points BETWEEN 0 AND 10),
    status VARCHAR(20) NOT NULL,
    UNIQUE (student_id, section_id),
    FOREIGN KEY (student_id) REFERENCES students(student_id) ON DELETE CASCADE,
    FOREIGN KEY (section_id) REFERENCES sections(section_id) ON DELETE CASCADE
);
INSERT INTO "enrollments" VALUES(1,2001,601,38,37,16,15,6,33,70,'B',8,'Completed');
INSERT INTO "enrollments" VALUES(2,2001,604,40,33,13,13,8,36,70,'B',8,'Completed');
INSERT INTO "enrollments" VALUES(3,2001,635,40,36,14,15,8,42,79,'B',8,'Completed');
INSERT INTO "enrollments" VALUES(4,2002,601,46,36,14,11,7,30,62,'C',7,'Completed');
INSERT INTO "enrollments" VALUES(5,2002,606,46,34,10,11,6,30,57,'D',6,'Completed');
INSERT INTO "enrollments" VALUES(6,2002,657,46,41,15,16,6,37,74,'B',8,'Completed');
INSERT INTO "enrollments" VALUES(7,2003,603,38,34,14,18,9,38,79,'B',8,'Completed');
INSERT INTO "enrollments" VALUES(8,2003,601,38,28,11,15,7,31,64,'C',7,'Completed');
INSERT INTO "enrollments" VALUES(9,2003,620,46,36,13,15,9,39,76,'B',8,'Completed');
INSERT INTO "enrollments" VALUES(10,2004,608,40,35,18,19,9,44,90,'S',10,'Completed');
INSERT INTO "enrollments" VALUES(11,2004,602,38,31,19,17,9,46,91,'S',10,'Completed');
INSERT INTO "enrollments" VALUES(12,2004,601,40,38,18,19,9,37,83,'A',9,'Completed');
INSERT INTO "enrollments" VALUES(13,2005,603,40,39,15,14,8,42,79,'B',8,'Completed');
INSERT INTO "enrollments" VALUES(14,2005,607,44,38,18,18,9,37,82,'A',9,'Completed');
INSERT INTO "enrollments" VALUES(15,2005,621,38,30,11,12,7,37,67,'C',7,'Completed');
INSERT INTO "enrollments" VALUES(16,2006,605,46,45,13,13,8,43,77,'B',8,'Completed');
INSERT INTO "enrollments" VALUES(17,2006,601,40,27,18,17,8,42,85,'A',9,'Completed');
INSERT INTO "enrollments" VALUES(18,2006,636,44,34,14,16,8,33,71,'B',8,'Completed');
INSERT INTO "enrollments" VALUES(19,2007,602,40,30,20,20,10,45,95,'S',10,'Completed');
INSERT INTO "enrollments" VALUES(20,2007,607,38,26,16,16,9,50,91,'S',10,'Completed');
INSERT INTO "enrollments" VALUES(21,2007,610,38,27,16,18,10,43,87,'A',9,'Completed');
INSERT INTO "enrollments" VALUES(22,2008,603,46,43,17,17,9,43,86,'A',9,'Completed');
INSERT INTO "enrollments" VALUES(23,2008,604,46,42,15,15,6,36,72,'B',8,'Completed');
INSERT INTO "enrollments" VALUES(24,2008,653,38,36,18,16,10,46,90,'S',10,'Completed');
INSERT INTO "enrollments" VALUES(25,2009,606,46,40,10,14,7,30,61,'C',7,'Completed');
INSERT INTO "enrollments" VALUES(26,2009,607,38,28,14,15,9,44,82,'A',9,'Completed');
INSERT INTO "enrollments" VALUES(27,2009,616,40,34,17,15,7,34,73,'B',8,'Completed');
INSERT INTO "enrollments" VALUES(28,2010,606,44,38,19,17,8,41,85,'A',9,'Completed');
INSERT INTO "enrollments" VALUES(29,2010,603,44,36,17,15,8,40,80,'A',9,'Completed');
INSERT INTO "enrollments" VALUES(30,2010,657,40,36,20,18,9,50,97,'S',10,'Completed');
INSERT INTO "enrollments" VALUES(31,2011,603,40,38,15,15,8,28,66,'C',7,'Completed');
INSERT INTO "enrollments" VALUES(32,2011,605,46,41,17,16,7,36,76,'B',8,'Completed');
INSERT INTO "enrollments" VALUES(33,2011,628,44,37,15,12,7,35,69,'C',7,'Completed');
INSERT INTO "enrollments" VALUES(34,2012,602,38,31,16,17,8,38,79,'B',8,'Completed');
INSERT INTO "enrollments" VALUES(35,2012,606,40,32,14,17,9,38,78,'B',8,'Completed');
INSERT INTO "enrollments" VALUES(36,2012,646,46,32,18,16,8,39,81,'A',9,'Completed');
INSERT INTO "enrollments" VALUES(37,2013,607,38,36,15,15,9,41,80,'A',9,'Completed');
INSERT INTO "enrollments" VALUES(38,2013,602,46,31,15,11,6,35,67,'C',7,'Completed');
INSERT INTO "enrollments" VALUES(39,2013,624,46,41,11,15,7,33,66,'C',7,'Completed');
INSERT INTO "enrollments" VALUES(40,2014,605,44,43,14,17,8,40,79,'B',8,'Completed');
INSERT INTO "enrollments" VALUES(41,2014,608,46,45,15,12,8,34,69,'C',7,'Completed');
INSERT INTO "enrollments" VALUES(42,2014,606,40,33,17,15,7,34,73,'B',8,'Completed');
INSERT INTO "enrollments" VALUES(43,2015,603,40,32,17,19,8,49,93,'S',10,'Completed');
INSERT INTO "enrollments" VALUES(44,2015,601,46,34,15,15,7,40,77,'B',8,'Completed');
INSERT INTO "enrollments" VALUES(45,2015,652,40,33,14,17,8,40,79,'B',8,'Completed');
INSERT INTO "enrollments" VALUES(46,2016,602,46,46,14,14,7,41,76,'B',8,'Completed');
INSERT INTO "enrollments" VALUES(47,2016,604,40,36,15,18,8,44,85,'A',9,'Completed');
INSERT INTO "enrollments" VALUES(48,2016,631,40,40,16,18,9,43,86,'A',9,'Completed');
INSERT INTO "enrollments" VALUES(49,2017,601,44,42,17,15,8,35,75,'B',8,'Completed');
INSERT INTO "enrollments" VALUES(50,2017,608,40,34,14,12,6,37,69,'C',7,'Completed');
INSERT INTO "enrollments" VALUES(51,2017,630,44,43,15,15,8,34,72,'B',8,'Completed');
INSERT INTO "enrollments" VALUES(52,2018,607,46,46,19,18,10,50,97,'S',10,'Completed');
INSERT INTO "enrollments" VALUES(53,2018,602,40,35,18,20,10,50,98,'S',10,'Completed');
INSERT INTO "enrollments" VALUES(54,2018,661,38,36,15,19,10,42,86,'A',9,'Completed');
INSERT INTO "enrollments" VALUES(55,2019,601,40,33,12,16,7,37,72,'B',8,'Completed');
INSERT INTO "enrollments" VALUES(56,2019,603,38,31,12,12,8,33,65,'C',7,'Completed');
INSERT INTO "enrollments" VALUES(57,2019,624,44,44,14,11,8,33,66,'C',7,'Completed');
INSERT INTO "enrollments" VALUES(58,2020,605,46,36,16,18,8,45,87,'A',9,'Completed');
INSERT INTO "enrollments" VALUES(59,2020,606,40,33,18,15,8,43,84,'A',9,'Completed');
INSERT INTO "enrollments" VALUES(60,2020,630,44,44,15,15,8,40,78,'B',8,'Completed');
INSERT INTO "enrollments" VALUES(61,2021,603,46,46,16,19,8,40,83,'A',9,'Completed');
INSERT INTO "enrollments" VALUES(62,2021,601,46,39,18,20,9,50,97,'S',10,'Completed');
INSERT INTO "enrollments" VALUES(63,2021,654,44,39,20,20,10,49,99,'S',10,'Completed');
INSERT INTO "enrollments" VALUES(64,2022,615,38,34,17,17,9,46,89,'A',9,'Completed');
INSERT INTO "enrollments" VALUES(65,2022,613,40,37,17,17,8,46,88,'A',9,'Completed');
INSERT INTO "enrollments" VALUES(66,2022,650,46,36,19,19,8,39,85,'A',9,'Completed');
INSERT INTO "enrollments" VALUES(67,2023,610,44,38,16,18,10,42,86,'A',9,'Completed');
INSERT INTO "enrollments" VALUES(68,2023,614,38,34,17,19,10,45,91,'S',10,'Completed');
INSERT INTO "enrollments" VALUES(69,2023,630,40,39,20,18,9,41,88,'A',9,'Completed');
INSERT INTO "enrollments" VALUES(70,2024,611,44,42,19,19,10,37,85,'A',9,'Completed');
INSERT INTO "enrollments" VALUES(71,2024,610,46,43,15,17,9,37,78,'B',8,'Completed');
INSERT INTO "enrollments" VALUES(72,2024,603,38,29,17,18,9,37,81,'A',9,'Completed');
INSERT INTO "enrollments" VALUES(73,2025,612,46,28,15,19,9,44,87,'A',9,'Completed');
INSERT INTO "enrollments" VALUES(74,2025,613,40,40,18,16,9,48,91,'S',10,'Completed');
INSERT INTO "enrollments" VALUES(75,2025,610,38,34,14,16,8,43,81,'A',9,'Completed');
INSERT INTO "enrollments" VALUES(76,2026,614,38,35,16,18,9,43,86,'A',9,'Completed');
INSERT INTO "enrollments" VALUES(77,2026,616,46,43,18,16,8,47,89,'A',9,'Completed');
INSERT INTO "enrollments" VALUES(78,2026,656,38,35,18,17,7,41,83,'A',9,'Completed');
INSERT INTO "enrollments" VALUES(79,2027,610,44,30,15,14,9,40,78,'B',8,'Completed');
INSERT INTO "enrollments" VALUES(80,2027,614,44,33,12,13,6,40,71,'B',8,'Completed');
INSERT INTO "enrollments" VALUES(81,2027,612,40,36,13,17,6,39,75,'B',8,'Completed');
INSERT INTO "enrollments" VALUES(82,2028,613,38,28,13,12,5,31,61,'C',7,'Completed');
INSERT INTO "enrollments" VALUES(83,2028,614,38,28,12,15,5,31,63,'C',7,'Completed');
INSERT INTO "enrollments" VALUES(84,2028,604,44,31,12,13,5,23,53,'D',6,'Completed');
INSERT INTO "enrollments" VALUES(85,2029,610,40,37,19,18,9,42,88,'A',9,'Completed');
INSERT INTO "enrollments" VALUES(86,2029,616,44,39,15,13,9,40,77,'B',8,'Completed');
INSERT INTO "enrollments" VALUES(87,2029,609,38,36,16,19,9,45,89,'A',9,'Completed');
INSERT INTO "enrollments" VALUES(88,2030,613,40,33,19,18,10,49,96,'S',10,'Completed');
INSERT INTO "enrollments" VALUES(89,2030,616,46,39,19,17,8,49,93,'S',10,'Completed');
INSERT INTO "enrollments" VALUES(90,2030,603,44,42,15,19,10,43,87,'A',9,'Completed');
INSERT INTO "enrollments" VALUES(91,2031,609,40,33,15,16,8,47,86,'A',9,'Completed');
INSERT INTO "enrollments" VALUES(92,2031,612,40,37,14,16,9,42,81,'A',9,'Completed');
INSERT INTO "enrollments" VALUES(93,2031,611,40,40,16,17,9,41,83,'A',9,'Completed');
INSERT INTO "enrollments" VALUES(94,2032,609,40,36,14,14,8,36,72,'B',8,'Completed');
INSERT INTO "enrollments" VALUES(95,2032,612,40,37,15,12,6,37,70,'B',8,'Completed');
INSERT INTO "enrollments" VALUES(96,2032,664,38,33,14,12,6,33,65,'C',7,'Completed');
INSERT INTO "enrollments" VALUES(97,2033,616,44,35,16,14,9,43,82,'A',9,'Completed');
INSERT INTO "enrollments" VALUES(98,2033,610,40,33,17,17,7,38,79,'B',8,'Completed');
INSERT INTO "enrollments" VALUES(99,2033,603,40,39,15,17,7,40,79,'B',8,'Completed');
INSERT INTO "enrollments" VALUES(100,2034,616,40,33,18,17,8,44,87,'A',9,'Completed');
INSERT INTO "enrollments" VALUES(101,2034,610,44,44,17,16,8,39,80,'A',9,'Completed');
INSERT INTO "enrollments" VALUES(102,2034,651,38,29,15,18,9,45,87,'A',9,'Completed');
INSERT INTO "enrollments" VALUES(103,2035,614,46,30,12,13,8,36,69,'C',7,'Completed');
INSERT INTO "enrollments" VALUES(104,2035,615,44,44,12,9,7,29,57,'D',6,'Completed');
INSERT INTO "enrollments" VALUES(105,2035,603,44,31,14,13,6,30,63,'C',7,'Completed');
INSERT INTO "enrollments" VALUES(106,2036,614,46,37,15,17,10,43,85,'A',9,'Completed');
INSERT INTO "enrollments" VALUES(107,2036,616,44,36,18,20,8,47,93,'S',10,'Completed');
INSERT INTO "enrollments" VALUES(108,2036,661,38,34,16,19,10,41,86,'A',9,'Completed');
INSERT INTO "enrollments" VALUES(109,2037,615,44,38,16,18,8,44,86,'A',9,'Completed');
INSERT INTO "enrollments" VALUES(110,2037,613,40,29,19,17,10,46,92,'S',10,'Completed');
INSERT INTO "enrollments" VALUES(111,2037,644,44,39,19,17,7,40,83,'A',9,'Completed');
INSERT INTO "enrollments" VALUES(112,2038,615,40,34,19,15,8,43,85,'A',9,'Completed');
INSERT INTO "enrollments" VALUES(113,2038,611,38,29,16,15,9,39,79,'B',8,'Completed');
INSERT INTO "enrollments" VALUES(114,2038,604,38,29,15,18,7,44,84,'A',9,'Completed');
INSERT INTO "enrollments" VALUES(115,2039,615,46,32,18,17,7,37,79,'B',8,'Completed');
INSERT INTO "enrollments" VALUES(116,2039,609,40,28,19,18,7,39,83,'A',9,'Completed');
INSERT INTO "enrollments" VALUES(117,2039,618,40,34,16,19,10,46,91,'S',10,'Completed');
INSERT INTO "enrollments" VALUES(118,2040,616,46,41,14,13,7,30,64,'C',7,'Completed');
INSERT INTO "enrollments" VALUES(119,2040,614,40,37,14,13,6,28,61,'C',7,'Completed');
INSERT INTO "enrollments" VALUES(120,2040,603,38,21,15,16,7,40,78,'B',8,'Completed');
INSERT INTO "enrollments" VALUES(121,2041,613,38,38,18,16,9,36,79,'B',8,'Completed');
INSERT INTO "enrollments" VALUES(122,2041,610,40,36,16,19,8,42,85,'A',9,'Completed');
INSERT INTO "enrollments" VALUES(123,2041,631,46,35,18,16,9,46,89,'A',9,'Completed');
INSERT INTO "enrollments" VALUES(124,2042,612,46,36,15,15,6,38,74,'B',8,'Completed');
INSERT INTO "enrollments" VALUES(125,2042,609,40,26,15,16,6,38,75,'B',8,'Completed');
INSERT INTO "enrollments" VALUES(126,2042,655,38,30,13,15,8,34,70,'B',8,'Completed');
INSERT INTO "enrollments" VALUES(127,2043,617,40,30,17,17,7,41,82,'A',9,'Completed');
INSERT INTO "enrollments" VALUES(128,2043,619,38,25,17,17,8,33,75,'B',8,'Completed');
INSERT INTO "enrollments" VALUES(129,2043,611,46,42,12,15,8,34,69,'C',7,'Completed');
INSERT INTO "enrollments" VALUES(130,2044,618,46,42,18,20,9,50,97,'S',10,'Completed');
INSERT INTO "enrollments" VALUES(131,2044,617,44,35,19,15,7,42,83,'A',9,'Completed');
INSERT INTO "enrollments" VALUES(132,2044,603,38,35,15,15,8,47,85,'A',9,'Completed');
INSERT INTO "enrollments" VALUES(133,2045,617,38,30,13,13,7,43,76,'B',8,'Completed');
INSERT INTO "enrollments" VALUES(134,2045,620,44,33,15,15,8,45,83,'A',9,'Completed');
INSERT INTO "enrollments" VALUES(135,2045,606,40,33,16,15,9,43,83,'A',9,'Completed');
INSERT INTO "enrollments" VALUES(136,2046,621,46,37,18,16,8,46,88,'A',9,'Completed');
INSERT INTO "enrollments" VALUES(137,2046,623,40,27,18,18,8,41,85,'A',9,'Completed');
INSERT INTO "enrollments" VALUES(138,2046,653,38,37,17,17,8,39,81,'A',9,'Completed');
INSERT INTO "enrollments" VALUES(139,2047,620,40,32,12,12,8,37,69,'C',7,'Completed');
INSERT INTO "enrollments" VALUES(140,2047,618,38,38,17,17,8,36,78,'B',8,'Completed');
INSERT INTO "enrollments" VALUES(141,2047,602,46,37,16,14,8,39,77,'B',8,'Completed');
INSERT INTO "enrollments" VALUES(142,2048,617,40,40,15,14,8,29,66,'C',7,'Completed');
INSERT INTO "enrollments" VALUES(143,2048,621,40,33,11,11,4,20,46,'E',5,'Completed');
INSERT INTO "enrollments" VALUES(144,2048,608,46,37,11,14,6,28,59,'D',6,'Completed');
INSERT INTO "enrollments" VALUES(145,2049,623,46,36,19,20,10,50,99,'S',10,'Completed');
INSERT INTO "enrollments" VALUES(146,2049,622,44,35,16,20,10,43,89,'A',9,'Completed');
INSERT INTO "enrollments" VALUES(147,2049,632,38,32,16,15,9,44,84,'A',9,'Completed');
INSERT INTO "enrollments" VALUES(148,2050,618,38,35,19,18,10,42,89,'A',9,'Completed');
INSERT INTO "enrollments" VALUES(149,2050,620,46,42,20,19,10,39,88,'A',9,'Completed');
INSERT INTO "enrollments" VALUES(150,2050,604,44,39,17,19,10,46,92,'S',10,'Completed');
INSERT INTO "enrollments" VALUES(151,2051,623,46,45,20,19,10,50,99,'S',10,'Completed');
INSERT INTO "enrollments" VALUES(152,2051,620,46,42,20,20,10,45,95,'S',10,'Completed');
INSERT INTO "enrollments" VALUES(153,2051,607,40,34,17,20,9,48,94,'S',10,'Completed');
INSERT INTO "enrollments" VALUES(154,2052,621,44,39,13,15,7,32,67,'C',7,'Completed');
INSERT INTO "enrollments" VALUES(155,2052,623,38,30,16,16,8,45,85,'A',9,'Completed');
INSERT INTO "enrollments" VALUES(156,2052,612,40,33,15,15,7,37,74,'B',8,'Completed');
INSERT INTO "enrollments" VALUES(157,2053,617,38,38,15,14,7,36,72,'B',8,'Completed');
INSERT INTO "enrollments" VALUES(158,2053,620,40,40,12,13,6,37,68,'C',7,'Completed');
INSERT INTO "enrollments" VALUES(159,2053,635,46,42,16,15,7,39,77,'B',8,'Completed');
INSERT INTO "enrollments" VALUES(160,2054,618,40,39,16,15,8,41,80,'A',9,'Completed');
INSERT INTO "enrollments" VALUES(161,2054,620,46,33,17,15,7,43,82,'A',9,'Completed');
INSERT INTO "enrollments" VALUES(162,2054,644,46,36,19,17,7,41,84,'A',9,'Completed');
INSERT INTO "enrollments" VALUES(163,2055,624,38,36,16,15,8,46,85,'A',9,'Completed');
INSERT INTO "enrollments" VALUES(164,2055,621,46,36,14,16,9,42,81,'A',9,'Completed');
INSERT INTO "enrollments" VALUES(165,2055,604,46,46,19,15,8,43,85,'A',9,'Completed');
INSERT INTO "enrollments" VALUES(166,2056,617,40,31,16,15,8,46,85,'A',9,'Completed');
INSERT INTO "enrollments" VALUES(167,2056,621,40,29,15,15,8,37,75,'B',8,'Completed');
INSERT INTO "enrollments" VALUES(168,2056,619,40,31,20,17,8,50,95,'S',10,'Completed');
INSERT INTO "enrollments" VALUES(169,2057,620,40,27,15,16,8,38,77,'B',8,'Completed');
INSERT INTO "enrollments" VALUES(170,2057,622,40,35,15,16,8,48,87,'A',9,'Completed');
INSERT INTO "enrollments" VALUES(171,2057,653,38,34,19,19,8,48,94,'S',10,'Completed');
INSERT INTO "enrollments" VALUES(172,2058,623,40,40,18,15,9,42,84,'A',9,'Completed');
INSERT INTO "enrollments" VALUES(173,2058,620,46,38,16,14,8,41,79,'B',8,'Completed');
INSERT INTO "enrollments" VALUES(174,2058,657,38,35,15,18,9,38,80,'A',9,'Completed');
INSERT INTO "enrollments" VALUES(175,2059,622,44,40,18,16,8,36,78,'B',8,'Completed');
INSERT INTO "enrollments" VALUES(176,2059,621,40,28,16,14,7,32,69,'C',7,'Completed');
INSERT INTO "enrollments" VALUES(177,2059,604,46,39,14,18,8,41,81,'A',9,'Completed');
INSERT INTO "enrollments" VALUES(178,2060,619,46,43,15,17,8,40,80,'A',9,'Completed');
INSERT INTO "enrollments" VALUES(179,2060,620,46,40,13,17,7,39,76,'B',8,'Completed');
INSERT INTO "enrollments" VALUES(180,2060,603,46,36,16,17,6,36,75,'B',8,'Completed');
INSERT INTO "enrollments" VALUES(181,2061,623,38,32,20,17,9,50,96,'S',10,'Completed');
INSERT INTO "enrollments" VALUES(182,2061,624,40,33,15,17,9,43,84,'A',9,'Completed');
INSERT INTO "enrollments" VALUES(183,2061,603,44,41,13,13,8,41,75,'B',8,'Completed');
INSERT INTO "enrollments" VALUES(184,2062,619,38,30,14,11,6,31,62,'C',7,'Completed');
INSERT INTO "enrollments" VALUES(185,2062,621,44,43,11,14,8,34,67,'C',7,'Completed');
INSERT INTO "enrollments" VALUES(186,2062,615,40,29,17,17,8,33,75,'B',8,'Completed');
INSERT INTO "enrollments" VALUES(187,2063,624,46,33,15,13,8,33,69,'C',7,'Completed');
INSERT INTO "enrollments" VALUES(188,2063,619,38,29,15,12,6,36,69,'C',7,'Completed');
INSERT INTO "enrollments" VALUES(189,2063,641,38,33,15,14,8,39,76,'B',8,'Completed');
INSERT INTO "enrollments" VALUES(190,2064,627,40,35,17,17,8,35,77,'B',8,'Completed');
INSERT INTO "enrollments" VALUES(191,2064,631,44,36,14,17,9,40,80,'A',9,'Completed');
INSERT INTO "enrollments" VALUES(192,2064,603,44,36,15,15,7,35,72,'B',8,'Completed');
INSERT INTO "enrollments" VALUES(193,2065,632,38,35,15,14,6,33,68,'C',7,'Completed');
INSERT INTO "enrollments" VALUES(194,2065,628,46,31,14,14,6,31,65,'C',7,'Completed');
INSERT INTO "enrollments" VALUES(195,2065,648,44,36,16,16,7,30,69,'C',7,'Completed');
INSERT INTO "enrollments" VALUES(196,2066,631,40,27,12,14,6,29,61,'C',7,'Completed');
INSERT INTO "enrollments" VALUES(197,2066,627,40,37,12,16,8,32,68,'C',7,'Completed');
INSERT INTO "enrollments" VALUES(198,2066,628,46,33,11,13,5,32,61,'C',7,'Completed');
INSERT INTO "enrollments" VALUES(199,2067,626,38,36,15,16,9,44,84,'A',9,'Completed');
INSERT INTO "enrollments" VALUES(200,2067,631,38,35,13,14,6,32,65,'C',7,'Completed');
INSERT INTO "enrollments" VALUES(201,2067,604,40,30,18,16,7,39,80,'A',9,'Completed');
INSERT INTO "enrollments" VALUES(202,2068,632,46,39,13,15,6,39,73,'B',8,'Completed');
INSERT INTO "enrollments" VALUES(203,2068,626,46,28,15,17,8,35,75,'B',8,'Completed');
INSERT INTO "enrollments" VALUES(204,2068,661,46,35,17,17,8,37,79,'B',8,'Completed');
INSERT INTO "enrollments" VALUES(205,2069,631,40,30,15,12,8,37,72,'B',8,'Completed');
INSERT INTO "enrollments" VALUES(206,2069,628,38,38,17,19,10,43,89,'A',9,'Completed');
INSERT INTO "enrollments" VALUES(207,2069,607,38,23,15,17,8,38,78,'B',8,'Completed');
INSERT INTO "enrollments" VALUES(208,2070,629,40,36,11,9,5,29,54,'D',6,'Completed');
INSERT INTO "enrollments" VALUES(209,2070,630,46,42,12,11,5,23,51,'D',6,'Completed');
INSERT INTO "enrollments" VALUES(210,2070,659,40,30,9,10,5,33,57,'D',6,'Completed');
INSERT INTO "enrollments" VALUES(211,2071,632,46,35,13,14,7,32,66,'C',7,'Completed');
INSERT INTO "enrollments" VALUES(212,2071,630,40,30,12,13,6,24,55,'D',6,'Completed');
INSERT INTO "enrollments" VALUES(213,2071,604,46,30,13,13,7,40,73,'B',8,'Completed');
INSERT INTO "enrollments" VALUES(214,2072,625,44,41,16,16,8,36,76,'B',8,'Completed');
INSERT INTO "enrollments" VALUES(215,2072,627,46,41,20,16,8,44,88,'A',9,'Completed');
INSERT INTO "enrollments" VALUES(216,2072,634,46,43,16,18,9,35,78,'B',8,'Completed');
INSERT INTO "enrollments" VALUES(217,2073,632,44,41,18,17,10,46,91,'S',10,'Completed');
INSERT INTO "enrollments" VALUES(218,2073,627,38,31,17,19,8,42,86,'A',9,'Completed');
INSERT INTO "enrollments" VALUES(219,2073,603,44,44,14,15,8,34,71,'B',8,'Completed');
INSERT INTO "enrollments" VALUES(220,2074,630,46,28,14,15,6,37,72,'B',8,'Completed');
INSERT INTO "enrollments" VALUES(221,2074,632,38,34,13,15,6,33,67,'C',7,'Completed');
INSERT INTO "enrollments" VALUES(222,2074,601,40,38,16,13,9,39,77,'B',8,'Completed');
INSERT INTO "enrollments" VALUES(223,2075,630,38,30,14,15,7,35,71,'B',8,'Completed');
INSERT INTO "enrollments" VALUES(224,2075,632,38,38,12,13,7,36,68,'C',7,'Completed');
INSERT INTO "enrollments" VALUES(225,2075,604,38,30,12,15,8,34,69,'C',7,'Completed');
INSERT INTO "enrollments" VALUES(226,2076,627,44,36,14,13,6,34,67,'C',7,'Completed');
INSERT INTO "enrollments" VALUES(227,2076,630,38,32,14,15,7,38,74,'B',8,'Completed');
INSERT INTO "enrollments" VALUES(228,2076,638,46,44,15,12,6,36,69,'C',7,'Completed');
INSERT INTO "enrollments" VALUES(229,2077,632,46,42,12,13,7,31,63,'C',7,'Completed');
INSERT INTO "enrollments" VALUES(230,2077,631,44,34,18,16,8,39,81,'A',9,'Completed');
INSERT INTO "enrollments" VALUES(231,2077,663,40,34,10,12,7,29,58,'D',6,'Completed');
INSERT INTO "enrollments" VALUES(232,2078,630,46,33,17,17,10,50,94,'S',10,'Completed');
INSERT INTO "enrollments" VALUES(233,2078,631,46,40,19,18,8,47,92,'S',10,'Completed');
INSERT INTO "enrollments" VALUES(234,2078,604,44,35,17,18,10,48,93,'S',10,'Completed');
INSERT INTO "enrollments" VALUES(235,2079,625,44,39,14,13,7,43,77,'B',8,'Completed');
INSERT INTO "enrollments" VALUES(236,2079,626,44,41,16,14,8,39,77,'B',8,'Completed');
INSERT INTO "enrollments" VALUES(237,2079,611,40,33,14,18,8,40,80,'A',9,'Completed');
INSERT INTO "enrollments" VALUES(238,2080,628,40,40,16,14,8,38,76,'B',8,'Completed');
INSERT INTO "enrollments" VALUES(239,2080,629,44,38,16,12,6,37,71,'B',8,'Completed');
INSERT INTO "enrollments" VALUES(240,2080,603,38,32,16,15,8,47,86,'A',9,'Completed');
INSERT INTO "enrollments" VALUES(241,2081,626,40,31,15,16,8,32,71,'B',8,'Completed');
INSERT INTO "enrollments" VALUES(242,2081,628,40,28,16,13,6,38,73,'B',8,'Completed');
INSERT INTO "enrollments" VALUES(243,2081,641,38,29,13,16,7,38,74,'B',8,'Completed');
INSERT INTO "enrollments" VALUES(244,2082,629,44,39,16,16,6,31,69,'C',7,'Completed');
INSERT INTO "enrollments" VALUES(245,2082,626,44,41,14,17,7,35,73,'B',8,'Completed');
INSERT INTO "enrollments" VALUES(246,2082,617,40,35,14,16,7,32,69,'C',7,'Completed');
INSERT INTO "enrollments" VALUES(247,2083,631,40,33,16,14,9,41,80,'A',9,'Completed');
INSERT INTO "enrollments" VALUES(248,2083,627,38,28,14,13,7,37,71,'B',8,'Completed');
INSERT INTO "enrollments" VALUES(249,2083,642,38,36,13,14,7,43,77,'B',8,'Completed');
INSERT INTO "enrollments" VALUES(250,2084,625,44,43,19,16,8,43,86,'A',9,'Completed');
INSERT INTO "enrollments" VALUES(251,2084,632,46,34,19,20,9,49,97,'S',10,'Completed');
INSERT INTO "enrollments" VALUES(252,2084,604,46,39,15,17,8,35,75,'B',8,'Completed');
INSERT INTO "enrollments" VALUES(253,2085,635,40,28,12,11,7,31,61,'C',7,'Completed');
INSERT INTO "enrollments" VALUES(254,2085,639,38,32,17,16,7,41,81,'A',9,'Completed');
INSERT INTO "enrollments" VALUES(255,2085,603,38,27,15,15,8,38,76,'B',8,'Completed');
INSERT INTO "enrollments" VALUES(256,2086,636,38,33,17,14,8,41,80,'A',9,'Completed');
INSERT INTO "enrollments" VALUES(257,2086,640,38,38,13,16,8,39,76,'B',8,'Completed');
INSERT INTO "enrollments" VALUES(258,2086,603,38,29,18,17,7,40,82,'A',9,'Completed');
INSERT INTO "enrollments" VALUES(259,2087,636,46,39,15,15,7,43,80,'A',9,'Completed');
INSERT INTO "enrollments" VALUES(260,2087,634,38,33,16,15,6,31,68,'C',7,'Completed');
INSERT INTO "enrollments" VALUES(261,2087,603,40,30,13,10,6,32,61,'C',7,'Completed');
INSERT INTO "enrollments" VALUES(262,2088,640,46,38,11,15,8,32,66,'C',7,'Completed');
INSERT INTO "enrollments" VALUES(263,2088,639,40,38,13,13,6,36,68,'C',7,'Completed');
INSERT INTO "enrollments" VALUES(264,2088,649,40,29,12,12,7,36,67,'C',7,'Completed');
INSERT INTO "enrollments" VALUES(265,2089,640,40,31,16,16,8,42,82,'A',9,'Completed');
INSERT INTO "enrollments" VALUES(266,2089,637,38,27,17,20,10,45,92,'S',10,'Completed');
INSERT INTO "enrollments" VALUES(267,2089,628,38,28,19,20,10,50,99,'S',10,'Completed');
INSERT INTO "enrollments" VALUES(268,2090,638,46,37,14,14,7,46,81,'A',9,'Completed');
INSERT INTO "enrollments" VALUES(269,2090,637,46,32,16,20,10,42,88,'A',9,'Completed');
INSERT INTO "enrollments" VALUES(270,2090,604,40,25,14,14,8,45,81,'A',9,'Completed');
INSERT INTO "enrollments" VALUES(271,2091,640,40,36,11,10,7,31,59,'D',6,'Completed');
INSERT INTO "enrollments" VALUES(272,2091,635,40,28,11,10,7,32,60,'C',7,'Completed');
INSERT INTO "enrollments" VALUES(273,2091,659,44,31,11,11,4,28,54,'D',6,'Completed');
INSERT INTO "enrollments" VALUES(274,2092,636,38,34,19,20,8,41,88,'A',9,'Completed');
INSERT INTO "enrollments" VALUES(275,2092,637,44,38,16,17,10,44,87,'A',9,'Completed');
INSERT INTO "enrollments" VALUES(276,2092,629,40,36,15,17,8,41,81,'A',9,'Completed');
INSERT INTO "enrollments" VALUES(277,2093,633,40,30,12,16,7,37,72,'B',8,'Completed');
INSERT INTO "enrollments" VALUES(278,2093,638,40,33,17,14,8,37,76,'B',8,'Completed');
INSERT INTO "enrollments" VALUES(279,2093,641,46,31,15,19,8,43,85,'A',9,'Completed');
INSERT INTO "enrollments" VALUES(280,2094,633,38,32,15,15,8,39,77,'B',8,'Completed');
INSERT INTO "enrollments" VALUES(281,2094,639,44,38,16,15,9,41,81,'A',9,'Completed');
INSERT INTO "enrollments" VALUES(282,2094,630,38,27,14,15,8,34,71,'B',8,'Completed');
INSERT INTO "enrollments" VALUES(283,2095,640,40,32,15,17,9,36,77,'B',8,'Completed');
INSERT INTO "enrollments" VALUES(284,2095,633,44,33,15,17,8,40,80,'A',9,'Completed');
INSERT INTO "enrollments" VALUES(285,2095,607,40,33,13,12,8,34,67,'C',7,'Completed');
INSERT INTO "enrollments" VALUES(286,2096,633,46,38,16,14,8,30,68,'C',7,'Completed');
INSERT INTO "enrollments" VALUES(287,2096,638,46,36,13,11,6,34,64,'C',7,'Completed');
INSERT INTO "enrollments" VALUES(288,2096,624,44,40,13,14,7,32,66,'C',7,'Completed');
INSERT INTO "enrollments" VALUES(289,2097,633,38,31,13,14,8,30,65,'C',7,'Completed');
INSERT INTO "enrollments" VALUES(290,2097,639,40,28,15,15,6,39,75,'B',8,'Completed');
INSERT INTO "enrollments" VALUES(291,2097,651,38,34,16,17,8,36,77,'B',8,'Completed');
INSERT INTO "enrollments" VALUES(292,2098,633,46,43,19,19,8,46,92,'S',10,'Completed');
INSERT INTO "enrollments" VALUES(293,2098,635,40,32,14,14,9,44,81,'A',9,'Completed');
INSERT INTO "enrollments" VALUES(294,2098,624,40,30,20,16,8,46,90,'S',10,'Completed');
INSERT INTO "enrollments" VALUES(295,2099,633,44,33,16,17,10,45,88,'A',9,'Completed');
INSERT INTO "enrollments" VALUES(296,2099,636,44,38,19,20,10,46,95,'S',10,'Completed');
INSERT INTO "enrollments" VALUES(297,2099,603,38,27,20,18,10,47,95,'S',10,'Completed');
INSERT INTO "enrollments" VALUES(298,2100,637,46,42,18,18,8,41,85,'A',9,'Completed');
INSERT INTO "enrollments" VALUES(299,2100,639,40,40,13,12,6,40,71,'B',8,'Completed');
INSERT INTO "enrollments" VALUES(300,2100,641,38,31,15,13,6,36,70,'B',8,'Completed');
INSERT INTO "enrollments" VALUES(301,2101,639,38,34,20,20,8,46,94,'S',10,'Completed');
INSERT INTO "enrollments" VALUES(302,2101,636,46,32,19,17,8,50,94,'S',10,'Completed');
INSERT INTO "enrollments" VALUES(303,2101,629,46,36,20,16,9,46,91,'S',10,'Completed');
INSERT INTO "enrollments" VALUES(304,2102,636,40,34,17,18,10,47,92,'S',10,'Completed');
INSERT INTO "enrollments" VALUES(305,2102,637,40,39,14,13,8,41,76,'B',8,'Completed');
INSERT INTO "enrollments" VALUES(306,2102,603,46,42,17,18,9,48,92,'S',10,'Completed');
INSERT INTO "enrollments" VALUES(307,2103,637,38,37,15,18,8,38,79,'B',8,'Completed');
INSERT INTO "enrollments" VALUES(308,2103,635,46,42,15,14,8,33,70,'B',8,'Completed');
INSERT INTO "enrollments" VALUES(309,2103,604,44,35,18,19,9,37,83,'A',9,'Completed');
INSERT INTO "enrollments" VALUES(310,2104,633,44,29,16,19,9,40,84,'A',9,'Completed');
INSERT INTO "enrollments" VALUES(311,2104,640,46,39,13,13,7,35,68,'C',7,'Completed');
INSERT INTO "enrollments" VALUES(312,2104,604,46,44,18,19,10,39,86,'A',9,'Completed');
INSERT INTO "enrollments" VALUES(313,2105,638,38,31,13,16,8,37,74,'B',8,'Completed');
INSERT INTO "enrollments" VALUES(314,2105,639,44,42,13,12,5,33,63,'C',7,'Completed');
INSERT INTO "enrollments" VALUES(315,2105,642,46,39,10,14,6,29,59,'D',6,'Completed');
INSERT INTO "enrollments" VALUES(316,2106,644,46,44,16,16,8,38,78,'B',8,'Completed');
INSERT INTO "enrollments" VALUES(317,2106,643,46,40,15,13,6,38,72,'B',8,'Completed');
INSERT INTO "enrollments" VALUES(318,2106,648,40,34,15,13,7,36,71,'B',8,'Completed');
INSERT INTO "enrollments" VALUES(319,2107,646,46,35,17,15,8,45,85,'A',9,'Completed');
INSERT INTO "enrollments" VALUES(320,2107,643,38,35,18,15,7,39,79,'B',8,'Completed');
INSERT INTO "enrollments" VALUES(321,2107,618,44,39,15,13,9,40,77,'B',8,'Completed');
INSERT INTO "enrollments" VALUES(322,2108,648,40,32,14,14,8,30,66,'C',7,'Completed');
INSERT INTO "enrollments" VALUES(323,2108,647,40,33,15,14,7,38,74,'B',8,'Completed');
INSERT INTO "enrollments" VALUES(324,2108,613,44,41,16,15,7,33,71,'B',8,'Completed');
INSERT INTO "enrollments" VALUES(325,2109,645,46,41,16,19,10,42,87,'A',9,'Completed');
INSERT INTO "enrollments" VALUES(326,2109,644,40,28,20,20,9,41,90,'S',10,'Completed');
INSERT INTO "enrollments" VALUES(327,2109,629,40,30,17,17,10,50,94,'S',10,'Completed');
INSERT INTO "enrollments" VALUES(328,2110,641,46,37,17,17,8,44,86,'A',9,'Completed');
INSERT INTO "enrollments" VALUES(329,2110,642,40,34,15,15,7,41,78,'B',8,'Completed');
INSERT INTO "enrollments" VALUES(330,2110,635,46,42,16,19,9,42,86,'A',9,'Completed');
INSERT INTO "enrollments" VALUES(331,2111,642,44,37,14,13,6,41,74,'B',8,'Completed');
INSERT INTO "enrollments" VALUES(332,2111,646,38,36,13,12,7,40,72,'B',8,'Completed');
INSERT INTO "enrollments" VALUES(333,2111,658,44,35,17,17,7,36,77,'B',8,'Completed');
INSERT INTO "enrollments" VALUES(334,2112,647,40,34,11,13,7,33,64,'C',7,'Completed');
INSERT INTO "enrollments" VALUES(335,2112,645,44,31,17,14,6,37,74,'B',8,'Completed');
INSERT INTO "enrollments" VALUES(336,2112,630,40,27,13,16,7,34,70,'B',8,'Completed');
INSERT INTO "enrollments" VALUES(337,2113,641,40,34,18,16,9,36,79,'B',8,'Completed');
INSERT INTO "enrollments" VALUES(338,2113,648,44,37,15,15,7,44,81,'A',9,'Completed');
INSERT INTO "enrollments" VALUES(339,2113,658,38,33,13,13,7,43,76,'B',8,'Completed');
INSERT INTO "enrollments" VALUES(340,2114,646,44,34,17,14,7,36,74,'B',8,'Completed');
INSERT INTO "enrollments" VALUES(341,2114,643,44,37,13,14,6,41,74,'B',8,'Completed');
INSERT INTO "enrollments" VALUES(342,2114,640,40,35,17,17,8,31,73,'B',8,'Completed');
INSERT INTO "enrollments" VALUES(343,2115,647,46,36,20,17,9,44,90,'S',10,'Completed');
INSERT INTO "enrollments" VALUES(344,2115,645,38,34,20,19,9,50,98,'S',10,'Completed');
INSERT INTO "enrollments" VALUES(345,2115,620,44,44,19,18,10,50,97,'S',10,'Completed');
INSERT INTO "enrollments" VALUES(346,2116,646,44,38,17,15,9,42,83,'A',9,'Completed');
INSERT INTO "enrollments" VALUES(347,2116,647,44,35,16,18,9,35,78,'B',8,'Completed');
INSERT INTO "enrollments" VALUES(348,2116,604,44,33,13,17,8,39,77,'B',8,'Completed');
INSERT INTO "enrollments" VALUES(349,2117,645,44,37,20,19,9,50,98,'S',10,'Completed');
INSERT INTO "enrollments" VALUES(350,2117,641,46,31,17,20,10,50,97,'S',10,'Completed');
INSERT INTO "enrollments" VALUES(351,2117,618,38,34,20,20,9,48,97,'S',10,'Completed');
INSERT INTO "enrollments" VALUES(352,2118,644,46,35,18,18,7,38,81,'A',9,'Completed');
INSERT INTO "enrollments" VALUES(353,2118,641,44,44,14,13,7,39,73,'B',8,'Completed');
INSERT INTO "enrollments" VALUES(354,2118,628,46,44,17,18,7,39,81,'A',9,'Completed');
INSERT INTO "enrollments" VALUES(355,2119,644,46,36,16,13,8,40,77,'B',8,'Completed');
INSERT INTO "enrollments" VALUES(356,2119,643,46,36,18,15,8,41,82,'A',9,'Completed');
INSERT INTO "enrollments" VALUES(357,2119,664,44,36,12,14,6,40,72,'B',8,'Completed');
INSERT INTO "enrollments" VALUES(358,2120,642,38,31,13,14,9,40,76,'B',8,'Completed');
INSERT INTO "enrollments" VALUES(359,2120,645,38,31,15,16,9,42,82,'A',9,'Completed');
INSERT INTO "enrollments" VALUES(360,2120,641,44,33,17,16,7,40,80,'A',9,'Completed');
INSERT INTO "enrollments" VALUES(361,2121,645,44,42,17,17,7,43,84,'A',9,'Completed');
INSERT INTO "enrollments" VALUES(362,2121,642,38,34,17,18,10,43,88,'A',9,'Completed');
INSERT INTO "enrollments" VALUES(363,2121,609,38,33,17,19,10,50,96,'S',10,'Completed');
INSERT INTO "enrollments" VALUES(364,2122,642,44,43,20,18,8,48,94,'S',10,'Completed');
INSERT INTO "enrollments" VALUES(365,2122,641,44,36,17,20,8,49,94,'S',10,'Completed');
INSERT INTO "enrollments" VALUES(366,2122,638,38,33,19,17,10,46,92,'S',10,'Completed');
INSERT INTO "enrollments" VALUES(367,2123,642,38,28,13,17,6,39,75,'B',8,'Completed');
INSERT INTO "enrollments" VALUES(368,2123,643,46,40,12,13,7,34,66,'C',7,'Completed');
INSERT INTO "enrollments" VALUES(369,2123,655,40,39,12,13,6,38,69,'C',7,'Completed');
INSERT INTO "enrollments" VALUES(370,2124,643,44,33,15,16,8,47,86,'A',9,'Completed');
INSERT INTO "enrollments" VALUES(371,2124,646,38,36,16,19,8,45,88,'A',9,'Completed');
INSERT INTO "enrollments" VALUES(372,2124,653,46,38,17,20,10,43,90,'S',10,'Completed');
INSERT INTO "enrollments" VALUES(373,2125,642,40,36,16,16,9,40,81,'A',9,'Completed');
INSERT INTO "enrollments" VALUES(374,2125,647,40,38,17,16,8,45,86,'A',9,'Completed');
INSERT INTO "enrollments" VALUES(375,2125,604,44,40,18,16,7,40,81,'A',9,'Completed');
INSERT INTO "enrollments" VALUES(376,2126,641,46,35,18,15,10,44,87,'A',9,'Completed');
INSERT INTO "enrollments" VALUES(377,2126,648,44,32,17,20,10,49,96,'S',10,'Completed');
INSERT INTO "enrollments" VALUES(378,2126,604,38,36,19,18,8,48,93,'S',10,'Completed');
INSERT INTO "enrollments" VALUES(379,2127,653,38,35,15,14,8,40,77,'B',8,'Completed');
INSERT INTO "enrollments" VALUES(380,2127,654,44,34,18,20,8,49,95,'S',10,'Completed');
INSERT INTO "enrollments" VALUES(381,2127,616,46,39,18,18,9,34,79,'B',8,'Completed');
INSERT INTO "enrollments" VALUES(382,2128,652,46,31,13,10,7,29,59,'D',6,'Completed');
INSERT INTO "enrollments" VALUES(383,2128,654,40,35,14,12,6,34,66,'C',7,'Completed');
INSERT INTO "enrollments" VALUES(384,2128,601,44,37,10,13,5,26,54,'D',6,'Completed');
INSERT INTO "enrollments" VALUES(385,2129,653,44,30,16,16,8,47,87,'A',9,'Completed');
INSERT INTO "enrollments" VALUES(386,2129,652,46,46,18,17,7,40,82,'A',9,'Completed');
INSERT INTO "enrollments" VALUES(387,2129,603,38,26,16,13,6,39,74,'B',8,'Completed');
INSERT INTO "enrollments" VALUES(388,2130,650,44,35,14,15,6,34,69,'C',7,'Completed');
INSERT INTO "enrollments" VALUES(389,2130,655,44,38,16,16,8,31,71,'B',8,'Completed');
INSERT INTO "enrollments" VALUES(390,2130,603,44,36,14,17,7,40,78,'B',8,'Completed');
INSERT INTO "enrollments" VALUES(391,2131,654,40,27,16,15,7,33,71,'B',8,'Completed');
INSERT INTO "enrollments" VALUES(392,2131,651,44,36,13,15,6,32,66,'C',7,'Completed');
INSERT INTO "enrollments" VALUES(393,2131,621,44,36,12,13,7,37,69,'C',7,'Completed');
INSERT INTO "enrollments" VALUES(394,2132,655,38,33,13,16,6,33,68,'C',7,'Completed');
INSERT INTO "enrollments" VALUES(395,2132,654,40,38,12,16,7,35,70,'B',8,'Completed');
INSERT INTO "enrollments" VALUES(396,2132,627,40,39,15,13,7,38,73,'B',8,'Completed');
INSERT INTO "enrollments" VALUES(397,2133,653,46,36,18,18,9,46,91,'S',10,'Completed');
INSERT INTO "enrollments" VALUES(398,2133,655,40,38,18,18,9,36,81,'A',9,'Completed');
INSERT INTO "enrollments" VALUES(399,2133,641,38,33,18,20,10,45,93,'S',10,'Completed');
INSERT INTO "enrollments" VALUES(400,2134,656,38,37,9,8,6,28,51,'D',6,'Completed');
INSERT INTO "enrollments" VALUES(401,2134,653,38,35,11,14,7,34,66,'C',7,'Completed');
INSERT INTO "enrollments" VALUES(402,2134,644,46,39,15,13,6,37,71,'B',8,'Completed');
INSERT INTO "enrollments" VALUES(403,2135,650,40,36,15,19,8,43,85,'A',9,'Completed');
INSERT INTO "enrollments" VALUES(404,2135,649,46,38,17,16,8,44,85,'A',9,'Completed');
INSERT INTO "enrollments" VALUES(405,2135,607,40,35,14,18,9,41,82,'A',9,'Completed');
INSERT INTO "enrollments" VALUES(406,2136,649,38,29,13,14,7,38,72,'B',8,'Completed');
INSERT INTO "enrollments" VALUES(407,2136,652,44,42,17,16,7,33,73,'B',8,'Completed');
INSERT INTO "enrollments" VALUES(408,2136,603,38,29,14,14,7,37,72,'B',8,'Completed');
INSERT INTO "enrollments" VALUES(409,2137,649,46,46,14,13,7,38,72,'B',8,'Completed');
INSERT INTO "enrollments" VALUES(410,2137,654,46,30,13,12,8,37,70,'B',8,'Completed');
INSERT INTO "enrollments" VALUES(411,2137,603,46,42,15,14,5,29,63,'C',7,'Completed');
INSERT INTO "enrollments" VALUES(412,2138,652,46,30,18,17,9,50,94,'S',10,'Completed');
INSERT INTO "enrollments" VALUES(413,2138,655,38,31,19,19,10,41,89,'A',9,'Completed');
INSERT INTO "enrollments" VALUES(414,2138,648,46,41,17,17,7,40,81,'A',9,'Completed');
INSERT INTO "enrollments" VALUES(415,2139,652,44,39,18,14,9,39,80,'A',9,'Completed');
INSERT INTO "enrollments" VALUES(416,2139,654,40,38,16,13,6,40,75,'B',8,'Completed');
INSERT INTO "enrollments" VALUES(417,2139,609,40,32,15,13,8,41,77,'B',8,'Completed');
INSERT INTO "enrollments" VALUES(418,2140,652,44,30,18,14,7,41,80,'A',9,'Completed');
INSERT INTO "enrollments" VALUES(419,2140,655,40,31,13,16,8,37,74,'B',8,'Completed');
INSERT INTO "enrollments" VALUES(420,2140,604,46,40,17,16,9,41,83,'A',9,'Completed');
INSERT INTO "enrollments" VALUES(421,2141,652,38,27,18,16,10,48,92,'S',10,'Completed');
INSERT INTO "enrollments" VALUES(422,2141,654,40,34,17,20,9,47,93,'S',10,'Completed');
INSERT INTO "enrollments" VALUES(423,2141,638,46,40,19,19,9,42,89,'A',9,'Completed');
INSERT INTO "enrollments" VALUES(424,2142,649,40,38,13,11,6,37,67,'C',7,'Completed');
INSERT INTO "enrollments" VALUES(425,2142,652,46,40,15,11,5,33,64,'C',7,'Completed');
INSERT INTO "enrollments" VALUES(426,2142,601,38,34,12,14,7,34,67,'C',7,'Completed');
INSERT INTO "enrollments" VALUES(427,2143,652,44,40,12,16,6,36,70,'B',8,'Completed');
INSERT INTO "enrollments" VALUES(428,2143,654,38,27,16,15,8,37,76,'B',8,'Completed');
INSERT INTO "enrollments" VALUES(429,2143,601,44,34,17,14,8,39,78,'B',8,'Completed');
INSERT INTO "enrollments" VALUES(430,2144,652,46,46,16,19,8,47,90,'S',10,'Completed');
INSERT INTO "enrollments" VALUES(431,2144,653,44,38,20,19,8,43,90,'S',10,'Completed');
INSERT INTO "enrollments" VALUES(432,2144,604,46,33,17,17,8,36,78,'B',8,'Completed');
INSERT INTO "enrollments" VALUES(433,2145,655,40,27,16,14,9,40,79,'B',8,'Completed');
INSERT INTO "enrollments" VALUES(434,2145,652,38,37,14,17,9,36,76,'B',8,'Completed');
INSERT INTO "enrollments" VALUES(435,2145,632,44,31,15,18,9,38,80,'A',9,'Completed');
INSERT INTO "enrollments" VALUES(436,2146,650,40,33,18,16,7,38,79,'B',8,'Completed');
INSERT INTO "enrollments" VALUES(437,2146,649,40,29,18,18,8,34,78,'B',8,'Completed');
INSERT INTO "enrollments" VALUES(438,2146,612,38,30,13,14,6,31,64,'C',7,'Completed');
INSERT INTO "enrollments" VALUES(439,2147,651,44,30,18,18,10,50,96,'S',10,'Completed');
INSERT INTO "enrollments" VALUES(440,2147,652,38,33,16,14,7,45,82,'A',9,'Completed');
INSERT INTO "enrollments" VALUES(441,2147,620,44,30,16,19,10,44,89,'A',9,'Completed');
INSERT INTO "enrollments" VALUES(442,2148,663,46,41,15,18,8,41,82,'A',9,'Completed');
INSERT INTO "enrollments" VALUES(443,2148,657,46,38,12,13,8,37,70,'B',8,'Completed');
INSERT INTO "enrollments" VALUES(444,2148,640,46,45,17,14,8,39,78,'B',8,'Completed');
INSERT INTO "enrollments" VALUES(445,2149,661,46,41,17,18,9,40,84,'A',9,'Completed');
INSERT INTO "enrollments" VALUES(446,2149,659,44,29,17,16,9,49,91,'S',10,'Completed');
INSERT INTO "enrollments" VALUES(447,2149,601,38,30,15,18,8,46,87,'A',9,'Completed');
INSERT INTO "enrollments" VALUES(448,2150,657,44,27,13,16,7,32,68,'C',7,'Completed');
INSERT INTO "enrollments" VALUES(449,2150,664,44,31,15,19,10,43,87,'A',9,'Completed');
INSERT INTO "enrollments" VALUES(450,2150,604,44,39,16,17,9,50,92,'S',10,'Completed');
INSERT INTO "enrollments" VALUES(451,2151,660,38,38,18,19,8,49,94,'S',10,'Completed');
INSERT INTO "enrollments" VALUES(452,2151,657,40,34,16,17,8,45,86,'A',9,'Completed');
INSERT INTO "enrollments" VALUES(453,2151,603,38,26,18,17,7,40,82,'A',9,'Completed');
INSERT INTO "enrollments" VALUES(454,2152,658,38,30,14,17,8,36,75,'B',8,'Completed');
INSERT INTO "enrollments" VALUES(455,2152,663,40,30,14,13,6,38,71,'B',8,'Completed');
INSERT INTO "enrollments" VALUES(456,2152,604,38,37,14,15,8,41,78,'B',8,'Completed');
INSERT INTO "enrollments" VALUES(457,2153,661,38,32,15,15,6,33,69,'C',7,'Completed');
INSERT INTO "enrollments" VALUES(458,2153,663,40,35,12,14,6,29,61,'C',7,'Completed');
INSERT INTO "enrollments" VALUES(459,2153,655,44,41,12,14,7,27,60,'C',7,'Completed');
INSERT INTO "enrollments" VALUES(460,2154,662,44,43,14,12,5,31,62,'C',7,'Completed');
INSERT INTO "enrollments" VALUES(461,2154,659,40,30,13,12,8,35,68,'C',7,'Completed');
INSERT INTO "enrollments" VALUES(462,2154,650,40,28,14,13,7,28,62,'C',7,'Completed');
INSERT INTO "enrollments" VALUES(463,2155,657,38,34,15,13,8,39,75,'B',8,'Completed');
INSERT INTO "enrollments" VALUES(464,2155,661,40,35,20,18,8,43,89,'A',9,'Completed');
INSERT INTO "enrollments" VALUES(465,2155,660,40,33,15,16,7,38,76,'B',8,'Completed');
INSERT INTO "enrollments" VALUES(466,2156,659,40,32,16,17,9,44,86,'A',9,'Completed');
INSERT INTO "enrollments" VALUES(467,2156,661,44,40,16,18,8,45,87,'A',9,'Completed');
INSERT INTO "enrollments" VALUES(468,2156,623,44,38,19,20,9,50,98,'S',10,'Completed');
INSERT INTO "enrollments" VALUES(469,2157,659,40,32,13,13,7,27,60,'C',7,'Completed');
INSERT INTO "enrollments" VALUES(470,2157,660,46,38,12,13,6,28,59,'D',6,'Completed');
INSERT INTO "enrollments" VALUES(471,2157,622,46,43,13,16,8,35,72,'B',8,'Completed');
INSERT INTO "enrollments" VALUES(472,2158,660,46,39,13,15,8,35,71,'B',8,'Completed');
INSERT INTO "enrollments" VALUES(473,2158,663,38,36,15,11,8,32,66,'C',7,'Completed');
INSERT INTO "enrollments" VALUES(474,2158,664,46,37,16,16,8,29,69,'C',7,'Completed');
INSERT INTO "enrollments" VALUES(475,2159,663,40,38,13,14,8,32,67,'C',7,'Completed');
INSERT INTO "enrollments" VALUES(476,2159,660,40,32,16,14,7,37,74,'B',8,'Completed');
INSERT INTO "enrollments" VALUES(477,2159,606,44,38,14,15,7,43,79,'B',8,'Completed');
INSERT INTO "enrollments" VALUES(478,2160,661,38,33,20,20,9,45,94,'S',10,'Completed');
INSERT INTO "enrollments" VALUES(479,2160,663,44,31,19,18,7,40,84,'A',9,'Completed');
INSERT INTO "enrollments" VALUES(480,2160,604,40,29,15,14,9,42,80,'A',9,'Completed');
INSERT INTO "enrollments" VALUES(481,2161,657,40,31,14,15,8,32,69,'C',7,'Completed');
INSERT INTO "enrollments" VALUES(482,2161,658,40,27,18,20,10,40,88,'A',9,'Completed');
INSERT INTO "enrollments" VALUES(483,2161,621,40,33,16,14,7,41,78,'B',8,'Completed');
INSERT INTO "enrollments" VALUES(484,2162,662,38,25,16,19,10,45,90,'S',10,'Completed');
INSERT INTO "enrollments" VALUES(485,2162,661,46,38,17,15,7,37,76,'B',8,'Completed');
INSERT INTO "enrollments" VALUES(486,2162,664,44,36,17,19,8,50,94,'S',10,'Completed');
INSERT INTO "enrollments" VALUES(487,2163,657,46,37,18,19,9,41,87,'A',9,'Completed');
INSERT INTO "enrollments" VALUES(488,2163,664,44,34,18,18,9,35,80,'A',9,'Completed');
INSERT INTO "enrollments" VALUES(489,2163,662,46,35,15,16,8,46,85,'A',9,'Completed');
INSERT INTO "enrollments" VALUES(490,2164,661,40,25,14,15,6,37,72,'B',8,'Completed');
INSERT INTO "enrollments" VALUES(491,2164,662,40,35,12,14,7,36,69,'C',7,'Completed');
INSERT INTO "enrollments" VALUES(492,2164,604,38,30,13,12,7,34,66,'C',7,'Completed');
INSERT INTO "enrollments" VALUES(493,2165,659,38,33,20,19,9,50,98,'S',10,'Completed');
INSERT INTO "enrollments" VALUES(494,2165,663,44,39,20,18,9,50,97,'S',10,'Completed');
INSERT INTO "enrollments" VALUES(495,2165,604,44,36,18,20,8,48,94,'S',10,'Completed');
INSERT INTO "enrollments" VALUES(496,2166,659,40,38,14,10,6,30,60,'C',7,'Completed');
INSERT INTO "enrollments" VALUES(497,2166,664,38,26,11,13,6,35,65,'C',7,'Completed');
INSERT INTO "enrollments" VALUES(498,2166,604,38,30,13,17,6,37,73,'B',8,'Completed');
INSERT INTO "enrollments" VALUES(499,2167,659,46,40,10,12,6,23,51,'D',6,'Completed');
INSERT INTO "enrollments" VALUES(500,2167,664,38,31,18,18,8,35,79,'B',8,'Completed');
INSERT INTO "enrollments" VALUES(501,2167,653,44,35,15,14,6,31,66,'C',7,'Completed');
INSERT INTO "enrollments" VALUES(502,2168,664,44,31,12,12,6,38,68,'C',7,'Completed');
INSERT INTO "enrollments" VALUES(503,2168,661,46,40,15,16,6,32,69,'C',7,'Completed');
INSERT INTO "enrollments" VALUES(504,2168,603,38,34,15,14,8,33,70,'B',8,'Completed');
CREATE TABLE fee_accounts (
    account_id INTEGER PRIMARY KEY NOT NULL,
    student_id INTEGER UNIQUE NOT NULL,
    wallet_balance INTEGER NOT NULL CHECK (wallet_balance >= 0),
    tuition_due INTEGER NOT NULL CHECK (tuition_due >= 0),
    scholarship_credit INTEGER NOT NULL DEFAULT 0,
    account_status VARCHAR(20) NOT NULL,
    FOREIGN KEY (student_id) REFERENCES students(student_id) ON DELETE CASCADE
);
INSERT INTO "fee_accounts" VALUES(2001,2001,111445,18000,0,'Active');
INSERT INTO "fee_accounts" VALUES(2002,2002,57231,18000,0,'Active');
INSERT INTO "fee_accounts" VALUES(2003,2003,105286,38000,0,'Active');
INSERT INTO "fee_accounts" VALUES(2004,2004,43588,38000,15000,'Active');
INSERT INTO "fee_accounts" VALUES(2005,2005,114408,38000,0,'Active');
INSERT INTO "fee_accounts" VALUES(2006,2006,113111,38000,15000,'Active');
INSERT INTO "fee_accounts" VALUES(2007,2007,41450,65000,30000,'Active');
INSERT INTO "fee_accounts" VALUES(2008,2008,39473,65000,15000,'Active');
INSERT INTO "fee_accounts" VALUES(2009,2009,105361,0,0,'Active');
INSERT INTO "fee_accounts" VALUES(2010,2010,113292,38000,30000,'Active');
INSERT INTO "fee_accounts" VALUES(2011,2011,53433,0,0,'Active');
INSERT INTO "fee_accounts" VALUES(2012,2012,28951,65000,0,'Active');
INSERT INTO "fee_accounts" VALUES(2013,2013,84367,65000,0,'Active');
INSERT INTO "fee_accounts" VALUES(2014,2014,31195,0,0,'Active');
INSERT INTO "fee_accounts" VALUES(2015,2015,80483,65000,15000,'Active');
INSERT INTO "fee_accounts" VALUES(2016,2016,78246,38000,0,'Active');
INSERT INTO "fee_accounts" VALUES(2017,2017,93549,0,0,'Active');
INSERT INTO "fee_accounts" VALUES(2018,2018,61664,0,30000,'Active');
INSERT INTO "fee_accounts" VALUES(2019,2019,122889,18000,0,'Active');
INSERT INTO "fee_accounts" VALUES(2020,2020,84946,0,0,'Active');
INSERT INTO "fee_accounts" VALUES(2021,2021,44855,38000,30000,'Active');
INSERT INTO "fee_accounts" VALUES(2022,2022,51678,18000,15000,'Active');
INSERT INTO "fee_accounts" VALUES(2023,2023,35312,0,30000,'Active');
INSERT INTO "fee_accounts" VALUES(2024,2024,35827,38000,30000,'Active');
INSERT INTO "fee_accounts" VALUES(2025,2025,31210,18000,0,'Active');
INSERT INTO "fee_accounts" VALUES(2026,2026,66177,18000,30000,'Active');
INSERT INTO "fee_accounts" VALUES(2027,2027,33050,0,0,'Active');
INSERT INTO "fee_accounts" VALUES(2028,2028,104387,18000,0,'Active');
INSERT INTO "fee_accounts" VALUES(2029,2029,46745,18000,30000,'Active');
INSERT INTO "fee_accounts" VALUES(2030,2030,93990,0,30000,'Active');
INSERT INTO "fee_accounts" VALUES(2031,2031,40065,65000,0,'Active');
INSERT INTO "fee_accounts" VALUES(2032,2032,76598,18000,0,'Active');
INSERT INTO "fee_accounts" VALUES(2033,2033,93575,65000,0,'Active');
INSERT INTO "fee_accounts" VALUES(2034,2034,75104,18000,0,'Active');
INSERT INTO "fee_accounts" VALUES(2035,2035,73775,65000,0,'Active');
INSERT INTO "fee_accounts" VALUES(2036,2036,109473,18000,30000,'Active');
INSERT INTO "fee_accounts" VALUES(2037,2037,75730,0,30000,'Active');
INSERT INTO "fee_accounts" VALUES(2038,2038,108657,65000,0,'Active');
INSERT INTO "fee_accounts" VALUES(2039,2039,111067,18000,15000,'Active');
INSERT INTO "fee_accounts" VALUES(2040,2040,80849,65000,0,'Active');
INSERT INTO "fee_accounts" VALUES(2041,2041,62562,18000,0,'Active');
INSERT INTO "fee_accounts" VALUES(2042,2042,82396,0,0,'Active');
INSERT INTO "fee_accounts" VALUES(2043,2043,29241,38000,0,'Active');
INSERT INTO "fee_accounts" VALUES(2044,2044,39833,65000,30000,'Active');
INSERT INTO "fee_accounts" VALUES(2045,2045,88325,65000,0,'Active');
INSERT INTO "fee_accounts" VALUES(2046,2046,62559,18000,15000,'Active');
INSERT INTO "fee_accounts" VALUES(2047,2047,37936,18000,0,'Active');
INSERT INTO "fee_accounts" VALUES(2048,2048,62032,0,0,'Active');
INSERT INTO "fee_accounts" VALUES(2049,2049,119011,38000,30000,'Active');
INSERT INTO "fee_accounts" VALUES(2050,2050,82626,65000,15000,'Active');
INSERT INTO "fee_accounts" VALUES(2051,2051,123797,0,30000,'Active');
INSERT INTO "fee_accounts" VALUES(2052,2052,81310,0,0,'Active');
INSERT INTO "fee_accounts" VALUES(2053,2053,56098,0,0,'Active');
INSERT INTO "fee_accounts" VALUES(2054,2054,56572,65000,0,'Active');
INSERT INTO "fee_accounts" VALUES(2055,2055,29250,38000,0,'Active');
INSERT INTO "fee_accounts" VALUES(2056,2056,49324,38000,15000,'Active');
INSERT INTO "fee_accounts" VALUES(2057,2057,105348,65000,30000,'Active');
INSERT INTO "fee_accounts" VALUES(2058,2058,104680,18000,15000,'Active');
INSERT INTO "fee_accounts" VALUES(2059,2059,29931,38000,0,'Active');
INSERT INTO "fee_accounts" VALUES(2060,2060,50406,18000,0,'Active');
INSERT INTO "fee_accounts" VALUES(2061,2061,44517,18000,15000,'Active');
INSERT INTO "fee_accounts" VALUES(2062,2062,74447,0,0,'Active');
INSERT INTO "fee_accounts" VALUES(2063,2063,74161,18000,0,'Active');
INSERT INTO "fee_accounts" VALUES(2064,2064,32963,65000,0,'Active');
INSERT INTO "fee_accounts" VALUES(2065,2065,76924,65000,0,'Active');
INSERT INTO "fee_accounts" VALUES(2066,2066,75393,18000,0,'Active');
INSERT INTO "fee_accounts" VALUES(2067,2067,106430,0,0,'Active');
INSERT INTO "fee_accounts" VALUES(2068,2068,34390,18000,0,'Active');
INSERT INTO "fee_accounts" VALUES(2069,2069,49182,38000,15000,'Active');
INSERT INTO "fee_accounts" VALUES(2070,2070,115582,38000,0,'Active');
INSERT INTO "fee_accounts" VALUES(2071,2071,106575,0,0,'Active');
INSERT INTO "fee_accounts" VALUES(2072,2072,36101,0,15000,'Active');
INSERT INTO "fee_accounts" VALUES(2073,2073,74577,65000,30000,'Active');
INSERT INTO "fee_accounts" VALUES(2074,2074,73690,38000,0,'Active');
INSERT INTO "fee_accounts" VALUES(2075,2075,104224,18000,0,'Active');
INSERT INTO "fee_accounts" VALUES(2076,2076,95379,38000,0,'Active');
INSERT INTO "fee_accounts" VALUES(2077,2077,115060,38000,0,'Active');
INSERT INTO "fee_accounts" VALUES(2078,2078,110331,38000,30000,'Active');
INSERT INTO "fee_accounts" VALUES(2079,2079,40220,38000,0,'Active');
INSERT INTO "fee_accounts" VALUES(2080,2080,88360,38000,0,'Active');
INSERT INTO "fee_accounts" VALUES(2081,2081,49186,38000,0,'Active');
INSERT INTO "fee_accounts" VALUES(2082,2082,68686,0,0,'Active');
INSERT INTO "fee_accounts" VALUES(2083,2083,107948,0,15000,'Active');
INSERT INTO "fee_accounts" VALUES(2084,2084,115474,0,30000,'Active');
INSERT INTO "fee_accounts" VALUES(2085,2085,98491,0,0,'Active');
INSERT INTO "fee_accounts" VALUES(2086,2086,96217,65000,15000,'Active');
INSERT INTO "fee_accounts" VALUES(2087,2087,98692,38000,0,'Active');
INSERT INTO "fee_accounts" VALUES(2088,2088,59799,65000,0,'Active');
INSERT INTO "fee_accounts" VALUES(2089,2089,110468,18000,30000,'Active');
INSERT INTO "fee_accounts" VALUES(2090,2090,72004,38000,15000,'Active');
INSERT INTO "fee_accounts" VALUES(2091,2091,86950,38000,0,'Active');
INSERT INTO "fee_accounts" VALUES(2092,2092,31159,65000,15000,'Active');
INSERT INTO "fee_accounts" VALUES(2093,2093,94506,38000,0,'Active');
INSERT INTO "fee_accounts" VALUES(2094,2094,51346,65000,0,'Active');
INSERT INTO "fee_accounts" VALUES(2095,2095,102387,18000,0,'Active');
INSERT INTO "fee_accounts" VALUES(2096,2096,33106,65000,0,'Active');
INSERT INTO "fee_accounts" VALUES(2097,2097,77554,18000,0,'Active');
INSERT INTO "fee_accounts" VALUES(2098,2098,35589,38000,30000,'Active');
INSERT INTO "fee_accounts" VALUES(2099,2099,46653,65000,30000,'Active');
INSERT INTO "fee_accounts" VALUES(2100,2100,96855,0,0,'Active');
INSERT INTO "fee_accounts" VALUES(2101,2101,34805,18000,30000,'Active');
INSERT INTO "fee_accounts" VALUES(2102,2102,110261,38000,15000,'Active');
INSERT INTO "fee_accounts" VALUES(2103,2103,44762,0,15000,'Active');
INSERT INTO "fee_accounts" VALUES(2104,2104,105594,38000,0,'Active');
INSERT INTO "fee_accounts" VALUES(2105,2105,48511,0,0,'Active');
INSERT INTO "fee_accounts" VALUES(2106,2106,89239,38000,0,'Active');
INSERT INTO "fee_accounts" VALUES(2107,2107,82780,18000,0,'Active');
INSERT INTO "fee_accounts" VALUES(2108,2108,61377,0,0,'Active');
INSERT INTO "fee_accounts" VALUES(2109,2109,58528,18000,15000,'Active');
INSERT INTO "fee_accounts" VALUES(2110,2110,47794,18000,15000,'Active');
INSERT INTO "fee_accounts" VALUES(2111,2111,116908,38000,0,'Active');
INSERT INTO "fee_accounts" VALUES(2112,2112,76929,18000,0,'Active');
INSERT INTO "fee_accounts" VALUES(2113,2113,122519,18000,15000,'Active');
INSERT INTO "fee_accounts" VALUES(2114,2114,110333,18000,0,'Active');
INSERT INTO "fee_accounts" VALUES(2115,2115,44509,18000,30000,'Active');
INSERT INTO "fee_accounts" VALUES(2116,2116,49286,65000,0,'Active');
INSERT INTO "fee_accounts" VALUES(2117,2117,74952,38000,30000,'Active');
INSERT INTO "fee_accounts" VALUES(2118,2118,102520,0,15000,'Active');
INSERT INTO "fee_accounts" VALUES(2119,2119,88947,18000,0,'Active');
INSERT INTO "fee_accounts" VALUES(2120,2120,48987,65000,0,'Active');
INSERT INTO "fee_accounts" VALUES(2121,2121,72020,65000,15000,'Active');
INSERT INTO "fee_accounts" VALUES(2122,2122,79713,18000,30000,'Active');
INSERT INTO "fee_accounts" VALUES(2123,2123,55242,65000,0,'Active');
INSERT INTO "fee_accounts" VALUES(2124,2124,102787,0,0,'Active');
INSERT INTO "fee_accounts" VALUES(2125,2125,104410,18000,0,'Active');
INSERT INTO "fee_accounts" VALUES(2126,2126,121323,18000,30000,'Active');
INSERT INTO "fee_accounts" VALUES(2127,2127,39002,65000,15000,'Active');
INSERT INTO "fee_accounts" VALUES(2128,2128,63890,18000,0,'Active');
INSERT INTO "fee_accounts" VALUES(2129,2129,86684,18000,0,'Active');
INSERT INTO "fee_accounts" VALUES(2130,2130,98080,65000,0,'Active');
INSERT INTO "fee_accounts" VALUES(2131,2131,43021,65000,0,'Active');
INSERT INTO "fee_accounts" VALUES(2132,2132,51110,65000,0,'Active');
INSERT INTO "fee_accounts" VALUES(2133,2133,121500,38000,15000,'Active');
INSERT INTO "fee_accounts" VALUES(2134,2134,79591,18000,0,'Active');
INSERT INTO "fee_accounts" VALUES(2135,2135,56157,18000,15000,'Active');
INSERT INTO "fee_accounts" VALUES(2136,2136,38376,18000,0,'Active');
INSERT INTO "fee_accounts" VALUES(2137,2137,46033,18000,0,'Active');
INSERT INTO "fee_accounts" VALUES(2138,2138,123215,0,30000,'Active');
INSERT INTO "fee_accounts" VALUES(2139,2139,33184,18000,0,'Active');
INSERT INTO "fee_accounts" VALUES(2140,2140,79649,38000,15000,'Active');
INSERT INTO "fee_accounts" VALUES(2141,2141,66900,0,30000,'Active');
INSERT INTO "fee_accounts" VALUES(2142,2142,92989,65000,0,'Active');
INSERT INTO "fee_accounts" VALUES(2143,2143,34969,0,0,'Active');
INSERT INTO "fee_accounts" VALUES(2144,2144,118412,65000,15000,'Active');
INSERT INTO "fee_accounts" VALUES(2145,2145,41814,65000,0,'Active');
INSERT INTO "fee_accounts" VALUES(2146,2146,81804,38000,0,'Active');
INSERT INTO "fee_accounts" VALUES(2147,2147,122690,0,30000,'Active');
INSERT INTO "fee_accounts" VALUES(2148,2148,95006,0,0,'Active');
INSERT INTO "fee_accounts" VALUES(2149,2149,91946,38000,30000,'Active');
INSERT INTO "fee_accounts" VALUES(2150,2150,110572,65000,30000,'Active');
INSERT INTO "fee_accounts" VALUES(2151,2151,119147,18000,15000,'Active');
INSERT INTO "fee_accounts" VALUES(2152,2152,108057,65000,0,'Active');
INSERT INTO "fee_accounts" VALUES(2153,2153,56985,38000,0,'Active');
INSERT INTO "fee_accounts" VALUES(2154,2154,97993,38000,0,'Active');
INSERT INTO "fee_accounts" VALUES(2155,2155,44576,18000,15000,'Active');
INSERT INTO "fee_accounts" VALUES(2156,2156,99332,18000,30000,'Active');
INSERT INTO "fee_accounts" VALUES(2157,2157,34260,38000,0,'Active');
INSERT INTO "fee_accounts" VALUES(2158,2158,107809,38000,0,'Active');
INSERT INTO "fee_accounts" VALUES(2159,2159,31328,0,0,'Active');
INSERT INTO "fee_accounts" VALUES(2160,2160,94481,18000,30000,'Active');
INSERT INTO "fee_accounts" VALUES(2161,2161,54904,38000,0,'Active');
INSERT INTO "fee_accounts" VALUES(2162,2162,108619,65000,15000,'Active');
INSERT INTO "fee_accounts" VALUES(2163,2163,80213,0,15000,'Active');
INSERT INTO "fee_accounts" VALUES(2164,2164,73306,18000,0,'Active');
INSERT INTO "fee_accounts" VALUES(2165,2165,40020,18000,30000,'Active');
INSERT INTO "fee_accounts" VALUES(2166,2166,62814,65000,0,'Active');
INSERT INTO "fee_accounts" VALUES(2167,2167,38692,38000,0,'Active');
INSERT INTO "fee_accounts" VALUES(2168,2168,80627,38000,0,'Active');
CREATE TABLE prerequisites (
    course_code VARCHAR(15) NOT NULL,
    prereq_code VARCHAR(15) NOT NULL,
    PRIMARY KEY (course_code, prereq_code),
    FOREIGN KEY (course_code) REFERENCES courses(course_code) ON DELETE CASCADE,
    FOREIGN KEY (prereq_code) REFERENCES courses(course_code) ON DELETE CASCADE,
    CHECK (course_code <> prereq_code)
);
INSERT INTO "prerequisites" VALUES('26ECSC201','26ECSC101');
INSERT INTO "prerequisites" VALUES('26ECSC201','26ECSC102');
INSERT INTO "prerequisites" VALUES('26ECSC202','26ECSC101');
INSERT INTO "prerequisites" VALUES('26ECSC301','26ECSC202');
INSERT INTO "prerequisites" VALUES('26ECSC401','26ECSC201');
INSERT INTO "prerequisites" VALUES('26ECSC401','26ECSC301');
INSERT INTO "prerequisites" VALUES('26EECE201','26EECE101');
INSERT INTO "prerequisites" VALUES('26EECE202','26EECE102');
INSERT INTO "prerequisites" VALUES('26EECE301','26EECE101');
INSERT INTO "prerequisites" VALUES('26EECE301','26EECE201');
INSERT INTO "prerequisites" VALUES('26EECE401','26EECE202');
INSERT INTO "prerequisites" VALUES('26EADS201','26EADS101');
INSERT INTO "prerequisites" VALUES('26EADS201','26EADS102');
INSERT INTO "prerequisites" VALUES('26EADS202','26ECSC201');
INSERT INTO "prerequisites" VALUES('26EADS301','26EADS201');
INSERT INTO "prerequisites" VALUES('26EADS401','26EADS202');
INSERT INTO "prerequisites" VALUES('26EADS401','26ECSC201');
INSERT INTO "prerequisites" VALUES('26EMEC201','26EMEC101');
INSERT INTO "prerequisites" VALUES('26EMEC202','26EMEC101');
INSERT INTO "prerequisites" VALUES('26EMEC301','26EMEC201');
INSERT INTO "prerequisites" VALUES('26EMEC401','26EMEC301');
INSERT INTO "prerequisites" VALUES('26ECIV201','26ECIV101');
INSERT INTO "prerequisites" VALUES('26ECIV202','26ECIV101');
INSERT INTO "prerequisites" VALUES('26ECIV301','26ECIV102');
INSERT INTO "prerequisites" VALUES('26ECIV401','26ECIV201');
INSERT INTO "prerequisites" VALUES('26EROB201','26EROB102');
INSERT INTO "prerequisites" VALUES('26EROB202','26EROB101');
INSERT INTO "prerequisites" VALUES('26EROB301','26EROB201');
INSERT INTO "prerequisites" VALUES('26EROB401','26EROB301');
INSERT INTO "prerequisites" VALUES('26EBIO201','26EBIO101');
INSERT INTO "prerequisites" VALUES('26EBIO202','26EBIO102');
INSERT INTO "prerequisites" VALUES('26EBIO401','26EBIO202');
INSERT INTO "prerequisites" VALUES('26EARC201','26EARC101');
INSERT INTO "prerequisites" VALUES('26EARC301','26EARC202');
INSERT INTO "prerequisites" VALUES('26EARC401','26EARC301');
CREATE TABLE professors (
    prof_id INTEGER PRIMARY KEY NOT NULL,
    full_name VARCHAR(80) NOT NULL,
    dept_id INTEGER NOT NULL,
    designation VARCHAR(40) NOT NULL,
    salary INTEGER NOT NULL CHECK (salary >= 40000),
    hire_year INTEGER NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    research_area VARCHAR(80) NOT NULL,
    FOREIGN KEY (dept_id) REFERENCES departments(dept_id) ON UPDATE CASCADE
);
INSERT INTO "professors" VALUES(201,'Dr. Suresh Deshmukh',1,'Professor & Chair',171000,2008,'suresh.deshmukh@scholargrid.edu.in','Database Internals');
INSERT INTO "professors" VALUES(202,'Dr. Anand Kulkarni',1,'Professor',148000,2011,'anand.kulkarni@scholargrid.edu.in','Query Engines');
INSERT INTO "professors" VALUES(203,'Dr. Meera Joshi',1,'Associate Professor',120000,2018,'meera.joshi@scholargrid.edu.in','Cloud Systems');
INSERT INTO "professors" VALUES(204,'Prof. Pradeep Patil',1,'Assistant Professor',96000,2022,'pradeep.patil@scholargrid.edu.in','Applied Cryptography');
INSERT INTO "professors" VALUES(205,'Dr. Shobha Bhat',2,'Professor & Chair',167000,2008,'shobha.bhat@scholargrid.edu.in','Low-Power VLSI');
INSERT INTO "professors" VALUES(206,'Dr. Naveen Rao',2,'Professor',146000,2013,'naveen.rao@scholargrid.edu.in','Wireless MIMO');
INSERT INTO "professors" VALUES(207,'Dr. Kalpana Hegde',2,'Associate Professor',125000,2015,'kalpana.hegde@scholargrid.edu.in','Edge IoT Hardware');
INSERT INTO "professors" VALUES(208,'Prof. Ramesh Shetty',2,'Assistant Professor',97000,2022,'ramesh.shetty@scholargrid.edu.in','Optical Networks');
INSERT INTO "professors" VALUES(209,'Dr. Deepak Naik',3,'Professor & Chair',167000,2008,'deepak.naik@scholargrid.edu.in','Foundation Models');
INSERT INTO "professors" VALUES(210,'Dr. Savitha Kamat',3,'Professor',150000,2011,'savitha.kamat@scholargrid.edu.in','Knowledge Graphs');
INSERT INTO "professors" VALUES(211,'Dr. Kishore Reddy',3,'Associate Professor',125000,2016,'kishore.reddy@scholargrid.edu.in','Statistical Learning');
INSERT INTO "professors" VALUES(212,'Prof. Anjali Iyer',3,'Assistant Professor',95000,2021,'anjali.iyer@scholargrid.edu.in','Multimodal Vision');
INSERT INTO "professors" VALUES(213,'Dr. Subhash Menon',4,'Professor & Chair',165000,2005,'subhash.menon@scholargrid.edu.in','Aero-Thermodynamics');
INSERT INTO "professors" VALUES(214,'Dr. Madhavi Nair',4,'Professor',142000,2010,'madhavi.nair@scholargrid.edu.in','3D Metal Printing');
INSERT INTO "professors" VALUES(215,'Dr. Umesh Gowda',4,'Associate Professor',126000,2017,'umesh.gowda@scholargrid.edu.in','Smart Materials');
INSERT INTO "professors" VALUES(216,'Prof. Nirmala Desai',4,'Assistant Professor',94000,2021,'nirmala.desai@scholargrid.edu.in','Robotics Mechanics');
INSERT INTO "professors" VALUES(217,'Dr. Dinesh Sharma',5,'Professor & Chair',169000,2007,'dinesh.sharma@scholargrid.edu.in','Seismic Design');
INSERT INTO "professors" VALUES(218,'Dr. Rohini Verma',5,'Professor',147000,2013,'rohini.verma@scholargrid.edu.in','Urban Mobility');
INSERT INTO "professors" VALUES(219,'Dr. Satish Pawar',5,'Associate Professor',120000,2018,'satish.pawar@scholargrid.edu.in','Green Concrete');
INSERT INTO "professors" VALUES(220,'Prof. Geetha Jadhav',5,'Assistant Professor',98000,2022,'geetha.jadhav@scholargrid.edu.in','Water Systems');
INSERT INTO "professors" VALUES(221,'Dr. Mohan Chavan',6,'Professor & Chair',172000,2008,'mohan.chavan@scholargrid.edu.in','Swarm Robotics');
INSERT INTO "professors" VALUES(222,'Dr. Bharathi Shinde',6,'Professor',145000,2012,'bharathi.shinde@scholargrid.edu.in','Bio-Inspired Actuators');
INSERT INTO "professors" VALUES(223,'Dr. Yogesh Hiremath',6,'Associate Professor',125000,2017,'yogesh.hiremath@scholargrid.edu.in','Visual SLAM');
INSERT INTO "professors" VALUES(224,'Prof. Shilpa Biradar',6,'Assistant Professor',94000,2022,'shilpa.biradar@scholargrid.edu.in','Nonlinear Control');
INSERT INTO "professors" VALUES(225,'Dr. Rajendra Savadatti',7,'Professor & Chair',173000,2006,'rajendra.savadatti@scholargrid.edu.in','CRISPR Engineering');
INSERT INTO "professors" VALUES(226,'Dr. Seema Angadi',7,'Professor',149000,2011,'seema.angadi@scholargrid.edu.in','Computational Genomics');
INSERT INTO "professors" VALUES(227,'Dr. Vivek Bellad',7,'Associate Professor',123000,2015,'vivek.bellad@scholargrid.edu.in','Fermentation Tech');
INSERT INTO "professors" VALUES(228,'Prof. Archana Goudar',7,'Assistant Professor',98000,2022,'archana.goudar@scholargrid.edu.in','Biomaterials');
INSERT INTO "professors" VALUES(229,'Dr. Sanjay Mathad',8,'Professor & Chair',171000,2008,'sanjay.mathad@scholargrid.edu.in','Net-Zero Buildings');
INSERT INTO "professors" VALUES(230,'Dr. Hema Katti',8,'Professor',145000,2011,'hema.katti@scholargrid.edu.in','Transit Urbanism');
INSERT INTO "professors" VALUES(231,'Dr. Nitin Kamble',8,'Associate Professor',118000,2018,'nitin.kamble@scholargrid.edu.in','Generative Facades');
INSERT INTO "professors" VALUES(232,'Prof. Latha Shenoy',8,'Assistant Professor',92000,2023,'latha.shenoy@scholargrid.edu.in','Adaptive Reuse');
CREATE TABLE sections (
    section_id INTEGER PRIMARY KEY NOT NULL,
    course_code VARCHAR(15) NOT NULL,
    section_letter VARCHAR(5) NOT NULL,
    prof_id INTEGER NOT NULL,
    room_id VARCHAR(15) NOT NULL,
    term VARCHAR(20) NOT NULL,
    time_slot VARCHAR(40) NOT NULL,
    max_capacity INTEGER NOT NULL CHECK (max_capacity > 0),
    UNIQUE (course_code, section_letter, term),
    FOREIGN KEY (course_code) REFERENCES courses(course_code) ON UPDATE CASCADE,
    FOREIGN KEY (prof_id) REFERENCES professors(prof_id) ON UPDATE CASCADE,
    FOREIGN KEY (room_id) REFERENCES classrooms(room_id) ON UPDATE CASCADE
);
INSERT INTO "sections" VALUES(601,'26ECSC101','A',201,'DB-LAB1','Odd 2026','Mon/Wed/Fri 08:30',68);
INSERT INTO "sections" VALUES(602,'26ECSC102','A',202,'SYS-LAB','Odd 2026','Mon/Wed/Fri 09:45',68);
INSERT INTO "sections" VALUES(603,'26ECSC201','A',203,'DB-LAB1','Odd 2026','Mon/Wed/Fri 11:00',68);
INSERT INTO "sections" VALUES(604,'26ECSC201','B',204,'SYS-LAB','Odd 2026','Tue/Thu/Sat 11:00',68);
INSERT INTO "sections" VALUES(605,'26ECSC202','A',204,'SYS-LAB','Odd 2026','Tue/Thu/Sat 08:30',68);
INSERT INTO "sections" VALUES(606,'26ECSC202','B',201,'SYS-LAB','Odd 2026','Mon/Wed 14:30 (Lab)',68);
INSERT INTO "sections" VALUES(607,'26ECSC301','A',201,'DB-LAB1','Odd 2026','Tue/Thu/Sat 09:45',68);
INSERT INTO "sections" VALUES(608,'26ECSC401','A',202,'SYS-LAB','Odd 2026','Tue/Thu/Sat 11:00',68);
INSERT INTO "sections" VALUES(609,'26EECE101','A',207,'LH-201','Odd 2026','Mon/Wed 14:30 (Lab)',68);
INSERT INTO "sections" VALUES(610,'26EECE102','A',208,'VLSI-01','Odd 2026','Tue/Thu 14:30 (Lab)',68);
INSERT INTO "sections" VALUES(611,'26EECE201','A',205,'LH-201','Odd 2026','Mon/Wed/Fri 08:30',68);
INSERT INTO "sections" VALUES(612,'26EECE201','B',206,'VLSI-01','Odd 2026','Tue/Thu/Sat 08:30',68);
INSERT INTO "sections" VALUES(613,'26EECE202','A',206,'VLSI-01','Odd 2026','Mon/Wed/Fri 09:45',68);
INSERT INTO "sections" VALUES(614,'26EECE202','B',207,'VLSI-01','Odd 2026','Tue/Thu/Sat 09:45',68);
INSERT INTO "sections" VALUES(615,'26EECE301','A',207,'LH-201','Odd 2026','Mon/Wed/Fri 11:00',68);
INSERT INTO "sections" VALUES(616,'26EECE401','A',208,'VLSI-01','Odd 2026','Tue/Thu/Sat 08:30',68);
INSERT INTO "sections" VALUES(617,'26EADS101','A',209,'AI-POD1','Odd 2026','Tue/Thu/Sat 09:45',68);
INSERT INTO "sections" VALUES(618,'26EADS102','A',210,'GPU-LAB','Odd 2026','Tue/Thu/Sat 11:00',68);
INSERT INTO "sections" VALUES(619,'26EADS201','A',211,'AI-POD1','Odd 2026','Mon/Wed 14:30 (Lab)',68);
INSERT INTO "sections" VALUES(620,'26EADS201','B',212,'GPU-LAB','Odd 2026','Mon/Wed/Fri 09:45',68);
INSERT INTO "sections" VALUES(621,'26EADS202','A',212,'GPU-LAB','Odd 2026','Tue/Thu 14:30 (Lab)',68);
INSERT INTO "sections" VALUES(622,'26EADS202','B',209,'GPU-LAB','Odd 2026','Mon/Wed/Fri 11:00',68);
INSERT INTO "sections" VALUES(623,'26EADS301','A',209,'AI-POD1','Odd 2026','Mon/Wed/Fri 08:30',68);
INSERT INTO "sections" VALUES(624,'26EADS401','A',210,'GPU-LAB','Odd 2026','Mon/Wed/Fri 09:45',68);
INSERT INTO "sections" VALUES(625,'26EMEC101','A',215,'LH-401','Odd 2026','Mon/Wed/Fri 11:00',68);
INSERT INTO "sections" VALUES(626,'26EMEC102','A',216,'THM-LAB','Odd 2026','Tue/Thu/Sat 08:30',68);
INSERT INTO "sections" VALUES(627,'26EMEC201','A',213,'LH-401','Odd 2026','Tue/Thu/Sat 09:45',68);
INSERT INTO "sections" VALUES(628,'26EMEC201','B',214,'THM-LAB','Odd 2026','Tue/Thu 14:30 (Lab)',68);
INSERT INTO "sections" VALUES(629,'26EMEC202','A',214,'THM-LAB','Odd 2026','Tue/Thu/Sat 11:00',68);
INSERT INTO "sections" VALUES(630,'26EMEC202','B',215,'THM-LAB','Odd 2026','Mon/Wed/Fri 08:30',68);
INSERT INTO "sections" VALUES(631,'26EMEC301','A',215,'LH-401','Odd 2026','Mon/Wed 14:30 (Lab)',68);
INSERT INTO "sections" VALUES(632,'26EMEC401','A',216,'THM-LAB','Odd 2026','Tue/Thu 14:30 (Lab)',68);
INSERT INTO "sections" VALUES(633,'26ECIV101','A',217,'LH-501','Odd 2026','Mon/Wed/Fri 08:30',68);
INSERT INTO "sections" VALUES(634,'26ECIV102','A',218,'GEO-LAB','Odd 2026','Mon/Wed/Fri 09:45',68);
INSERT INTO "sections" VALUES(635,'26ECIV201','A',219,'LH-501','Odd 2026','Mon/Wed/Fri 11:00',68);
INSERT INTO "sections" VALUES(636,'26ECIV201','B',220,'GEO-LAB','Odd 2026','Tue/Thu/Sat 11:00',68);
INSERT INTO "sections" VALUES(637,'26ECIV202','A',220,'GEO-LAB','Odd 2026','Tue/Thu/Sat 08:30',68);
INSERT INTO "sections" VALUES(638,'26ECIV202','B',217,'GEO-LAB','Odd 2026','Mon/Wed 14:30 (Lab)',68);
INSERT INTO "sections" VALUES(639,'26ECIV301','A',217,'LH-501','Odd 2026','Tue/Thu/Sat 09:45',68);
INSERT INTO "sections" VALUES(640,'26ECIV401','A',218,'GEO-LAB','Odd 2026','Tue/Thu/Sat 11:00',68);
INSERT INTO "sections" VALUES(641,'26EROB101','A',223,'LH-601','Odd 2026','Mon/Wed 14:30 (Lab)',68);
INSERT INTO "sections" VALUES(642,'26EROB102','A',224,'ROS-LAB','Odd 2026','Tue/Thu 14:30 (Lab)',68);
INSERT INTO "sections" VALUES(643,'26EROB201','A',221,'LH-601','Odd 2026','Mon/Wed/Fri 08:30',68);
INSERT INTO "sections" VALUES(644,'26EROB201','B',222,'ROS-LAB','Odd 2026','Tue/Thu/Sat 08:30',68);
INSERT INTO "sections" VALUES(645,'26EROB202','A',222,'ROS-LAB','Odd 2026','Mon/Wed/Fri 09:45',68);
INSERT INTO "sections" VALUES(646,'26EROB202','B',223,'ROS-LAB','Odd 2026','Tue/Thu/Sat 09:45',68);
INSERT INTO "sections" VALUES(647,'26EROB301','A',223,'LH-601','Odd 2026','Mon/Wed/Fri 11:00',68);
INSERT INTO "sections" VALUES(648,'26EROB401','A',224,'ROS-LAB','Odd 2026','Tue/Thu/Sat 08:30',68);
INSERT INTO "sections" VALUES(649,'26EBIO101','A',225,'LH-701','Odd 2026','Tue/Thu/Sat 09:45',68);
INSERT INTO "sections" VALUES(650,'26EBIO102','A',226,'GEN-LAB','Odd 2026','Tue/Thu/Sat 11:00',68);
INSERT INTO "sections" VALUES(651,'26EBIO201','A',227,'LH-701','Odd 2026','Mon/Wed 14:30 (Lab)',68);
INSERT INTO "sections" VALUES(652,'26EBIO201','B',228,'GEN-LAB','Odd 2026','Mon/Wed/Fri 09:45',68);
INSERT INTO "sections" VALUES(653,'26EBIO202','A',228,'GEN-LAB','Odd 2026','Tue/Thu 14:30 (Lab)',68);
INSERT INTO "sections" VALUES(654,'26EBIO202','B',225,'GEN-LAB','Odd 2026','Mon/Wed/Fri 11:00',68);
INSERT INTO "sections" VALUES(655,'26EBIO301','A',225,'LH-701','Odd 2026','Mon/Wed/Fri 08:30',68);
INSERT INTO "sections" VALUES(656,'26EBIO401','A',226,'GEN-LAB','Odd 2026','Mon/Wed/Fri 09:45',68);
INSERT INTO "sections" VALUES(657,'26EARC101','A',231,'ST-801','Odd 2026','Mon/Wed/Fri 11:00',68);
INSERT INTO "sections" VALUES(658,'26EARC102','A',232,'ST-802','Odd 2026','Tue/Thu/Sat 08:30',68);
INSERT INTO "sections" VALUES(659,'26EARC201','A',229,'ST-801','Odd 2026','Tue/Thu/Sat 09:45',68);
INSERT INTO "sections" VALUES(660,'26EARC201','B',230,'ST-802','Odd 2026','Tue/Thu 14:30 (Lab)',68);
INSERT INTO "sections" VALUES(661,'26EARC202','A',230,'ST-802','Odd 2026','Tue/Thu/Sat 11:00',68);
INSERT INTO "sections" VALUES(662,'26EARC202','B',231,'ST-802','Odd 2026','Mon/Wed/Fri 08:30',68);
INSERT INTO "sections" VALUES(663,'26EARC301','A',231,'ST-801','Odd 2026','Mon/Wed 14:30 (Lab)',68);
INSERT INTO "sections" VALUES(664,'26EARC401','A',232,'ST-802','Odd 2026','Tue/Thu 14:30 (Lab)',68);
CREATE TABLE students (
    student_id INTEGER PRIMARY KEY NOT NULL,
    usn VARCHAR(20) UNIQUE NOT NULL,
    full_name VARCHAR(80) NOT NULL,
    gender VARCHAR(1) NOT NULL CHECK (gender IN ('M', 'F', 'O')),
    dept_id INTEGER NOT NULL,
    semester INTEGER NOT NULL CHECK (semester BETWEEN 1 AND 8),
    admission_year INTEGER NOT NULL,
    cgpa REAL NOT NULL CHECK (cgpa BETWEEN 0.0 AND 10.0),
    email VARCHAR(100) UNIQUE NOT NULL,
    city VARCHAR(50) NOT NULL,
    residence_type VARCHAR(20) NOT NULL,
    scholarship_tier VARCHAR(30) NOT NULL,
    FOREIGN KEY (dept_id) REFERENCES departments(dept_id) ON UPDATE CASCADE
);
INSERT INTO "students" VALUES(2001,'02SG26CS001','Amogh Menon','M',1,2,2026,7.72,'02sg26cs001@scholargrid.edu.in','Davangere','Hosteller','Regular');
INSERT INTO "students" VALUES(2002,'02SG24CS002','Anvi Pillai','F',1,6,2024,6.81,'02sg24cs002@scholargrid.edu.in','Shivamogga','Hosteller','Regular');
INSERT INTO "students" VALUES(2003,'02SG26CS003','Harshit Pillai','M',1,2,2026,7.59,'02sg26cs003@scholargrid.edu.in','Vijayapura','Day Scholar','Regular');
INSERT INTO "students" VALUES(2004,'02SG25CS004','Sangeetha Kulkarni','F',1,4,2025,8.59,'02sg25cs004@scholargrid.edu.in','Coimbatore','Hosteller','Honor Grant');
INSERT INTO "students" VALUES(2005,'02SG23CS005','Chinmay Goudar','M',1,7,2023,8.07,'02sg23cs005@scholargrid.edu.in','Udupi','Hosteller','Regular');
INSERT INTO "students" VALUES(2006,'02SG26CS006','Rutuja Jadhav','F',1,2,2026,8.59,'02sg26cs006@scholargrid.edu.in','Hubballi','Day Scholar','Honor Grant');
INSERT INTO "students" VALUES(2007,'02SG23CS007','Lakshya Deshmukh','M',1,7,2023,9.3,'02sg23cs007@scholargrid.edu.in','Shivamogga','Day Scholar','Dean''s Fellow');
INSERT INTO "students" VALUES(2008,'02SG26CS008','Khushi Chavan','F',1,2,2026,8.66,'02sg26cs008@scholargrid.edu.in','Pune','Day Scholar','Honor Grant');
INSERT INTO "students" VALUES(2009,'02SG24CS009','Ishaan Hiremath','M',1,5,2024,8.19,'02sg24cs009@scholargrid.edu.in','Shivamogga','Hosteller','Regular');
INSERT INTO "students" VALUES(2010,'02SG26CS010','Arundhati Iyer','F',1,2,2026,9.56,'02sg26cs010@scholargrid.edu.in','Dharwad','Hosteller','Dean''s Fellow');
INSERT INTO "students" VALUES(2011,'02SG24CS011','Sanket Bhat','M',1,6,2024,7.85,'02sg24cs011@scholargrid.edu.in','Kalaburagi','Day Scholar','Regular');
INSERT INTO "students" VALUES(2012,'02SG25CS012','Prisha Sharma','F',1,4,2025,8.4,'02sg25cs012@scholargrid.edu.in','Mangaluru','Hosteller','Regular');
INSERT INTO "students" VALUES(2013,'02SG26CS013','Chinmay Patil','M',1,2,2026,8.0,'02sg26cs013@scholargrid.edu.in','Udupi','Day Scholar','Regular');
INSERT INTO "students" VALUES(2014,'02SG24CS014','Pavithra Patil','F',1,6,2024,7.92,'02sg24cs014@scholargrid.edu.in','Mysuru','Day Scholar','Regular');
INSERT INTO "students" VALUES(2015,'02SG26CS015','Kunal Goudar','M',1,2,2026,8.89,'02sg26cs015@scholargrid.edu.in','Mangaluru','Day Scholar','Honor Grant');
INSERT INTO "students" VALUES(2016,'02SG24CS016','Pavithra Sharma','F',1,6,2024,8.42,'02sg24cs016@scholargrid.edu.in','Pune','Hosteller','Regular');
INSERT INTO "students" VALUES(2017,'02SG25CS017','Atharv Bhat','M',1,4,2025,7.41,'02sg25cs017@scholargrid.edu.in','Ballari','Hosteller','Regular');
INSERT INTO "students" VALUES(2018,'02SG23CS018','Mahi Shinde','F',1,7,2023,9.93,'02sg23cs018@scholargrid.edu.in','Davangere','Day Scholar','Dean''s Fellow');
INSERT INTO "students" VALUES(2019,'02SG24CS019','Vinay Goudar','M',1,6,2024,6.62,'02sg24cs019@scholargrid.edu.in','Udupi','Day Scholar','Regular');
INSERT INTO "students" VALUES(2020,'02SG26CS020','Aaradhya Bhat','F',1,2,2026,8.0,'02sg26cs020@scholargrid.edu.in','Coimbatore','Day Scholar','Regular');
INSERT INTO "students" VALUES(2021,'02SG23CS021','Gagan Reddy','M',1,8,2023,9.68,'02sg23cs021@scholargrid.edu.in','Belagavi','Hosteller','Dean''s Fellow');
INSERT INTO "students" VALUES(2022,'02SG23EC001','Naman Mittal','M',2,7,2023,8.69,'02sg23ec001@scholargrid.edu.in','Belagavi','Day Scholar','Honor Grant');
INSERT INTO "students" VALUES(2023,'02SG25EC002','Varsha Hiremath','F',2,3,2025,9.8,'02sg25ec002@scholargrid.edu.in','Chennai','Day Scholar','Dean''s Fellow');
INSERT INTO "students" VALUES(2024,'02SG23EC003','Sanket Katti','M',2,7,2023,9.74,'02sg23ec003@scholargrid.edu.in','Coimbatore','Day Scholar','Dean''s Fellow');
INSERT INTO "students" VALUES(2025,'02SG23EC004','Vidya Mittal','F',2,7,2023,7.95,'02sg23ec004@scholargrid.edu.in','Coimbatore','Day Scholar','Regular');
INSERT INTO "students" VALUES(2026,'02SG25EC005','Tarun Vyas','M',2,4,2025,9.28,'02sg25ec005@scholargrid.edu.in','Dharwad','Hosteller','Dean''s Fellow');
INSERT INTO "students" VALUES(2027,'02SG23EC006','Gauri Shinde','F',2,8,2023,8.01,'02sg23ec006@scholargrid.edu.in','Kalaburagi','Day Scholar','Regular');
INSERT INTO "students" VALUES(2028,'02SG24EC007','Tarun Shenoy','M',2,5,2024,6.06,'02sg24ec007@scholargrid.edu.in','Davangere','Hosteller','Regular');
INSERT INTO "students" VALUES(2029,'02SG23EC008','Mahi Mathad','F',2,7,2023,9.7,'02sg23ec008@scholargrid.edu.in','Vijayapura','Day Scholar','Dean''s Fellow');
INSERT INTO "students" VALUES(2030,'02SG25EC009','Shubham Naik','M',2,3,2025,9.63,'02sg25ec009@scholargrid.edu.in','Belagavi','Hosteller','Dean''s Fellow');
INSERT INTO "students" VALUES(2031,'02SG26EC010','Hamsa Deshmukh','F',2,2,2026,8.18,'02sg26ec010@scholargrid.edu.in','Pune','Day Scholar','Regular');
INSERT INTO "students" VALUES(2032,'02SG24EC011','Karan Bansal','M',2,5,2024,7.36,'02sg24ec011@scholargrid.edu.in','Udupi','Hosteller','Regular');
INSERT INTO "students" VALUES(2033,'02SG23EC012','Jhanvi Deshmukh','F',2,7,2023,8.42,'02sg23ec012@scholargrid.edu.in','Coimbatore','Day Scholar','Regular');
INSERT INTO "students" VALUES(2034,'02SG26EC013','Naman Vyas','M',2,2,2026,8.12,'02sg26ec013@scholargrid.edu.in','Bengaluru','Hosteller','Regular');
INSERT INTO "students" VALUES(2035,'02SG26EC014','Tejaswini Malhotra','F',2,2,2026,7.14,'02sg26ec014@scholargrid.edu.in','Davangere','Day Scholar','Regular');
INSERT INTO "students" VALUES(2036,'02SG23EC015','Karan Jadhav','M',2,7,2023,9.28,'02sg23ec015@scholargrid.edu.in','Ballari','Day Scholar','Dean''s Fellow');
INSERT INTO "students" VALUES(2037,'02SG24EC016','Charitha Katti','F',2,6,2024,9.21,'02sg24ec016@scholargrid.edu.in','Coimbatore','Hosteller','Dean''s Fellow');
INSERT INTO "students" VALUES(2038,'02SG23EC017','Raghav Kamat','M',2,7,2023,7.81,'02sg23ec017@scholargrid.edu.in','Ballari','Hosteller','Regular');
INSERT INTO "students" VALUES(2039,'02SG26EC018','Avni Savadatti','F',2,2,2026,8.88,'02sg26ec018@scholargrid.edu.in','Bengaluru','Hosteller','Honor Grant');
INSERT INTO "students" VALUES(2040,'02SG25EC019','Kunal Mathad','M',2,4,2025,7.69,'02sg25ec019@scholargrid.edu.in','Hubballi','Day Scholar','Regular');
INSERT INTO "students" VALUES(2041,'02SG23EC020','Charitha Shinde','F',2,8,2023,8.41,'02sg23ec020@scholargrid.edu.in','Belagavi','Day Scholar','Regular');
INSERT INTO "students" VALUES(2042,'02SG26EC021','Praveen Bellad','M',2,2,2026,7.71,'02sg26ec021@scholargrid.edu.in','Coimbatore','Day Scholar','Regular');
INSERT INTO "students" VALUES(2043,'02SG25AD001','Saurabh Shinde','M',3,4,2025,8.0,'02sg25ad001@scholargrid.edu.in','Dharwad','Day Scholar','Regular');
INSERT INTO "students" VALUES(2044,'02SG24AD002','Payal Mathad','F',3,6,2024,9.36,'02sg24ad002@scholargrid.edu.in','Pune','Day Scholar','Dean''s Fellow');
INSERT INTO "students" VALUES(2045,'02SG24AD003','Lakshya Malhotra','M',3,5,2024,8.41,'02sg24ad003@scholargrid.edu.in','Mangaluru','Day Scholar','Regular');
INSERT INTO "students" VALUES(2046,'02SG25AD004','Komal Joshi','F',3,3,2025,8.72,'02sg25ad004@scholargrid.edu.in','Ballari','Hosteller','Honor Grant');
INSERT INTO "students" VALUES(2047,'02SG25AD005','Abhinav Verma','M',3,4,2025,8.07,'02sg25ad005@scholargrid.edu.in','Coimbatore','Hosteller','Regular');
INSERT INTO "students" VALUES(2048,'02SG25AD006','Anvi Iyer','F',3,4,2025,6.45,'02sg25ad006@scholargrid.edu.in','Dharwad','Day Scholar','Regular');
INSERT INTO "students" VALUES(2049,'02SG25AD007','Praveen Shetty','M',3,3,2025,9.58,'02sg25ad007@scholargrid.edu.in','Vijayapura','Day Scholar','Dean''s Fellow');
INSERT INTO "students" VALUES(2050,'02SG26AD008','Anushka Angadi','F',3,2,2026,8.87,'02sg26ad008@scholargrid.edu.in','Coimbatore','Hosteller','Honor Grant');
INSERT INTO "students" VALUES(2051,'02SG23AD009','Kabir Mathad','M',3,7,2023,9.55,'02sg23ad009@scholargrid.edu.in','Hubballi','Day Scholar','Dean''s Fellow');
INSERT INTO "students" VALUES(2052,'02SG23AD010','Yamini Hegde','F',3,7,2023,8.29,'02sg23ad010@scholargrid.edu.in','Dharwad','Hosteller','Regular');
INSERT INTO "students" VALUES(2053,'02SG25AD011','Uday Jadhav','M',3,4,2025,7.41,'02sg25ad011@scholargrid.edu.in','Hubballi','Day Scholar','Regular');
INSERT INTO "students" VALUES(2054,'02SG24AD012','Khushi Verma','F',3,6,2024,8.44,'02sg24ad012@scholargrid.edu.in','Shivamogga','Hosteller','Regular');
INSERT INTO "students" VALUES(2055,'02SG26AD013','Raghav Kini','M',3,2,2026,8.29,'02sg26ad013@scholargrid.edu.in','Ballari','Hosteller','Regular');
INSERT INTO "students" VALUES(2056,'02SG25AD014','Yamini Chavan','F',3,4,2025,8.54,'02sg25ad014@scholargrid.edu.in','Hyderabad','Hosteller','Honor Grant');
INSERT INTO "students" VALUES(2057,'02SG25AD015','Ashwin Kamble','M',3,3,2025,9.2,'02sg25ad015@scholargrid.edu.in','Dharwad','Hosteller','Dean''s Fellow');
INSERT INTO "students" VALUES(2058,'02SG26AD016','Vanya Agarwal','F',3,2,2026,8.77,'02sg26ad016@scholargrid.edu.in','Dharwad','Hosteller','Honor Grant');
INSERT INTO "students" VALUES(2059,'02SG23AD017','Atharv Kini','M',3,8,2023,8.21,'02sg23ad017@scholargrid.edu.in','Ballari','Hosteller','Regular');
INSERT INTO "students" VALUES(2060,'02SG23AD018','Sakshi Rao','F',3,8,2023,7.52,'02sg23ad018@scholargrid.edu.in','Hyderabad','Hosteller','Regular');
INSERT INTO "students" VALUES(2061,'02SG23AD019','Atharv Kulkarni','M',3,7,2023,9.01,'02sg23ad019@scholargrid.edu.in','Mangaluru','Day Scholar','Honor Grant');
INSERT INTO "students" VALUES(2062,'02SG26AD020','Yamini Kini','F',3,2,2026,7.45,'02sg26ad020@scholargrid.edu.in','Davangere','Hosteller','Regular');
INSERT INTO "students" VALUES(2063,'02SG23AD021','Lakshya Jadhav','M',3,7,2023,7.71,'02sg23ad021@scholargrid.edu.in','Udupi','Hosteller','Regular');
INSERT INTO "students" VALUES(2064,'02SG24ME001','Neeraj Bhat','M',4,6,2024,8.05,'02sg24me001@scholargrid.edu.in','Belagavi','Day Scholar','Regular');
INSERT INTO "students" VALUES(2065,'02SG23ME002','Vidya Shetty','F',4,7,2023,7.12,'02sg23me002@scholargrid.edu.in','Udupi','Day Scholar','Regular');
INSERT INTO "students" VALUES(2066,'02SG25ME003','Naman Sharma','M',4,3,2025,6.79,'02sg25me003@scholargrid.edu.in','Udupi','Day Scholar','Regular');
INSERT INTO "students" VALUES(2067,'02SG25ME004','Myra Hegde','F',4,4,2025,8.47,'02sg25me004@scholargrid.edu.in','Mysuru','Hosteller','Regular');
INSERT INTO "students" VALUES(2068,'02SG24ME005','Uday Bellad','M',4,6,2024,8.17,'02sg24me005@scholargrid.edu.in','Shivamogga','Hosteller','Regular');
INSERT INTO "students" VALUES(2069,'02SG26ME006','Khushi Nair','F',4,2,2026,8.59,'02sg26me006@scholargrid.edu.in','Davangere','Hosteller','Honor Grant');
INSERT INTO "students" VALUES(2070,'02SG26ME007','Saurabh Kamble','M',4,2,2026,5.91,'02sg26me007@scholargrid.edu.in','Shivamogga','Day Scholar','Regular');
INSERT INTO "students" VALUES(2071,'02SG23ME008','Ramya Pawar','F',4,8,2023,6.75,'02sg23me008@scholargrid.edu.in','Bengaluru','Hosteller','Regular');
INSERT INTO "students" VALUES(2072,'02SG26ME009','Tushar Savadatti','M',4,2,2026,8.93,'02sg26me009@scholargrid.edu.in','Kalaburagi','Hosteller','Honor Grant');
INSERT INTO "students" VALUES(2073,'02SG26ME010','Arundhati Desai','F',4,2,2026,9.25,'02sg26me010@scholargrid.edu.in','Bengaluru','Day Scholar','Dean''s Fellow');
INSERT INTO "students" VALUES(2074,'02SG25ME011','Saurabh Kamat','M',4,3,2025,7.54,'02sg25me011@scholargrid.edu.in','Kalaburagi','Day Scholar','Regular');
INSERT INTO "students" VALUES(2075,'02SG24ME012','Anvi Savadatti','F',4,5,2024,7.16,'02sg24me012@scholargrid.edu.in','Hubballi','Day Scholar','Regular');
INSERT INTO "students" VALUES(2076,'02SG24ME013','Sanket Agarwal','M',4,5,2024,8.01,'02sg24me013@scholargrid.edu.in','Hubballi','Day Scholar','Regular');
INSERT INTO "students" VALUES(2077,'02SG23ME014','Avni Jadhav','F',4,8,2023,7.21,'02sg23me014@scholargrid.edu.in','Bengaluru','Day Scholar','Regular');
INSERT INTO "students" VALUES(2078,'02SG23ME015','Jatin Kulkarni','M',4,8,2023,9.39,'02sg23me015@scholargrid.edu.in','Pune','Day Scholar','Dean''s Fellow');
INSERT INTO "students" VALUES(2079,'02SG24ME016','Swati Rao','F',4,6,2024,7.77,'02sg24me016@scholargrid.edu.in','Hyderabad','Hosteller','Regular');
INSERT INTO "students" VALUES(2080,'02SG23ME017','Mayank Bansal','M',4,7,2023,7.76,'02sg23me017@scholargrid.edu.in','Bengaluru','Hosteller','Regular');
INSERT INTO "students" VALUES(2081,'02SG25ME018','Aaradhya Shenoy','F',4,4,2025,7.49,'02sg25me018@scholargrid.edu.in','Mangaluru','Hosteller','Regular');
INSERT INTO "students" VALUES(2082,'02SG26ME019','Raghav Rao','M',4,2,2026,7.72,'02sg26me019@scholargrid.edu.in','Chennai','Hosteller','Regular');
INSERT INTO "students" VALUES(2083,'02SG23ME020','Anushka Kini','F',4,7,2023,8.75,'02sg23me020@scholargrid.edu.in','Dharwad','Day Scholar','Honor Grant');
INSERT INTO "students" VALUES(2084,'02SG26ME021','Ishaan Sharma','M',4,2,2026,9.25,'02sg26me021@scholargrid.edu.in','Pune','Hosteller','Dean''s Fellow');
INSERT INTO "students" VALUES(2085,'02SG26CV001','Lakshya Patil','M',5,2,2026,7.32,'02sg26cv001@scholargrid.edu.in','Hubballi','Day Scholar','Regular');
INSERT INTO "students" VALUES(2086,'02SG24CV002','Anushka Naik','F',5,5,2024,8.92,'02sg24cv002@scholargrid.edu.in','Davangere','Hosteller','Honor Grant');
INSERT INTO "students" VALUES(2087,'02SG23CV003','Kabir Mittal','M',5,8,2023,8.04,'02sg23cv003@scholargrid.edu.in','Coimbatore','Hosteller','Regular');
INSERT INTO "students" VALUES(2088,'02SG23CV004','Komal Angadi','F',5,8,2023,7.94,'02sg23cv004@scholargrid.edu.in','Chennai','Hosteller','Regular');
INSERT INTO "students" VALUES(2089,'02SG24CV005','Mihir Jadhav','M',5,5,2024,9.94,'02sg24cv005@scholargrid.edu.in','Hyderabad','Hosteller','Dean''s Fellow');
INSERT INTO "students" VALUES(2090,'02SG25CV006','Rhea Savadatti','F',5,3,2025,8.58,'02sg25cv006@scholargrid.edu.in','Mysuru','Day Scholar','Honor Grant');
INSERT INTO "students" VALUES(2091,'02SG23CV007','Harshit Desai','M',5,7,2023,6.31,'02sg23cv007@scholargrid.edu.in','Vijayapura','Day Scholar','Regular');
INSERT INTO "students" VALUES(2092,'02SG23CV008','Sakshi Kamat','F',5,7,2023,9.13,'02sg23cv008@scholargrid.edu.in','Mysuru','Day Scholar','Honor Grant');
INSERT INTO "students" VALUES(2093,'02SG25CV009','Atharv Pillai','M',5,4,2025,8.01,'02sg25cv009@scholargrid.edu.in','Mysuru','Day Scholar','Regular');
INSERT INTO "students" VALUES(2094,'02SG26CV010','Charitha Kulkarni','F',5,2,2026,7.55,'02sg26cv010@scholargrid.edu.in','Udupi','Day Scholar','Regular');
INSERT INTO "students" VALUES(2095,'02SG25CV011','Kabir Pawar','M',5,3,2025,7.69,'02sg25cv011@scholargrid.edu.in','Pune','Day Scholar','Regular');
INSERT INTO "students" VALUES(2096,'02SG26CV012','Tejaswini Mittal','F',5,2,2026,7.69,'02sg26cv012@scholargrid.edu.in','Udupi','Hosteller','Regular');
INSERT INTO "students" VALUES(2097,'02SG23CV013','Rakesh Iyer','M',5,7,2023,7.27,'02sg23cv013@scholargrid.edu.in','Dharwad','Hosteller','Regular');
INSERT INTO "students" VALUES(2098,'02SG25CV014','Saanvi Savadatti','F',5,3,2025,9.31,'02sg25cv014@scholargrid.edu.in','Chennai','Hosteller','Dean''s Fellow');
INSERT INTO "students" VALUES(2099,'02SG23CV015','Ashwin Kamat','M',5,8,2023,9.46,'02sg23cv015@scholargrid.edu.in','Udupi','Hosteller','Dean''s Fellow');
INSERT INTO "students" VALUES(2100,'02SG23CV016','Soumya Shenoy','F',5,7,2023,7.98,'02sg23cv016@scholargrid.edu.in','Mysuru','Hosteller','Regular');
INSERT INTO "students" VALUES(2101,'02SG24CV017','Naman Goudar','M',5,5,2024,9.72,'02sg24cv017@scholargrid.edu.in','Belagavi','Hosteller','Dean''s Fellow');
INSERT INTO "students" VALUES(2102,'02SG23CV018','Sakshi Kamble','F',5,8,2023,8.86,'02sg23cv018@scholargrid.edu.in','Pune','Day Scholar','Honor Grant');
INSERT INTO "students" VALUES(2103,'02SG24CV019','Chinmay Savadatti','M',5,6,2024,8.58,'02sg24cv019@scholargrid.edu.in','Pune','Hosteller','Honor Grant');
INSERT INTO "students" VALUES(2104,'02SG25CV020','Payal Jadhav','F',5,4,2025,8.33,'02sg25cv020@scholargrid.edu.in','Hubballi','Hosteller','Regular');
INSERT INTO "students" VALUES(2105,'02SG26CV021','Abhinav Kulkarni','M',5,2,2026,7.34,'02sg26cv021@scholargrid.edu.in','Mangaluru','Day Scholar','Regular');
INSERT INTO "students" VALUES(2106,'02SG23RB001','Vihaan Hiremath','M',6,7,2023,7.48,'02sg23rb001@scholargrid.edu.in','Bengaluru','Hosteller','Regular');
INSERT INTO "students" VALUES(2107,'02SG26RB002','Deepika Joshi','F',6,2,2026,8.26,'02sg26rb002@scholargrid.edu.in','Pune','Hosteller','Regular');
INSERT INTO "students" VALUES(2108,'02SG26RB003','Atharv Gowda','M',6,2,2026,7.95,'02sg26rb003@scholargrid.edu.in','Kalaburagi','Hosteller','Regular');
INSERT INTO "students" VALUES(2109,'02SG26RB004','Shraddha Pawar','F',6,2,2026,9.06,'02sg26rb004@scholargrid.edu.in','Coimbatore','Hosteller','Honor Grant');
INSERT INTO "students" VALUES(2110,'02SG23RB005','Vinay Deshmukh','M',6,7,2023,8.78,'02sg23rb005@scholargrid.edu.in','Dharwad','Hosteller','Honor Grant');
INSERT INTO "students" VALUES(2111,'02SG26RB006','Prisha Shenoy','F',6,2,2026,7.78,'02sg26rb006@scholargrid.edu.in','Pune','Day Scholar','Regular');
INSERT INTO "students" VALUES(2112,'02SG23RB007','Lakshya Biradar','M',6,7,2023,7.33,'02sg23rb007@scholargrid.edu.in','Mangaluru','Hosteller','Regular');
INSERT INTO "students" VALUES(2113,'02SG25RB008','Anushka Desai','F',6,3,2025,9.16,'02sg25rb008@scholargrid.edu.in','Belagavi','Hosteller','Honor Grant');
INSERT INTO "students" VALUES(2114,'02SG24RB009','Lakshya Katti','M',6,6,2024,7.31,'02sg24rb009@scholargrid.edu.in','Vijayapura','Hosteller','Regular');
INSERT INTO "students" VALUES(2115,'02SG23RB010','Gauri Desai','F',6,8,2023,9.94,'02sg23rb010@scholargrid.edu.in','Chennai','Day Scholar','Dean''s Fellow');
INSERT INTO "students" VALUES(2116,'02SG26RB011','Praveen Kulkarni','M',6,2,2026,8.25,'02sg26rb011@scholargrid.edu.in','Udupi','Day Scholar','Regular');
INSERT INTO "students" VALUES(2117,'02SG25RB012','Trisha Bellad','F',6,3,2025,9.94,'02sg25rb012@scholargrid.edu.in','Mysuru','Day Scholar','Dean''s Fellow');
INSERT INTO "students" VALUES(2118,'02SG24RB013','Uday Gowda','M',6,6,2024,8.57,'02sg24rb013@scholargrid.edu.in','Udupi','Day Scholar','Honor Grant');
INSERT INTO "students" VALUES(2119,'02SG26RB014','Yamini Kapoor','F',6,2,2026,8.21,'02sg26rb014@scholargrid.edu.in','Hubballi','Day Scholar','Regular');
INSERT INTO "students" VALUES(2120,'02SG24RB015','Kabir Iyer','M',6,5,2024,8.06,'02sg24rb015@scholargrid.edu.in','Shivamogga','Day Scholar','Regular');
INSERT INTO "students" VALUES(2121,'02SG25RB016','Aaradhya Patil','F',6,3,2025,8.84,'02sg25rb016@scholargrid.edu.in','Bengaluru','Hosteller','Honor Grant');
INSERT INTO "students" VALUES(2122,'02SG25RB017','Lohith Rao','M',6,3,2025,9.94,'02sg25rb017@scholargrid.edu.in','Pune','Hosteller','Dean''s Fellow');
INSERT INTO "students" VALUES(2123,'02SG24RB018','Anushka Hegde','F',6,5,2024,7.54,'02sg24rb018@scholargrid.edu.in','Hubballi','Day Scholar','Regular');
INSERT INTO "students" VALUES(2124,'02SG24RB019','Sanket Bansal','M',6,5,2024,8.36,'02sg24rb019@scholargrid.edu.in','Udupi','Hosteller','Regular');
INSERT INTO "students" VALUES(2125,'02SG23RB020','Rhea Pawar','F',6,8,2023,8.12,'02sg23rb020@scholargrid.edu.in','Hubballi','Day Scholar','Regular');
INSERT INTO "students" VALUES(2126,'02SG23RB021','Sanket Vyas','M',6,8,2023,9.94,'02sg23rb021@scholargrid.edu.in','Davangere','Hosteller','Dean''s Fellow');
INSERT INTO "students" VALUES(2127,'02SG24BT001','Reyansh Menon','M',7,5,2024,8.9,'02sg24bt001@scholargrid.edu.in','Mangaluru','Day Scholar','Honor Grant');
INSERT INTO "students" VALUES(2128,'02SG23BT002','Monika Sharma','F',7,8,2023,6.63,'02sg23bt002@scholargrid.edu.in','Coimbatore','Hosteller','Regular');
INSERT INTO "students" VALUES(2129,'02SG26BT003','Lohith Gowda','M',7,2,2026,8.15,'02sg26bt003@scholargrid.edu.in','Ballari','Day Scholar','Regular');
INSERT INTO "students" VALUES(2130,'02SG25BT004','Myra Bellad','F',7,3,2025,8.12,'02sg25bt004@scholargrid.edu.in','Hubballi','Day Scholar','Regular');
INSERT INTO "students" VALUES(2131,'02SG23BT005','Tarun Bellad','M',7,7,2023,7.82,'02sg23bt005@scholargrid.edu.in','Davangere','Hosteller','Regular');
INSERT INTO "students" VALUES(2132,'02SG24BT006','Tejaswini Verma','F',7,5,2024,7.91,'02sg24bt006@scholargrid.edu.in','Mysuru','Hosteller','Regular');
INSERT INTO "students" VALUES(2133,'02SG23BT007','Piyush Malhotra','M',7,7,2023,8.68,'02sg23bt007@scholargrid.edu.in','Dharwad','Day Scholar','Honor Grant');
INSERT INTO "students" VALUES(2134,'02SG25BT008','Lavanya Kamat','F',7,4,2025,7.21,'02sg25bt008@scholargrid.edu.in','Ballari','Day Scholar','Regular');
INSERT INTO "students" VALUES(2135,'02SG23BT009','Jatin Savadatti','M',7,8,2023,8.88,'02sg23bt009@scholargrid.edu.in','Coimbatore','Hosteller','Honor Grant');
INSERT INTO "students" VALUES(2136,'02SG26BT010','Anvi Menon','F',7,2,2026,7.34,'02sg26bt010@scholargrid.edu.in','Kalaburagi','Day Scholar','Regular');
INSERT INTO "students" VALUES(2137,'02SG25BT011','Dhruv Angadi','M',7,3,2025,6.82,'02sg25bt011@scholargrid.edu.in','Hyderabad','Hosteller','Regular');
INSERT INTO "students" VALUES(2138,'02SG23BT012','Avni Kapoor','F',7,8,2023,9.44,'02sg23bt012@scholargrid.edu.in','Mysuru','Hosteller','Dean''s Fellow');
INSERT INTO "students" VALUES(2139,'02SG24BT013','Sanket Verma','M',7,6,2024,8.24,'02sg24bt013@scholargrid.edu.in','Mangaluru','Hosteller','Regular');
INSERT INTO "students" VALUES(2140,'02SG23BT014','Anushka Mittal','F',7,8,2023,8.69,'02sg23bt014@scholargrid.edu.in','Hubballi','Day Scholar','Honor Grant');
INSERT INTO "students" VALUES(2141,'02SG23BT015','Amogh Shinde','M',7,7,2023,9.56,'02sg23bt015@scholargrid.edu.in','Vijayapura','Day Scholar','Dean''s Fellow');
INSERT INTO "students" VALUES(2142,'02SG23BT016','Deepika Vyas','F',7,8,2023,6.3,'02sg23bt016@scholargrid.edu.in','Mangaluru','Hosteller','Regular');
INSERT INTO "students" VALUES(2143,'02SG25BT017','Kabir Angadi','M',7,3,2025,8.12,'02sg25bt017@scholargrid.edu.in','Coimbatore','Hosteller','Regular');
INSERT INTO "students" VALUES(2144,'02SG25BT018','Khushi Malhotra','F',7,3,2025,8.63,'02sg25bt018@scholargrid.edu.in','Shivamogga','Hosteller','Honor Grant');
INSERT INTO "students" VALUES(2145,'02SG24BT019','Sanket Naik','M',7,6,2024,7.65,'02sg24bt019@scholargrid.edu.in','Pune','Day Scholar','Regular');
INSERT INTO "students" VALUES(2146,'02SG23BT020','Anvi Verma','F',7,7,2023,7.4,'02sg23bt020@scholargrid.edu.in','Dharwad','Day Scholar','Regular');
INSERT INTO "students" VALUES(2147,'02SG23BT021','Neeraj Gowda','M',7,8,2023,9.94,'02sg23bt021@scholargrid.edu.in','Mysuru','Day Scholar','Dean''s Fellow');
INSERT INTO "students" VALUES(2148,'02SG23AR001','Shubham Goudar','M',8,8,2023,8.46,'02sg23ar001@scholargrid.edu.in','Hyderabad','Hosteller','Regular');
INSERT INTO "students" VALUES(2149,'02SG25AR002','Tejaswini Kulkarni','F',8,4,2025,9.39,'02sg25ar002@scholargrid.edu.in','Belagavi','Day Scholar','Dean''s Fellow');
INSERT INTO "students" VALUES(2150,'02SG25AR003','Mayank Rao','M',8,3,2025,9.38,'02sg25ar003@scholargrid.edu.in','Pune','Day Scholar','Dean''s Fellow');
INSERT INTO "students" VALUES(2151,'02SG26AR004','Jhanvi Naik','F',8,2,2026,9.0,'02sg26ar004@scholargrid.edu.in','Vijayapura','Day Scholar','Honor Grant');
INSERT INTO "students" VALUES(2152,'02SG23AR005','Atharv Deshmukh','M',8,7,2023,8.02,'02sg23ar005@scholargrid.edu.in','Belagavi','Day Scholar','Regular');
INSERT INTO "students" VALUES(2153,'02SG24AR006','Shraddha Chavan','F',8,6,2024,7.25,'02sg24ar006@scholargrid.edu.in','Coimbatore','Hosteller','Regular');
INSERT INTO "students" VALUES(2154,'02SG23AR007','Uday Mathad','M',8,8,2023,6.96,'02sg23ar007@scholargrid.edu.in','Shivamogga','Day Scholar','Regular');
INSERT INTO "students" VALUES(2155,'02SG23AR008','Nivedha Kamble','F',8,7,2023,8.64,'02sg23ar008@scholargrid.edu.in','Kalaburagi','Day Scholar','Honor Grant');
INSERT INTO "students" VALUES(2156,'02SG26AR009','Reyansh Jadhav','M',8,2,2026,9.75,'02sg26ar009@scholargrid.edu.in','Hyderabad','Hosteller','Dean''s Fellow');
INSERT INTO "students" VALUES(2157,'02SG25AR010','Lavanya Rao','F',8,4,2025,6.98,'02sg25ar010@scholargrid.edu.in','Mysuru','Day Scholar','Regular');
INSERT INTO "students" VALUES(2158,'02SG26AR011','Soham Hegde','M',8,2,2026,7.46,'02sg26ar011@scholargrid.edu.in','Kalaburagi','Hosteller','Regular');
INSERT INTO "students" VALUES(2159,'02SG25AR012','Anvi Katti','F',8,3,2025,8.28,'02sg25ar012@scholargrid.edu.in','Dharwad','Day Scholar','Regular');
INSERT INTO "students" VALUES(2160,'02SG23AR013','Shubham Vyas','M',8,7,2023,9.49,'02sg23ar013@scholargrid.edu.in','Hubballi','Day Scholar','Dean''s Fellow');
INSERT INTO "students" VALUES(2161,'02SG24AR014','Ira Bansal','F',8,6,2024,8.29,'02sg24ar014@scholargrid.edu.in','Belagavi','Day Scholar','Regular');
INSERT INTO "students" VALUES(2162,'02SG26AR015','Rishabh Reddy','M',8,2,2026,8.81,'02sg26ar015@scholargrid.edu.in','Davangere','Hosteller','Honor Grant');
INSERT INTO "students" VALUES(2163,'02SG26AR016','Varsha Deshmukh','F',8,2,2026,8.76,'02sg26ar016@scholargrid.edu.in','Hyderabad','Day Scholar','Honor Grant');
INSERT INTO "students" VALUES(2164,'02SG24AR017','Vinay Bhat','M',8,6,2024,8.06,'02sg24ar017@scholargrid.edu.in','Belagavi','Hosteller','Regular');
INSERT INTO "students" VALUES(2165,'02SG24AR018','Varsha Kamat','F',8,6,2024,9.61,'02sg24ar018@scholargrid.edu.in','Belagavi','Day Scholar','Dean''s Fellow');
INSERT INTO "students" VALUES(2166,'02SG25AR019','Chetan Mittal','M',8,3,2025,7.17,'02sg25ar019@scholargrid.edu.in','Coimbatore','Hosteller','Regular');
INSERT INTO "students" VALUES(2167,'02SG23AR020','Sangeetha Shinde','F',8,8,2023,7.39,'02sg23ar020@scholargrid.edu.in','Pune','Day Scholar','Regular');
INSERT INTO "students" VALUES(2168,'02SG24AR021','Shubham Kamat','M',8,6,2024,7.68,'02sg24ar021@scholargrid.edu.in','Coimbatore','Hosteller','Regular');
CREATE INDEX idx_students_dept_cgpa ON students(dept_id, cgpa DESC);
CREATE INDEX idx_students_city ON students(city);
CREATE INDEX idx_enrollments_student ON enrollments(student_id);
CREATE INDEX idx_enrollments_grade ON enrollments(grade);
CREATE INDEX idx_professors_salary ON professors(salary DESC);
CREATE VIEW v_attendance_eligibility AS
SELECT s.usn, s.full_name AS student_name, d.dept_code, c.course_code, c.title AS course_title,
       e.classes_held, e.classes_attended,
       ROUND((e.classes_attended * 100.0) / e.classes_held, 2) AS attendance_pct,
       CASE WHEN (e.classes_attended * 100.0 / e.classes_held) >= 75.0 THEN 'Eligible'
            WHEN (e.classes_attended * 100.0 / e.classes_held) >= 65.0 THEN 'Conditional'
            ELSE 'Not Eligible' END AS eligibility_status,
       CASE WHEN (e.classes_attended * 100.0 / e.classes_held) >= 75.0 THEN 0
            ELSE (3 * e.classes_held - 4 * e.classes_attended) END AS classes_needed_for_75
FROM enrollments e
JOIN students s ON e.student_id = s.student_id
JOIN sections sec ON e.section_id = sec.section_id
JOIN courses c ON sec.course_code = c.course_code
JOIN departments d ON s.dept_id = d.dept_id;
CREATE VIEW v_department_analytics AS
SELECT d.dept_code, d.dept_name, d.annual_budget,
       COUNT(DISTINCT s.student_id) AS total_students,
       ROUND(AVG(s.cgpa), 2) AS avg_cgpa,
       (SELECT COUNT(*) FROM professors p WHERE p.dept_id = d.dept_id) AS faculty_count,
       (SELECT ROUND(AVG(p.salary), 0) FROM professors p WHERE p.dept_id = d.dept_id) AS avg_faculty_salary,
       (SELECT COUNT(*) FROM courses c WHERE c.dept_id = d.dept_id) AS course_count
FROM departments d
LEFT JOIN students s ON d.dept_id = s.dept_id
GROUP BY d.dept_id;
CREATE VIEW v_student_transcript AS
SELECT s.student_id, s.usn, s.full_name, d.dept_code, c.course_code, c.title AS course_title,
       c.credits, p.full_name AS instructor, e.total_marks, e.grade, e.grade_points
FROM enrollments e
JOIN students s ON e.student_id = s.student_id
JOIN sections sec ON e.section_id = sec.section_id
JOIN courses c ON sec.course_code = c.course_code
JOIN professors p ON sec.prof_id = p.prof_id
JOIN departments d ON s.dept_id = d.dept_id;
CREATE VIEW v_honors_roll AS
SELECT s.usn, s.full_name, d.dept_code, s.semester, s.cgpa, s.scholarship_tier,
       ROUND(AVG(e.classes_attended * 100.0 / e.classes_held), 2) AS avg_attendance
FROM students s
JOIN departments d ON s.dept_id = d.dept_id
JOIN enrollments e ON s.student_id = e.student_id
GROUP BY s.student_id
HAVING s.cgpa >= 9.0 AND avg_attendance >= 80.0
ORDER BY s.cgpa DESC;
CREATE TRIGGER trg_validate_attendance_insert
BEFORE INSERT ON enrollments
BEGIN
    SELECT CASE
        WHEN NEW.classes_attended > NEW.classes_held THEN
            RAISE(ABORT, 'Constraint Violation: classes_attended cannot exceed classes_held')
    END;
END;
COMMIT;