INSERT INTO dbo.profesores (nombre, apellidos, despacho, telefono, es_doctor) VALUES
('Carlos', 'Gómez Ruiz', 'D101', '3001110001', 1),
('María', 'López Fernández', 'D102', '3001110002', 1),
('Juan', 'Martínez Torres', 'D103', '3001110003', 0),
('Ana', 'García Pérez', 'D104', '3001110004', 1),
('Luis', 'Rodríguez Castro', 'D105', '3001110005', 0),
('Elena', 'Sánchez Mora', 'D106', '3001110006', 1),
('Pablo', 'Jiménez Rivas', 'D107', '3001110007', 0),
('Lucía', 'Hernández Soto', 'D108', '3001110008', 1),
('Miguel', 'Romero Díaz', 'D109', '3001110009', 0),
('Sofía', 'Vargas León', 'D110', '3001110010', 1);
GO

INSERT INTO dbo.proyectos (codigo_referencia, nombre, acronimo, presupuesto_total, programa_financiador, fecha_inicio, fecha_fin, descripcion) VALUES
('PRJ-001','Sistema Inteligente de Monitoreo','SIM',200000,'MinCiencias','2023-01-01','2024-12-31','Proyecto IA'),
('PRJ-002','Plataforma Educativa Adaptativa','PEA',150000,'UE','2022-03-01','2024-05-15','Educación digital'),
('PRJ-003','Robótica Asistiva','ROB-AS',300000,'COLCIENCIAS','2021-08-10','2025-08-10','Robots para rehabilitación'),
('PRJ-004','Análisis de Datos Climáticos','ADC',100000,'NASA','2024-02-01','2026-02-01','Clima y predicción'),
('PRJ-005','Red de Sensores Inteligentes','RSI',250000,'MinTIC','2023-06-01','2025-06-01','IoT en ciudades'),
('PRJ-006','Biotecnología Aplicada','BIO-AP',280000,'BIOCOL','2022-11-01','2024-11-01','Cultivos in vitro'),
('PRJ-007','Ciberseguridad en Redes','CYBER',130000,'UE','2023-04-01','2026-01-31','Seguridad avanzada'),
('PRJ-008','Movilidad Urbana Inteligente','MUI',350000,'Banco Mundial','2024-01-01','2027-01-01','Transporte inteligente'),
('PRJ-009','Desarrollo de Energías Renovables','DER',500000,'USAID','2023-01-15','2026-12-15','Energía solar/eólica'),
('PRJ-010','Aprendizaje Profundo Explicable','XAI',220000,'Google Research','2024-03-01','2025-12-31','IA explicable');
GO

INSERT INTO dbo.lineas_investigacion (codigo_linea_investigacion, nombre) VALUES
('LIN-01','Inteligencia Artificial'),
('LIN-02','Robótica'),
('LIN-03','Educación Virtual'),
('LIN-04','Ciberseguridad'),
('LIN-05','Biotecnología'),
('LIN-06','Big Data'),
('LIN-07','Energías Renovables'),
('LIN-08','IoT'),
('LIN-09','Movilidad Inteligente'),
('LIN-10','Ingeniería de Software');
GO

INSERT INTO dbo.descripcion_lineas_investigacion (id_linea, descriptor) VALUES
(1,'Modelos de Machine Learning'),
(2,'Robots humanoides'),
(3,'Plataformas educativas adaptativas'),
(4,'Criptografía avanzada'),
(5,'Cultivo celular'),
(6,'Análisis masivo de datos'),
(7,'Tecnologías solares'),
(8,'Sensores conectados'),
(9,'Sistemas de transporte autónomo'),
(10,'Arquitecturas modernas de software');
GO

INSERT INTO dbo.profesores_lineas_investigacion (id_profesor, id_linea, fecha_asignacion) VALUES
(1,1,'2023-01-01'),
(2,3,'2023-02-01'),
(3,10,'2023-03-01'),
(4,2,'2023-04-01'),
(5,4,'2023-05-01'),
(6,5,'2023-06-01'),
(7,8,'2023-07-01'),
(8,6,'2023-08-01'),
(9,7,'2023-09-01'),
(10,9,'2023-10-01');
GO

INSERT INTO dbo.supervisiones (id_doctor, id_no_doctor, fecha_inicio, fecha_fin) VALUES
(1,3,'2023-01-01',NULL),
(2,5,'2023-02-01',NULL),
(4,7,'2023-03-01',NULL),
(6,9,'2023-04-01',NULL),
(8,3,'2023-05-01',NULL),
(10,5,'2023-06-01',NULL),
(1,7,'2023-07-01',NULL),
(2,9,'2023-08-01',NULL),
(4,3,'2023-09-01',NULL),
(6,5,'2023-10-01',NULL);
GO

INSERT INTO dbo.participaciones (id_profesor, id_proyecto, fecha_inicio, fecha_fin) VALUES
(1,1,'2023-01-01',NULL),
(2,2,'2023-01-15',NULL),
(3,3,'2023-02-01',NULL),
(4,4,'2023-02-10',NULL),
(5,5,'2023-03-01',NULL),
(6,6,'2023-03-20',NULL),
(7,7,'2023-04-01',NULL),
(8,8,'2023-04-15',NULL),
(9,9,'2023-05-01',NULL),
(10,10,'2023-05-15',NULL);
GO

