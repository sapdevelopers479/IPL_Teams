using ipl from '../db/schema';

service IPLService @(path: '/ipl', impl : 'srv/manage-match.js') {

  entity Teams        as projection on ipl.Teams;
  entity Players      as projection on ipl.Players;

  entity Matches      as projection on ipl.Matches;

  entity PlayerScores as projection on ipl.PlayerScores;

  action   finishMatch(matchId : UUID) returns String;
  function getMatchSummary(matchId : UUID) returns String;
}