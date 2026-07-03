using IPLService as service from '../../srv/ipl-service';

annotate service.Teams with @(
    UI.SelectionFields:[name, shortCode],
    UI.LineItem:[
        {
            $Type : 'UI.DataField',
            Value : name
        },
        {
            $Type : 'UI.DataField',
            Value : shortCode
        }
    ],   
     UI.HeaderInfo : {
        TypeName : 'Team',
        TypeNamePlural : 'Teams',
        Title : {Value: name},
        Description: {Value: shortCode},
    },

    // ─── Object Page header facet ──────────────────────────────────────────
    UI.FieldGroup#TeamDetails: {
        Label : 'Team Details',
        Data  : [
            {Value: name,      Label: 'Team Name'},
            {Value: shortCode, Label: 'Short Code'},
        ]
    },

    UI.Facets : [
        {
            $Type : 'UI.ReferenceFacet',
            Label : 'Team Details',
            Target : '@UI.FieldGroup#TeamDetails'
        },
        {
            $Type : 'UI.ReferenceFacet',
            Label : 'Players',
            Target : 'players/@UI.LineItem'
        }
    ]
);

annotate service.Players with @(
    UI.LineItem:[
        {
            $Type : 'UI.DataField',
            Value : name
        },
        {
            $Type : 'UI.DataField',
            Value : jerseyNumber
        }
    ],

     UI.HeaderInfo: {
        TypeName      : 'Player',
        TypeNamePlural: 'Players',
        Title         : {Value: name},
        Description   : {Value: jerseyNumber}
    },

    UI.FieldGroup#PlayerDetails: {
        Label: 'Player Details',
        Data : [
            {Value: name,         Label: 'Player Name'},
            {Value: jerseyNumber, Label: 'Jersey No.'},
            {Value: team_ID,      Label: 'Team'}
        ]
    },

    UI.Facets: [
        {
            $Type : 'UI.ReferenceFacet',
            ID    : 'PlayerDetailsFacet',
            Label : 'General Information',
            Target: '@UI.FieldGroup#PlayerDetails'
        }
    ]
);

// ─── Teams: Value Help Annotations ─────────────────────────────────────────────
annotate service.Teams with {
    name @(
        Common.ValueList : {
            $Type : 'Common.ValueListType',
            CollectionPath : 'Teams',
            Parameters : [
                {
                    $Type : 'Common.ValueListParameterInOut',
                    LocalDataProperty : name,
                    ValueListProperty : 'name',
                },
            ],
        },
        Common.Text : shortCode,
        Common.Text.@UI.TextArrangement : #TextFirst,
);
 shortCode @title: 'Short Code'
              @Common.ValueList: {
                  CollectionPath : 'Teams',
                  Parameters     : [
                      {
                          $Type            : 'Common.ValueListParameterOut',
                          LocalDataProperty: shortCode,
                          ValueListProperty: 'shortCode'
                      }
                  ]
              }
};


