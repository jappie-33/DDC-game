# Color Switch FPGA (PYNQ-Z2) — Volledige Presentatie- & Studiegids

Dit document legt in detail uit hoe het complete **Color Switch**-project (`Color_Switch_9`) werkt: welke hardwarepinnen gebruikt worden, hoe alle modules in het Block Design ([design_1.v](Game.gen/sources_1/bd/design_1/synth/design_1.v)) met elkaar verbonden zijn, wat elke regel belangrijke Verilog-code precies doet, waarom bepaalde ontwerpkeuzes gemaakt zijn en hoe je lastige vragen van de prof overtuigend beantwoordt.

---

## 1. Overzicht & Hardware-pinnen (PYNQ-Z2)

Het ontwerp draait op een **TUL PYNQ-Z2** (`xc7z020clg400-1`), stuurt een **640×480 @ ~60 Hz HDMI-signaal** uit via `rgb2dvi` en gebruikt 4 knoppen, 2 schuifschakelaars en 4 on-board LED's.

### Pinout-tabel ([PYNQ-Z2 v1.0.xdc](Game.srcs/constrs_1/imports/pynq-z2_v1.0.xdc/PYNQ-Z2%20v1.0.xdc))

| Top-poort | Bord-onderdeel | Pin | Richting | I/O-standaard | Functie |
|---|---|---|---|---|---|
| `iClk` | System clock (125 MHz) | `H16` | Input | `LVCMOS33` | Hoofdklok naar `clk_wiz_0` |
| `iRst` | `SW0` | `M20` | Input | `LVCMOS33` | Actief-hoge reset (level-sensitive, `1` = reset) |
| `iSW1` | `SW1` | `M19` | Input | `LVCMOS33` | Start / Herstart spel (flankgevoelig via debounce + `SwitchToButton`) |
| `iPD` | `BTN0` | `D19` | Input | `LVCMOS33` | Beweeg speler omlaag (Down) |
| `iPR` | `BTN1` | `D20` | Input | `LVCMOS33` | Beweeg speler naar rechts (Right) |
| `iPL` | `BTN2` | `L20` | Input | `LVCMOS33` | Beweeg speler naar links (Left) |
| `iPU` | `BTN3` | `L19` | Input | `LVCMOS33` | Beweeg speler omhoog (Up) |
| `oLEDs[3:0]` | `LD0..LD3` | `R14, P14, N16, M14` | Output | `LVCMOS33` | Resterende levens (`1111` = 4 t/m `0000` = 0) |
| `TMDS_Clk_p/n` | HDMI TX Clk | `L16 / L17` | Output | `TMDS_33` | Differentiële HDMI-klok |
| `TMDS_Data_p/n[0]` | HDMI TX D0 | `K17 / K18` | Output | `TMDS_33` | TMDS-datakanaal 0 (Blauw + HSync/VSync tijdens blanking) |
| `TMDS_Data_p/n[1]` | HDMI TX D1 | `K19 / J19` | Output | `TMDS_33` | TMDS-datakanaal 1 (Groen) |
| `TMDS_Data_p/n[2]` | HDMI TX D2 | `J18 / H18` | Output | `TMDS_33` | TMDS-datakanaal 2 (Rood) |

---

## 2. Het grote plaatje: architectuur & signaalstroom

