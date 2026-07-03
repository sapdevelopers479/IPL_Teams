namespace ipl;

using { cuid, managed } from '@sap/cds/common';

// CREATE TABLE Teams (
//   ID NVARCHAR(36) NOT NULL,
//   name NVARCHAR(100),
//   shortCode NVARCHAR(3),
//   PRIMARY KEY(ID)
// );

entity Teams : cuid {
  name      : String(100) @(title: '{i18n>teamName}');
  shortCode : String(3) @(title: '{i18n>shortCode}');
  players   : Composition of many Players on players.team = $self;
}

entity Players : cuid {
  name         : String(100) @(title: '{i18n>playerName}');
  jerseyNumber : Integer @(title: '{i18n>jerseyNumber}');
  team         : Association to Teams;
}

entity Matches : cuid, managed {
  team1          : Association to Teams;
  team2          : Association to Teams;
  matchDate      : Date;
  status         : String(10) default 'ONGOING';
  manOfTheMatch  : Association to Players;
  winner         : Association to Teams;
  scores         : Composition of many PlayerScores on scores.match = $self;
}

entity PlayerScores : cuid {
  match       : Association to Matches;
  player      : Association to Players;
  runsScored  : Integer default 0;
}


// Association relation   is lossly
// composition than it tightly coupled. 


// function : dont modify databse only get call
// Action : modify database, insert, update, delete