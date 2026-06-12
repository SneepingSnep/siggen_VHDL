## This file is a general .xdc for the Basys3 rev B board
## To use it in a project:
## - uncomment the lines corresponding to used pins
## - rename the used ports (in each line, after get_ports) according to the top level signal names in the project

	## Clock
set_property PACKAGE_PIN W5 [get_ports Clk]
set_property IOSTANDARD LVCMOS33 [get_ports Clk]
create_clock -add -name sys_clk_pin -period 10.00 -waveform {0 5} [get_ports Clk]
set_property CLOCK_DEDICATED_ROUTE FALSE [get_nets SCKL_IBUF]
set_property CLOCK_DEDICATED_ROUTE FALSE [get_nets SSnot_IBUF]
set_property CLOCK_DEDICATED_ROUTE FALSE [get_nets MOSI_IBUF]

## Switches
set_property PACKAGE_PIN V17 [get_ports {SW[0]}]
set_property PACKAGE_PIN V16 [get_ports {SW[1]}]
set_property PACKAGE_PIN W16 [get_ports {SW[2]}]
set_property PACKAGE_PIN W17 [get_ports {SW[3]}]
set_property PACKAGE_PIN W15 [get_ports {SW[4]}]
set_property PACKAGE_PIN V15 [get_ports {SW[5]}]
set_property PACKAGE_PIN W14 [get_ports {SW[6]}]
set_property PACKAGE_PIN W13 [get_ports {SW[7]}]

## Buttons
set_property PACKAGE_PIN T18 [get_ports BTN0]
set_property PACKAGE_PIN W19 [get_ports BTN1]
set_property PACKAGE_PIN U18 [get_ports BTN2]
set_property PACKAGE_PIN T17 [get_ports BTN3]

## LEDpwm
set_property PACKAGE_PIN L1 [get_ports LDpwm]

## LEDspi
set_property PACKAGE_PIN U16 [get_ports {LDspi[0]}]
set_property PACKAGE_PIN E19 [get_ports {LDspi[1]}]
set_property PACKAGE_PIN U19 [get_ports {LDspi[2]}]
set_property PACKAGE_PIN V19 [get_ports {LDspi[3]}]
set_property PACKAGE_PIN W18 [get_ports {LDspi[4]}]
set_property PACKAGE_PIN U15 [get_ports {LDspi[5]}]
set_property PACKAGE_PIN U14 [get_ports {LDspi[6]}]
set_property PACKAGE_PIN V14 [get_ports {LDspi[7]}]


## PWM output on PMOD (JB1)
set_property PACKAGE_PIN A14 [get_ports PWMOut]

## PWM output on PMOD JA1
set_property PACKAGE_PIN J1 [get_ports MOSI]
set_property PACKAGE_PIN L2 [get_ports SCKL]
set_property PACKAGE_PIN J2 [get_ports SSnot]

## 7-segment anodes
set_property PACKAGE_PIN U2 [get_ports {An[0]}]
set_property PACKAGE_PIN U4 [get_ports {An[1]}]
set_property PACKAGE_PIN V4 [get_ports {An[2]}]
set_property PACKAGE_PIN W4 [get_ports {An[3]}]

## 7-segment cathodes
set_property PACKAGE_PIN W7 [get_ports {Cat[0]}]
set_property PACKAGE_PIN W6 [get_ports {Cat[1]}]
set_property PACKAGE_PIN U8 [get_ports {Cat[2]}]
set_property PACKAGE_PIN V8 [get_ports {Cat[3]}]
set_property PACKAGE_PIN U5 [get_ports {Cat[4]}]
set_property PACKAGE_PIN V5 [get_ports {Cat[5]}]
set_property PACKAGE_PIN U7 [get_ports {Cat[6]}]
set_property PACKAGE_PIN V7 [get_ports {Cat[7]}]

## I/O standards
set_property IOSTANDARD LVCMOS33 [get_ports {SW[*]}]
set_property IOSTANDARD LVCMOS33 [get_ports {An[*]}]
set_property IOSTANDARD LVCMOS33 [get_ports {Cat[*]}]
set_property IOSTANDARD LVCMOS33 [get_ports {BTN0 BTN1 BTN2 BTN3}]
set_property IOSTANDARD LVCMOS33 [get_ports PWMOut]
set_property IOSTANDARD LVCMOS33 [get_ports {LDspi[*]}]
set_property IOSTANDARD LVCMOS33 [get_ports LDpwm]
set_property IOSTANDARD LVCMOS33 [get_ports MOSI]
set_property IOSTANDARD LVCMOS33 [get_ports SCKL]
set_property IOSTANDARD LVCMOS33 [get_ports SSnot]

