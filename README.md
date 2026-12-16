# McKingYa

**Trabajo de Laboratorio.**

**Escuela:** Técnica Nro 12 Gral. José de San Martín  
**Curso:** 5° 8°  
**Profesores:** Luis Duran, Lorenzo Polverino  
**Integrantes:** Thiago Aponte, David Marquez  
**Año:** 2026-2027  

## Descripción

Web API REST para pedidos de comida rápida con retiro en el local. Gestiona los catálogos independientes de dos cadenas (**McDonalds** y **BurgerSur**), valida disponibilidad y precios vigentes en tiempo real y conserva los precios históricos en cada pedido confirmado.

## Tecnologías y arquitectura

- **SDK y lenguaje:** .NET 10 (`net10.0`), C#
- **Web API:** ASP.NET Core 10 con **Minimal APIs** (`MapGet`, `MapPost`, `MapPatch`, sin Controllers) y documentación **OpenAPI**
- **Base de datos y acceso:** MySQL 8.4 LTS (InnoDB), **Dapper 2.x** y **MySqlConnector 2.x**

### Flujo y responsabilidades por capa

`Solicitud HTTP → McKingYa.Api (Minimal APIs) → McKingYa.Application (Servicios) → McKingYa.Infrastructure (Repositorios Dapper) → MySQL`

- **McKingYa.Api:** recibe y devuelve JSON, valida formatos de entrada y mapea códigos HTTP (`201`, `400`, `404`, `409`). No ejecuta SQL ni calcula totales.
- **McKingYa.Application:** aplica reglas de negocio (catálogo, combos de una misma cadena, vista previa, revalidación de precios/disponibilidad e historial). No depende de HTTP ni de SQL.
- **McKingYa.Infrastructure:** ejecuta procedimientos almacenados parametrizados con Dapper y es el único responsable del `COMMIT` / `ROLLBACK` transaccional al registrar pedidos.

## Configuración de conexión (sin credenciales reales)

Copiar `appsettings.Example.json` a `appsettings.json` dentro de `src/McKingYa.Api/` y completar los datos locales (no subir contraseñas reales al repositorio):

```json
{
  "ConnectionStrings": {
    "DefaultConnection": "Server=localhost;Port=3306;Database=5to_McKingYa;Uid=root;Pwd=TU_PASSWORD;"
  }
}
```

## Base de datos

### Orden de ejecución

Ejecutar los scripts en este orden:

1. `Scripts/01_ddl.sql` — Crea la base `5to_McKingYa`, tablas, claves, índices y restricciones.
2. `Scripts/02_procedimientos.sql` — Crea los procedimientos almacenados de catálogo, administración y registro de pedidos.
3. `Scripts/03_datos_prueba.sql` — Carga las cadenas **McDonalds** (`idCadena = 1`) y **BurgerSur** (`idCadena = 2`), categorías, productos, combos, clientes de prueba y el pedido de referencia de `$7.300`.

Desde `Scripts/` en CMD de Windows, uno a uno:

```cmd
"C:\Program Files\MySQL\MySQL Server 8.4\bin\mysql.exe" -u root -p < "01_ddl.sql"
"C:\Program Files\MySQL\MySQL Server 8.4\bin\mysql.exe" -u root -p < "02_procedimientos.sql"
"C:\Program Files\MySQL\MySQL Server 8.4\bin\mysql.exe" -u root -p < "03_datos_prueba.sql"
```

### Respaldo y restauración

Generar backup con rutinas:

```cmd
"C:\Program Files\MySQL\MySQL Server 8.4\bin\mysqldump.exe" -u root -p --routines 5to_McKingYa > "Scripts\backup_5to_McKingYa.sql"
```

Restaurar `Scripts\backup_5to_McKingYa.sql` en una base limpia:

```cmd
"C:\Program Files\MySQL\MySQL Server 8.4\bin\mysql.exe" -u root -p -e "CREATE DATABASE IF NOT EXISTS 5to_McKingYa_restore CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;"
"C:\Program Files\MySQL\MySQL Server 8.4\bin\mysql.exe" -u root -p 5to_McKingYa_restore < "Scripts\backup_5to_McKingYa.sql"
```

### Datos de prueba

- **Cadenas:**
  - `idCadena = 1`: McDonalds
  - `idCadena = 2`: BurgerSur
- **Clientes ficticios:**
  - `idCliente = 1`: Thiago Aponte (`thiago.aponte@ejemplo.com`)
  - `idCliente = 2`: Franco Restelli (`franco.restelli@ejemplo.com`)

Los identificadores `1` y `2` corresponden únicamente a registros ficticios utilizados para pruebas. No implican autenticación ni identidad del llamante. El alcance es exclusivamente Web API, sin UI ni procesamiento de cobros.

- **Caso de referencia:** 2 × Combo Clásico ($3.200 c/u) + 1 × Limonada ($900) = **$7.300**.

## Compilación, pruebas y ejecución

```cmd
dotnet restore
dotnet build
dotnet test
dotnet run --project src/McKingYa.Api
```

### Pruebas de integración y rollback

Para ejecutar las pruebas de integración de rollback es necesario configurar la variable de entorno `MCKINGYA_TEST_CONNECTION` con una cadena de conexión válida a una base MySQL de pruebas.

Desde CMD de Windows:

```cmd
set "MCKINGYA_TEST_CONNECTION=Server=localhost;Port=3306;Database=5to_McKingYa_test;Uid=root;Pwd=TU_PASSWORD;"
dotnet test --filter "FullyQualifiedName~PruebasRollbackIntegracion"
```

La base de datos indicada debe estar preparada para las pruebas de integración. Se recomienda utilizar una base independiente de la que contiene los datos de desarrollo.

## Endpoints y documentación OpenAPI

La Web API expone **14 endpoints** para las operaciones de **catálogo, administración y pedidos**.

Para consultar las rutas, métodos HTTP, parámetros y formatos JSON de cada operación, utilizar:

- El contrato **OpenAPI** expuesto por la API al iniciar la aplicación.
- El archivo `.http` del proyecto, que contiene las solicitudes de prueba para los endpoints.

Al arrancar, revisar el contrato OpenAPI y probar las operaciones con el archivo `.http`, `curl` o Postman.
