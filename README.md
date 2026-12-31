# AMBIESA - Prueba Técnica

Sistema CRUD de usuarios desarrollado con React, Laravel API REST y MySQL.

## Tecnologías utilizadas

- React JS
- Laravel (API REST)
- MySQL
- Vite
- Tailwind CSS 4

## Requisitos

- PHP
- Composer
- Node.js
- NPM
- XAMPP

## Instalación

### 1. Clonar el repositorio

```bash
git clone https://github.com/Boristoaza/ambiesa-backend-laravel-prueba-tecnica.git
cd ambiesa-backend-laravel-prueba-tecnica
```

### 2. Instalar dependencias

```bash
composer install
npm install
```

### 3. Configurar Laravel

Crear el archivo `.env`:

```bash
cp .env.example .env
```

Generar la clave de Laravel:

```bash
php artisan key:generate
```

### 4. Configurar la base de datos

Iniciar MySQL desde XAMPP y crear una base de datos llamada `PruebaGF`.

Configurar la conexión en `.env`:

```env
DB_CONNECTION=mysql
DB_HOST=127.0.0.1
DB_PORT=3306
DB_DATABASE=PruebaGF
DB_USERNAME=root
DB_PASSWORD=
```

### 5. Importar la base de datos

El proyecto incluye el archivo `PruebaGF.sql` en la raíz del proyecto Laravel.

Importar este archivo desde phpMyAdmin para crear las tablas y cargar los registros.

### 6. Ejecutar el backend

```bash
php artisan serve
```

API REST:

`http://localhost:8000`

### 7. Ejecutar el frontend

```bash
npm run dev
```

Abrir la dirección que proporciona Vite en el navegador.

## Funcionalidades

- Registro de usuarios.
- Actualización de usuarios.
- Eliminación de usuarios.
- Conexión entre React y Laravel mediante API REST.

## Base de datos

Nombre: `PruebaGF`

Motor: MySQL.

Archivo: `PruebaGF.sql`

## Repositorio

[AMBIESA - Prueba Técnica](https://github.com/Boristoaza/ambiesa-backend-laravel-prueba-tecnica)