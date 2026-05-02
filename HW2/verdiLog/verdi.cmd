verdiSetActWin -dock widgetDock_<Decl._Tree>
simSetSimulator "-vcssv" -exec "/home/st53/HW2/simv" -args
debImport "-dbdir" "/home/st53/HW2/simv.daidir"
debLoadSimResult /home/st53/HW2/waves.fsdb
wvCreateWindow
verdiSetActWin -dock widgetDock_MTB_SOURCE_TAB_1
srcHBSelect "my_mem_tb.unnamed\$\$_0" -win $_nTrace1
srcSetScope "my_mem_tb.unnamed\$\$_0" -delim "." -win $_nTrace1
srcHBSelect "my_mem_tb.unnamed\$\$_0" -win $_nTrace1
verdiSetActWin -dock widgetDock_<Inst._Tree>
srcHBSelect "my_mem_tb.unnamed\$\$_1" -win $_nTrace1
srcHBSelect "my_mem_tb.dut" -win $_nTrace1
srcSetScope "my_mem_tb.dut" -delim "." -win $_nTrace1
srcHBSelect "my_mem_tb.dut" -win $_nTrace1
srcHBSelect "my_mem_tb.unnamed\$\$_0" -win $_nTrace1
srcSetScope "my_mem_tb.unnamed\$\$_0" -delim "." -win $_nTrace1
srcHBSelect "my_mem_tb.unnamed\$\$_0" -win $_nTrace1
srcHBSelect "my_mem_tb.unnamed\$\$_2" -win $_nTrace1
srcSetScope "my_mem_tb.unnamed\$\$_2" -delim "." -win $_nTrace1
srcHBSelect "my_mem_tb.unnamed\$\$_2" -win $_nTrace1
srcHBSelect "my_mem_tb.unnamed\$\$_3" -win $_nTrace1
srcSetScope "my_mem_tb.unnamed\$\$_3" -delim "." -win $_nTrace1
srcHBSelect "my_mem_tb.unnamed\$\$_3" -win $_nTrace1
srcSignalView -on
verdiSetActWin -dock widgetDock_<Signal_List>
srcSignalViewSelect "my_mem_tb.unnamed\$\$_3.i\[31:0\]"
srcHBSelect "my_mem_tb.dut" -win $_nTrace1
verdiSetActWin -dock widgetDock_<Inst._Tree>
srcHBSelect "my_mem_tb.dut" -win $_nTrace1
srcSetScope "my_mem_tb.dut" -delim "." -win $_nTrace1
srcHBSelect "my_mem_tb.dut" -win $_nTrace1
srcSignalViewSelect "my_mem_tb.dut.clk"
verdiSetActWin -dock widgetDock_<Signal_List>
srcSignalViewSelect "my_mem_tb.dut.clk"
srcSignalViewAddSelectedToWave -win $_nTrace1 -clipboard
wvDrop -win $_nWave2
srcSignalViewSelect "my_mem_tb.dut.write"
srcSignalViewSelect "my_mem_tb.dut.write"
srcSignalViewAddSelectedToWave -win $_nTrace1 -clipboard
wvDrop -win $_nWave2
srcSignalViewSelect "my_mem_tb.dut.read"
srcSignalViewSelect "my_mem_tb.dut.read"
srcSignalViewAddSelectedToWave -win $_nTrace1 -clipboard
wvDrop -win $_nWave2
srcSignalViewSelect "my_mem_tb.dut.data_in\[7:0\]"
srcSignalViewSelect "my_mem_tb.dut.data_in\[7:0\]"
srcSignalViewAddSelectedToWave -win $_nTrace1 -clipboard
wvDrop -win $_nWave2
srcSignalViewSelect "my_mem_tb.dut.address\[15:0\]"
srcSignalViewAddSelectedToWave -win $_nTrace1 -clipboard
wvDrop -win $_nWave2
srcSignalViewSelect "my_mem_tb.dut.address\[15:0\]"
srcSignalViewSelect "my_mem_tb.dut.data_out\[8:0\]"
srcSignalViewAddSelectedToWave -win $_nTrace1 -clipboard
wvDrop -win $_nWave2
srcSignalViewSelect "my_mem_tb.dut.mem_array\[8:0\]"
srcSignalViewAddSelectedToWave -win $_nTrace1 -clipboard
wvDrop -win $_nWave2
wvSetCursor -win $_nWave2 6.930095 -snap {("G1" 6)}
verdiSetActWin -win $_nWave2
wvSelectSignal -win $_nWave2 {( "G1" 6 )} 
srcSignalViewSelect "my_mem_tb.dut.mem_array\[8:0\]"
verdiSetActWin -dock widgetDock_<Signal_List>
srcSignalViewSelect "my_mem_tb.dut.data_out\[8:0\]"
srcSignalViewSelect "my_mem_tb.dut.mem_array\[8:0\]"
srcSignalViewSelect "my_mem_tb.dut.mem_array\[8:0\]"
srcSignalViewSelect "my_mem_tb.dut.mem_array\[8:0\]"
srcSignalViewExpand "my_mem_tb.dut.mem_array\[8:0\]"
srcSignalViewExpand "my_mem_tb.dut.mem_array\[8\]\[8:0\]"
srcSignalViewSelect "my_mem_tb.dut.mem_array\[8:0\]"
srcSignalViewCollapse "my_mem_tb.dut.mem_array\[8:0\]"
srcDeselectAll -win $_nTrace1
srcSelect -signal "data_out" -line 7 -pos 1 -win $_nTrace1
verdiSetActWin -dock widgetDock_MTB_SOURCE_TAB_1
srcDeselectAll -win $_nTrace1
srcSelect -signal "mem_array" -line 11 -pos 1 -win $_nTrace1
srcHBSelect "my_mem_tb.dut" -win $_nTrace1
srcSetScope "my_mem_tb.dut" -delim "." -win $_nTrace1
srcHBSelect "my_mem_tb.dut" -win $_nTrace1
verdiSetActWin -dock widgetDock_<Inst._Tree>
srcHBSelect "my_mem_tb.unnamed\$\$_0" -win $_nTrace1
srcSetScope "my_mem_tb.unnamed\$\$_0" -delim "." -win $_nTrace1
srcHBSelect "my_mem_tb.unnamed\$\$_0" -win $_nTrace1
srcHBSelect "my_mem_tb" -win $_nTrace1
srcSetScope "my_mem_tb" -delim "." -win $_nTrace1
srcHBSelect "my_mem_tb" -win $_nTrace1
wvUndo -win $_nWave2
wvSetPosition -win $_nWave2 {("G2" 0)}
wvSetPosition -win $_nWave2 {("G1" 5)}
wvUndo -win $_nWave2
wvSetPosition -win $_nWave2 {("G1" 5)}
wvSetPosition -win $_nWave2 {("G1" 6)}
verdiSetActWin -win $_nWave2
wvUndo -win $_nWave2
wvSetPosition -win $_nWave2 {("G2" 0)}
wvSetPosition -win $_nWave2 {("G1" 5)}
wvUndo -win $_nWave2
wvSetPosition -win $_nWave2 {("G1" 5)}
wvSetPosition -win $_nWave2 {("G1" 6)}
wvUndo -win $_nWave2
wvSetPosition -win $_nWave2 {("G2" 0)}
wvSetPosition -win $_nWave2 {("G1" 5)}
wvUndo -win $_nWave2
wvSetPosition -win $_nWave2 {("G1" 5)}
wvSetPosition -win $_nWave2 {("G1" 6)}
wvUndo -win $_nWave2
wvSetPosition -win $_nWave2 {("G2" 0)}
wvSetPosition -win $_nWave2 {("G1" 5)}
wvUndo -win $_nWave2
wvSetPosition -win $_nWave2 {("G1" 5)}
wvSetPosition -win $_nWave2 {("G1" 6)}
wvUndo -win $_nWave2
wvSetPosition -win $_nWave2 {("G2" 0)}
wvSetPosition -win $_nWave2 {("G1" 5)}
wvUndo -win $_nWave2
wvSetPosition -win $_nWave2 {("G1" 5)}
wvSetPosition -win $_nWave2 {("G1" 6)}
wvUndo -win $_nWave2
wvSetPosition -win $_nWave2 {("G2" 0)}
wvSetPosition -win $_nWave2 {("G1" 5)}
wvUndo -win $_nWave2
wvSetPosition -win $_nWave2 {("G1" 5)}
wvSetPosition -win $_nWave2 {("G1" 6)}
wvUndo -win $_nWave2
wvSetPosition -win $_nWave2 {("G2" 0)}
wvSetPosition -win $_nWave2 {("G1" 5)}
wvUndo -win $_nWave2
wvSetPosition -win $_nWave2 {("G1" 5)}
wvSetPosition -win $_nWave2 {("G1" 6)}
wvUndo -win $_nWave2
wvSetPosition -win $_nWave2 {("G2" 0)}
wvSetPosition -win $_nWave2 {("G1" 5)}
wvUndo -win $_nWave2
wvSetPosition -win $_nWave2 {("G1" 5)}
wvSetPosition -win $_nWave2 {("G1" 6)}
wvUndo -win $_nWave2
wvSetPosition -win $_nWave2 {("G2" 0)}
wvSetPosition -win $_nWave2 {("G1" 5)}
wvUndo -win $_nWave2
wvSetPosition -win $_nWave2 {("G1" 5)}
wvSetPosition -win $_nWave2 {("G1" 6)}
wvUndo -win $_nWave2
wvSetPosition -win $_nWave2 {("G2" 0)}
wvSetPosition -win $_nWave2 {("G1" 5)}
wvSelectSignal -win $_nWave2 {( "G1" 5 )} 
wvUndo -win $_nWave2
wvSetPosition -win $_nWave2 {("G1" 5)}
wvSetPosition -win $_nWave2 {("G1" 6)}
wvCut -win $_nWave2
wvSetPosition -win $_nWave2 {("G2" 0)}
wvSetPosition -win $_nWave2 {("G1" 5)}
wvSelectSignal -win $_nWave2 {( "G1" 5 )} 
wvCut -win $_nWave2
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
wvSelectSignal -win $_nWave2 {( "G1" 1 )} 
wvCut -win $_nWave2
wvSetPosition -win $_nWave2 {("G2" 0)}
wvSetPosition -win $_nWave2 {("G1" 1)}
wvSelectSignal -win $_nWave2 {( "G1" 1 )} 
wvCut -win $_nWave2
wvSetPosition -win $_nWave2 {("G2" 0)}
wvSetPosition -win $_nWave2 {("G1" 0)}
wvSelectGroup -win $_nWave2 {G2}
wvCut -win $_nWave2
wvSetPosition -win $_nWave2 {("G1" 0)}
wvSelectGroup -win $_nWave2 {G1}
wvCut -win $_nWave2
wvSetPosition -win $_nWave2 {("G1" 0)}
srcSignalViewSelect "my_mem_tb.clk"
verdiSetActWin -dock widgetDock_<Signal_List>
srcSignalViewAddSelectedToWave -win $_nTrace1 -clipboard
wvDrop -win $_nWave2
srcSignalViewSelect "my_mem_tb.read"
srcSignalViewAddSelectedToWave -win $_nTrace1 -clipboard
wvDrop -win $_nWave2
srcSignalViewSelect "my_mem_tb.write"
srcSignalViewAddSelectedToWave -win $_nTrace1 -clipboard
wvDrop -win $_nWave2
srcSignalViewSelect "my_mem_tb.data_in\[7:0\]"
srcSignalViewAddSelectedToWave -win $_nTrace1 -clipboard
wvDrop -win $_nWave2
srcSignalViewSelect "my_mem_tb.address\[15:0\]"
srcSignalViewAddSelectedToWave -win $_nTrace1 -clipboard
wvDrop -win $_nWave2
srcSignalViewSelect "my_mem_tb.data_out\[8:0\]"
srcSignalViewAddSelectedToWave -win $_nTrace1 -clipboard
wvDrop -win $_nWave2
wvCut -win $_nWave2
wvSetPosition -win $_nWave2 {("G2" 0)}
wvSetPosition -win $_nWave2 {("G1" 5)}
verdiSetActWin -win $_nWave2
wvSelectSignal -win $_nWave2 {( "G1" 4 )} 
wvCut -win $_nWave2
wvSetPosition -win $_nWave2 {("G2" 0)}
wvSetPosition -win $_nWave2 {("G1" 4)}
srcSignalViewSelect "my_mem_tb.address\[15:0\]"
verdiSetActWin -dock widgetDock_<Signal_List>
srcSignalViewSelect "my_mem_tb.data_in\[7:0\]"
srcSignalViewAddSelectedToWave -win $_nTrace1 -clipboard
wvDrop -win $_nWave2
srcSignalViewSelect "my_mem_tb.data_out\[8:0\]"
srcSignalViewAddSelectedToWave -win $_nTrace1 -clipboard
wvDrop -win $_nWave2
srcSignalViewSelect "my_mem_tb.error_counter\[31:0\]"
srcSignalViewAddSelectedToWave -win $_nTrace1 -clipboard
wvDrop -win $_nWave2
wvSetCursor -win $_nWave2 7.768647 -snap {("G2" 0)}
verdiSetActWin -win $_nWave2
wvZoomAll -win $_nWave2
srcSignalView -off
verdiDockWidgetMaximize -dock windowDock_nWave_2
