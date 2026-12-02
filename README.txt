POST-LAYOUT FILES - one .sp + one .cir per block

  <block>_postlayout.sp   the extracted netlist (from <block>.mag), edited:
                          nfet->CMOSN, pfet->CMOSP, all grounds -> GND pin (0 in cla4),
                          sizes converted to metres (no .option scale needed)
                          It is a .subckt with pins, e.g.  .subckt xor2 GND VDD A B Y
                          (cla4_postlayout.sp is flat, no .subckt)
  <block>_postlayout.cir  the testbench: includes TSMC_180nm.txt and the .sp,
                          runs the SCHEMATIC and the POST-LAYOUT version side by side
                          with the same inputs/load and prints a comparison table

RUN:  put the .sp, the .cir and your TSMC_180nm.txt in one folder
      ngspice xor2_postlayout.cir      (same for every block)

 block       what the .cir checks
 tspc_dff    function, clock-to-Q, setup sweep, hold sweep (post-layout)
 xor2        truth table, 4 delays (A/B rise/fall), power   - schematic vs post
 and2        truth table, tpLH / tpHL, power                - schematic vs post
 invload     Y = not A, tpHL / tpLH, power                   - schematic vs post
 dom1..dom4  4 input cases, evaluate delay (longest path and G only),
             precharge delay, power                          - schematic vs post
 cla4        full adder: 14 vectors, timing of each part, tpd,max,
             fmax sweep, power / PDP / EDP (post-layout; same tests as cla4_pre.cir)
