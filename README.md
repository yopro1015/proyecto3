# YourDeli.com

YourDeli.com es una aplicación web desarrollada en Ruby on Rails que utiliza el patrón MVC para ayudar a administrar restaurantes y productos. Con esta plataforma, los administradores pueden gestionar menús, productos, pedidos y la información de varios restaurantes de forma sencilla, mientras los clientes pueden agregar productos al carrito y realizar sus pedidos en línea.

## Características

- **Gestión de Restaurantes y Productos**
  - Crear, editar y eliminar productos del menú.
  - Asignar información relevante a cada restaurante, como dirección, horarios y menús.
  
- **Carrito de Compras y Pedidos**
  - Permite a los clientes agregar productos al carrito.
  - Generación de pedidos y seguimiento del estado de cada uno.
  
- **Arquitectura MVC**
  - Separación clara entre modelos, vistas y controladores, facilitando el mantenimiento y la escalabilidad del proyecto.

- **Migraciones y Persistencia**
  - Uso de ActiveRecord para manipulación de la base de datos.
  - Migraciones para gestionar la evolución del esquema de la base de datos.

## Requisitos del Sistema

- **Ruby:** 3.0 o superior
- **Ruby on Rails:** 8.x
- **Base de Datos:**  
  - SQLite3 en el entorno de desarrollo (puedes cambiar a PostgreSQL o MySQL en producción)
- **Bundler:** Para gestionar las gemas del proyecto

## Instalación

1. **Clonar el repositorio**

   ```bash
   git clone https://github.com/yourdeli-com/Your-Deli.com.git
   cd Your-Deli.com
