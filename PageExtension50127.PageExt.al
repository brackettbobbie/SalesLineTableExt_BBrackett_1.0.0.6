pageextension 50127 PageExtension50127 extends "Sales Quote Subform"
{
    layout
    {
        modify("Unit Price")
        {
            StyleExpr = MarginStyle;
        }
        addafter(Description)
        {
            field(Locn; Rec.Locn)
            {
                ApplicationArea = All;
            }
            field(Margin; Rec.Margin)
            {
                ApplicationArea = All;
                StyleExpr = MarginStyle; // <-- Add this line
            }
        }
    }
    trigger OnAfterGetRecord()
    begin
        if Rec."Unit Price" > 0 then Rec.Margin := (Rec."Unit Price" - Rec."Unit Cost (LCY)") / Rec."Unit Price" * 100; //else
        if Rec.Margin < 38 then
            MarginStyle := 'Attention' // Use a built-in style or define your own
        else
            MarginStyle := '';
        //Message('Unit Price must be  greater than 0 to calculate Margin')
    end;

    trigger OnModifyRecord(): Boolean
    begin
        if Rec."Unit Price" > 0 then Rec.Margin := (Rec."Unit Price" - Rec."Unit Cost (LCY)") / Rec."Unit Price" * 100;
        if Rec.Margin < 38 then
            MarginStyle := 'Attention' // Use a built-in style or define your own
        else
            MarginStyle := '';
    end;

    var
        MarginStyle: Text[30];
}