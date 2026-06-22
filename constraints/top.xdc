## CLOCK
set_property PACKAGE_PIN W5 [get_ports clk]
set_property IOSTANDARD LVCMOS33 [get_ports clk]

## RESET
set_property PACKAGE_PIN U18 [get_ports rst_n]
set_property IOSTANDARD LVCMOS33 [get_ports rst_n]

## ALARM ENABLE SWITCH
set_property PACKAGE_PIN V17 [get_ports alarm_enable]
set_property IOSTANDARD LVCMOS33 [get_ports alarm_enable]

## BUZZER OUTPUT
set_property PACKAGE_PIN T18 [get_ports buzzer_out]
set_property IOSTANDARD LVCMOS33 [get_ports buzzer_out]