INSERT INTO dbo.publicaciones (tipo_publicacion, titulo, id_proyecto, fecha_publicacion, resumen) VALUES
('Artículo','Deep Learning Aplicado',1,'2024-01-01','Resumen 1'),
('Paper','Robótica Autónoma',2,'2023-05-15','Resumen 2'),
('Artículo','Educación Virtual Adaptativa',3,'2023-07-20','Resumen 3'),
('Reporte','Ciberseguridad en Redes',4,'2024-02-10','Resumen 4'),
('Artículo','Biotecnología Vegetal',5,'2023-03-11','Resumen 5'),
('Paper','Big Data y Clima',6,'2024-01-15','Resumen 6'),
('Artículo','Energías Limpias',7,'2024-03-01','Resumen 7'),
('Report','Sensores IoT',8,'2024-04-12','Resumen 8'),
('Paper','Transporte Autónomo',9,'2024-05-05','Resumen 9'),
('Artículo','XAI en Industria',10,'2024-06-01','Resumen 10');
GO

INSERT INTO dbo.congresos (nombre_congreso, tipo_congreso, lugar, editorial_actas) VALUES
('Congreso IA 2024','Internacional','Madrid','IEEE'),
('Robotics Summit','Internacional','Tokio','Springer'),
('EduTech 2023','Nacional','Bogotá','ACM'),
('CyberSec Forum','Internacional','Seattle','Elsevier'),
('BioTech Expo','Nacional','Medellín','Wiley'),
('Big Data World','Internacional','Toronto','IEEE'),
('Energy Future','Internacional','Berlín','Springer'),
('IoT Global','Internacional','Miami','ACM'),
('Mobility Congress','Nacional','Lima','Elsevier'),
('Software Engineering Summit','Internacional','Buenos Aires','IEEE');
GO

INSERT INTO dbo.publicaciones_congresos (id_publicacion, id_congreso, nombre_congreso, tipo_congreso, fecha_inicio, fecha_fin, lugar, editorial_actas) VALUES
(1,1,'Congreso IA 2024','Internacional','2024-01-10','2024-01-12','Madrid','IEEE'),
(2,2,'Robotics Summit','Internacional','2023-06-01','2023-06-03','Tokio','Springer'),
(3,3,'EduTech 2023','Nacional','2023-08-10','2023-08-12','Bogotá','ACM'),
(4,4,'CyberSec Forum','Internacional','2024-02-15','2024-02-17','Seattle','Elsevier'),
(5,5,'BioTech Expo','Nacional','2023-03-20','2023-03-22','Medellín','Wiley'),
(6,6,'Big Data World','Internacional','2024-03-10','2024-03-12','Toronto','IEEE'),
(7,7,'Energy Future','Internacional','2024-04-05','2024-04-07','Berlín','Springer'),
(8,8,'IoT Global','Internacional','2024-05-15','2024-05-17','Miami','ACM'),
(9,9,'Mobility Congress','Nacional','2024-06-01','2024-06-03','Lima','Elsevier'),
(10,10,'Software Engineering Summit','Internacional','2024-07-10','2024-07-12','Buenos Aires','IEEE');
GO

INSERT INTO dbo.revistas (nombre_revista, editorial) VALUES
('Revista Colombiana de Computación','Springer'),
('Journal of AI Research','Elsevier'),
('Robotics Review','IEEE'),
('Educación y Tecnología','ACM'),
('Security Journal','Wiley'),
('Biotech Advances','Springer'),
('Data Science Today','IEEE'),
('Renewable Energy Reports','Elsevier'),
('IoT Systems Journal','ACM'),
('Software Engineering Review','Wiley');
GO

INSERT INTO dbo.publicaciones_revistas (id_publicacion, id_revista, volumen, numero, pagina_inicio, pagina_fin, doi) VALUES
(1,1,'10','1',1,15,'doi:10.001'),
(2,2,'20','2',16,30,'doi:10.002'),
(3,3,'5','1',31,45,'doi:10.003'),
(4,4,'7','3',46,60,'doi:10.004'),
(5,5,'9','4',61,75,'doi:10.005'),
(6,6,'12','2',76,90,'doi:10.006'),
(7,7,'8','1',91,105,'doi:10.007'),
(8,8,'4','1',106,120,'doi:10.008'),
(9,9,'11','2',121,135,'doi:10.009'),
(10,10,'6','1',136,150,'doi:10.010');
GO

INSERT INTO dbo.autores_publicaciones (id_publicacion, id_profesor, orden_autoria, linea_investigacion_id, contribucion) VALUES
(1,1,1,1,'Modelado'),
(2,2,1,2,'Diseño'),
(3,3,1,3,'Análisis'),
(4,4,1,4,'Redacción'),
(5,5,1,5,'Experimentación'),
(6,6,1,6,'Procesamiento'),
(7,7,1,7,'Revisión'),
(8,8,1,8,'Implementación'),
(9,9,1,9,'Simulación'),
(10,10,1,10,'Desarrollo');
GO

INSERT INTO dbo.publicaciones_lineas_investigaciones (id_publicaciones, id_linea_investigacion) VALUES
(1,1),
(2,2),
(3,3),
(4,4),
(5,5),
(6,6),
(7,7),
(8,8),
(9,9),
(10,10);
GO

