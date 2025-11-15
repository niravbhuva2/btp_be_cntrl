namespace btp.c;

using {cuid} from '@sap/cds/common';


entity Assesments : cuid {
            AgendaId                 : String(30);
            Agenda                   : String(50) @mandatory;
            StartDate                : Date       @mandatory;
            EndDate                  : Date       @mandatory;
            DueDate                  : Date       @mandatory;
            DaysPlanned              : Integer    @assert.range: [
                7,
                21
            ];

            Isobsolete               : Boolean;
            ReasonComment            : String(50);


    virtual OverallStatus            : String(50); // virtual Element - calculated by custom logic
    virtual OverallStatusCriticality : Integer;
}

@cds.persistence.skip
entity OUTPUT_DATA {
    key ID      : String(36);
        COLUMN1 : String(255);
        COLUMN2 : String(255);

        COLUMN3 : String(255);

}

entity MediaFile : cuid {
    @Core.MediaType                  : mediaType
    content   : LargeBinary;

    @Core.IsMediaType                : ture
    mediaType : String;

    @Core.ContentDisposition.Filename: fileName
    fileName  : String;
}
