# ⚽ E-Commerce de Camisetas de Fútbol

Aplicación web full-stack para la venta de camisetas de fútbol y básquetbol, desarrollada como proyecto académico en equipo. Incluye catálogo de productos, carrito de compras, sistema de usuarios con roles y una pasarela de pago real integrada con **Webpay Plus de Transbank**.

> Proyecto desarrollado en 2024 junto a compañeros de curso, como parte del ramo de desarrollo web. Se sube a GitHub como parte del portafolio personal.

## Funcionalidades

- Catálogo de productos filtrable por equipo/categoría
- Carrito de compras y lista de favoritos
- Registro, inicio de sesión y recuperación de contraseña (envío de correo vía Brevo)
- Roles de usuario diferenciados: **cliente** y **administrador**
- Panel de administración: mantenedores de usuarios, productos y ventas (CRUD completo)
- Pago real de pedidos integrado con **Webpay Plus (Transbank)**
- Generación de boletas tras la compra
- Persistencia de sesiones en base de datos MySQL

## Stack tecnológico

| Capa | Tecnología |
|---|---|
| Backend | Node.js, Express |
| Vistas | EJS (renderizado en servidor) |
| Base de datos | MySQL |
| Frontend | HTML, CSS, JavaScript, Materialize CSS |
| Pagos | Transbank SDK (Webpay Plus) |
| Correos | Brevo (Sendinblue) API |
| Sesiones | express-session + express-mysql-session |

## Instalación y ejecución local

1. Clonar el repositorio e instalar dependencias:
   ```bash
   git clone <url-del-repo>
   cd nodepro1
   npm install
   ```

2. Crear la base de datos MySQL e importar el esquema incluido en `/database/pollos2_schema.sql`.

3. Copiar `.env.example` a `.env` y completar con tus propias credenciales:
   ```bash
   cp .env.example .env
   ```

4. Ejecutar el servidor:
   ```bash
   node app.js
   ```

5. Abrir `http://localhost:3000` en el navegador.

## Estructura del proyecto

```
nodepro1/
├── app.js              # Servidor Express y rutas principales
├── views/               # Plantillas EJS (páginas)
├── public/
│   ├── css/             # Estilos
│   ├── js/              # Scripts del cliente
│   └── Ima/              # Imágenes y recursos estáticos
└── database/            # Esquema de la base de datos
```

## Aprendizajes y mejoras pendientes

Este fue uno de los primeros proyectos backend del equipo, por lo que quedan mejoras identificadas para una futura iteración:

- Migrar las contraseñas de texto plano a hash con `bcrypt`
- Mover la configuración a variables de entorno (✅ ya aplicado en esta versión subida)
- Separar rutas y lógica de `app.js` en controladores/módulos independientes
- Agregar validación de datos en el backend (no solo en el formulario)

## Autores

- Brandon Melinao Mardones — [GitHub](#)
- *(Agregar compañeros del proyecto si quieres darles crédito)*
