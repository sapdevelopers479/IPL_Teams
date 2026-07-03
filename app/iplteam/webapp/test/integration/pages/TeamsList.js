sap.ui.define(['sap/fe/test/ListReport'], function(ListReport) {
    'use strict';

    var CustomPageDefinitions = {
        actions: {},
        assertions: {}
    };

    return new ListReport(
        {
            appId: 'com.sap.ipl.teams.iplteam',
            componentId: 'TeamsList',
            contextPath: '/Teams'
        },
        CustomPageDefinitions
    );
});