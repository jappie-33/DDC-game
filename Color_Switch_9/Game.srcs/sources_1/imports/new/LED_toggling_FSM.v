`timescale 1ns / 1ps

module LED_toggling_FSM(
    input wire iClk, iRst, iResetGame, iGameActive,
    input wire iPU, iPD, iPL, iPR,
    output wire oLEDUp, oLEDDown, oLEDLeft, oLEDRight,
    output wire [9:0] oShapeX,
    output wire [9:0] oShapeY,
    output wire [5:0] oShapeSize
);

    localparam S0 = 3'd0;
    localparam SU = 3'd1;
    localparam SD = 3'd2;
    localparam SL = 3'd3;
    localparam SR = 3'd4;

    localparam [5:0] SHAPE_SIZE = 6'd40;
    localparam [9:0] STEP       = 10'd2;
    localparam [9:0] MAX_X      = 10'd640 - SHAPE_SIZE;
    localparam [9:0] MAX_Y      = 10'd480 - SHAPE_SIZE;

    reg [2:0] rFSM_Current, wFSM_Next;
    reg rRst_T;
    wire timer;

    reg [9:0] rShapeX, rShapeY;

    timer_1s #(.CLK_FREQ(300_000)) timer_1s_inst(
        .iClk(iClk),
        .iRst(rRst_T),
        .oQ(timer)
    );


    always @(posedge iClk) begin
        if (iRst == 1 || iResetGame == 1)
            rFSM_Current <= S0;
        else
            rFSM_Current <= wFSM_Next;
    end


    always @(*) begin
        wFSM_Next = rFSM_Current;
        rRst_T    = 1'b0;

        case (rFSM_Current)
            S0: begin
                if (iPU == 1)
                    wFSM_Next = SU;
                else if (iPD == 1)
                    wFSM_Next = SD;
                else if (iPL == 1)
                    wFSM_Next = SL;
                else if (iPR == 1)
                    wFSM_Next = SR;
                else begin
                    wFSM_Next = S0;
                    rRst_T    = 1'b1;
                end
            end

            SU: if (iPU == 0) wFSM_Next = S0;
            SD: if (iPD == 0) wFSM_Next = S0;
            SL: if (iPL == 0) wFSM_Next = S0;
            SR: if (iPR == 0) wFSM_Next = S0;

            default: begin
                wFSM_Next = S0;
                rRst_T    = 1'b1;
            end
        endcase
    end


    always @(posedge iClk) begin
        if (iRst == 1 || iResetGame == 1) begin
            rShapeX <= 10'd290;
            rShapeY <= 10'd210;
        end
        else if (timer == 1 && iGameActive) begin
            case (rFSM_Current)
                SU: if (rShapeY >= STEP)         rShapeY <= rShapeY - STEP; else rShapeY <= 10'd0;
                SD: if (rShapeY <= MAX_Y - STEP) rShapeY <= rShapeY + STEP; else rShapeY <= MAX_Y;
                SL: if (rShapeX >= STEP)         rShapeX <= rShapeX - STEP; else rShapeX <= 10'd0;
                SR: if (rShapeX <= MAX_X - STEP) rShapeX <= rShapeX + STEP; else rShapeX <= MAX_X;
                default: ;
            endcase
        end
    end


    assign oLEDUp     = (rFSM_Current == SU);
    assign oLEDDown   = (rFSM_Current == SD);
    assign oLEDLeft   = (rFSM_Current == SL);
    assign oLEDRight  = (rFSM_Current == SR);

    assign oShapeX    = rShapeX;
    assign oShapeY    = rShapeY;
    assign oShapeSize = SHAPE_SIZE;

endmodule
