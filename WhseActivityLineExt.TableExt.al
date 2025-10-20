tableextension 50126 WhseActivityLineExt extends "Warehouse Activity Line"
{
    fields
    {
        field(50150; Locn; Code[20])
        {
        }
        field(50151; WONo; Code[20])
        {
            Caption = 'WO No.';
            FieldClass = FlowField;
            CalcFormula = lookup("Sales Line".WONo where("Document Type" = filter(Order),
                                                                         "Document No." = field("Source No."),
                                                                         "Line No." = field("Source Line No.")));
            Editable = false;
        }
        field(50152; FAO; Text[100])
        {
            Caption = 'FAO';
            FieldClass = FlowField;
            CalcFormula = lookup("Sales Line".FAO where("Document Type" = filter(Order),
                                                                         "Document No." = field("Source No."),
                                                                         "Line No." = field("Source Line No.")));
            Editable = false;
        }

    }
    var
        myInt: Integer;
}
