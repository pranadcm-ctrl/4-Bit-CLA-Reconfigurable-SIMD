
## CLOCK - URBANA ONBOARD 100 MHz
set_property -dict { PACKAGE_PIN N15 IOSTANDARD LVCMOS33 } [get_ports { clk }]
create_clock -add -name onboard_clk -period 10.000 -waveform {0 5.000} [get_ports { clk }]

## INPUT SWITCHES - BANK 15/35 AS DEFINED BY BOARD
set_property -dict { PACKAGE_PIN G1 IOSTANDARD LVCMOS25 } [get_ports { a_in[0] }]
set_property -dict { PACKAGE_PIN F2 IOSTANDARD LVCMOS25 } [get_ports { a_in[1] }]
set_property -dict { PACKAGE_PIN F1 IOSTANDARD LVCMOS25 } [get_ports { a_in[2] }]
set_property -dict { PACKAGE_PIN E2 IOSTANDARD LVCMOS25 } [get_ports { a_in[3] }]

set_property -dict { PACKAGE_PIN E1 IOSTANDARD LVCMOS25 } [get_ports { b_in[0] }]
set_property -dict { PACKAGE_PIN D2 IOSTANDARD LVCMOS25 } [get_ports { b_in[1] }]
set_property -dict { PACKAGE_PIN D1 IOSTANDARD LVCMOS25 } [get_ports { b_in[2] }]
set_property -dict { PACKAGE_PIN C2 IOSTANDARD LVCMOS25 } [get_ports { b_in[3] }]

set_property -dict { PACKAGE_PIN B2 IOSTANDARD LVCMOS25 } [get_ports { cin_in }]

## ONBOARD LEDS
set_property -dict { PACKAGE_PIN C13 IOSTANDARD LVCMOS33 } [get_ports { led_sum_out[0] }]
set_property -dict { PACKAGE_PIN C14 IOSTANDARD LVCMOS33 } [get_ports { led_sum_out[1] }]
set_property -dict { PACKAGE_PIN D14 IOSTANDARD LVCMOS33 } [get_ports { led_sum_out[2] }]
set_property -dict { PACKAGE_PIN D15 IOSTANDARD LVCMOS33 } [get_ports { led_sum_out[3] }]
set_property -dict { PACKAGE_PIN D16 IOSTANDARD LVCMOS33 } [get_ports { led_cout_out }]
