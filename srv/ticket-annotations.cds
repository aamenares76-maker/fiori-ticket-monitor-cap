using TicketService as service from './ticket-service';

// Labels y textos por campo
annotate service.Tickets with {
  ID             @title: 'N° Ticket';
  titulo         @title: 'Título';
  estado         @title: 'Estado'
                 @Common.Text: estadoTexto
                 @Common.TextArrangement: #TextOnly;
  prioridad      @title: 'Prioridad'
                 @Common.Text: prioridadTexto
                 @Common.TextArrangement: #TextOnly;
  fecha          @title: 'Fecha';
  estadoTexto    @UI.Hidden;
  estadoCrit     @UI.Hidden;
  prioridadTexto @UI.Hidden;
  prioridadCrit  @UI.Hidden;
};

// Pantallas: List Report + Object Page
annotate service.Tickets with @(
  UI.HeaderInfo: {
    TypeName      : 'Ticket',
    TypeNamePlural: 'Tickets',
    Title         : { Value: titulo },
    Description   : { Value: ID }
  },

  UI.SelectionFields: [ ID, estado, prioridad, fecha ],

  UI.LineItem: [
    { Value: ID },
    { Value: titulo },
    { Value: estado,    Criticality: estadoCrit },
    { Value: prioridad, Criticality: prioridadCrit },
    { Value: fecha }
  ],

  UI.PresentationVariant: {
    SortOrder     : [ { Property: fecha, Descending: true } ],
    Visualizations: [ '@UI.LineItem' ]
  },

  UI.Identification: [
    { Value: ID },
    { Value: titulo },
    { Value: estado,    Criticality: estadoCrit },
    { Value: prioridad, Criticality: prioridadCrit },
    { Value: fecha }
  ],

  UI.DataPoint #Estado: {
    Value      : estado,
    Title      : 'Estado',
    Criticality: estadoCrit
  },
  UI.DataPoint #Prioridad: {
    Value      : prioridad,
    Title      : 'Prioridad',
    Criticality: prioridadCrit
  },

  UI.HeaderFacets: [
    { $Type: 'UI.ReferenceFacet', Target: '@UI.DataPoint#Estado' },
    { $Type: 'UI.ReferenceFacet', Target: '@UI.DataPoint#Prioridad' }
  ],

  UI.Facets: [
    { $Type : 'UI.ReferenceFacet',
      ID    : 'General',
      Label : 'Datos del ticket',
      Target: '@UI.Identification' }
  ]
);
// Textos de las tablas de códigos (para que el dropdown muestre el texto)
annotate service.Estados with {
  code  @title: 'Estado'
        @Common.Text: texto
        @Common.TextArrangement: #TextOnly;
  texto @title: 'Descripción';
};

annotate service.Prioridades with {
  code  @title: 'Prioridad'
        @Common.Text: texto
        @Common.TextArrangement: #TextOnly;
  texto @title: 'Descripción';
};

// Ayudas de búsqueda en los campos del ticket
annotate service.Tickets with {

  // N° Ticket: popup de búsqueda (match code)
  ID @Common.ValueList: {
    CollectionPath: 'Tickets',
    Parameters    : [
      { $Type: 'Common.ValueListParameterInOut',
        LocalDataProperty: ID, ValueListProperty: 'ID' },
      { $Type: 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'titulo' }
    ]
  };

  // Estado: dropdown con valores fijos
  estado @Common.ValueListWithFixedValues: true
         @Common.ValueList: {
    CollectionPath: 'Estados',
    Parameters    : [
      { $Type: 'Common.ValueListParameterInOut',
        LocalDataProperty: estado, ValueListProperty: 'code' }
    ]
  };

  // Prioridad: dropdown con valores fijos
  prioridad @Common.ValueListWithFixedValues: true
            @Common.ValueList: {
    CollectionPath: 'Prioridades',
    Parameters    : [
      { $Type: 'Common.ValueListParameterInOut',
        LocalDataProperty: prioridad, ValueListProperty: 'code' }
    ]
  };
};
// Reglas de edición
annotate service.Tickets with {
  ID        @readonly;      // lo asigna el sistema
  titulo    @mandatory;
  estado    @mandatory;
  prioridad @mandatory;
  fecha     @mandatory;
};