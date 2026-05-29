-- Servysol MySQL Seed - Complete Data Load

CREATE DATABASE IF NOT EXISTS servysol;
USE servysol;

DROP TABLE IF EXISTS files;
DROP TABLE IF EXISTS windows_shortcuts;
DROP TABLE IF EXISTS users;

CREATE TABLE users (
  id INT AUTO_INCREMENT PRIMARY KEY,
  username VARCHAR(50) NOT NULL UNIQUE,
  password VARCHAR(255) NOT NULL,
  role ENUM('admin', 'user') DEFAULT 'user',
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

CREATE TABLE files (
  id VARCHAR(36) PRIMARY KEY,
  name VARCHAR(255) NOT NULL,
  originalName VARCHAR(255),
  url VARCHAR(500) NOT NULL,
  folder VARCHAR(100) DEFAULT 'general',
  fileType VARCHAR(20),
  size INT,
  slug VARCHAR(255),
  description TEXT,
  level VARCHAR(50),
  skills TEXT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

CREATE TABLE windows_shortcuts (
  id INT AUTO_INCREMENT PRIMARY KEY,
  category_id VARCHAR(50) NOT NULL,
  category_title VARCHAR(255) NOT NULL,
  category_description TEXT,
  category_icon VARCHAR(50),
  category_color VARCHAR(50),
  shortcut_keys VARCHAR(100) NOT NULL,
  shortcut_desc TEXT,
  sort_order INT DEFAULT 0
);

-- ============================================
-- EXCEL FILES
-- ============================================
INSERT INTO files (id, name, url, folder, fileType, size) VALUES
('fb-01', 'Ejercicios-Formulas-Basicas-Servysol.xlsx', '/archivos/excel/Ejercicios Formulas Basicas.xlsx', 'formulas-basicas', '.xlsx', 59),
('fb-02', 'Formulas-Basicas-2-Servysol.xls', '/archivos/excel/Ejercicio 2.xls', 'formulas-basicas', '.xls', 16),
('fb-03', 'Contrato-Servysol.xls', '/archivos/excel/contrato1.xls', 'formulas-basicas', '.xls', 25),
('fb-04', 'Ventas-Servysol.xls', '/archivos/excel/ventas1.xls', 'formulas-basicas', '.xls', 30),
('fb-05', 'Taller-Excel-Basico-Servysol.xls', '/archivos/excel/taller_excel_b__sico.xls', 'formulas-basicas', '.xls', 42),

('tj-01', 'Tienda-Don-Juanchito-Servysol.xlsx', '/archivos/excel/tienda-don-juanchito1.xls.xlsx', 'tienda-don-juanchito', '.xlsx', 55),

('fe-01', 'Funciones-Basicas-Servysol.xls', '/archivos/excel/Formulas básicas.xls', 'funciones-estadisticas', '.xls', 26),
('fe-02', 'Analisis-Sueldos-Servysol.xls', '/archivos/excel/funciones2 sueldos.xls', 'funciones-estadisticas', '.xls', 51),

('ss-01', 'SumarSI-Condicional-Servysol.xlsx', '/archivos/excel/sumarsiconjunto yfiltros.xlsx', 'sumar-si', '.xlsx', 24),

('ca-01', 'Celdas-Absolutas-Servysol.xlsx', '/archivos/excel/Absoluta-relativa/Celdas absolutas y relativas.xlsx', 'celdas-absolutas', '.xlsx', 48),
('ca-02', 'Factura-1-Servysol.xlsx', '/archivos/excel/Absoluta-relativa/Factura_01.xlsx', 'celdas-absolutas', '.xlsx', 14),
('ca-03', 'Tabla-Multiplicar-Servysol.xlsx', '/archivos/excel/Absoluta-relativa/Tabla_multiplicar.xlsx', 'celdas-absolutas', '.xlsx', 14),

('fs-01', 'Autofiltros-Servysol.xls', '/archivos/excel/Filtros y Validación/autofiltros.xls', 'filtros-subtotales', '.xls', 24),
('fs-02', 'Filtros-Avanzados-Servysol.xlsx', '/archivos/excel/Filtros y Validación/Ejercicio Filtros avanzados.xlsx', 'filtros-subtotales', '.xlsx', 77),
('fs-03', 'Formato-Condicional-Servysol.xlsx', '/archivos/excel/Filtros y Validación/Ejercicio Formato Condicional.xlsx', 'filtros-subtotales', '.xlsx', 20),

('bv-01', 'BUSCARV-1-Servysol.xls', '/archivos/excel/BuscarV/BuscarV1.xls', 'buscarv', '.xls', 18),
('bv-02', 'BUSCARV-Ejemplo-Servysol.xlsx', '/archivos/excel/BuscarV/BUSCARV Ejemplo.xlsx', 'buscarv', '.xlsx', 12),
('bv-03', 'BUSCARV-2-Servysol.xlsx', '/archivos/excel/BuscarV/BuscarV2.xlsx', 'buscarv', '.xlsx', 15),
('bv-04', 'BUSCARV-Avanzado-Servysol.xls', '/archivos/excel/BuscarV/EjBuscarV,BH y combi.xls', 'buscarv', '.xls', 76),

('si-01', 'Funcion-SI-Servysol.xls', '/archivos/excel/Funcion Si.xls', 'funcion-si', '.xls', 193),
('si-02', 'Funciones-Condicionales-Servysol.xls', '/archivos/excel/Practica Funciones condicionales.xls', 'funcion-si', '.xls', 16),
('si-03', 'SI-Anidada-Servysol.xlsx', '/archivos/excel/Funcion Si anidada/10_ejercicios_si_y_o_tiotech.xlsx', 'funcion-si', '.xlsx', 40),

('td-01', 'Ejemplos-Tablas-Dinamicas-Servysol.xlsx', '/archivos/excel/Tablas Dinámicas/3 EJEMPLOS DE TABLAS DINÁMICAS.xlsx', 'tablas-dinamicas', '.xlsx', 35),
('td-02', 'Taller-Tablas-Dinamicas-Servysol.xls', '/archivos/excel/Tablas Dinámicas/Taller Tabla dinámica.xls', 'tablas-dinamicas', '.xls', 57),

('mk-01', 'Ejercicios-Macros-Servysol.xlsx', '/archivos/excel/Macros/Ejercicios MACROS.xlsx', 'macros', '.xlsx', 30),
('mk-02', 'Trucos-Macros-Servysol.xlsm', '/archivos/excel/Macros/Trucos.xlsm', 'macros', '.xlsm', 36),

('pf-01', 'Diagnostico-Excel-Servysol.xlsx', '/archivos/excel/Practica Final/Diagnostico_Excel.xlsx', 'practica-final', '.xlsx', 141),
('pf-02', 'Examen-Final-Servysol.xlsx', '/archivos/excel/Practica Final/Examen Final.xlsx', 'practica-final', '.xlsx', 188);

-- ============================================
-- WORD FILES
-- ============================================
INSERT INTO files (id, name, url, folder, fileType, size) VALUES
('wd-01', 'Formato-Basico-Servysol.docx', '/archivos/word/formato-basico.docx', 'word', '.docx', 18),
('wd-02', 'Tabulaciones-Imagenes-Servysol.docx', '/archivos/word/tabulaciones-imagenes.docx', 'word', '.docx', 2100),
('wd-03', 'Imagenes-SmartArt-Servysol.docx', '/archivos/word/imagenes-smartart.docx', 'word', '.docx', 3400),
('tw-01', 'Tablas-Basicas-Practica-Servysol.doc', '/archivos/word/Tablas Word/EjWorBas-Pra7.doc', 'word', '.doc', 21),
('tw-02', 'Tablas-Repaso-Servysol.doc', '/archivos/word/Tablas Word/EjWorBas-Rep7.doc', 'word', '.doc', 33),
('wd-exam', 'Examen-Word-Servysol.docx', '/archivos/word/examen-word-metamorfosis.docx', 'word', '.docx', 1800);

-- ============================================
-- WINDOWS SHORTCUTS
-- ============================================
INSERT INTO windows_shortcuts (category_id, category_title, shortcut_keys, shortcut_desc, sort_order) VALUES
('navegacion', 'Navegación y Explorador de Archivos', 'Win + E', 'Abrir Explorador de archivos', 0),
('navegacion', 'Navegación y Explorador de Archivos', 'Ctrl + N', 'Abrir nueva ventana del Explorador', 1),
('navegacion', 'Navegación y Explorador de Archivos', 'Ctrl + W', 'Cerrar ventana activa', 2),
('navegacion', 'Navegación y Explorador de Archivos', 'F2', 'Renombrar el archivo seleccionado', 3),
('navegacion', 'Navegación y Explorador de Archivos', 'F3', 'Buscar archivos y carpetas', 4),
('navegacion', 'Navegación y Explorador de Archivos', 'F5', 'Actualizar la ventana activa', 5),
('navegacion', 'Navegación y Explorador de Archivos', 'F11', 'Alternar pantalla completa', 6),

('ventanas', 'Gestión de Ventanas', 'Win + ←', 'Ajustar ventana a la mitad izquierda', 0),
('ventanas', 'Gestión de Ventanas', 'Win + →', 'Ajustar ventana a la mitad derecha', 1),
('ventanas', 'Gestión de Ventanas', 'Win + ↑', 'Maximizar ventana', 2),
('ventanas', 'Gestión de Ventanas', 'Win + ↓', 'Restaurar/minimizar ventana', 3),
('ventanas', 'Gestión de Ventanas', 'Win + M', 'Minimizar todas las ventanas', 4),
('ventanas', 'Gestión de Ventanas', 'Win + D', 'Mostrar el escritorio', 5),
('ventanas', 'Gestión de Ventanas', 'Win + Tab', 'Abrir Vista de tareas', 6),
('ventanas', 'Gestión de Ventanas', 'Alt + Tab', 'Cambiar entre ventanas abiertas', 7),

('general', 'Atajos Generales', 'Win', 'Abrir/Cerrar menú Inicio', 0),
('general', 'Atajos Generales', 'Win + R', 'Abrir el cuadro Ejecutar', 1),
('general', 'Atajos Generales', 'Win + I', 'Abrir Configuración', 2),
('general', 'Atajos Generales', 'Win + L', 'Bloquear el equipo', 3),
('general', 'Atajos Generales', 'Ctrl + C', 'Copiar', 4),
('general', 'Atajos Generales', 'Ctrl + X', 'Cortar', 5),
('general', 'Atajos Generales', 'Ctrl + V', 'Pegar', 6),
('general', 'Atajos Generales', 'Ctrl + Z', 'Deshacer', 7),

('avanzados', 'Avanzados', 'Ctrl + Alt + Supr', 'Administrador de tareas', 0),
('avanzados', 'Avanzados', 'Win + P', 'Cambiar modo de pantalla', 1);

SELECT 'Seed completed: Files and Windows shortcuts loaded' as message;