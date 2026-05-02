simSetSimulator "-vcssv" -exec "/home/st53/HW4/simv" -args
debImport "-dbdir" "/home/st53/HW4/simv.daidir"
debLoadSimResult /home/st53/HW4/waves.fsdb
wvCreateWindow
verdiSetActWin -dock widgetDock_MTB_SOURCE_TAB_1
srcSignalView -on
verdiSetActWin -dock widgetDock_<Signal_List>
srcSignalViewSelect "top.clk"
srcSignalViewAddSelectedToWave -win $_nTrace1
srcSignalViewSelect "top.clk"
srcDeselectAll -win $_nTrace1
verdiSetActWin -dock widgetDock_MTB_SOURCE_TAB_1
srcDeselectAll -win $_nTrace1
srcSelect -win $_nTrace1 -signal "mem_bus.write" -line 17 -pos 1
srcDeselectAll -win $_nTrace1
srcSelect -win $_nTrace1 -signal "mem_bus.write" -line 17 -pos 1
srcDeselectAll -win $_nTrace1
srcSelect -win $_nTrace1 -signal "mem_bus.write" -line 17 -pos 1
srcDeselectAll -win $_nTrace1
srcSelect -win $_nTrace1 -signal "mem_bus.read" -line 18 -pos 1
srcAction -pos 17 1 4 -win $_nTrace1 -name "mem_bus.read" -ctrlKey off
srcDeselectAll -win $_nTrace1
srcSelect -win $_nTrace1 -signal "mem_bus.data_in" -line 19 -pos 1
srcAction -pos 18 1 4 -win $_nTrace1 -name "mem_bus.data_in" -ctrlKey off
srcDeselectAll -win $_nTrace1
srcSelect -win $_nTrace1 -signal "mem_bus.address" -line 20 -pos 1
verdiSetActWin -dock widgetDock_<Inst._Tree>
srcHBSelect "transaction_pkg" -win $_nTrace1 -lib "work"
srcSetScope "transaction_pkg" -delim "." -win $_nTrace1 -lib "work"
srcHBSelect "transaction_pkg" -win $_nTrace1 -lib "work"
verdiSetActWin -dock widgetDock_<Signal_List>
srcHBSelect "top.dut" -win $_nTrace1
srcSetScope "top.dut" -delim "." -win $_nTrace1
srcHBSelect "top.dut" -win $_nTrace1
verdiSetActWin -dock widgetDock_<Inst._Tree>
srcSignalViewSelect "top.dut.mem_bus" -extRefSignal
srcSignalViewAddSelectedToWave -win $_nTrace1
verdiSetActWin -dock widgetDock_<Signal_List>
srcSignalViewSelect "top.dut.mem_array\[8:0\]"
srcSignalViewAddSelectedToWave -win $_nTrace1
verdiSetActWin -win $_nWave2
wvCut -win $_nWave2
wvSetPosition -win $_nWave2 {("G1" 1)}
wvSelectSignal -win $_nWave2 {( "G1" 1 )} 
wvCut -win $_nWave2
wvSetPosition -win $_nWave2 {("G1/mem_bus(DUT)" 0)}
wvSetPosition -win $_nWave2 {("G1" 0)}
wvSelectGroup -win $_nWave2 {G1/mem_bus(DUT)}
wvCut -win $_nWave2
wvSetPosition -win $_nWave2 {("G1" 0)}
srcHBSelect "top.dut" -win $_nTrace1
verdiSetActWin -dock widgetDock_<Inst._Tree>
srcHBSelect "top.t1" -win $_nTrace1
srcHBSelect "top" -win $_nTrace1
srcSetScope "top" -delim "." -win $_nTrace1
srcHBSelect "top" -win $_nTrace1
srcSignalViewSelect "top.clk"
verdiSetActWin -dock widgetDock_<Signal_List>
srcSignalViewSelect "top.clk"
srcSignalViewAddSelectedToWave -win $_nTrace1
srcHBSelect "top.mem_bus" -win $_nTrace1
srcSetScope "top.mem_bus" -delim "." -win $_nTrace1
srcHBSelect "top.mem_bus" -win $_nTrace1
verdiSetActWin -dock widgetDock_<Inst._Tree>
wvSelectSignal -win $_nWave2 {( "G1" 1 )} 
verdiSetActWin -win $_nWave2
wvCut -win $_nWave2
wvSetPosition -win $_nWave2 {("G2" 0)}
wvSetPosition -win $_nWave2 {("G1" 0)}
srcSignalViewSelect "top.mem_bus.clk"
srcSignalViewAddSelectedToWave -win $_nTrace1
verdiSetActWin -dock widgetDock_<Signal_List>
srcSignalViewSelect "top.mem_bus.write"
srcSignalViewAddSelectedToWave -win $_nTrace1
srcSignalViewSelect "top.mem_bus.read"
srcSignalViewAddSelectedToWave -win $_nTrace1
srcSignalViewSelect "top.mem_bus.data_in\[7:0\]"
srcSignalViewAddSelectedToWave -win $_nTrace1
srcSignalViewSelect "top.mem_bus.address\[15:0\]"
srcSignalViewAddSelectedToWave -win $_nTrace1
srcSignalViewSelect "top.mem_bus.data_out\[8:0\]"
srcSignalViewAddSelectedToWave -win $_nTrace1
srcSignalViewSelect "top.mem_bus.rd_wr_check"
srcSignalViewAddSelectedToWave -win $_nTrace1
verdiSetActWin -dock widgetDock_Statistics
wvCut -win $_nWave2
wvSetPosition -win $_nWave2 {("G2" 0)}
wvSetPosition -win $_nWave2 {("G1" 5)}
verdiSetActWin -win $_nWave2
wvSelectSignal -win $_nWave2 {( "G1" 5 )} 
wvCut -win $_nWave2
wvSetPosition -win $_nWave2 {("G2" 0)}
wvSetPosition -win $_nWave2 {("G1" 4)}
wvSelectSignal -win $_nWave2 {( "G1" 3 )} 
wvCut -win $_nWave2
wvSetPosition -win $_nWave2 {("G2" 0)}
wvSetPosition -win $_nWave2 {("G1" 3)}
wvSelectSignal -win $_nWave2 {( "G1" 2 )} 
wvCut -win $_nWave2
wvSetPosition -win $_nWave2 {("G2" 0)}
wvSetPosition -win $_nWave2 {("G1" 2)}
wvSelectGroup -win $_nWave2 {G1}
wvSelectSignal -win $_nWave2 {( "G1" 2 )} 
wvCopy -win $_nWave2
wvCut -win $_nWave2
wvSetPosition -win $_nWave2 {("G2" 0)}
wvSetPosition -win $_nWave2 {("G1" 1)}
wvSelectSignal -win $_nWave2 {( "G1" 1 )} 
wvCut -win $_nWave2
wvSetPosition -win $_nWave2 {("G2" 0)}
wvSetPosition -win $_nWave2 {("G1" 0)}
srcSignalViewSelect "top.mem_bus.clk"
verdiSetActWin -dock widgetDock_<Signal_List>
srcSignalViewAddSelectedToWave -win $_nTrace1 -clipboard
wvDrop -win $_nWave2
srcSignalViewSelect "top.mem_bus.write"
srcSignalViewAddSelectedToWave -win $_nTrace1 -clipboard
wvDrop -win $_nWave2
srcSignalViewSelect "top.mem_bus.read"
srcSignalViewAddSelectedToWave -win $_nTrace1 -clipboard
wvDrop -win $_nWave2
srcSignalViewSelect "top.mem_bus.data_in\[7:0\]"
srcSignalViewSelect "top.mem_bus.address\[15:0\]"
srcSignalViewAddSelectedToWave -win $_nTrace1 -clipboard
wvDrop -win $_nWave2
srcSignalViewSelect "top.mem_bus.data_out\[8:0\]"
srcSignalViewSelect "top.mem_bus.data_in\[7:0\]"
srcSignalViewAddSelectedToWave -win $_nTrace1 -clipboard
wvDrop -win $_nWave2
srcSignalViewSelect "top.mem_bus.data_out\[8:0\]"
srcSignalViewAddSelectedToWave -win $_nTrace1 -clipboard
wvDrop -win $_nWave2
verdiSetActWin -win $_nWave2
wvSelectGroup -win $_nWave2 {G2}
srcSignalView -off
verdiDockWidgetMaximize -dock windowDock_nWave_2
wvZoomAll -win $_nWave2
wvZoom -win $_nWave2 730.862637 1090.467033
wvSetCursor -win $_nWave2 867.092180 -snap {("G1" 6)}
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvSetCursor -win $_nWave2 557.719780 -snap {("G1" 6)}
debExit
