verdiSetActWin -dock widgetDock_<Decl._Tree>
simSetSimulator "-vcssv" -exec "/home/st53/HW3/simv" -args
debImport "-dbdir" "/home/st53/HW3/simv.daidir"
debLoadSimResult /home/st53/HW3/waves.fsdb
wvCreateWindow
verdiWindowResize -win $_Verdi_1 "510" "250" "900" "700"
verdiSetActWin -dock widgetDock_MTB_SOURCE_TAB_1
verdiWindowResize -win $_Verdi_1 "0" "23" "1920" "1129"
verdiSetActWin -dock widgetDock_<Inst._Tree>
srcHBSelect "adder_tb.dut" -win $_nTrace1
srcSetScope "adder_tb.dut" -delim "." -win $_nTrace1
srcHBSelect "adder_tb.dut" -win $_nTrace1
srcSignalView -on
verdiSetActWin -dock widgetDock_<Signal_List>
srcSignalViewSelect "adder_tb.dut.clk"
srcSignalViewSelect "adder_tb.dut.clk"
srcSignalViewSelect "adder_tb.dut.reset"
srcSignalViewAddSelectedToWave -win $_nTrace1 -clipboard
wvDrop -win $_nWave2
srcSignalViewSelect "adder_tb.dut.clk"
srcSignalViewAddSelectedToWave -win $_nTrace1 -clipboard
wvDrop -win $_nWave2
verdiSetActWin -win $_nWave2
srcSignalViewSelect "adder_tb.dut.in1\[7:0\]"
verdiSetActWin -dock widgetDock_<Signal_List>
srcSignalViewAddSelectedToWave -win $_nTrace1 -clipboard
wvDrop -win $_nWave2
wvSetCursor -win $_nWave2 65.585453 -snap {("G2" 0)}
verdiSetActWin -win $_nWave2
wvSetCursor -win $_nWave2 72.205581 -snap {("G1" 3)}
srcSignalViewSelect "adder_tb.dut.in2\[7:0\]"
verdiSetActWin -dock widgetDock_<Signal_List>
srcSignalViewAddSelectedToWave -win $_nTrace1 -clipboard
wvDrop -win $_nWave2
wvSetCursor -win $_nWave2 53.268936 -snap {("G2" 0)}
verdiSetActWin -win $_nWave2
srcSignalViewSelect "adder_tb.dut.in2\[7:0\]"
verdiSetActWin -dock widgetDock_<Signal_List>
srcSignalViewSelect "adder_tb.dut.sum\[8:0\]"
srcSignalViewAddSelectedToWave -win $_nTrace1 -clipboard
wvDrop -win $_nWave2
srcSignalViewSelect "adder_tb.dut.WIDTH"
wvUndo -win $_nWave2
wvSetPosition -win $_nWave2 {("G2" 0)}
wvSetPosition -win $_nWave2 {("G1" 4)}
verdiSetActWin -win $_nWave2
wvUndo -win $_nWave2
wvSetPosition -win $_nWave2 {("G1" 4)}
wvSetPosition -win $_nWave2 {("G1" 5)}
wvUndo -win $_nWave2
wvSetPosition -win $_nWave2 {("G2" 0)}
wvSetPosition -win $_nWave2 {("G1" 4)}
wvSelectSignal -win $_nWave2 {( "G1" 4 )} 
wvCut -win $_nWave2
wvSetPosition -win $_nWave2 {("G2" 0)}
wvSetPosition -win $_nWave2 {("G1" 3)}
wvSelectSignal -win $_nWave2 {( "G1" 3 )} 
wvCut -win $_nWave2
wvSetPosition -win $_nWave2 {("G2" 0)}
wvSetPosition -win $_nWave2 {("G1" 2)}
wvSelectSignal -win $_nWave2 {( "G1" 2 )} 
wvCut -win $_nWave2
wvSetPosition -win $_nWave2 {("G2" 0)}
wvSetPosition -win $_nWave2 {("G1" 1)}
wvSelectGroup -win $_nWave2 {G1}
srcSignalViewSelect "adder_tb.dut.reset"
verdiSetActWin -dock widgetDock_<Signal_List>
srcSignalViewSelect "adder_tb.dut.clk"
srcSignalViewAddSelectedToWave -win $_nTrace1 -clipboard
wvDrop -win $_nWave2
wvSetCursor -win $_nWave2 11.854648 -snap {("G2" 0)}
verdiSetActWin -win $_nWave2
wvSelectSignal -win $_nWave2 {( "G1" 2 )} 
srcSignalViewSelect "adder_tb.dut.WIDTH"
verdiSetActWin -dock widgetDock_<Signal_List>
srcSignalViewAddSelectedToWave -win $_nTrace1 -clipboard
wvDrop -win $_nWave2
srcSignalViewSelect "adder_tb.dut.WIDTH"
srcSignalViewAddSelectedToWave -win $_nTrace1 -clipboard
wvDrop -win $_nWave2
srcDeselectAll -win $_nTrace1
verdiSetActWin -dock widgetDock_MTB_SOURCE_TAB_1
verdiSetActWin -win $_nWave2
wvSelectSignal -win $_nWave2 {( "G1" 2 )} 
wvSelectSignal -win $_nWave2 {( "G1" 1 )} 
wvSelectSignal -win $_nWave2 {( "G1" 2 )} 
wvSelectSignal -win $_nWave2 {( "G1" 2 )} 
wvSelectGroup -win $_nWave2 {G1}
srcSignalViewSelect "adder_tb.dut.in1\[7:0\]"
verdiSetActWin -dock widgetDock_<Signal_List>
srcSignalViewAddSelectedToWave -win $_nTrace1 -clipboard
wvDrop -win $_nWave2
srcSignalViewSelect "adder_tb.dut.in2\[7:0\]"
srcSignalViewAddSelectedToWave -win $_nTrace1 -clipboard
wvDrop -win $_nWave2
srcSignalViewSelect "adder_tb.dut.sum\[8:0\]"
srcSignalViewSelect "adder_tb.dut.temp_sum\[8:0\]"
srcSignalViewAddSelectedToWave -win $_nTrace1 -clipboard
wvDrop -win $_nWave2
srcSignalViewSelect "adder_tb.dut.sum_pipe\[0:4\]"
srcSignalViewAddSelectedToWave -win $_nTrace1 -clipboard
wvDrop -win $_nWave2
wvUnknownSaveResult -win $_nWave2 -clear
srcSignalViewSelect "adder_tb.dut.i"
srcSignalViewSelect "adder_tb.dut.sum_pipe\[0:4\]"
srcSignalViewSelect "adder_tb.dut.sum\[8:0\]"
srcSignalViewAddSelectedToWave -win $_nTrace1 -clipboard
wvDrop -win $_nWave2
wvSetCursor -win $_nWave2 44.031548 -snap {("G2" 0)}
verdiSetActWin -win $_nWave2
srcHBSelect "adder_tb.unnamed\$\$_0" -win $_nTrace1
verdiSetActWin -dock widgetDock_<Inst._Tree>
srcHBSelect "adder_tb.unnamed\$\$_0" -win $_nTrace1
wvSetCursor -win $_nWave2 60.350933 -snap {("G2" 0)}
verdiSetActWin -win $_nWave2
srcSignalView -off
verdiDockWidgetMaximize -dock windowDock_nWave_2
wvZoom -win $_nWave2 75.438667 94.375312
wvZoomAll -win $_nWave2
wvZoomAll -win $_nWave2
wvZoomIn -win $_nWave2
wvZoomIn -win $_nWave2
wvZoomIn -win $_nWave2
wvZoomOut -win $_nWave2
wvSetCursor -win $_nWave2 83.597455 -snap {("G2" 0)}
wvSetCursor -win $_nWave2 229.259688 -snap {("G2" 0)}
wvZoom -win $_nWave2 86.130711 94.997108
wvZoomOut -win $_nWave2
wvZoomIn -win $_nWave2
wvZoomIn -win $_nWave2
wvZoomIn -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomIn -win $_nWave2
wvZoomIn -win $_nWave2
wvSetCursor -win $_nWave2 94.838780
wvSetCursor -win $_nWave2 94.997108 -snap {("G1" 0)}
wvSetCursor -win $_nWave2 94.997108 -snap {("G1" 0)}
wvSetCursor -win $_nWave2 95.000000
wvSetCursor -win $_nWave2 54.939994 -snap {("G2" 0)}
wvSelectGroup -win $_nWave2 {G1}
srcSignalView -on
srcSignalView -off
srcSignalView -on
verdiDockWidgetRestore -dock windowDock_nWave_2
srcHBSelect "adder_tb.unnamed\$\$_0" -win $_nTrace1
verdiSetActWin -dock widgetDock_<Inst._Tree>
srcSignalView -off
srcSignalView -on
verdiSetActWin -dock widgetDock_<Signal_List>
