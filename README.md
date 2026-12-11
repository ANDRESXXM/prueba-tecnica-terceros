# Gestión de Terceros — Prueba técnica

- `index.html`: aplicación (HTML + JS puro). Formulario de creación de terceros (natural / jurídica) con sedes, y consulta con filtro por identificación o NIT, grilla y edición del estado. Los datos se guardan en `localStorage` simulando las tablas de `schema.sql`.
- `schema.sql`: modelo relacional y consultas.
- `er-diagram.md` / `er-diagram.png`: diagrama entidad-relación.

Uso: abrir `index.html` en el navegador (no requiere instalación).

Para publicar en GitHub:
```
git init && git add . && git commit -m "Prueba técnica terceros"
git branch -M main && git remote add origin <URL_DE_TU_REPO> && git push -u origin main
```
