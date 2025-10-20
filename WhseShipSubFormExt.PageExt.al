pageextension 50128 WhseShipSubFormExt extends "Whse. Shipment Subform"
{
    layout
    {
        addafter(Description)
        {
            field(LotNo; Rec.LotNo)
            {
                ApplicationArea = All;
            }
        }
    }
    trigger OnAfterGetRecord()
    begin
        MyTracKSpec.SetFilter(MyTracKSpec."Source ID", Rec."No.");
        MyTracKSpec.SetFilter(MyTracKSpec."Source Ref. No.", Format(Rec."Line No."));
        MyTracKSpec.SetFilter(MyTracKSpec."Item No.", Rec."Item No.");
        if MyTracKSpec.FindFirst()then Rec.LotNo:=MyTracKSpec."Lot No."
        else
            Rec.LotNo:='No Lot';
    end;
    trigger OnModifyRecord(): Boolean begin
        MyTracKSpec.SetFilter(MyTracKSpec."Source ID", Rec."No.");
        MyTracKSpec.SetFilter(MyTracKSpec."Source Ref. No.", Format(Rec."Line No."));
        MyTracKSpec.SetFilter(MyTracKSpec."Item No.", Rec."Item No.");
        if MyTracKSpec.FindFirst()then Rec.LotNo:=MyTracKSpec."Lot No."
        else
            Rec.LotNo:='No Lot';
    end;
    var MyFilter: Text;
    MyLineNo: Text;
    MyDocNo: Text;
    MyItemNo: Text;
    MyTracKSpec: Record "Whse. Item Tracking Line";
}
