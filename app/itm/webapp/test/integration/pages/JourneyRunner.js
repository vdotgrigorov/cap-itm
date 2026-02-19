sap.ui.define([
    "sap/fe/test/JourneyRunner",
	"itm/itm/test/integration/pages/ModulesList",
	"itm/itm/test/integration/pages/ModulesObjectPage"
], function (JourneyRunner, ModulesList, ModulesObjectPage) {
    'use strict';

    var runner = new JourneyRunner({
        launchUrl: sap.ui.require.toUrl('itm/itm') + '/test/flp.html#app-preview',
        pages: {
			onTheModulesList: ModulesList,
			onTheModulesObjectPage: ModulesObjectPage
        },
        async: true
    });

    return runner;
});

