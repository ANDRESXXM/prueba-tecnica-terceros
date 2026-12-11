# Diagrama Entidad-Relación

```mermaid
erDiagram
    TERCERO ||--o| PERSONA_NATURAL : "es (tipo N)"
    TERCERO ||--o| PERSONA_JURIDICA : "es (tipo J)"
    TERCERO ||--o{ SEDE : "tiene"

    TERCERO {
        int id PK
        char tipo "N | J"
        string telefono
        string correo
        string direccion
        char estado "A | I"
    }
    PERSONA_NATURAL {
        int tercero_id PK,FK
        string nombres
        string apellidos
        char tipo_id "CC | CE | TI"
        string identificacion
    }
    PERSONA_JURIDICA {
        int tercero_id PK,FK
        string razon_social
        string nit
    }
    SEDE {
        int id PK
        int tercero_id FK
        string nombre
        string direccion
        string telefono
        char estado "A | I"
    }
```
