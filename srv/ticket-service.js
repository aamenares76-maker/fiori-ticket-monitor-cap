import cds from '@sap/cds';

export default class TicketService extends cds.ApplicationService {

  init() {
    const { Tickets } = this.entities;

    // Al crear un ticket nuevo (cuando se abre el borrador):
    // asigna el N° correlativo y valores por defecto
    this.before('NEW', Tickets.drafts, async (req) => {

      // Busca el ID más alto entre tickets activos y borradores
      const activo   = await SELECT.one`max(ID) as maxId`.from(Tickets);
      const borrador = await SELECT.one`max(ID) as maxId`.from(Tickets.drafts);

      const maxActivo   = parseInt(activo?.maxId   || '0', 10);
      const maxBorrador = parseInt(borrador?.maxId || '0', 10);
      const siguiente   = Math.max(maxActivo, maxBorrador) + 1;

      req.data.ID = String(siguiente).padStart(8, '0');

      // Valores por defecto
      if (!req.data.estado)    req.data.estado    = 'A';   // Abierto
      if (!req.data.prioridad) req.data.prioridad = '2';   // Media
      if (!req.data.fecha)     req.data.fecha     = new Date().toISOString().slice(0, 10);
    });

    // Al guardar (activar el borrador): validaciones
    this.before('SAVE', Tickets, (req) => {
      const hoy = new Date().toISOString().slice(0, 10);

      if (req.data.fecha && req.data.fecha > hoy) {
        req.error(400, 'La fecha del ticket no puede ser futura', 'fecha');
      }

      if (req.data.titulo && req.data.titulo.trim().length < 5) {
        req.error(400, 'El título debe tener al menos 5 caracteres', 'titulo');
      }
    });

    return super.init();
  }
};