pageextension 50108 WhsePickSubFormExt extends "Whse. Pick Subform"
{
    layout
    {
        addafter(Description)
        {
            field(WONo; Rec.WONo)
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Work Order Number associated with this line.';
            }
            field(FAO; Rec.FAO)
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the FAO (For the attention of) associated with this line.';
            }


        }
    }

}
