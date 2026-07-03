using ipl from '../db/schema';

service IPLService @(path: '/ipl', impl : 'srv/manage-match.js', requires:'authenticated-user') {

  @restrict:[
    {grant: 'READ', to: ['IPLViewer','IPLTeamManager']},
    {grant: ['CREATE','UPDATE','DELETE'], to: ['IPLTeamManager']},
  ]
  @odata.draft.enabled: true
  entity Teams        as projection on ipl.Teams;

  @restrict:[
    {grant: 'READ', to: ['IPLViewer','IPLTeamManager']},
    {grant: ['CREATE','UPDATE','DELETE'], to: ['IPLTeamManager']},
  ]
  entity Players      as projection on ipl.Players;

  @restrict:[
    {grant: 'READ', to: ['IPLViewer','IPLTeamManager']},
    {grant: ['CREATE', 'UPDATE'], to: ['IPLScoreKeeper']}
  ]
  entity Matches      as projection on ipl.Matches;
  @restrict:[
    {grant: 'READ', to: ['IPLViewer','IPLTeamManager','IPLScoreKeeper']},
    {grant: ['CREATE', 'UPDATE'], to: ['IPLScoreKeeper']}
  ]
  entity PlayerScores as projection on ipl.PlayerScores;

  @restrict: [{ to: ['IPLAdmin']}]
  action   finishMatch(matchId : UUID) returns String;

  @restrict: [{ to: ['IPLViewer','IPLTeamManager']}]
  function getMatchSummary(matchId : UUID) returns String;
}