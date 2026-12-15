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
Web API REST para pedidos de comida rápida con retiro en el local. Gestiona los catálogos independientes de dos cadenas (**McDonalds** y **BurgerSur**), valida disponibilidad y precios vigentes en tiempo real y conserva los precios históricos en cada pedido confirmado.

## Tecnologías y arquitectura
* **SDK y lenguaje:** .NET 10 (`net10.0`), C#
* **Web API:** ASP.NET Core 10 con **Minimal APIs** (`MapGet`, `MapPost`, `MapPatch`, sin Controllers) y documentación **OpenAPI**
* **Base de datos y acceso:** MySQL 8.4 LTS (InnoDB), **Dapper 2.x** y **MySqlConnector 2.x**

### Flujo y responsabilidades por capa
`Solicitud HTTP → McKingYa.Api (Minimal APIs) → McKingYa.Application (Servicios) → McKingYa.Infrastructure (Repositorios Dapper) → MySQL 8.4`

* **McKingYa.Api:** recibe y devuelve JSON, valida formatos de entrada y mapea códigos HTTP (`201`, `400`, `404`, `409`). No ejecuta SQL ni calcula totales.
* **McKingYa.Application:** aplica reglas de negocio (catálogo, combos de una misma cadena, vista previa, revalidación de precios/disponibilidad e historial). No depende de HTTP ni de SQL.
* **McKingYa.Infrastructure:** ejecuta procedimientos almacenados parametrizados con Dapper y es el único responsable del `COMMIT` / `ROLLBACK` transaccional al registrar pedidos.


## Configuración de conexión (sin credenciales reales)
Copiar `appsettings.Example.json` a `appsettings.json` dentro de `src/McKingYa.Api/` y completar los datos locales (no subir contraseñas reales al repositorio):

```json
{
  "ConnectionStrings": {
    "McKingYaDb": "Server=localhost;Port=3306;Database=5to_McKingYa;Uid=root;Pwd=TU_PASSWORD;"
  }
}

**  