Het volledige Block Design `design_1` ([design_1.v](Game.gen/sources_1/bd/design_1/synth/design_1.v)) bestaat uit **20 instanties** (17 eigen HDL-module-referenties + 3 IP's: `clk_wiz_0`, `xlconcat_0`, `rgb2dvi_0`).

```text
=========================== 1. KLOK & INVOER ===========================
iClk (125 MHz) ──► clk_wiz_0 ──► clk_out1 (25 MHz)  ──► bijna alle blokken
                             ──► clk_out2 (125 MHz) ──► rgb2dvi_0.SerialClk

iRst (SW0)     ──► rechtstreeks Rst/iRst voor alle game- & videoblokken
               ──► debounce_switch_0 ──► LED_toggling_FSM_0.iRst

iPU/iPD/iPL/iPR ─► debounce_switch_1,2,3,5 ──► LED_toggling_FSM_0
iSW1 (SW1)     ──► debounce_switch_4 ──► SwitchToButton_0 ──(1-klok puls)──► FSMGameFiles_0.StartReset

=========================== 2. SPELLEIDING =============================
                     ┌─────── FSMGameFiles_0 ───────┐
                     │ state: 1=Start, 2=Play, 0=GO │
                     ├──────────────┬───────────────┤
         oGameActive │              │ resetLives    │ iState
                     ▼              ▼               ▼
           (zet modules aan)   (1-klok reset)   Video_pattern_0
           • CounterFrames     • GameLives
           • GameLives         • CounterFrames
           • LED_toggling_FSM  • ShowColorAtRestart
           • CircleOverlay     • LED_toggling_FSM
                     ▲
                     │ oGameOver (1 als rLives == 0)
                 GameLives_0 ──► oLEDs[3:0]

=========================== 3. WAVE & WILLEKEUR ========================
Video_pattern_0.newFrame (1 klok per frame @ 60 Hz)
       │
       ├──► CounterFrames_0 (telt 180 frames ≈ 3 s als oGameActive==1)
       │         │
       │         └──► XFramesPast (1-klok puls aan eind van wave)
       │                   ├──► GameLives_0.iCheck (controleer kleur!)
       │                   ├──► RandomSeedGenerator_0.Button (pak Seed 0..12)
       │                   ├──► RandomNumberGenerator_0.SeedChange (laad nieuwe Seed)
       │                   └──► ShowColorAtRestart_0.NewWave (toon doelkleur 120 frames)
       │
       └──► ShowColorAtRestart_0.NewFrame ──► DisplayColor (2 s aan, 1 s uit)

RandomSeedGenerator_0.Seed ──► RandomNumberGenerator_0 ──(color1..9, SelectSquare)──► Video_pattern_0 & GameLives_0

=========================== 4. BEELDPIJPLIJN ===========================
Video_timings_0 (oCountH, oCountV, oHS, oVS)
       │
       ├──► Video_pattern_0 (achtergrond / 3x3 vakjes / doelvierkantje; 1 klok vertraagd)
       │         │ (oRed, oGreen, oBlue)
       │         ▼
       └──► CircleOverlay_0 (+ oShapeX/Y/Size van LED_toggling_FSM_0; vertraagt zelf 1 klok)
                 │ (oRed, oGreen, oBlue: zwarte bol als iEnable==1)
                 ▼
            xlconcat_0 ({oRed, oBlue, oGreen}) ──► rgb2dvi_0 ──► HDMI TMDS
```

### Tijdlijn van het spelverloop (van start tot herstart)

1. **Opstarten / Reset (`iRst = 1` → daarna `0`):**
   - `FSMGameFiles` start in `S1` (`state = 1`). `oGameActive = 0`, `resetLives = 0`.
   - `Video_pattern` toont de startkleur (`STATE_START`, nu `24'h0000AA`; met `Leterstest` straks het startscherm).
   - `CircleOverlay` ontvangt `iEnable = 0` en tekent dus **geen** bol.
   - `LED_toggling_FSM` houdt de speler klaar in het midden `(290, 210)` en reageert nog niet op de knoppen (`iGameActive = 0`).
2. **Starten (`SW1` omzetten in `S1`):**
   - `debounce_switch_4` wacht tot het contact 10 ms stabiel blijft en geeft de schone flank door aan `SwitchToButton_0`.
   - `SwitchToButton_0` maakt `StartReset` precies **1 klokcyclus** hoog (`40 ns` bij 25 MHz).
   - `FSMGameFiles` zet in zijn combinatorische blok direct `nextState = S2` en `resetLives = 1'b1`.
   - Op de eerstvolgende opgaande klokflank (`posedge Clk`) springt `state <= S2`, zet `GameLives` `rLives <= 4` (`oLEDs = 4'b1111`), zet `CounterFrames` zijn frameteller op `0`, zet `ShowColorAtRestart` `ShowColor <= 1` en zet `LED_toggling_FSM` de bol netjes op `(290, 210)`.
3. **Eén wave in `S2` (180 frames ≈ 3 seconden):**
   - **Seconde 0 t/m 2 (frames 0–119):** `ShowColorAtRestart` houdt `ShowColor = 1`. Bovenaan het 3×3-bord staat het doelvierkantje (`DisplaySquare`) met de te bereiken kleur. De speler beweegt met `BTN0..BTN3` richting het juiste vakje.
   - **Seconde 2 t/m 3 (frames 120–179):** `ShowColor` valt terug naar `0`; het doelvierkantje verdwijnt en de speler moet uit zijn geheugen op het juiste vakje blijven/komen.
   - **Einde van de wave (frame 179, `XFramesPast = 1`):**
     - `GameLives` vergelijkt op die klokflank `rCurrentColor` (waar het middelpunt van de bol staat) met `rTargetColor` (van `SelectSquare`). Is dat ongelijk, dan gaat `rLives <= rLives - 1`.
     - Tegelijkertijd legt `RandomSeedGenerator` de snelle teller vast in `Seed`, laadt `RandomNumberGenerator` de vorige `seed` in `x` (voor het nieuwe 3×3-bord van de volgende wave) en zet `ShowColorAtRestart` `ShowColor` weer 2 seconden aan.
4. **Game Over (`S2 → S3`) & Herstart (`S3 → S2`):**
   - Zodra `rLives` op `0` komt (`oLEDs = 4'b0000`), wordt `oGameOver = (rLives == 3'd0)` hoog.
   - `FSMGameFiles` schakelt naar `S3` (`state = 0`), `oGameActive` wordt `0`, de bol en beweging stoppen en `Video_pattern` kleurt het scherm rood (`STATE_GAMEOVER`).
   - Zodra je `SW1` opnieuw omzet (`S3 → S2`), herhaalt `resetLives = 1` de complete reset: `rLives <= 4`, `oLEDs = 4'b1111`, `oGameOver = 0` en het spel begint opnieuw.

---

## 3. Diepe duik per module

### Module 1: `clk_wiz_0` ([design_1_clk_wiz_0_0_clk_wiz.v](Game.gen/sources_1/bd/design_1/ip/design_1_clk_wiz_0_0/design_1_clk_wiz_0_0_clk_wiz.v))
- **Principe:** Gebruikt een Xilinx `MMCME2_ADV` (*Mixed-Mode Clock Manager*).
- **Rekensom in de code (regels 125–137):**
  - Ingang `CLKIN1` = 125 MHz (`CLKIN1_PERIOD = 8.000 ns`).
  - `DIVCLK_DIVIDE = 1`, `CLKFBOUT_MULT_F = 8.000` → VCO-frequentie is $125 \times 8 / 1 = 1000\text{ MHz}$.
  - `CLKOUT0_DIVIDE_F = 40.000` → `clk_out1` = $1000 / 40 = \mathbf{25{,}000\text{ MHz}}$ (pixelklok + systeemklok).
  - `CLKOUT1_DIVIDE = 8` → `clk_out2` = $1000 / 8 = \mathbf{125{,}000\text{ MHz}}$ (`SerialClk`, exact $5 \times$ de pixelklok).
- **Waarom $5\times$ de pixelklok?** HDMI gebruikt 8b/10b TMDS-codering: elke pixel van 8 bits per kanaal wordt omgezet naar **10 seriële bits**. Met *Double Data Rate* (DDR: zenden op zowel stijgende als dalende klokflank) zend je met 125 MHz ($5 \times 25\text{ MHz}$) precies $5 \times 2 = 10$ bits per pixelklok!

---

### Module 2: `debounce_switch` ([debounce_switch.v](Game.srcs/sources_1/imports/new/debounce_switch.v))
- **Waarom nodig?** Mechanische drukknoppen en schuifschakelaars veren bij het indrukken enkele milliseconden heen en weer (*contact bounce*). Zonder debounce telt de FPGA bij 25 MHz één druk als tientallen snelle pulsen.
- **Belangrijke code:**
  ```verilog
  localparam COUNT_MAX = 250000 - 1; // 250.000 klokslagen @ 25 MHz = 10 ms

  // 2-FF Synchronizer tegen metastabiliteit
  always @(posedge i_Clk) begin
      r_Sync1 <= i_Switch;
      r_Sync2 <= r_Sync1;
  end

  always @(posedge i_Clk) begin
      if (r_Sync2 == o_Switch) begin
          r_Count <= 0;                 // Ingang is al gelijk aan uitgang -> timer op 0
      end
      else if (r_Count == COUNT_MAX) begin
          o_Switch <= r_Sync2;          // 10 ms lang stabiel anders -> neem nieuwe stand over!
          r_Count <= 0;
      end
      else begin
          r_Count <= r_Count + 1'b1;    // Anders blijven tellen
      end
  end
  ```
- **Bitbreedte van `r_Count`:** `reg [17:0]` kan tot $2^{18}-1 = 262.143$ tellen, genoeg voor `249.999`.

---

### Module 3: `SwitchToButton` ([SwitchToButton.v](Game.srcs/sources_1/new/SwitchToButton.v))
- **Doel:** Maakt van de gedebouncete schuifschakelaar `SW1` (die in zijn stand blijft staan) een **korte knop-puls van 1 klokcyclus** bij iedere wissel (`0 → 1` én `1 → 0`).
- **Code & kernidee:**
  ```verilog
  always @(posedge Clk) begin
      if(Rst) begin
          currentInput <= Switch;
          Sync1 <= Switch;
          Sync2 <= Switch;
          Button <= 0;
      end
      else begin
          Sync1 <= Switch;
          Sync2 <= Sync1;
          currentInput <= Sync2;
          if (currentInput != Sync2) Button <= 1;
          else Button <= 0;
      end
  end
  ```
- **Cruciale details:**
  1. `Sync2` is de waarde in de huidige klokcyclus; `currentInput` vertraagt `Sync2` nog één extra klokslag en bevat dus de **vorige** stand.
  2. Zodra `currentInput != Sync2` (XOR-flankdetectie op zowel stijgende als dalende flank), wordt `Button <= 1`. Eén klokslag later is `currentInput` bijgewerkt naar de nieuwe waarde van `Sync2`, dus valt `Button` direct terug naar `0`.
  3. **Reset-slimheid:** Omdat in `if (Rst)` ook `currentInput <= Switch` gebeurt, maakt het niet uit of `SW1` bij het opstarten of resetten omhoog of omlaag staat: bij het loslaten van `SW0` blijft `currentInput == Sync2` en krijg je **geen** valse startpuls.
  4. **Waarom eerst `debounce_switch_4`?** Zonder debounce zou elke mechanische stuitering op `SW1` als aparte flank (`currentInput != Sync2`) een reeks pulsen veroorzaken, waardoor je in één keer van `S1 → S2` én bij verlies/herstart onbedoeld dubbel zou kunnen triggeren.

---

### Module 4: `FSMGameFiles` ([FSMGameFiles.v](Game.srcs/sources_1/new/FSMGameFiles.v))
- **Doel:** Hoofdtoestandsmachine van het spel (2-process FSM: gescheiden geheugenblok en combinatorische volgende-toestandslogica).
- **Toestanden:** `localparam [1:0] S1 = 1, S2 = 2, S3 = 0;`
  - `S1 = 1`: Startscherm.
  - `S2 = 2`: Spel actief.
  - `S3 = 0`: Game Over.
- **Code:**
  ```verilog
  always @(posedge Clk) begin
      if (Rst) state <= S1;
      else     state <= nextState;
  end

  always @(*) begin
      nextState  = state;
      resetLives = 1'b0;
      case(state)
          S1: if (StartReset == 1) begin
                  nextState  = S2;
                  resetLives = 1'b1;
              end
          S2: if (iGameOver == 1) nextState = S3;
          S3: if (StartReset == 1) begin
                  nextState  = S2;
                  resetLives = 1'b1;
              end
          default: begin
              nextState  = S1;
              resetLives = 1'b0;
          end
      endcase
  end
  assign oGameActive = (state == S2);
  ```
- **Waarom deze opbouw belangrijk is:**
  - `nextState = state; resetLives = 1'b0;` bovenaan in `always @(*)` garandeert dat elke variabele in elk pad een waarde krijgt → **0 latches**.
  - Omdat `resetLives` combinatorisch aan `S1`/`S3` + `StartReset == 1` hangt, is `resetLives` hoog in de **laatste** klokcyclus vóór de overgang naar `S2`. Op dezelfde `posedge Clk` dat `state` naar `S2` springt, zien `GameLives`, `CounterFrames`, `ShowColorAtRestart` en `LED_toggling_FSM` dus exact 1 klokslag lang een resetpuls. Daarna is `state == S2` en valt `resetLives` vanzelf weer op `0`.

---

### Module 5 & 6: `counter`, `Counter_enable` en `timer_1s` ([Counter.v](Game.srcs/sources_1/imports/new/Counter.v), [counter enable.v](Game.srcs/sources_1/imports/new/counter%20enable.v), [timer_1s.v](Game.srcs/sources_1/imports/new/timer_1s.v))
- **`counter`:** Parametriseerbare modulo-`LIM` teller met synchrone `iRst` en enable `iEn`. Telt `0 → LIM-1 → 0` zolang `iEn == 1`. Bitbreedte `N = $clog2(LIM-1)`.
  - *Belangrijke bugfix die we vonden:* In `Video_timings.v` werd `Counter_H` aangeroepen zonder `.iEn(1'b1)`. In Verilog zweeft een niet-aangesloten ingang naar `1'bz` (in Vivado-synthese wordt dit tot `0` geoptimaliseerd), waardoor `else if (iEn == 1)` nooit waar werd en het hele HDMI-beeld stilviel. Door `.iEn(1'b1)` toe te voegen werkt de horizontale teller wel.
- **`Counter_enable`:** Vrijwel identieke teller gebruikt door `Video_timings` voor de verticale lijnenteller, maar daar heet de enable-poort `iEnb`.
- **`timer_1s`:** Roept `counter #(.LIM(CLK_FREQ))` aan met `.iEn(1'b1)` en geeft `oQ = (wCntOut == CLK_FREQ-1) ? 1 : 0;` (1 klokpuls per `CLK_FREQ` slagen). *(Het bestand [counter_no_enable.v](Game.srcs/sources_1/imports/new/counter_no_enable.v) staat ook in de map, maar wordt in `design_1` niet gebruikt.)*

---

### Module 7: `LED_toggling_FSM` ([LED_toggling_FSM.v](Game.srcs/sources_1/imports/new/LED_toggling_FSM.v))
- **Doel:** Verwerkt de 4 richtingsknoppen en berekent de positie `(oShapeX, oShapeY)` van het speler-vierkant/cirkel-ankerpunt met grootte `SHAPE_SIZE = 40`.
- **Snelheid:** Instantieert `timer_1s #(.CLK_FREQ(300_000))`. Bij 25 MHz geeft dit elke $300{.}000 / 25{.}000{.}000 = \mathbf{12\text{ ms}}$ een bewegingspuls van `STEP = 2` pixels ($\approx 166{,}7\text{ px/s}$).
- **Werking FSM (regels 36–74):**
  - 5 toestanden: `S0` (stilstand), `SU`, `SD`, `SL`, `SR`.
  - In `S0` is `rRst_T = 1'b1` (de stap-timer staat gereset); zodra je een knop indrukt gaat hij naar `SU/SD/SL/SR` en begint de timer te lopen. Laat je de knop los (`iPU == 0` etc.), dan keert hij direct terug naar `S0`.
- **Positiebeperking & pauze (regels 77–91):**
  ```verilog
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
  ```
  - `MAX_X = 640 - 40 = 600` en `MAX_Y = 480 - 40 = 440`: omdat `(rShapeX, rShapeY)` de **linkerbovenhoek** van de 40×40-figuur is, blijft de hele bol altijd binnen `[0..639] × [0..479]`.
  - Omdat `rShapeY >= STEP` eerst gecheckt wordt voordat `STEP` eraf gaat, voorkomt het **unsigned underflow** (anders zou `1 - 2` bij 10 bits terugspringen naar `1023`!).
  - Alleen actief als `iGameActive == 1` (`S2`), en bij `iResetGame` (`resetLives`) springt de speler terug naar het midden `(290, 210)` (middelpunt `(310, 230)` in vak 5).

---

### Module 8: `CounterFrames` ([CounterFrames.v](Game.srcs/sources_1/new/CounterFrames.v))
- **Doel:** Bepaalt de lengte van elke wave (speelronde).
- **Werking:** Met `LIM = 180` en `newFrame` ($\approx 59{,}52\text{ Hz}$) duurt elke wave $180 / 59{,}52 \approx \mathbf{3{,}02\text{ seconden}}$.
- **Belangrijke code:**
  ```verilog
  always @ (posedge Clk) begin
      if (Rst == 1 || ResetWave == 1)
          counter <= 0;
      else if (Enable && newFrame)
          if (counter == LIM - 1) counter <= 0;
          else                    counter <= counter + 1;
  end
  assign XFramesPast = Enable && newFrame && counter == LIM - 1;
  ```
  - Door `Enable` (`oGameActive`) op zowel de teller als `XFramesPast` te zetten, kan er in `S1` of `S3` nooit een ronde aflopen of een `XFramesPast`-puls ontsnappen.

---

### Module 9: `ShowColorAtRestart` ([ShowColorAtRestart.v](Game.srcs/sources_1/new/ShowColorAtRestart.v))
- **Doel:** Toont de gevraagde doelkleur in de eerste ~2 seconden van elke wave en verstopt die in de laatste ~1 seconde.
- **Werking:**
  - `LIM = 120` ($120 / 59{,}52 \approx 2{,}02\text{ s}$).
  - Bij `Rst`, `iResetGame` (start/herstart vanuit `FSMGameFiles`) of `NewWave` (`XFramesPast` bij begin volgende wave) wordt `counter <= 0` en `ShowColor <= 1`.
  - Daarna telt hij op elke `NewFrame` op zolang `counter < 120` (`ShowColor <= 1`). Zodra `counter == 120`, wordt `ShowColor <= 0`.

---

### Module 10 & 11: `RandomSeedGenerator` & `RandomNumberGenerator` ([RandomSeedGenerator.v](Game.srcs/sources_1/new/RandomSeedGenerator.v), [RandomNumberGenerator.v](Game.srcs/sources_1/new/RandomNumberGenerator.v))
- **`RandomSeedGenerator`:** Een snelle teller van `0..12` (`LIM = 13`, 4 bits `N = 4`) die op 25 MHz continu ronddraait (~1,9 miljoen keer per seconde!). Als `Button == 1` (`XFramesPast`), legt hij de momentopname vast in `Seed <= counter`. Omdat het startmoment door de gebruiker via `SW1` bepaald wordt en de frame-timing daarop voortbouwt, is de exacte `Seed` bij elke wave onvoorspelbaar.
- **`RandomNumberGenerator`:**
  ```verilog
  wire [3:0] x1 = ((5 * x)  + 3) % 16;
  wire [3:0] x2 = ((5 * x1) + 3) % 16;
  ...
  wire [3:0] x9 = ((5 * x8) + 3) % 16;

  always @(posedge Clk) begin
      if (SeedChange == 1) x <= seed;
  end
  ```
  - Dit is een **Linear Congruential Generator (LCG)** modulo $m = 16 = 2^4$ van de vorm $x_{k+1} = (a \cdot x_k + c) \bmod 16$ met $a = 5$ en $c = 3$.
  - Volgens de **stelling van Hull–Dobell** heeft een LCG mod $2^4$ de maximale periode van **16** als:
    1. $\gcd(c, m) = \gcd(3, 16) = 1$,
    2. $a - 1 = 4$ deelbaar is door elke priemfactor van $16$ (dat is alleen $2$),
    3. $a - 1 = 4$ deelbaar is door $4$ (omdat $m$ door $4$ deelbaar is).
  - Alle drie gelden! De volgorde is altijd een permutatie van alle 16 mogelijke getallen (`0 → 3 → 2 → 13 → 4 → 7 → 6 → 1 → 8 → 11 → 10 → 5 → 12 → 15 → 14 → 9 → 0`).
  - Omdat `color1..color9` respectievelijk `x` t/m `x8` zijn (9 opeenvolgende stappen uit een cyclus van 16), zijn alle **9 vakjes op het bord gegarandeerd uniek** van kleur binnen een wave!
  - `x9` wordt door `ValueToSquare` omgezet van 4 bits (`0..15`) naar een geldig vaknummer `1..9` (`0/9→1`, `1/10→2`, ..., `6/15→7`, `7→8`, `8→9`).

---

### Module 12: `GameLives` ([GameLives.v](Game.srcs/sources_1/new/GameLives.v))
- **Doel:** Controleert aan het eind van de wave of je op het juiste vakje staat, beheert de 4 levens, stuurt de LED's aan en meldt Game Over.
- **Stap voor stap:**
  1. **Middelpunt speler bepalen:**
     `CenterX = iShapeX + (iShapeSize/2);` en `CenterY = iShapeY + (iShapeSize/2);`
     *(Bij `iShapeSize = 40` telt hij er `20` bij op, dus precies het middelpunt van de zwarte bol).*
  2. **Welk vakje raak je? (`rCurrentColor`):**
     Dezelfde 3×3-grenzen als `Video_pattern` (`213` en `427` horizontaal; `160` en `320` verticaal) kiezen één van `iColor1..iColor9`.
  3. **Welke kleur moest je hebben? (`rTargetColor`):**
     `case (iSelectSquare)` (`1..9`) kiest eveneens één van `iColor1..iColor9`.
  4. **Levens aftrekken of resetten:**
     ```verilog
     always @(posedge iClk) begin
         if (iRst || iResetLives) begin
             rLives <= 3'd4;
         end
         else if (iGameActive && iCheck && (rLives > 0)) begin
             if (rCurrentColor != rTargetColor)
                 rLives <= rLives - 1;
         end
     end
     ```
  5. **LED's & Game Over:**
     - `case (rLives)` geeft thermometercode: `4 → 4'b1111`, `3 → 4'b0111`, `2 → 4'b0011`, `1 → 4'b0001`, `default (0) → 4'b0000`.
     - `assign oGameOver = (rLives == 3'd0);`

---

### Module 13: `Video_timings` ([Video_timings.v](Game.srcs/sources_1/imports/new/Video_timings.v))
- **Doel:** Genereert de VGA/HDMI-rastertellingen en synchronisatiepulsen voor 640×480.
- **Horizontaal (800 klokken/lijn):**
  - Zichtbaar: `0..639` (`horizontal_pixels = 640`)
  - Front Porch: `640..655` (`H_FP = 16`)
  - Sync Pulse (`oHS = 0`): `656..751` (`H_PW = 96`)
  - Back Porch: `752..799` (`H_BP = 48`)
- **Verticaal (525 lijnen/frame):**
  - Zichtbaar: `0..479` (`HEIGHT = 480`)
  - Front Porch: `480..489` (`V_FP = 10`)
  - Sync Pulse (`oVS = 0`): `490..491` (`V_PW = 2`)
  - Back Porch: `492..524` (`V_BP = 33`)
- **Koppeling tussen H en V:** `assign r_Enb = (oCountH == 799);` maakt `Counter_enable_V` precies 1 klokslag per lijn hoog als de rechterrand van de totale lijn bereikt is. Totale framegrootte = $800 \times 525 = 420{.}000\text{ pixels}$, oftewel $25\text{ MHz} / 420{.}000 = \mathbf{59{,}52\text{ Hz}}$.

---

### Module 14: `Video_pattern` ([Video_pattern.v](Game.srcs/sources_1/imports/new/Video_pattern.v))
- **Doel:** Vertaalt `(i_CountH, i_CountV)` + de spelstatus naar de achtergrondkleur `(oRed, oGreen, oBlue)` plus `oActive` en `newFrame`.
- **Belangrijke signalen:**
  - `inFrame = (i_CountH < 640 && i_CountV < 480);` → `assign oActive = inFrame;` (geeft aan `rgb2dvi` door wanneer we echte pixels zenden i.p.v. sync/blanking).
  - `FrameCount = (i_CountH == 1 && i_CountV == 1);` → `assign newFrame = FrameCount;` (precies 1 klokpuls per frame).
  - `DisplaySquare`: vakje bovenaan (`X: 270..369`, `Y: 20..119`, grootte $100 \times 100$) met een zwarte rand `DisplaySquareBorder` eromheen (`X: 266..373`, `Y: 16..123`, 4 px dik).
  - `NumberToRGB`: vertaalt een 4-bits kleurnummer (`0..15`) combinatorisch naar een 24-bits hex-kleur (bijv. `0 = 24'hFF0000` rood, `1 = 24'h00FF00` groen, `2 = 24'h0000FF` blauw, ...).
- **Prioriteitsvolgorde in `always @(posedge Clk)`:**
  1. `!inFrame` → `24'h000000` (zwart tijdens blanking; verplicht volgens DVI/HDMI-standaard).
  2. `iState == STATE_START (1)` → `24'h0000AA` (startscherm; hierin komt straks de `.mem`-tekst uit `Leterstest`).
  3. `iState == STATE_GAMEOVER (0)` → `24'hFF0000` (Game Over-scherm).
  4. `DisplayColor && DisplaySquare` → doelkleur `NumberToRGB(TargetColor)`.
  5. `DisplayColor && DisplaySquareBorder` → zwarte rand `24'h000000`.
  6. Anders `inSquare1..9` → het 3×3-kleurenraster (`Color1..Color9`).

---

### Module 15: `CircleOverlay` ([CircleOverlay.v](Game.srcs/sources_1/new/CircleOverlay.v))
- **Doel:** Tekent de zwarte cirkel van de speler over het achtergrondbeeld van `Video_pattern`.
- **Waarom het `always @(posedge iClk)`-blok aan het begin?**
  `Video_pattern` berekent zijn `oRed/oGreen/oBlue` **synchroon** (dus 1 klokcyclus vertraagd t.o.v. `i_CountH/V`). Als `CircleOverlay` de ongevertraagde `iCountH/V` zou gebruiken, zou de cirkel 1 pixel naast het juiste coördinaat getekend worden. Daarom slaat `CircleOverlay` eerst `CountH_Delayed`, `CountV_Delayed`, `ShapeX_Delayed`, `ShapeY_Delayed` en `ShapeSize_Delayed` 1 klokslag op.
- **Cirkelwiskunde in hardware (regels 48, 68–73):**
  ```verilog
  assign diffX = (CountH_Delayed >= (ShapeX_Delayed + ShapeSize_Delayed/2))
               ? (CountH_Delayed - (ShapeX_Delayed + ShapeSize_Delayed/2))
               : ((ShapeX_Delayed + ShapeSize_Delayed/2) - CountH_Delayed);
  assign diffY = ...;
  assign SignalH = diffX * diffX;
  assign SignalV = diffY * diffY;
  assign SignalSum = {1'b0, SignalH} + {1'b0, SignalV};

  always @(*) begin
      if (iEnable && (SignalSum <= (ShapeSize_Delayed/2) * (ShapeSize_Delayed/2))) begin
          oRed = 8'd0; oGreen = 8'd0; oBlue = 8'd0;
      end else begin
          oRed = iRed; oGreen = iGreen; oBlue = iBlue;
      end
  end
  ```
  - Gebruikt Pythagoras zonder wortel: $\Delta x^2 + \Delta y^2 \le r^2$ (met $r = 20 \implies r^2 = 400$). De twee vermenigvuldigingen worden door Vivado automatisch in **2 DSP48E1-blokken** geplaatst.
  - `iEnable` komt van `FSMGameFiles_0.oGameActive`: in `S1` en `S3` is `iEnable == 0`, dus verdwijnt de cirkel automatisch.

---

### Module 16: `xlconcat_0` & `rgb2dvi_0` ([design_1.v](Game.gen/sources_1/bd/design_1/synth/design_1.v#L246-L262), [design_1_rgb2dvi_0_0.vhd](Game.gen/sources_1/bd/design_1/ip/design_1_rgb2dvi_0_0/synth/design_1_rgb2dvi_0_0.vhd))
- `xlconcat_0` maakt één 24-bits vector `vid_pData`: `In0 = oGreen` (`[7:0]`), `In1 = oBlue` (`[15:8]`), `In2 = oRed` (`[23:16]`), dus `{Red, Blue, Green}`. Digilent's `rgb2dvi` verwacht namelijk intern deze **`R-B-G`-volgorde**.
- `rgb2dvi_0` (`kGenerateSerialClk = false`, `kRstActiveHigh = true`) codeert de kleuren wanneer `vid_pVDE == 1` (`oActive`), en codeert wanneer `vid_pVDE == 0` de sync-pulsen (`vid_pHSync`, `vid_pVSync`) als speciale TMDS-controltokens over kanaal 0, en stuurt alles via `OSERDESE2` (DDR) en `OBUFDS` (differentiële uitgangen) naar de HDMI-connector.

---

### Bonus: De `.mem`-starttekst uit `Leterstest` ([start_font.mem](../../Leterstest/Leterstest.srcs/sources_1/new/start_font.mem), [BlinkCounter.v](../../Leterstest/Leterstest.srcs/sources_1/new/BlinkCounter.v), [Video_pattern.v](../../Leterstest/Leterstest.srcs/sources_1/new/Video_pattern.v))
Als je morgen het startscherm uit `Leterstest` in `STATE_START` van `Color_Switch_9` stopt, werkt de tekstweergave zo:
1. **`start_font.mem` & `$readmemb`:** Bevat 17 karakters × 8 rijen van 8 bits = 136 bytes (`reg [7:0] start_font [0:135]`), ingelezen bij FPGA-configuratie/initialisatie via `$readmemb("start_font.mem", start_font);`.
2. **Tekstvakken & schalen zonder delen/vermenigvuldigen:**
   - Relatieve coördinaten t.o.v. de linkerbovenhoek van de tekstregel, bijv. `rx1 = i_CountH - 96; ry1 = i_CountV - 96;`.
   - Schalen via **bit-slicing**:
     - Regel 1 (`WELCOME`, 8× vergroot → $64 \times 64$ px per letter): `rx1[8:6]` kiest het lettervak (0..6, want delen door 64 is 6 bits opschuiven), en `rx1[5:3]` + `ry1[5:3]` kiezen kolom `0..7` en rij `0..7` binnen het 8×8-font (want bits `[5:3]` delen effectief door 8!).
     - Regel 2 (`TO COLOR SELECT`, 4× vergroot → $32 \times 32$ px): `rx2[8:5]` voor letternummer, `rx2[4:2]` / `ry2[4:2]` (delen door 4) voor pixel in het 8×8-font.
     - Regel 3 (`FLIP SW1 TO START THE GAME`, 2× vergroot → $16 \times 16$ px): `rx3[8:4]` voor letternummer, `rx3[3:1]` / `ry3[3:1]` (delen door 2) voor pixel in het 8×8-font.
3. **ROM-adres & bitvolgorde:**
   - `rom_addr = (active_char * 8) + active_row;` (elke letter is 8 regels lang).
   - `text_pixel = start_font[rom_addr][7 - active_col];`: omdat `rx = 0` het **meest linkse** pixel is en het hoogste bit (`[7]`) in het `.mem`-bestand links staat, pakken we bit `7 - active_col`!
4. **Knipperen (`BlinkCounter #(.LIM(90))`):**
   - Telt frames op `newFrame` van `0` naar `89` en zet `assign OnOrOff = (counter < (LIM / 2));` (`0..44` aan ≈ 0,75 s, `45..89` uit ≈ 0,75 s).

---

## 4. Verificatie- & buildcijfers (huidige status)

- **XSim-simulaties (geslaagd na laatste edit):**
  - `tb_video_timings`: volledig 800×525-frame getest → `maxH=799 maxV=524 hs_low=50400 vs_low=1600` (`50400 = 96 × 525`, `1600 = 2 × 800`), `VIDEO_TIMINGS FULL FRAME SIMULATION PASSED`.
  - `tb_cs9_fsm`: start met contactdender op `SW1` (`state=1 → 2`, precies `1` puls, `oLEDs=1111`), 4 foute waves (`state=0`, `oGameOver=1`, `oLEDs=0000`), herstart met contactdender op `SW1` (`state=2`, `oGameOver=0`, `oLEDs=1111`), `USER SWITCHTOBUTTON + DEBOUNCE SIMULATION PASSED`.
- **Vivado Implementation & Bitstream ([design_1_wrapper_utilization_placed.rpt](Game.runs/impl_1/design_1_wrapper_utilization_placed.rpt), [design_1_wrapper_timing_summary_routed.rpt](Game.runs/impl_1/design_1_wrapper_timing_summary_routed.rpt)):**
  - Resourceverbruik: **512 Slice LUTs** (`0,96%`), **406 Flip-Flops** (`0,38%`), **0 Latches**, **2 DSP48E1** (`CircleOverlay`), **0 BRAM**, **19 vaste IOB-pinnen**, **8 OSERDESE2** (`rgb2dvi`).
  - Timing op 25 MHz-klok (`40 ns` periode): `WNS = +19,725 ns`, `WHS = +0,032 ns`, `0` timingfouten, `0` DRC-fouten.
  - Bitstream gegenereerd: [design_1_wrapper.bit](Game.runs/impl_1/design_1_wrapper.bit) (`4.045.694` bytes).

---

## 5. Mogelijke vragen van de prof (met sterke antwoorden)

1. **Vraag:** *"Als `CounterFrames.XFramesPast` op exact dezelfde klokflank zowel `GameLives.iCheck` als `RandomNumberGenerator.SeedChange` aanstuurt, controleert `GameLives` dan niet al tegen de **nieuwe** kleuren?"*
   - **Antwoord:** Nee! Beide blokken zijn synchrone flipflops (`always @(posedge Clk)`). Op de opgaande klokflank waarop `XFramesPast == 1` is, lezen **alle** flipflops eerst de waarden die vlak **vóór** die flank op hun ingangen stonden. `GameLives` vergelijkt dus met de *oude* `color1..9` en `SelectSquare` van de afgelopen wave, en pas tegelijkertijd laadt `RandomNumberGenerator` `x <= seed` voor de volgende wave.

2. **Vraag:** *"Waarom hebben jullie op `SW1` eerst een `debounce_switch` én daarna pas `SwitchToButton` gezet, maar op `SW0` (`iRst`) géén `SwitchToButton`?"*
   - **Antwoord:** `SwitchToButton` detecteert iedere verandering (`currentInput != Sync2`) en maakt een 1-klok puls. Zonder debounce vooraf zou mechanische contactdender van de schuifschakelaar meerdere pulsen geven. Op `SW0` willen we juist géén puls, omdat reset actief moet blijven zolang de schakelaar op `1` staat (en niet bij `1 → 0` opnieuw mag resetten).

3. **Vraag:** *"Waarom heeft `RandomNumberGenerator` 9 combinatorische rekentrapjes en weten jullie zeker dat vakjes niet dezelfde kleur krijgen?"*
   - **Antwoord:** We gebruiken een LCG $x_{k+1} = (5x_k + 3) \bmod 16$. Volgens Hull–Dobell doorloopt die zonder herhaling alle 16 waarden voordat hij herhaalt. Doordat de 9 vakjes de eerste 9 opeenvolgende stappen gebruiken (`x` t/m `x8`), kunnen binnen één wave nooit twee vakjes dezelfde kleur krijgen. Combinatorisch is hier veilig binnen de klokperiode van `40 ns` (25 MHz), en in een FPGA zijn 4-bits `5*x+3 mod 16`-functies maar enkele LUT's.

4. **Vraag:** *"Waarom zitten in `CircleOverlay` die `*_Delayed`-registers, en waarom gebruiken jullie $\Delta x^2 + \Delta y^2 \le r^2$ in plaats van Pythagoras met een vierkantswortel?"*
   - **Antwoord:** Ten eerste berekent `Video_pattern` de achtergrondkleur in een `always @(posedge Clk)`-blok, waardoor het RGB-signaal 1 klokcyclus later uit `Video_pattern` komt dan `iCountH/V`. Door `CountH/V` en `ShapeX/Y/Size` in `CircleOverlay` ook 1 klok te registreren lopen achtergrond en cirkel exact synchroon zonder 1 pixel verschuiving. Ten tweede is een vierkantswortel in FPGA-hardware traag en groot, terwijl kwadrateren exact is en op twee `DSP48E1`-slices past (zonder timingproblemen: WNS is nog bijna 20 ns).

5. **Vraag:** *"Hoe voorkomen jullie negatieve getallen (underflow) in `CircleOverlay` en `LED_toggling_FSM`?"*
   - **Antwoord:** In Verilog zijn `reg [9:0]` en `wire [9:0]` standaard *unsigned*. In `CircleOverlay` berekenen we de absolute waarde expliciet met `(A >= B) ? (A - B) : (B - A)`. In `LED_toggling_FSM` controleren we bij aftrekken eerst `if (rShapeY >= STEP)` (anders klemmen op `0`) en bij optellen `if (rShapeY <= MAX_Y - STEP)` (anders klemmen op `MAX_Y`), zodat `rShape` nooit overloopt of buiten het 640×480-scherm raakt.

6. **Vraag:** *"Waarom gebruiken jullie `nextState = state; resetLives = 1'b0;` aan het begin van het `always @(*)`-blok in `FSMGameFiles`?"*
   - **Antwoord:** Om ongewenste *latches* uit te sluiten. In een combinatorisch blok moet elk signaal dat in één tak toegekend wordt, in **alle** mogelijke takken een waarde krijgen — door bovenaan standaardwaarden in te stellen kan Vivado er geen latch van maken (en het implementatierapport bevestigt ook `0` latches).

7. **Vraag:** *"Waarom gebruikt `clk_wiz_0` 25 MHz en 125 MHz, en waarom geeft `Video_timings` geen exacte 60,00 Hz?"*
   - **Antwoord:** Voor 640×480 inclusief porches en sync tellen we $800 \times 525 = 420{.}000$ pixels per frame. De officiële VESA-pixelklok is $25{,}175\text{ MHz}$ voor 59,94 Hz; 25,0 MHz is eenvoudig en exact af te leiden uit de 125 MHz-klok op de PYNQ-Z2 ($\times 8 / 40$) en geeft $25\text{ MHz} / 420{.}000 = 59{,}52\text{ Hz}$, wat ruim binnen de tolerantie van HDMI-monitoren valt. De 125 MHz-klok ($5 \times 25\text{ MHz}$) is voor `rgb2dvi` om per pixelklok 10 TMDS-bits met DDR te serialiseren.

8. **Vraag:** *"Waarom hangt `xlconcat_0` in de volgorde Green – Blue – Red?"*
   - **Antwoord:** `In0` vormt bits `[7:0]`, `In1` bits `[15:8]` en `In2` bits `[23:16]`. De Digilent `rgb2dvi`-IP verwacht zijn 24-bits `vid_pData`-bus in `{R[23:16], B[15:8], G[7:0]}`-volgorde, dus zo komen Rood, Blauw en Groen op de juiste kanalen terecht.

9. **Vraag:** *"Waarom controleren jullie op het middelpunt van de bol (`CenterX`, `CenterY`) in plaats van de hele cirkel?"*
   - **Antwoord:** Als de cirkel op de rand tussen twee gekleurde vakjes staat, zou je bij een volledige-cirkelcheck op twee kleuren tegelijk staan. Door het middelpunt `iShapeX + iShapeSize/2` te testen, is er altijd één eenduidige kleur onder de speler en blijft het spel eerlijk zolang je centrum binnen de lijnen staat.

10. **Vraag:** *"Hoe hebben jullie gecontroleerd dat het ontwerp echt werkt zonder fouten?"*
    - **Antwoord:** We hebben zowel module-niveau/integratie-testbenches in XSim gedraaid (`tb_video_timings` voor een volledig 800×525-frame en `tb_cs9_fsm` voor `SW1`-debounce, `SwitchToButton`-puls, 4× verlies naar `S3` en herstart naar `S2`) als volledige synthese, plaatsing en routing in Vivado met `0` timing- en DRC-fouten (`WNS = +19,725 ns`).
