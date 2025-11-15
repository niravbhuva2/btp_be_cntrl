using btp.c as b from '../db/data-model';


service MyControllerService @(impl: './controller-service2.js') {

    @odata.draft.enabled
    entity Assesments as projection on b.Assesments
        actions {
            // bound actions/functions youhave to remove the ; from etity defination
            action MarkAsobsolete(Reason: String(50));

        }


    @readonly
    entity OutputData as projection on b.OUTPUT_DATA;

    entity MediaFile  as projection on b.MediaFile;

}


annotate MyControllerService.Assesments with @(UI: {
    LineItem             : [
        {
            $Type: 'UI.DataField',
            Value: Agenda
        },
        {
            $Type: 'UI.DataField',
            Value: AgendaId
        },
        {
            $Type: 'UI.DataField',
            Value: StartDate
        },
        {
            $Type: 'UI.DataField',
            Value: EndDate
        },
        {
            $Type: 'UI.DataField',
            Value: DueDate
        },
        {
            $Type: 'UI.DataField',
            Value: DaysPlanned
        },
        {
            $Type: 'UI.DataField',
            Value: DaysPlanned
        },
        {
            $Type      : 'UI.DataField',
            Value      : OverallStatus,
            Criticality: OverallStatusCriticality,
        },
        {
            $Type: 'UI.DataField',
            Value: Isobsolete,

        },
        {
            $Type: 'UI.DataField',
            Value: ReasonComment
        },
        {
            $Type : 'UI.DataFieldForAction',
            Action: 'MyControllerService.MarkAsobsolete',
            Label : 'Mark As Obsolete'


        },
    ],

    //FieldGroup

    FieldGroup #BasicData: {
        $Type: 'UI.FieldGroupType',
        Data : [
            {
                $Type: 'UI.DataField',
                Value: Agenda
            },
            {
                $Type: 'UI.DataField',
                Value: StartDate
            },
            {
                $Type: 'UI.DataField',
                Value: EndDate
            },
            {
                $Type: 'UI.DataField',
                Value: DaysPlanned
            },
            {
                $Type: 'UI.DataField',
                Value: DueDate
            },
            {
                $Type      : 'UI.DataField',
                Value      : OverallStatus,
                Criticality: OverallStatusCriticality
            },
            {
                $Type: 'UI.DataField',
                Value: DaysPlanned
            },
            {
                $Type: 'UI.DataField',
                Value: Isobsolete
            },

        ]
    },

    Facets               : [{
        $Type : 'UI.ReferenceFacet',
        Target: '@UI.FieldGroup#BasicData',
        Label : 'Basic Data',
        ID    : 'idBasicData'
    }, ],
}) {
    AgendaId      @title: 'AgendaId';
    Agenda        @title: 'Agenda';
    StartDate     @title: 'Start Date';
    EndDate       @title: 'End Date';
    DueDate       @title: 'Due Date';
    DaysPlanned   @title: 'Days Planned';
    OverallStatus @title: 'Overall Status';
    Isobsolete    @title: 'Obsolete?';
    ReasonComment @title: 'Reason Comment';
}
