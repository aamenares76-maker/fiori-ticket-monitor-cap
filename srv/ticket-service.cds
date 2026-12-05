using juanito1.tickets as db from '../db/schema';

service TicketService {
  @odata.draft.enabled
  entity Tickets     as projection on db.Tickets;
  
  @readonly
  entity Estados     as projection on db.Estados;

  @readonly
  entity Prioridades as projection on db.Prioridades;
}