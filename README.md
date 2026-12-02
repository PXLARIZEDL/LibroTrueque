# LibroTrueque

Página web para que los padres intercambien libros escolares. Cada padre sube los libros que ya no usa, anota los que necesita y le propone un intercambio a otro padre: «te doy este libro mío por el tuyo». Si el otro padre acepta, los dos ven el teléfono del otro para ponerse de acuerdo y los libros pasan a «intercambiado».

- **Autor:** Ricardo Pimentel · Matrícula 2023-3776
- **Repositorio:** https://github.com/PXLARIZEDL/LibroTrueque
- **Materia:** ISW-311 Tecnologías de Internet I · Proyecto final
- **Tecnología:** ASP.NET Web Forms con C# (.NET Framework 4.8), SQL Server con ADO.NET, HTML y CSS

## Cómo ejecutarlo

1. Abrir `BaseDeDatos/LibroTrueque.sql` en SQL Server Management Studio y ejecutarlo completo (F5). Crea la base `LibroTrueque` con datos de prueba.
2. Abrir `LibroTrueque.sln` en Visual Studio 2022.
3. Si el servidor de SQL no se llama `localhost`, cambiar `Data Source` en la cadena de conexión de `LibroTrueque/Web.config` (por ejemplo `.\SQLEXPRESS`).
4. Presionar F5. La página abre en el login.

**Usuarios de prueba** (contraseña `Clave123` para los tres):

| Padre | Correo | Qué tiene para probar |
|---|---|---|
| Ana Martínez | ana@correo.com | Una propuesta enviada pendiente, una aceptada y una recibida rechazada |
| Luis Rodríguez | luis@correo.com | Una propuesta recibida pendiente para aceptar o rechazar |
| Carmen Peña | carmen@correo.com | Libros disponibles en el catálogo |

## Páginas

| Página | Qué hace |
|---|---|
| `Login.aspx` | Iniciar sesión con correo y contraseña |
| `Registro.aspx` | Crear una cuenta (nombre, correo, teléfono y contraseña) |
| `MisLibros.aspx` | Agregar, ver, editar y eliminar mis libros disponibles |
| `Necesito.aspx` | Agregar, ver y eliminar los libros que busco |
| `Catalogo.aspx` | Ver los libros de los demás padres y buscarlos por título o grado |
| `Proponer.aspx` | Elegir cuál de mis libros ofrezco por un libro del catálogo |
| `MisIntercambios.aspx` | Ver las propuestas recibidas y enviadas, y aceptar o rechazar |

## Estructura

```
LibroTrueque.sln
BaseDeDatos/LibroTrueque.sql      script de la base con datos de prueba
LibroTrueque/
├── Web.config                    cadena de conexión
├── Site.Master                   encabezado, menú y pie de todas las páginas
├── Datos/Db.cs                   abre la conexión y ejecuta los SqlCommand
├── Datos/Seguridad.cs            cifra la contraseña con SHA-256
├── Datos/Listas.cs               la lista de grados
├── Content/estilos.css           diseño, también para el celular
└── *.aspx y *.aspx.cs            las páginas
```

## Base de datos

| Tabla | Campos |
|---|---|
| Usuarios | Id, Nombre, Correo, Telefono, Contrasena |
| Libros | Id, UsuarioId, Titulo, Materia, Grado, Editorial, EstadoFisico, Disponible |
| LibrosNecesitados | Id, UsuarioId, Titulo, Materia, Grado |
| Intercambios | Id, LibroSolicitadoId, LibroOfrecidoId, SolicitanteId, Estado (Pendiente / Aceptado / Rechazado), Fecha |

## Cómo cumple lo que se pide

- **Consultas con parámetros:** todas las consultas usan `SqlCommand` con `Parameters.AddWithValue` (`@correo`, `@usuario`…). Ningún dato del usuario se pega al texto del SQL.
- **Validaciones:** cada formulario usa los validadores de ASP.NET (`RequiredFieldValidator`, `RegularExpressionValidator` para el correo y el teléfono dominicano, `CompareValidator` para repetir la contraseña). El servidor vuelve a revisar con `Page.IsValid`.
- **Seguridad:** las contraseñas se guardan cifradas con SHA-256. Cada página revisa que haya sesión, y cada consulta filtra por el padre que inició sesión, así nadie puede editar o borrar libros de otro.
- **Aceptar un intercambio** se hace en una transacción (`SqlTransaction`): la propuesta pasa a Aceptado y los dos libros a intercambiados (`Disponible = 0`).
- **Celular:** el diseño se acomoda con Flexbox y Grid, y las tablas se pueden mover de lado en pantallas pequeñas.
