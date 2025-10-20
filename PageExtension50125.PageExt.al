pageextension 50125 PageExtension50125 extends "Sales Order Subform"
{
    layout
    {
        modify("Unit Price")
        {
            StyleExpr = MarginStyle; // <-- Add this line
        }
        addafter(Description)
        {
            field(Margin; Rec.Margin)
            {
                ApplicationArea = All;
                StyleExpr = MarginStyle; // <-- Add this line

            }
            field(WONo; Rec.WONo)
            {
                ApplicationArea = All;
            }
            field(FAO; Rec.FAO)
            {
                ApplicationArea = All;
            }
            field(LotNo; Rec.LotNo)
            {
                ApplicationArea = All;
            }
        }
    }
    trigger OnAfterGetRecord()
    begin
        if Rec."Unit Price" > 0 then Rec.Margin := (Rec."Unit Price" - Rec."Unit Cost (LCY)") / Rec."Unit Price" * 100;
        if Rec.Margin < 38 then
            MarginStyle := 'Attention' // Use a built-in style or define your own
        else
            MarginStyle := '';
        MyTracKSpec.SetFilter(MyTracKSpec."Source ID", Rec."Document No.");
        MyTracKSpec.SetFilter(MyTracKSpec."Source Ref. No.", Format(Rec."Line No."));
        MyTracKSpec.SetFilter(MyTracKSpec."Item No.", Rec."No.");
        if MyTracKSpec.FindFirst() then
            Rec.LotNo := MyTracKSpec."Lot No."
        else begin
            MyResSpec.SetFilter("Item No.", Rec."No.");
            MyResSpec.SetFilter("Source ID", Rec."Document No.");
            MyResSpec.SetFilter("Source Ref. No.", Format(Rec."Line No."));
            if MyResSpec.FindFirst() then
                Rec.LotNo := MyResSpec."Lot No."
            else
                Rec.LotNo := ''
        end;
    end;

    trigger OnModifyRecord(): Boolean
    begin
        if Rec."Unit Price" > 0 then Rec.Margin := (Rec."Unit Price" - Rec."Unit Cost (LCY)") / Rec."Unit Price" * 100;
        if Rec.Margin < 38 then
            MarginStyle := 'Attention' // Use a built-in style or define your own
        else
            MarginStyle := '';
        MyTracKSpec.SetFilter(MyTracKSpec."Source ID", Rec."Document No.");
        MyTracKSpec.SetFilter(MyTracKSpec."Source Ref. No.", Format(Rec."Line No."));
        MyTracKSpec.SetFilter(MyTracKSpec."Item No.", Rec."No.");
        if MyTracKSpec.FindFirst() then
            Rec.LotNo := MyTracKSpec."Lot No."
        else begin
            MyResSpec.SetFilter("Item No.", Rec."No.");
            MyResSpec.SetFilter("Source ID", Rec."Document No.");
            MyResSpec.SetFilter("Source Ref. No.", Format(Rec."Line No."));
            if MyResSpec.FindFirst() then
                Rec.LotNo := MyResSpec."Lot No."
            else
                Rec.LotNo := ''
        end;
    end;

    var
        MyFilter: Text;
        MarginStyle: Text;
        MyLineNo: Text;
        MyDocNo: Text;
        MyItemNo: Text;
        MyTracKSpec: Record "Tracking Specification";
        MyResSpec: Record "Reservation Entry";
}
