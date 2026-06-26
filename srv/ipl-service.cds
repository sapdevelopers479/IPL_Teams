using ipl from '../db/schema';

@protocol: ['odata-v4']
service IPLService @(path: '/ipl') {

  entity Teams        as projection on ipl.Teams;
  entity Players      as projection on ipl.Players;

  entity Matches      as projection on ipl.Matches;

  entity PlayerScores as projection on ipl.PlayerScores;

  action   finishMatch(matchId : UUID) returns String;
  function getMatchSummary(matchId : UUID) returns String;
}