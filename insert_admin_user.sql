-- Script para insertar usuario administrador de prueba
-- Base de datos: db_news
-- Ejecutar en phpMyAdmin de XAMPP

USE db_news;

-- Insertar usuario administrador
INSERT INTO users (
    perfil_id,
    nombre,
    apellidos,
    nick,
    correo,
    contraseña,
    activo,
    UserAlta,
    FechaAlta,
    UserMod,
    FechaMod,
    UserBaja,
    FechaBaja,
    createdAt,
    updatedAt
) VALUES (
    1,                          -- perfil_id: 1 = Admin, 2 = Usuario normal
    'Admin',                    -- nombre
    'Sistema',                  -- apellidos
    'admin',                    -- nick
    'admin@admin.com',          -- correo
    'admin123',                 -- contraseña (sin encriptar)
    1,                          -- activo: 1 = activo, 0 = inactivo
    'system',                   -- UserAlta
    NOW(),                      -- FechaAlta
    'system',                   -- UserMod
    NOW(),                      -- FechaMod
    '',                         -- UserBaja
    NOW(),                      -- FechaBaja
    NOW(),                      -- createdAt
    NOW()                       -- updatedAt
);

-- Verificar que se insertó correctamente
SELECT id, correo, contraseña, nombre, apellidos, nick, perfil_id, activo 
FROM users 
WHERE correo = 'admin@admin.com';
