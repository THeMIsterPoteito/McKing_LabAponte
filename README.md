# McKingYa
**Trabajo de Laboratorio.**

**Escuela**: Tecnica Nro 12 Gral. José de San Martin

**Curso:** 5° 8°

**Profesores:**
Luis Duran
Lorenzo Polverino

**Integrantes:**
Thiago Aponte
David Marquez

**Año:** **2026-2027**

## Descripción
Web API REST para pedidos de comida rápida con retiro en el local. Gestiona los catálogos independientes de dos cadenas (**McDonalds** y **BurgerSur**), valida disponibilidad y precios vigentes en tiempo real, conserva los precios históricos en cada pedido confirmado y no incluye interfaz gráfica, inicio de sesión ni cobro.

## Tecnologías y versiones exactas
- **SDK y runtime:** .NET SDK 10.0 (`net10.0`, probado con .NET 10.0.16), C# con ASP.NET Core 10 (Minimal APIs con `MapGet`, `MapPost`, `MapPatch`, sin controllers) y documentación OpenAPI.
- **Base de datos:** MySQL 8.4 LTS (`InnoDB`), Dapper 2.x y MySqlConnector 2.4.0.


## Arquitectura y responsabilidades
```text
Solicitud HTTP → McKingYa.Api (Minimal APIs) → McKingYa.Application (Servicios) → McKingYa.Infrastructure (Repositorios Dapper) → MySQL 8.4

McKingYa.Api: recibe y devuelve JSON, valida formatos de entrada, expone OpenAPI y mapea códigos HTTP (201, 400, 404, 409). No ejecuta SQL ni calcula totales.

McKingYa.Application: aplica reglas de negocio (catálogo, combos de una misma cadena, vista previa, revalidación de precios/disponibilidad e historial). No depende de HTTP ni de SQL.

McKingYa.Infrastructure: ejecuta procedimientos almacenados parametrizados con Dapper y centraliza el COMMIT / ROLLBACK transaccional al registrar pedidos (RepositorioPedidos.cs).```
```


