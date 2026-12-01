sap.ui.define([
    "sap/fe/test/JourneyRunner",
	"juanito1/tickets/test/integration/pages/TicketsList.gen",
	"juanito1/tickets/test/integration/pages/TicketsObjectPage.gen"
], function (JourneyRunner, TicketsListGenerated, TicketsObjectPageGenerated) {
    'use strict';

    const runner = new JourneyRunner({
        launchUrl: sap.ui.require.toUrl('juanito1/tickets') + '/test/flp.html#app-preview',
        pages: {
			onTheTicketsListGenerated: TicketsListGenerated,
			onTheTicketsObjectPageGenerated: TicketsObjectPageGenerated
        },
        async: true
    });

    return runner;
});

