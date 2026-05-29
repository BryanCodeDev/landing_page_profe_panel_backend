-- Windows Shortcuts

-- Navegación y Explorador de Archivos
INSERT INTO windows_shortcuts (category_id, category_title, shortcut_keys, shortcut_desc, sort_order) VALUES
('navegacion', 'Navegación y Explorador de Archivos', 'Win + E', 'Abrir Explorador de archivos', 0),
('navegacion', 'Navegación y Explorador de Archivos', 'Ctrl + N', 'Abrir nueva ventana del Explorador', 1),
('navegacion', 'Navegación y Explorador de Archivos', 'Ctrl + W', 'Cerrar ventana activa', 2),
('navegacion', 'Navegación y Explorador de Archivos', 'F2', 'Renombrar el archivo seleccionado', 3),
('navegacion', 'Navegación y Explorador de Archivos', 'F3', 'Buscar archivos y carpetas', 4),
('navegacion', 'Navegación y Explorador de Archivos', 'F5', 'Actualizar la ventana activa', 5),
('navegacion', 'Navegación y Explorador de Archivos', 'F11', 'Alternar pantalla completa', 6);

-- Gestión de Ventanas
INSERT INTO windows_shortcuts (category_id, category_title, shortcut_keys, shortcut_desc, sort_order) VALUES
('ventanas', 'Gestión de Ventanas', 'Win + ←', 'Ajustar ventana a la mitad izquierda', 0),
('ventanas', 'Gestión de Ventanas', 'Win + →', 'Ajustar ventana a la mitad derecha', 1),
('ventanas', 'Gestión de Ventanas', 'Win + ↑', 'Maximizar ventana', 2),
('ventanas', 'Gestión de Ventanas', 'Win + ↓', 'Restaurar/minimizar ventana', 3),
('ventanas', 'Gestión de Ventanas', 'Win + M', 'Minimizar todas las ventanas', 4),
('ventanas', 'Gestión de Ventanas', 'Win + D', 'Mostrar el escritorio', 5),
('ventanas', 'Gestión de Ventanas', 'Win + Tab', 'Abrir Vista de tareas', 6),
('ventanas', 'Gestión de Ventanas', 'Alt + Tab', 'Cambiar entre ventanas abiertas', 7);

-- Atajos Generales
INSERT INTO windows_shortcuts (category_id, category_title, shortcut_keys, shortcut_desc, sort_order) VALUES
('general', 'Atajos Generales', 'Win', 'Abrir/Cerrar menú Inicio', 0),
('general', 'Atajos Generales', 'Win + R', 'Abrir el cuadro Ejecutar', 1),
('general', 'Atajos Generales', 'Win + I', 'Abrir Configuración', 2),
('general', 'Atajos Generales', 'Win + L', 'Bloquear el equipo', 3),
('general', 'Atajos Generales', 'Ctrl + C', 'Copiar', 4),
('general', 'Atajos Generales', 'Ctrl + V', 'Pegar', 5),
('general', 'Atajos Generales', 'Ctrl + Z', 'Deshacer', 6);

-- Avanzados
INSERT INTO windows_shortcuts (category_id, category_title, shortcut_keys, shortcut_desc, sort_order) VALUES
('avanzados', 'Avanzados', 'Ctrl + Alt + Supr', 'Administrador de tareas', 0),
('avanzados', 'Avanzados', 'Win + P', 'Cambiar modo de pantalla', 1);