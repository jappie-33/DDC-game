`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 27.10.2026 09:41:56
// Design Name: 
// Module Name: Video_timings
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module Video_timings#(
parameter horizontal_pixels=640,
parameter H_FP=16, //hoeveel clockcycluses delay na je het einde van de rij bereikt
parameter H_PW=96, //horizontale pulse width, Hoe breed je oSynch is in aantal klokcycly
parameter H_BP=48, //aantal klok cycly nodig voor het gaan naar de volgende lijn
parameter H_totaal= horizontal_pixels+H_FP+H_PW+H_BP, //totale aantal cycly nodig om 1 lijn voleddig af te werken
parameter H_bits=$clog2(H_totaal),//zoveel bits zijn er nodig om de huidige klokcycly bij te houden
// voorbeeld: klocksignaal 5 wordt beschreven door 0000000101 (binaire 5) merk om dat je 10 bits nodig hebt
parameter HEIGHT = 480, // Je hebt 480 pixels verticaal
parameter V_FP = 10, // hoeveel lijnen je wacht na dat je de onderste bit bereikt
parameter V_PW = 2, //het aantal lijnen dat de SHNCv laag blijft
parameter V_BP = 33, // lijnen nodig voor het reseten naar de bovenste rij
parameter V_TOT = HEIGHT + V_FP + V_PW + V_BP, //totale klokcycly voor een hele verticale cyclus
parameter V_bits = $clog2 (V_TOT) // aantal bits nodig om het aantal klokcyly bij te houden
)(
input wire iClk, iRst,
output wire [H_bits-1:0] oCountH,
output wire [V_bits-1:0] oCountV,
output wire oHS, oVS
    );
wire r_Enb;
counter #(.LIM(H_totaal)) //stel de waarde tot waar hij moet tellen in voor de opgeroepe counter
Counter_H (.iClk(iClk),.iRst(iRst),.iEn(1'b1),.oQ(oCountH)); //verbind de poorten van de module aan de poorten in dit design
// Dit kan ook in een always blok als je liever werkt met een IF statement
assign r_Enb = (oCountH == (H_totaal-1)); //de statement is 1 als oCountH=799 en dan is de enable dus ook 1
Counter_enable #(.LIM(V_TOT)) // stel de maximale telwaarde van de verticale teller in
Counter_enable_V(.iClk(iClk),.iRst(iRst),.oQ(oCountV),.iEnb(r_Enb));
// kan ook met een IF statement als je een always blok gebruikt
assign oHS =(oCountH<(horizontal_pixels+H_FP) || oCountH>=(H_totaal-H_BP)); // oHS is laag als je in SYNCh bevindt met een PW van 96
assign oVS = (oCountV<(HEIGHT+V_FP) || oCountV>=(V_TOT-V_BP)); // zelfde logica als voor OHS
    
 
endmodule
