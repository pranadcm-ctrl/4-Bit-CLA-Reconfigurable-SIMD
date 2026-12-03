
## CLOCK - URBANA 100 MHz
set_property -dict { PACKAGE_PIN N15 IOSTANDARD LVCMOS33 } [get_ports { clk }]
create_clock -add -name onboard_clk -period 10.000 -waveform {0 5.000} [get_ports { clk }]

## INPUT SWITCHES - A[7:0]
set_property -dict { PACKAGE_PIN G1 IOSTANDARD LVCMOS25 } [get_ports { a_in[0] }]
set_property -dict { PACKAGE_PIN F2 IOSTANDARD LVCMOS25 } [get_ports { a_in[1] }]
set_property -dict { PACKAGE_PIN F1 IOSTANDARD LVCMOS25 } [get_ports { a_in[2] }]
set_property -dict { PACKAGE_PIN E2 IOSTANDARD LVCMOS25 } [get_ports { a_in[3] }]
set_property -dict { PACKAGE_PIN E1 IOSTANDARD LVCMOS25 } [get_ports { a_in[4] }]
set_property -dict { PACKAGE_PIN D2 IOSTANDARD LVCMOS25 } [get_ports { a_in[5] }]
set_property -dict { PACKAGE_PIN D1 IOSTANDARD LVCMOS25 } [get_ports { a_in[6] }]
set_property -dict { PACKAGE_PIN C2 IOSTANDARD LVCMOS25 } [get_ports { a_in[7] }]

## INPUT SWITCHES - B[7:0]
set_property -dict { PACKAGE_PIN B2 IOSTANDARD LVCMOS25 } [get_ports { b_in[0] }]
set_property -dict { PACKAGE_PIN A4 IOSTANDARD LVCMOS25 } [get_ports { b_in[1] }]
set_property -dict { PACKAGE_PIN A5 IOSTANDARD LVCMOS25 } [get_ports { b_in[2] }]
set_property -dict { PACKAGE_PIN A6 IOSTANDARD LVCMOS25 } [get_ports { b_in[3] }]
set_property -dict { PACKAGE_PIN C7 IOSTANDARD LVCMOS25 } [get_ports { b_in[4] }]
set_property -dict { PACKAGE_PIN A7 IOSTANDARD LVCMOS25 } [get_ports { b_in[5] }]
set_property -dict { PACKAGE_PIN B7 IOSTANDARD LVCMOS25 } [get_ports { b_in[6] }]
set_property -dict { PACKAGE_PIN A8 IOSTANDARD LVCMOS25 } [get_ports { b_in[7] }]

## PUSHBUTTONS
set_property -dict { PACKAGE_PIN J2 IOSTANDARD LVCMOS25 } [get_ports { cin_in }]
set_property -dict { PACKAGE_PIN J1 IOSTANDARD LVCMOS25 } [get_ports { simd_mode_in }]

## OUTPUT LEDS - SUM[7:0]
set_property -dict { PACKAGE_PIN C13 IOSTANDARD LVCMOS33 } [get_ports { sum_out[0] }]
set_property -dict { PACKAGE_PIN C14 IOSTANDARD LVCMOS33 } [get_ports { sum_out[1] }]
set_property -dict { PACKAGE_PIN D14 IOSTANDARD LVCMOS33 } [get_ports { sum_out[2] }]
set_property -dict { PACKAGE_PIN D15 IOSTANDARD LVCMOS33 } [get_ports { sum_out[3] }]
set_property -dict { PACKAGE_PIN D16 IOSTANDARD LVCMOS33 } [get_ports { sum_out[4] }]
set_property -dict { PACKAGE_PIN F18 IOSTANDARD LVCMOS33 } [get_ports { sum_out[5] }]
set_property -dict { PACKAGE_PIN E17 IOSTANDARD LVCMOS33 } [get_ports { sum_out[6] }]
set_property -dict { PACKAGE_PIN D17 IOSTANDARD LVCMOS33 } [get_ports { sum_out[7] }]

## OUTPUT LED - COUT
set_property -dict { PACKAGE_PIN C17 IOSTANDARD LVCMOS33 } [get_ports { cout_out }]
