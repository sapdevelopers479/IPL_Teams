namespace ipl;

using { cuid, managed } from '@sap/cds/common';

// CREATE TABLE Teams (
//   ID NVARCHAR(36) NOT NULL,
//   name NVARCHAR(100),
//   shortCode NVARCHAR(3),
//   PRIMARY KEY(ID)
// );

entity Teams : cuid {
  name      : String(100);
  shortCode : String(3);
}