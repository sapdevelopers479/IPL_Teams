sap.ui.define([
    "sap/fe/test/JourneyRunner",
	"com/sap/ipl/teams/iplteam/test/integration/pages/TeamsList",
	"com/sap/ipl/teams/iplteam/test/integration/pages/TeamsObjectPage",
	"com/sap/ipl/teams/iplteam/test/integration/pages/PlayersObjectPage"
], function (JourneyRunner, TeamsList, TeamsObjectPage, PlayersObjectPage) {
    'use strict';

    var runner = new JourneyRunner({
        launchUrl: sap.ui.require.toUrl('com/sap/ipl/teams/iplteam') + '/test/flp.html#app-preview',
        pages: {
			onTheTeamsList: TeamsList,
			onTheTeamsObjectPage: TeamsObjectPage,
			onThePlayersObjectPage: PlayersObjectPage
        },
        async: true
    });

    return runner;
});

