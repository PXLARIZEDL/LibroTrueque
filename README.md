# LibroTrueque

Página web para que los padres intercambien libros escolares. Cada padre sube los libros que ya no usa, anota los que necesita y le propone un intercambio a otro padre: «te doy este libro mío por el tuyo».

- **Autor:** Ricardo Pimentel · Matrícula 2023-3776
- **Materia:** ISW-311 Tecnologías de Internet I · Proyecto final
- **Tecnología:** ASP.NET Web Forms con C#, SQL Server y ADO.NET

## Base de datos

El script `BaseDeDatos/LibroTrueque.sql` crea la base `LibroTrueque` con sus 4 tablas y datos de prueba.

| Tabla | Para qué sirve |
|---|---|
| Usuarios | Los padres registrados |
| Libros | Los libros que cada padre tiene disponibles |
| LibrosNecesitados | Los libros que cada padre está buscando |
| Intercambios | Las propuestas de intercambio y su estado |
