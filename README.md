# Lemus (Sistema de Ventas y Facturación)

Sistema de escritorio desarrollado en **Java** (arquitectura MVC, proyecto NetBeans) con base de datos **MySQL** (`bd_lemus.sql`) para la gestión comercial de productos, inventario, clientes y facturación.

## Características principales

* **Autenticación y usuarios:** `FrmLogin`, `Ctrl_Usuario`, `InterUsuario`, `InterGestionarUsuario`.
* **Inventario y categorías:** `InterProducto`, `InterGestionarProducto`, `InterActualizarStock`, `InterCategoria`, `InterGestionarCategoria`.
* **Clientes:** `InterCliente`, `InterGestionarCliente`.
* **Facturación y PDF:** `InterFacturacion`, `InterGestionarVentas`, `Ctrl_RegistrarVenta`, `VentaPDF.java`.
* **Reportes y gráficas:** `Reportes.java`, `InterGraficas`, `InterGraficaVentas`.

## Tecnologías utilizadas

* **Lenguaje:** Java (Swing / Ant - NetBeans)
* **Base de datos:** MySQL (`src/conexion/Conexion.java`)

## Instalación y ejecución

1. Importa el script `bd_lemus.sql` en tu servidor **MySQL**.
2. Clona este repositorio y ábrelo en **NetBeans**.
3. Configura los datos de conexión a la base de datos en `src/conexion/Conexion.java`.
4. Compila y ejecuta el proyecto desde `FrmLogin.java`.
