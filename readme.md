# Monitor de tickets Juanito1 (CAP)

App Fiori elements (List Report + Object Page) armada con SAP CAP (Node.js) y SAP Fiori tools, corriendo en local.

> **Juanito1** es una empresa ficticia. Datos de prueba, proyecto de práctica.
> Versión RAP del mismo caso: [fiori-ticket-monitor-rap](https://github.com/aamenares76-maker/fiori-ticket-monitor-rap)

## Qué hace

- Lista de tickets con estado y prioridad como texto y semáforo, ordenada por fecha.
- Filtros con dropdown para estado y prioridad, y ayuda de búsqueda para el N° de ticket.
- Detalle del ticket con estado y prioridad destacados en la cabecera.

## Estructura

| Archivo | Para qué |
|---|---|
| `db/schema.cds` | Entidades Tickets, Estados y Prioridades (textos y criticidad calculados) |
| `db/data/*.csv` | Datos de prueba |
| `srv/ticket-service.cds` | Servicio OData V4 (solo lectura) |
| `srv/ticket-annotations.cds` | Anotaciones @UI y value helps |
| `app/tickets/` | App Fiori elements generada con Fiori tools |

## Cómo levantarlo

Requisitos: Node.js 22 o superior y `@sap/cds-dk`.

    npm install
    cds watch

Abrir http://localhost:4004 → Web Applications → `/tickets/webapp/index.html`.
