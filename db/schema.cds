namespace juanito1.tickets;

entity Tickets {
  key ID          : String(8);
      titulo      : String(60);
      estado      : String(1);
      prioridad   : String(1);
      fecha       : Date;

      // Calculados (equivalente a los case de ZI_TK_AM_Ticket)
      estadoTexto : String = case estado
                               when 'A' then 'Abierto'
                               when 'P' then 'En proceso'
                               when 'C' then 'Cerrado'
                               else 'Desconocido' end;
      estadoCrit  : Integer = case estado
                                when 'A' then 1
                                when 'P' then 2
                                when 'C' then 3
                                else 0 end;
      prioridadTexto : String = case prioridad
                                  when '1' then 'Alta'
                                  when '2' then 'Media'
                                  when '3' then 'Baja'
                                  else 'Sin prioridad' end;
      prioridadCrit  : Integer = case prioridad
                                   when '1' then 1
                                   when '2' then 2
                                   when '3' then 3
                                   else 0 end;
}
// Tablas de códigos (equivalente a dominios con valores fijos)
entity Estados {
  key code  : String(1);
      texto : String(20);
}

entity Prioridades {
  key code  : String(1);
      texto : String(20);
}