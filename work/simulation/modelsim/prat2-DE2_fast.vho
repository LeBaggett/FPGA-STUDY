-- Copyright (C) 1991-2013 Altera Corporation
-- Your use of Altera Corporation's design tools, logic functions 
-- and other software and tools, and its AMPP partner logic 
-- functions, and any output files from any of the foregoing 
-- (including device programming or simulation files), and any 
-- associated documentation or information are expressly subject 
-- to the terms and conditions of the Altera Program License 
-- Subscription Agreement, Altera MegaCore Function License 
-- Agreement, or other applicable license agreement, including, 
-- without limitation, that your use is for the sole purpose of 
-- programming logic devices manufactured by Altera and sold by 
-- Altera or its authorized distributors.  Please refer to the 
-- applicable agreement for further details.

-- VENDOR "Altera"
-- PROGRAM "Quartus II 32-bit"
-- VERSION "Version 13.0.1 Build 232 06/12/2013 Service Pack 1 SJ Web Edition"

-- DATE "09/19/2026 13:22:04"

-- 
-- Device: Altera EP2C35F672C6 Package FBGA672
-- 

-- 
-- This VHDL file should be used for ModelSim-Altera (VHDL) only
-- 

LIBRARY CYCLONEII;
LIBRARY IEEE;
USE CYCLONEII.CYCLONEII_COMPONENTS.ALL;
USE IEEE.STD_LOGIC_1164.ALL;

ENTITY 	\prat2-DE2\ IS
    PORT (
	PIN_AE23 : OUT std_logic;
	pin_name1 : IN std_logic;
	LED : OUT std_logic_vector(3 DOWNTO 0)
	);
END \prat2-DE2\;

-- Design Ports Information
-- PIN_AE23	=>  Location: PIN_AD15,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
-- LED[3]	=>  Location: PIN_AF13,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
-- LED[2]	=>  Location: PIN_AE13,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
-- LED[1]	=>  Location: PIN_AE12,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
-- LED[0]	=>  Location: PIN_AD12,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
-- pin_name1	=>  Location: PIN_AE14,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default


ARCHITECTURE structure OF \prat2-DE2\ IS
SIGNAL gnd : std_logic := '0';
SIGNAL vcc : std_logic := '1';
SIGNAL unknown : std_logic := 'X';
SIGNAL devoe : std_logic := '1';
SIGNAL devclrn : std_logic := '1';
SIGNAL devpor : std_logic := '1';
SIGNAL ww_devoe : std_logic;
SIGNAL ww_devclrn : std_logic;
SIGNAL ww_devpor : std_logic;
SIGNAL ww_PIN_AE23 : std_logic;
SIGNAL ww_pin_name1 : std_logic;
SIGNAL ww_LED : std_logic_vector(3 DOWNTO 0);
SIGNAL \inst|y_out~clkctrl_INCLK_bus\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \pin_name1~clkctrl_INCLK_bus\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \inst|Add0~2_combout\ : std_logic;
SIGNAL \inst|Add0~8_combout\ : std_logic;
SIGNAL \inst|Add0~16_combout\ : std_logic;
SIGNAL \inst|Add0~30_combout\ : std_logic;
SIGNAL \inst|Add0~47\ : std_logic;
SIGNAL \inst|Add0~48_combout\ : std_logic;
SIGNAL \inst2|Add1~2_combout\ : std_logic;
SIGNAL \inst2|Add1~16_combout\ : std_logic;
SIGNAL \inst2|Add1~30_combout\ : std_logic;
SIGNAL \inst2|Add1~34_combout\ : std_logic;
SIGNAL \inst|Equal0~3_combout\ : std_logic;
SIGNAL \inst2|Equal0~3_combout\ : std_logic;
SIGNAL \inst2|Equal0~5_combout\ : std_logic;
SIGNAL \inst|count~9_combout\ : std_logic;
SIGNAL \pin_name1~combout\ : std_logic;
SIGNAL \pin_name1~clkctrl_outclk\ : std_logic;
SIGNAL \inst|Add0~0_combout\ : std_logic;
SIGNAL \inst|count~1_combout\ : std_logic;
SIGNAL \inst|Add0~1\ : std_logic;
SIGNAL \inst|Add0~3\ : std_logic;
SIGNAL \inst|Add0~5\ : std_logic;
SIGNAL \inst|Add0~6_combout\ : std_logic;
SIGNAL \inst|Add0~7\ : std_logic;
SIGNAL \inst|Add0~9\ : std_logic;
SIGNAL \inst|Add0~10_combout\ : std_logic;
SIGNAL \inst|Add0~11\ : std_logic;
SIGNAL \inst|Add0~12_combout\ : std_logic;
SIGNAL \inst|count~0_combout\ : std_logic;
SIGNAL \inst|Add0~13\ : std_logic;
SIGNAL \inst|Add0~14_combout\ : std_logic;
SIGNAL \inst|Add0~15\ : std_logic;
SIGNAL \inst|Add0~17\ : std_logic;
SIGNAL \inst|Add0~18_combout\ : std_logic;
SIGNAL \inst|Add0~19\ : std_logic;
SIGNAL \inst|Add0~20_combout\ : std_logic;
SIGNAL \inst|Add0~21\ : std_logic;
SIGNAL \inst|Add0~23\ : std_logic;
SIGNAL \inst|Add0~24_combout\ : std_logic;
SIGNAL \inst|count~3_combout\ : std_logic;
SIGNAL \inst|Add0~25\ : std_logic;
SIGNAL \inst|Add0~26_combout\ : std_logic;
SIGNAL \inst|count~4_combout\ : std_logic;
SIGNAL \inst|Add0~27\ : std_logic;
SIGNAL \inst|Add0~28_combout\ : std_logic;
SIGNAL \inst|count~5_combout\ : std_logic;
SIGNAL \inst|Add0~29\ : std_logic;
SIGNAL \inst|Add0~31\ : std_logic;
SIGNAL \inst|Add0~33\ : std_logic;
SIGNAL \inst|Add0~35\ : std_logic;
SIGNAL \inst|Add0~36_combout\ : std_logic;
SIGNAL \inst|count~7_combout\ : std_logic;
SIGNAL \inst|Add0~34_combout\ : std_logic;
SIGNAL \inst|Add0~32_combout\ : std_logic;
SIGNAL \inst|count~6_combout\ : std_logic;
SIGNAL \inst|Equal0~5_combout\ : std_logic;
SIGNAL \inst|Add0~37\ : std_logic;
SIGNAL \inst|Add0~38_combout\ : std_logic;
SIGNAL \inst|count~8_combout\ : std_logic;
SIGNAL \inst|Add0~39\ : std_logic;
SIGNAL \inst|Add0~40_combout\ : std_logic;
SIGNAL \inst|count~10_combout\ : std_logic;
SIGNAL \inst|Add0~41\ : std_logic;
SIGNAL \inst|Add0~42_combout\ : std_logic;
SIGNAL \inst|count~11_combout\ : std_logic;
SIGNAL \inst|Add0~43\ : std_logic;
SIGNAL \inst|Add0~44_combout\ : std_logic;
SIGNAL \inst|count~12_combout\ : std_logic;
SIGNAL \inst|Add0~45\ : std_logic;
SIGNAL \inst|Add0~46_combout\ : std_logic;
SIGNAL \inst|Equal0~6_combout\ : std_logic;
SIGNAL \inst|Add0~4_combout\ : std_logic;
SIGNAL \inst|Equal0~1_combout\ : std_logic;
SIGNAL \inst|Add0~22_combout\ : std_logic;
SIGNAL \inst|count~2_combout\ : std_logic;
SIGNAL \inst|Equal0~2_combout\ : std_logic;
SIGNAL \inst|Equal0~0_combout\ : std_logic;
SIGNAL \inst|Equal0~4_combout\ : std_logic;
SIGNAL \inst|Equal0~7_combout\ : std_logic;
SIGNAL \inst|y_out~0_combout\ : std_logic;
SIGNAL \inst|y_out~regout\ : std_logic;
SIGNAL \inst|y_out~clkctrl_outclk\ : std_logic;
SIGNAL \inst2|i[0]~3_combout\ : std_logic;
SIGNAL \inst2|Add1~0_combout\ : std_logic;
SIGNAL \inst2|div~0_combout\ : std_logic;
SIGNAL \inst2|Add1~1\ : std_logic;
SIGNAL \inst2|Add1~3\ : std_logic;
SIGNAL \inst2|Add1~5\ : std_logic;
SIGNAL \inst2|Add1~6_combout\ : std_logic;
SIGNAL \inst2|Add1~7\ : std_logic;
SIGNAL \inst2|Add1~9\ : std_logic;
SIGNAL \inst2|Add1~10_combout\ : std_logic;
SIGNAL \inst2|Add1~11\ : std_logic;
SIGNAL \inst2|Add1~12_combout\ : std_logic;
SIGNAL \inst2|div~1_combout\ : std_logic;
SIGNAL \inst2|Add1~13\ : std_logic;
SIGNAL \inst2|Add1~14_combout\ : std_logic;
SIGNAL \inst2|Add1~15\ : std_logic;
SIGNAL \inst2|Add1~17\ : std_logic;
SIGNAL \inst2|Add1~18_combout\ : std_logic;
SIGNAL \inst2|Add1~19\ : std_logic;
SIGNAL \inst2|Add1~20_combout\ : std_logic;
SIGNAL \inst2|Add1~21\ : std_logic;
SIGNAL \inst2|Add1~22_combout\ : std_logic;
SIGNAL \inst2|div~2_combout\ : std_logic;
SIGNAL \inst2|Add1~23\ : std_logic;
SIGNAL \inst2|Add1~24_combout\ : std_logic;
SIGNAL \inst2|div~3_combout\ : std_logic;
SIGNAL \inst2|Add1~25\ : std_logic;
SIGNAL \inst2|Add1~26_combout\ : std_logic;
SIGNAL \inst2|div~4_combout\ : std_logic;
SIGNAL \inst2|Add1~27\ : std_logic;
SIGNAL \inst2|Add1~28_combout\ : std_logic;
SIGNAL \inst2|div~5_combout\ : std_logic;
SIGNAL \inst2|Add1~29\ : std_logic;
SIGNAL \inst2|Add1~31\ : std_logic;
SIGNAL \inst2|Add1~32_combout\ : std_logic;
SIGNAL \inst2|div~6_combout\ : std_logic;
SIGNAL \inst2|Add1~33\ : std_logic;
SIGNAL \inst2|Add1~35\ : std_logic;
SIGNAL \inst2|Add1~36_combout\ : std_logic;
SIGNAL \inst2|div~7_combout\ : std_logic;
SIGNAL \inst2|Add1~37\ : std_logic;
SIGNAL \inst2|Add1~38_combout\ : std_logic;
SIGNAL \inst2|div~8_combout\ : std_logic;
SIGNAL \inst2|Add1~39\ : std_logic;
SIGNAL \inst2|Add1~40_combout\ : std_logic;
SIGNAL \inst2|div~10_combout\ : std_logic;
SIGNAL \inst2|Add1~41\ : std_logic;
SIGNAL \inst2|Add1~42_combout\ : std_logic;
SIGNAL \inst2|div~11_combout\ : std_logic;
SIGNAL \inst2|Add1~43\ : std_logic;
SIGNAL \inst2|Add1~44_combout\ : std_logic;
SIGNAL \inst2|div~12_combout\ : std_logic;
SIGNAL \inst2|Add1~45\ : std_logic;
SIGNAL \inst2|Add1~46_combout\ : std_logic;
SIGNAL \inst2|Equal0~6_combout\ : std_logic;
SIGNAL \inst2|Add1~47\ : std_logic;
SIGNAL \inst2|Add1~48_combout\ : std_logic;
SIGNAL \inst2|div~9_combout\ : std_logic;
SIGNAL \inst2|Add1~4_combout\ : std_logic;
SIGNAL \inst2|Equal0~0_combout\ : std_logic;
SIGNAL \inst2|Equal0~2_combout\ : std_logic;
SIGNAL \inst2|Add1~8_combout\ : std_logic;
SIGNAL \inst2|Equal0~1_combout\ : std_logic;
SIGNAL \inst2|Equal0~4_combout\ : std_logic;
SIGNAL \inst2|Equal0~7_combout\ : std_logic;
SIGNAL \inst2|i[2]~1_combout\ : std_logic;
SIGNAL \inst2|i~0_combout\ : std_logic;
SIGNAL \inst2|i~2_combout\ : std_logic;
SIGNAL \inst|count\ : std_logic_vector(24 DOWNTO 0);
SIGNAL \inst2|i\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \inst2|div\ : std_logic_vector(24 DOWNTO 0);

BEGIN

PIN_AE23 <= ww_PIN_AE23;
ww_pin_name1 <= pin_name1;
LED <= ww_LED;
ww_devoe <= devoe;
ww_devclrn <= devclrn;
ww_devpor <= devpor;

\inst|y_out~clkctrl_INCLK_bus\ <= (gnd & gnd & gnd & \inst|y_out~regout\);

\pin_name1~clkctrl_INCLK_bus\ <= (gnd & gnd & gnd & \pin_name1~combout\);

-- Location: LCCOMB_X35_Y16_N10
\inst|Add0~2\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst|Add0~2_combout\ = (\inst|count\(1) & (!\inst|Add0~1\)) # (!\inst|count\(1) & ((\inst|Add0~1\) # (GND)))
-- \inst|Add0~3\ = CARRY((!\inst|Add0~1\) # (!\inst|count\(1)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \inst|count\(1),
	datad => VCC,
	cin => \inst|Add0~1\,
	combout => \inst|Add0~2_combout\,
	cout => \inst|Add0~3\);

-- Location: LCCOMB_X35_Y16_N16
\inst|Add0~8\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst|Add0~8_combout\ = (\inst|count\(4) & (\inst|Add0~7\ $ (GND))) # (!\inst|count\(4) & (!\inst|Add0~7\ & VCC))
-- \inst|Add0~9\ = CARRY((\inst|count\(4) & !\inst|Add0~7\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \inst|count\(4),
	datad => VCC,
	cin => \inst|Add0~7\,
	combout => \inst|Add0~8_combout\,
	cout => \inst|Add0~9\);

-- Location: LCCOMB_X35_Y16_N24
\inst|Add0~16\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst|Add0~16_combout\ = (\inst|count\(8) & (\inst|Add0~15\ $ (GND))) # (!\inst|count\(8) & (!\inst|Add0~15\ & VCC))
-- \inst|Add0~17\ = CARRY((\inst|count\(8) & !\inst|Add0~15\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \inst|count\(8),
	datad => VCC,
	cin => \inst|Add0~15\,
	combout => \inst|Add0~16_combout\,
	cout => \inst|Add0~17\);

-- Location: LCCOMB_X35_Y15_N6
\inst|Add0~30\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst|Add0~30_combout\ = (\inst|count\(15) & (!\inst|Add0~29\)) # (!\inst|count\(15) & ((\inst|Add0~29\) # (GND)))
-- \inst|Add0~31\ = CARRY((!\inst|Add0~29\) # (!\inst|count\(15)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \inst|count\(15),
	datad => VCC,
	cin => \inst|Add0~29\,
	combout => \inst|Add0~30_combout\,
	cout => \inst|Add0~31\);

-- Location: LCCOMB_X35_Y15_N22
\inst|Add0~46\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst|Add0~46_combout\ = (\inst|count\(23) & (!\inst|Add0~45\)) # (!\inst|count\(23) & ((\inst|Add0~45\) # (GND)))
-- \inst|Add0~47\ = CARRY((!\inst|Add0~45\) # (!\inst|count\(23)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \inst|count\(23),
	datad => VCC,
	cin => \inst|Add0~45\,
	combout => \inst|Add0~46_combout\,
	cout => \inst|Add0~47\);

-- Location: LCCOMB_X35_Y15_N24
\inst|Add0~48\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst|Add0~48_combout\ = \inst|Add0~47\ $ (!\inst|count\(24))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000001111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datad => \inst|count\(24),
	cin => \inst|Add0~47\,
	combout => \inst|Add0~48_combout\);

-- Location: LCCOMB_X30_Y13_N10
\inst2|Add1~2\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst2|Add1~2_combout\ = (\inst2|div\(1) & (!\inst2|Add1~1\)) # (!\inst2|div\(1) & ((\inst2|Add1~1\) # (GND)))
-- \inst2|Add1~3\ = CARRY((!\inst2|Add1~1\) # (!\inst2|div\(1)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \inst2|div\(1),
	datad => VCC,
	cin => \inst2|Add1~1\,
	combout => \inst2|Add1~2_combout\,
	cout => \inst2|Add1~3\);

-- Location: LCCOMB_X30_Y13_N24
\inst2|Add1~16\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst2|Add1~16_combout\ = (\inst2|div\(8) & (\inst2|Add1~15\ $ (GND))) # (!\inst2|div\(8) & (!\inst2|Add1~15\ & VCC))
-- \inst2|Add1~17\ = CARRY((\inst2|div\(8) & !\inst2|Add1~15\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \inst2|div\(8),
	datad => VCC,
	cin => \inst2|Add1~15\,
	combout => \inst2|Add1~16_combout\,
	cout => \inst2|Add1~17\);

-- Location: LCCOMB_X30_Y12_N6
\inst2|Add1~30\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst2|Add1~30_combout\ = (\inst2|div\(15) & (!\inst2|Add1~29\)) # (!\inst2|div\(15) & ((\inst2|Add1~29\) # (GND)))
-- \inst2|Add1~31\ = CARRY((!\inst2|Add1~29\) # (!\inst2|div\(15)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \inst2|div\(15),
	datad => VCC,
	cin => \inst2|Add1~29\,
	combout => \inst2|Add1~30_combout\,
	cout => \inst2|Add1~31\);

-- Location: LCCOMB_X30_Y12_N10
\inst2|Add1~34\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst2|Add1~34_combout\ = (\inst2|div\(17) & (!\inst2|Add1~33\)) # (!\inst2|div\(17) & ((\inst2|Add1~33\) # (GND)))
-- \inst2|Add1~35\ = CARRY((!\inst2|Add1~33\) # (!\inst2|div\(17)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \inst2|div\(17),
	datad => VCC,
	cin => \inst2|Add1~33\,
	combout => \inst2|Add1~34_combout\,
	cout => \inst2|Add1~35\);

-- Location: LCFF_X35_Y16_N17
\inst|count[4]\ : cycloneii_lcell_ff
PORT MAP (
	clk => \pin_name1~clkctrl_outclk\,
	datain => \inst|Add0~8_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	regout => \inst|count\(4));

-- Location: LCFF_X35_Y16_N11
\inst|count[1]\ : cycloneii_lcell_ff
PORT MAP (
	clk => \pin_name1~clkctrl_outclk\,
	datain => \inst|Add0~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	regout => \inst|count\(1));

-- Location: LCFF_X35_Y16_N25
\inst|count[8]\ : cycloneii_lcell_ff
PORT MAP (
	clk => \pin_name1~clkctrl_outclk\,
	datain => \inst|Add0~16_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	regout => \inst|count\(8));

-- Location: LCFF_X35_Y15_N7
\inst|count[15]\ : cycloneii_lcell_ff
PORT MAP (
	clk => \pin_name1~clkctrl_outclk\,
	datain => \inst|Add0~30_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	regout => \inst|count\(15));

-- Location: LCCOMB_X34_Y15_N10
\inst|Equal0~3\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst|Equal0~3_combout\ = (!\inst|count\(15) & (\inst|count\(13) & (\inst|count\(14) & \inst|count\(12))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \inst|count\(15),
	datab => \inst|count\(13),
	datac => \inst|count\(14),
	datad => \inst|count\(12),
	combout => \inst|Equal0~3_combout\);

-- Location: LCFF_X35_Y15_N27
\inst|count[24]\ : cycloneii_lcell_ff
PORT MAP (
	clk => \pin_name1~clkctrl_outclk\,
	datain => \inst|count~9_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	regout => \inst|count\(24));

-- Location: LCFF_X30_Y13_N11
\inst2|div[1]\ : cycloneii_lcell_ff
PORT MAP (
	clk => \inst|y_out~clkctrl_outclk\,
	datain => \inst2|Add1~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	regout => \inst2|div\(1));

-- Location: LCFF_X30_Y13_N25
\inst2|div[8]\ : cycloneii_lcell_ff
PORT MAP (
	clk => \inst|y_out~clkctrl_outclk\,
	datain => \inst2|Add1~16_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	regout => \inst2|div\(8));

-- Location: LCFF_X30_Y12_N7
\inst2|div[15]\ : cycloneii_lcell_ff
PORT MAP (
	clk => \inst|y_out~clkctrl_outclk\,
	datain => \inst2|Add1~30_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	regout => \inst2|div\(15));

-- Location: LCCOMB_X31_Y12_N6
\inst2|Equal0~3\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst2|Equal0~3_combout\ = (\inst2|div\(14) & (\inst2|div\(13) & (!\inst2|div\(15) & \inst2|div\(12))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000100000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \inst2|div\(14),
	datab => \inst2|div\(13),
	datac => \inst2|div\(15),
	datad => \inst2|div\(12),
	combout => \inst2|Equal0~3_combout\);

-- Location: LCFF_X30_Y12_N11
\inst2|div[17]\ : cycloneii_lcell_ff
PORT MAP (
	clk => \inst|y_out~clkctrl_outclk\,
	datain => \inst2|Add1~34_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	regout => \inst2|div\(17));

-- Location: LCCOMB_X31_Y12_N12
\inst2|Equal0~5\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst2|Equal0~5_combout\ = (!\inst2|div\(17) & (\inst2|div\(18) & (\inst2|div\(19) & \inst2|div\(16))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \inst2|div\(17),
	datab => \inst2|div\(18),
	datac => \inst2|div\(19),
	datad => \inst2|div\(16),
	combout => \inst2|Equal0~5_combout\);

-- Location: LCCOMB_X35_Y15_N26
\inst|count~9\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst|count~9_combout\ = (\inst|Add0~48_combout\ & !\inst|Equal0~7_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \inst|Add0~48_combout\,
	datad => \inst|Equal0~7_combout\,
	combout => \inst|count~9_combout\);

-- Location: PIN_AE14,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default
\pin_name1~I\ : cycloneii_io
-- pragma translate_off
GENERIC MAP (
	input_async_reset => "none",
	input_power_up => "low",
	input_register_mode => "none",
	input_sync_reset => "none",
	oe_async_reset => "none",
	oe_power_up => "low",
	oe_register_mode => "none",
	oe_sync_reset => "none",
	operation_mode => "input",
	output_async_reset => "none",
	output_power_up => "low",
	output_register_mode => "none",
	output_sync_reset => "none")
-- pragma translate_on
PORT MAP (
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	devoe => ww_devoe,
	oe => GND,
	padio => ww_pin_name1,
	combout => \pin_name1~combout\);

-- Location: CLKCTRL_G14
\pin_name1~clkctrl\ : cycloneii_clkctrl
-- pragma translate_off
GENERIC MAP (
	clock_type => "global clock",
	ena_register_mode => "none")
-- pragma translate_on
PORT MAP (
	inclk => \pin_name1~clkctrl_INCLK_bus\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	outclk => \pin_name1~clkctrl_outclk\);

-- Location: LCCOMB_X35_Y16_N8
\inst|Add0~0\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst|Add0~0_combout\ = \inst|count\(0) $ (VCC)
-- \inst|Add0~1\ = CARRY(\inst|count\(0))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001111001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \inst|count\(0),
	datad => VCC,
	combout => \inst|Add0~0_combout\,
	cout => \inst|Add0~1\);

-- Location: LCCOMB_X35_Y16_N4
\inst|count~1\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst|count~1_combout\ = (\inst|Add0~0_combout\ & !\inst|Equal0~7_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \inst|Add0~0_combout\,
	datad => \inst|Equal0~7_combout\,
	combout => \inst|count~1_combout\);

-- Location: LCFF_X35_Y16_N5
\inst|count[0]\ : cycloneii_lcell_ff
PORT MAP (
	clk => \pin_name1~clkctrl_outclk\,
	datain => \inst|count~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	regout => \inst|count\(0));

-- Location: LCCOMB_X35_Y16_N12
\inst|Add0~4\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst|Add0~4_combout\ = (\inst|count\(2) & (\inst|Add0~3\ $ (GND))) # (!\inst|count\(2) & (!\inst|Add0~3\ & VCC))
-- \inst|Add0~5\ = CARRY((\inst|count\(2) & !\inst|Add0~3\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \inst|count\(2),
	datad => VCC,
	cin => \inst|Add0~3\,
	combout => \inst|Add0~4_combout\,
	cout => \inst|Add0~5\);

-- Location: LCCOMB_X35_Y16_N14
\inst|Add0~6\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst|Add0~6_combout\ = (\inst|count\(3) & (!\inst|Add0~5\)) # (!\inst|count\(3) & ((\inst|Add0~5\) # (GND)))
-- \inst|Add0~7\ = CARRY((!\inst|Add0~5\) # (!\inst|count\(3)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \inst|count\(3),
	datad => VCC,
	cin => \inst|Add0~5\,
	combout => \inst|Add0~6_combout\,
	cout => \inst|Add0~7\);

-- Location: LCFF_X35_Y16_N15
\inst|count[3]\ : cycloneii_lcell_ff
PORT MAP (
	clk => \pin_name1~clkctrl_outclk\,
	datain => \inst|Add0~6_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	regout => \inst|count\(3));

-- Location: LCCOMB_X35_Y16_N18
\inst|Add0~10\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst|Add0~10_combout\ = (\inst|count\(5) & (!\inst|Add0~9\)) # (!\inst|count\(5) & ((\inst|Add0~9\) # (GND)))
-- \inst|Add0~11\ = CARRY((!\inst|Add0~9\) # (!\inst|count\(5)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \inst|count\(5),
	datad => VCC,
	cin => \inst|Add0~9\,
	combout => \inst|Add0~10_combout\,
	cout => \inst|Add0~11\);

-- Location: LCFF_X35_Y16_N19
\inst|count[5]\ : cycloneii_lcell_ff
PORT MAP (
	clk => \pin_name1~clkctrl_outclk\,
	datain => \inst|Add0~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	regout => \inst|count\(5));

-- Location: LCCOMB_X35_Y16_N20
\inst|Add0~12\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst|Add0~12_combout\ = (\inst|count\(6) & (\inst|Add0~11\ $ (GND))) # (!\inst|count\(6) & (!\inst|Add0~11\ & VCC))
-- \inst|Add0~13\ = CARRY((\inst|count\(6) & !\inst|Add0~11\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \inst|count\(6),
	datad => VCC,
	cin => \inst|Add0~11\,
	combout => \inst|Add0~12_combout\,
	cout => \inst|Add0~13\);

-- Location: LCCOMB_X35_Y16_N0
\inst|count~0\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst|count~0_combout\ = (\inst|Add0~12_combout\ & !\inst|Equal0~7_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \inst|Add0~12_combout\,
	datad => \inst|Equal0~7_combout\,
	combout => \inst|count~0_combout\);

-- Location: LCFF_X35_Y16_N1
\inst|count[6]\ : cycloneii_lcell_ff
PORT MAP (
	clk => \pin_name1~clkctrl_outclk\,
	datain => \inst|count~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	regout => \inst|count\(6));

-- Location: LCCOMB_X35_Y16_N22
\inst|Add0~14\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst|Add0~14_combout\ = (\inst|count\(7) & (!\inst|Add0~13\)) # (!\inst|count\(7) & ((\inst|Add0~13\) # (GND)))
-- \inst|Add0~15\ = CARRY((!\inst|Add0~13\) # (!\inst|count\(7)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \inst|count\(7),
	datad => VCC,
	cin => \inst|Add0~13\,
	combout => \inst|Add0~14_combout\,
	cout => \inst|Add0~15\);

-- Location: LCFF_X35_Y16_N23
\inst|count[7]\ : cycloneii_lcell_ff
PORT MAP (
	clk => \pin_name1~clkctrl_outclk\,
	datain => \inst|Add0~14_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	regout => \inst|count\(7));

-- Location: LCCOMB_X35_Y16_N26
\inst|Add0~18\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst|Add0~18_combout\ = (\inst|count\(9) & (!\inst|Add0~17\)) # (!\inst|count\(9) & ((\inst|Add0~17\) # (GND)))
-- \inst|Add0~19\ = CARRY((!\inst|Add0~17\) # (!\inst|count\(9)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \inst|count\(9),
	datad => VCC,
	cin => \inst|Add0~17\,
	combout => \inst|Add0~18_combout\,
	cout => \inst|Add0~19\);

-- Location: LCFF_X35_Y16_N27
\inst|count[9]\ : cycloneii_lcell_ff
PORT MAP (
	clk => \pin_name1~clkctrl_outclk\,
	datain => \inst|Add0~18_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	regout => \inst|count\(9));

-- Location: LCCOMB_X35_Y16_N28
\inst|Add0~20\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst|Add0~20_combout\ = (\inst|count\(10) & (\inst|Add0~19\ $ (GND))) # (!\inst|count\(10) & (!\inst|Add0~19\ & VCC))
-- \inst|Add0~21\ = CARRY((\inst|count\(10) & !\inst|Add0~19\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \inst|count\(10),
	datad => VCC,
	cin => \inst|Add0~19\,
	combout => \inst|Add0~20_combout\,
	cout => \inst|Add0~21\);

-- Location: LCFF_X35_Y16_N29
\inst|count[10]\ : cycloneii_lcell_ff
PORT MAP (
	clk => \pin_name1~clkctrl_outclk\,
	datain => \inst|Add0~20_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	regout => \inst|count\(10));

-- Location: LCCOMB_X35_Y16_N30
\inst|Add0~22\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst|Add0~22_combout\ = (\inst|count\(11) & (!\inst|Add0~21\)) # (!\inst|count\(11) & ((\inst|Add0~21\) # (GND)))
-- \inst|Add0~23\ = CARRY((!\inst|Add0~21\) # (!\inst|count\(11)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \inst|count\(11),
	datad => VCC,
	cin => \inst|Add0~21\,
	combout => \inst|Add0~22_combout\,
	cout => \inst|Add0~23\);

-- Location: LCCOMB_X35_Y15_N0
\inst|Add0~24\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst|Add0~24_combout\ = (\inst|count\(12) & (\inst|Add0~23\ $ (GND))) # (!\inst|count\(12) & (!\inst|Add0~23\ & VCC))
-- \inst|Add0~25\ = CARRY((\inst|count\(12) & !\inst|Add0~23\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \inst|count\(12),
	datad => VCC,
	cin => \inst|Add0~23\,
	combout => \inst|Add0~24_combout\,
	cout => \inst|Add0~25\);

-- Location: LCCOMB_X34_Y15_N18
\inst|count~3\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst|count~3_combout\ = (!\inst|Equal0~7_combout\ & \inst|Add0~24_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011000000110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \inst|Equal0~7_combout\,
	datac => \inst|Add0~24_combout\,
	combout => \inst|count~3_combout\);

-- Location: LCFF_X34_Y15_N19
\inst|count[12]\ : cycloneii_lcell_ff
PORT MAP (
	clk => \pin_name1~clkctrl_outclk\,
	datain => \inst|count~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	regout => \inst|count\(12));

-- Location: LCCOMB_X35_Y15_N2
\inst|Add0~26\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst|Add0~26_combout\ = (\inst|count\(13) & (!\inst|Add0~25\)) # (!\inst|count\(13) & ((\inst|Add0~25\) # (GND)))
-- \inst|Add0~27\ = CARRY((!\inst|Add0~25\) # (!\inst|count\(13)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \inst|count\(13),
	datad => VCC,
	cin => \inst|Add0~25\,
	combout => \inst|Add0~26_combout\,
	cout => \inst|Add0~27\);

-- Location: LCCOMB_X34_Y15_N28
\inst|count~4\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst|count~4_combout\ = (!\inst|Equal0~7_combout\ & \inst|Add0~26_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011000000110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \inst|Equal0~7_combout\,
	datac => \inst|Add0~26_combout\,
	combout => \inst|count~4_combout\);

-- Location: LCFF_X34_Y15_N29
\inst|count[13]\ : cycloneii_lcell_ff
PORT MAP (
	clk => \pin_name1~clkctrl_outclk\,
	datain => \inst|count~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	regout => \inst|count\(13));

-- Location: LCCOMB_X35_Y15_N4
\inst|Add0~28\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst|Add0~28_combout\ = (\inst|count\(14) & (\inst|Add0~27\ $ (GND))) # (!\inst|count\(14) & (!\inst|Add0~27\ & VCC))
-- \inst|Add0~29\ = CARRY((\inst|count\(14) & !\inst|Add0~27\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \inst|count\(14),
	datad => VCC,
	cin => \inst|Add0~27\,
	combout => \inst|Add0~28_combout\,
	cout => \inst|Add0~29\);

-- Location: LCCOMB_X34_Y15_N4
\inst|count~5\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst|count~5_combout\ = (!\inst|Equal0~7_combout\ & \inst|Add0~28_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \inst|Equal0~7_combout\,
	datad => \inst|Add0~28_combout\,
	combout => \inst|count~5_combout\);

-- Location: LCFF_X34_Y15_N5
\inst|count[14]\ : cycloneii_lcell_ff
PORT MAP (
	clk => \pin_name1~clkctrl_outclk\,
	datain => \inst|count~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	regout => \inst|count\(14));

-- Location: LCCOMB_X35_Y15_N8
\inst|Add0~32\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst|Add0~32_combout\ = (\inst|count\(16) & (\inst|Add0~31\ $ (GND))) # (!\inst|count\(16) & (!\inst|Add0~31\ & VCC))
-- \inst|Add0~33\ = CARRY((\inst|count\(16) & !\inst|Add0~31\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \inst|count\(16),
	datad => VCC,
	cin => \inst|Add0~31\,
	combout => \inst|Add0~32_combout\,
	cout => \inst|Add0~33\);

-- Location: LCCOMB_X35_Y15_N10
\inst|Add0~34\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst|Add0~34_combout\ = (\inst|count\(17) & (!\inst|Add0~33\)) # (!\inst|count\(17) & ((\inst|Add0~33\) # (GND)))
-- \inst|Add0~35\ = CARRY((!\inst|Add0~33\) # (!\inst|count\(17)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \inst|count\(17),
	datad => VCC,
	cin => \inst|Add0~33\,
	combout => \inst|Add0~34_combout\,
	cout => \inst|Add0~35\);

-- Location: LCCOMB_X35_Y15_N12
\inst|Add0~36\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst|Add0~36_combout\ = (\inst|count\(18) & (\inst|Add0~35\ $ (GND))) # (!\inst|count\(18) & (!\inst|Add0~35\ & VCC))
-- \inst|Add0~37\ = CARRY((\inst|count\(18) & !\inst|Add0~35\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \inst|count\(18),
	datad => VCC,
	cin => \inst|Add0~35\,
	combout => \inst|Add0~36_combout\,
	cout => \inst|Add0~37\);

-- Location: LCCOMB_X34_Y15_N14
\inst|count~7\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst|count~7_combout\ = (!\inst|Equal0~7_combout\ & \inst|Add0~36_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011000000110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \inst|Equal0~7_combout\,
	datac => \inst|Add0~36_combout\,
	combout => \inst|count~7_combout\);

-- Location: LCFF_X34_Y15_N15
\inst|count[18]\ : cycloneii_lcell_ff
PORT MAP (
	clk => \pin_name1~clkctrl_outclk\,
	datain => \inst|count~7_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	regout => \inst|count\(18));

-- Location: LCFF_X35_Y15_N11
\inst|count[17]\ : cycloneii_lcell_ff
PORT MAP (
	clk => \pin_name1~clkctrl_outclk\,
	datain => \inst|Add0~34_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	regout => \inst|count\(17));

-- Location: LCCOMB_X34_Y15_N30
\inst|count~6\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst|count~6_combout\ = (!\inst|Equal0~7_combout\ & \inst|Add0~32_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011000000110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \inst|Equal0~7_combout\,
	datac => \inst|Add0~32_combout\,
	combout => \inst|count~6_combout\);

-- Location: LCFF_X34_Y15_N31
\inst|count[16]\ : cycloneii_lcell_ff
PORT MAP (
	clk => \pin_name1~clkctrl_outclk\,
	datain => \inst|count~6_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	regout => \inst|count\(16));

-- Location: LCCOMB_X34_Y15_N22
\inst|Equal0~5\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst|Equal0~5_combout\ = (\inst|count\(19) & (\inst|count\(18) & (!\inst|count\(17) & \inst|count\(16))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000100000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \inst|count\(19),
	datab => \inst|count\(18),
	datac => \inst|count\(17),
	datad => \inst|count\(16),
	combout => \inst|Equal0~5_combout\);

-- Location: LCCOMB_X35_Y15_N14
\inst|Add0~38\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst|Add0~38_combout\ = (\inst|count\(19) & (!\inst|Add0~37\)) # (!\inst|count\(19) & ((\inst|Add0~37\) # (GND)))
-- \inst|Add0~39\ = CARRY((!\inst|Add0~37\) # (!\inst|count\(19)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \inst|count\(19),
	datad => VCC,
	cin => \inst|Add0~37\,
	combout => \inst|Add0~38_combout\,
	cout => \inst|Add0~39\);

-- Location: LCCOMB_X34_Y15_N16
\inst|count~8\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst|count~8_combout\ = (!\inst|Equal0~7_combout\ & \inst|Add0~38_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011000000110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \inst|Equal0~7_combout\,
	datac => \inst|Add0~38_combout\,
	combout => \inst|count~8_combout\);

-- Location: LCFF_X34_Y15_N17
\inst|count[19]\ : cycloneii_lcell_ff
PORT MAP (
	clk => \pin_name1~clkctrl_outclk\,
	datain => \inst|count~8_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	regout => \inst|count\(19));

-- Location: LCCOMB_X35_Y15_N16
\inst|Add0~40\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst|Add0~40_combout\ = (\inst|count\(20) & (\inst|Add0~39\ $ (GND))) # (!\inst|count\(20) & (!\inst|Add0~39\ & VCC))
-- \inst|Add0~41\ = CARRY((\inst|count\(20) & !\inst|Add0~39\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \inst|count\(20),
	datad => VCC,
	cin => \inst|Add0~39\,
	combout => \inst|Add0~40_combout\,
	cout => \inst|Add0~41\);

-- Location: LCCOMB_X34_Y15_N6
\inst|count~10\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst|count~10_combout\ = (!\inst|Equal0~7_combout\ & \inst|Add0~40_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011000000110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \inst|Equal0~7_combout\,
	datac => \inst|Add0~40_combout\,
	combout => \inst|count~10_combout\);

-- Location: LCFF_X34_Y15_N7
\inst|count[20]\ : cycloneii_lcell_ff
PORT MAP (
	clk => \pin_name1~clkctrl_outclk\,
	datain => \inst|count~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	regout => \inst|count\(20));

-- Location: LCCOMB_X35_Y15_N18
\inst|Add0~42\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst|Add0~42_combout\ = (\inst|count\(21) & (!\inst|Add0~41\)) # (!\inst|count\(21) & ((\inst|Add0~41\) # (GND)))
-- \inst|Add0~43\ = CARRY((!\inst|Add0~41\) # (!\inst|count\(21)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \inst|count\(21),
	datad => VCC,
	cin => \inst|Add0~41\,
	combout => \inst|Add0~42_combout\,
	cout => \inst|Add0~43\);

-- Location: LCCOMB_X35_Y15_N28
\inst|count~11\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst|count~11_combout\ = (!\inst|Equal0~7_combout\ & \inst|Add0~42_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \inst|Equal0~7_combout\,
	datad => \inst|Add0~42_combout\,
	combout => \inst|count~11_combout\);

-- Location: LCFF_X35_Y15_N29
\inst|count[21]\ : cycloneii_lcell_ff
PORT MAP (
	clk => \pin_name1~clkctrl_outclk\,
	datain => \inst|count~11_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	regout => \inst|count\(21));

-- Location: LCCOMB_X35_Y15_N20
\inst|Add0~44\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst|Add0~44_combout\ = (\inst|count\(22) & (\inst|Add0~43\ $ (GND))) # (!\inst|count\(22) & (!\inst|Add0~43\ & VCC))
-- \inst|Add0~45\ = CARRY((\inst|count\(22) & !\inst|Add0~43\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \inst|count\(22),
	datad => VCC,
	cin => \inst|Add0~43\,
	combout => \inst|Add0~44_combout\,
	cout => \inst|Add0~45\);

-- Location: LCCOMB_X35_Y15_N30
\inst|count~12\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst|count~12_combout\ = (\inst|Add0~44_combout\ & !\inst|Equal0~7_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \inst|Add0~44_combout\,
	datad => \inst|Equal0~7_combout\,
	combout => \inst|count~12_combout\);

-- Location: LCFF_X35_Y15_N31
\inst|count[22]\ : cycloneii_lcell_ff
PORT MAP (
	clk => \pin_name1~clkctrl_outclk\,
	datain => \inst|count~12_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	regout => \inst|count\(22));

-- Location: LCFF_X35_Y15_N23
\inst|count[23]\ : cycloneii_lcell_ff
PORT MAP (
	clk => \pin_name1~clkctrl_outclk\,
	datain => \inst|Add0~46_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	regout => \inst|count\(23));

-- Location: LCCOMB_X34_Y15_N24
\inst|Equal0~6\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst|Equal0~6_combout\ = (\inst|count\(20) & (\inst|count\(21) & (\inst|count\(22) & !\inst|count\(23))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000010000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \inst|count\(20),
	datab => \inst|count\(21),
	datac => \inst|count\(22),
	datad => \inst|count\(23),
	combout => \inst|Equal0~6_combout\);

-- Location: LCFF_X35_Y16_N13
\inst|count[2]\ : cycloneii_lcell_ff
PORT MAP (
	clk => \pin_name1~clkctrl_outclk\,
	datain => \inst|Add0~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	regout => \inst|count\(2));

-- Location: LCCOMB_X35_Y16_N6
\inst|Equal0~1\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst|Equal0~1_combout\ = (!\inst|count\(1) & (!\inst|count\(0) & (!\inst|count\(3) & !\inst|count\(2))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \inst|count\(1),
	datab => \inst|count\(0),
	datac => \inst|count\(3),
	datad => \inst|count\(2),
	combout => \inst|Equal0~1_combout\);

-- Location: LCCOMB_X34_Y15_N0
\inst|count~2\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst|count~2_combout\ = (!\inst|Equal0~7_combout\ & \inst|Add0~22_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \inst|Equal0~7_combout\,
	datad => \inst|Add0~22_combout\,
	combout => \inst|count~2_combout\);

-- Location: LCFF_X34_Y15_N1
\inst|count[11]\ : cycloneii_lcell_ff
PORT MAP (
	clk => \pin_name1~clkctrl_outclk\,
	datain => \inst|count~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	regout => \inst|count\(11));

-- Location: LCCOMB_X34_Y15_N20
\inst|Equal0~2\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst|Equal0~2_combout\ = (!\inst|count\(8) & (\inst|count\(11) & (!\inst|count\(9) & !\inst|count\(10))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \inst|count\(8),
	datab => \inst|count\(11),
	datac => \inst|count\(9),
	datad => \inst|count\(10),
	combout => \inst|Equal0~2_combout\);

-- Location: LCCOMB_X35_Y16_N2
\inst|Equal0~0\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst|Equal0~0_combout\ = (!\inst|count\(4) & (!\inst|count\(5) & (!\inst|count\(7) & \inst|count\(6))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \inst|count\(4),
	datab => \inst|count\(5),
	datac => \inst|count\(7),
	datad => \inst|count\(6),
	combout => \inst|Equal0~0_combout\);

-- Location: LCCOMB_X34_Y15_N26
\inst|Equal0~4\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst|Equal0~4_combout\ = (\inst|Equal0~3_combout\ & (\inst|Equal0~1_combout\ & (\inst|Equal0~2_combout\ & \inst|Equal0~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \inst|Equal0~3_combout\,
	datab => \inst|Equal0~1_combout\,
	datac => \inst|Equal0~2_combout\,
	datad => \inst|Equal0~0_combout\,
	combout => \inst|Equal0~4_combout\);

-- Location: LCCOMB_X34_Y15_N8
\inst|Equal0~7\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst|Equal0~7_combout\ = (\inst|count\(24) & (\inst|Equal0~5_combout\ & (\inst|Equal0~6_combout\ & \inst|Equal0~4_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \inst|count\(24),
	datab => \inst|Equal0~5_combout\,
	datac => \inst|Equal0~6_combout\,
	datad => \inst|Equal0~4_combout\,
	combout => \inst|Equal0~7_combout\);

-- Location: LCCOMB_X34_Y15_N12
\inst|y_out~0\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst|y_out~0_combout\ = \inst|Equal0~7_combout\ $ (\inst|y_out~regout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \inst|Equal0~7_combout\,
	datac => \inst|y_out~regout\,
	combout => \inst|y_out~0_combout\);

-- Location: LCFF_X34_Y15_N13
\inst|y_out\ : cycloneii_lcell_ff
PORT MAP (
	clk => \pin_name1~clkctrl_outclk\,
	datain => \inst|y_out~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	regout => \inst|y_out~regout\);

-- Location: CLKCTRL_G13
\inst|y_out~clkctrl\ : cycloneii_clkctrl
-- pragma translate_off
GENERIC MAP (
	clock_type => "global clock",
	ena_register_mode => "none")
-- pragma translate_on
PORT MAP (
	inclk => \inst|y_out~clkctrl_INCLK_bus\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	outclk => \inst|y_out~clkctrl_outclk\);

-- Location: LCCOMB_X31_Y12_N22
\inst2|i[0]~3\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst2|i[0]~3_combout\ = !\inst2|i\(0)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \inst2|i\(0),
	combout => \inst2|i[0]~3_combout\);

-- Location: LCCOMB_X30_Y13_N8
\inst2|Add1~0\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst2|Add1~0_combout\ = \inst2|div\(0) $ (VCC)
-- \inst2|Add1~1\ = CARRY(\inst2|div\(0))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001111001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \inst2|div\(0),
	datad => VCC,
	combout => \inst2|Add1~0_combout\,
	cout => \inst2|Add1~1\);

-- Location: LCCOMB_X30_Y13_N0
\inst2|div~0\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst2|div~0_combout\ = (\inst2|Add1~0_combout\ & !\inst2|Equal0~7_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \inst2|Add1~0_combout\,
	datad => \inst2|Equal0~7_combout\,
	combout => \inst2|div~0_combout\);

-- Location: LCFF_X30_Y13_N1
\inst2|div[0]\ : cycloneii_lcell_ff
PORT MAP (
	clk => \inst|y_out~clkctrl_outclk\,
	datain => \inst2|div~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	regout => \inst2|div\(0));

-- Location: LCCOMB_X30_Y13_N12
\inst2|Add1~4\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst2|Add1~4_combout\ = (\inst2|div\(2) & (\inst2|Add1~3\ $ (GND))) # (!\inst2|div\(2) & (!\inst2|Add1~3\ & VCC))
-- \inst2|Add1~5\ = CARRY((\inst2|div\(2) & !\inst2|Add1~3\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \inst2|div\(2),
	datad => VCC,
	cin => \inst2|Add1~3\,
	combout => \inst2|Add1~4_combout\,
	cout => \inst2|Add1~5\);

-- Location: LCCOMB_X30_Y13_N14
\inst2|Add1~6\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst2|Add1~6_combout\ = (\inst2|div\(3) & (!\inst2|Add1~5\)) # (!\inst2|div\(3) & ((\inst2|Add1~5\) # (GND)))
-- \inst2|Add1~7\ = CARRY((!\inst2|Add1~5\) # (!\inst2|div\(3)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \inst2|div\(3),
	datad => VCC,
	cin => \inst2|Add1~5\,
	combout => \inst2|Add1~6_combout\,
	cout => \inst2|Add1~7\);

-- Location: LCFF_X30_Y13_N15
\inst2|div[3]\ : cycloneii_lcell_ff
PORT MAP (
	clk => \inst|y_out~clkctrl_outclk\,
	datain => \inst2|Add1~6_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	regout => \inst2|div\(3));

-- Location: LCCOMB_X30_Y13_N16
\inst2|Add1~8\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst2|Add1~8_combout\ = (\inst2|div\(4) & (\inst2|Add1~7\ $ (GND))) # (!\inst2|div\(4) & (!\inst2|Add1~7\ & VCC))
-- \inst2|Add1~9\ = CARRY((\inst2|div\(4) & !\inst2|Add1~7\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \inst2|div\(4),
	datad => VCC,
	cin => \inst2|Add1~7\,
	combout => \inst2|Add1~8_combout\,
	cout => \inst2|Add1~9\);

-- Location: LCCOMB_X30_Y13_N18
\inst2|Add1~10\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst2|Add1~10_combout\ = (\inst2|div\(5) & (!\inst2|Add1~9\)) # (!\inst2|div\(5) & ((\inst2|Add1~9\) # (GND)))
-- \inst2|Add1~11\ = CARRY((!\inst2|Add1~9\) # (!\inst2|div\(5)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \inst2|div\(5),
	datad => VCC,
	cin => \inst2|Add1~9\,
	combout => \inst2|Add1~10_combout\,
	cout => \inst2|Add1~11\);

-- Location: LCFF_X30_Y13_N19
\inst2|div[5]\ : cycloneii_lcell_ff
PORT MAP (
	clk => \inst|y_out~clkctrl_outclk\,
	datain => \inst2|Add1~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	regout => \inst2|div\(5));

-- Location: LCCOMB_X30_Y13_N20
\inst2|Add1~12\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst2|Add1~12_combout\ = (\inst2|div\(6) & (\inst2|Add1~11\ $ (GND))) # (!\inst2|div\(6) & (!\inst2|Add1~11\ & VCC))
-- \inst2|Add1~13\ = CARRY((\inst2|div\(6) & !\inst2|Add1~11\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \inst2|div\(6),
	datad => VCC,
	cin => \inst2|Add1~11\,
	combout => \inst2|Add1~12_combout\,
	cout => \inst2|Add1~13\);

-- Location: LCCOMB_X31_Y13_N12
\inst2|div~1\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst2|div~1_combout\ = (\inst2|Add1~12_combout\ & !\inst2|Equal0~7_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \inst2|Add1~12_combout\,
	datad => \inst2|Equal0~7_combout\,
	combout => \inst2|div~1_combout\);

-- Location: LCFF_X31_Y13_N13
\inst2|div[6]\ : cycloneii_lcell_ff
PORT MAP (
	clk => \inst|y_out~clkctrl_outclk\,
	datain => \inst2|div~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	regout => \inst2|div\(6));

-- Location: LCCOMB_X30_Y13_N22
\inst2|Add1~14\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst2|Add1~14_combout\ = (\inst2|div\(7) & (!\inst2|Add1~13\)) # (!\inst2|div\(7) & ((\inst2|Add1~13\) # (GND)))
-- \inst2|Add1~15\ = CARRY((!\inst2|Add1~13\) # (!\inst2|div\(7)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \inst2|div\(7),
	datad => VCC,
	cin => \inst2|Add1~13\,
	combout => \inst2|Add1~14_combout\,
	cout => \inst2|Add1~15\);

-- Location: LCFF_X30_Y13_N23
\inst2|div[7]\ : cycloneii_lcell_ff
PORT MAP (
	clk => \inst|y_out~clkctrl_outclk\,
	datain => \inst2|Add1~14_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	regout => \inst2|div\(7));

-- Location: LCCOMB_X30_Y13_N26
\inst2|Add1~18\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst2|Add1~18_combout\ = (\inst2|div\(9) & (!\inst2|Add1~17\)) # (!\inst2|div\(9) & ((\inst2|Add1~17\) # (GND)))
-- \inst2|Add1~19\ = CARRY((!\inst2|Add1~17\) # (!\inst2|div\(9)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \inst2|div\(9),
	datad => VCC,
	cin => \inst2|Add1~17\,
	combout => \inst2|Add1~18_combout\,
	cout => \inst2|Add1~19\);

-- Location: LCFF_X30_Y13_N27
\inst2|div[9]\ : cycloneii_lcell_ff
PORT MAP (
	clk => \inst|y_out~clkctrl_outclk\,
	datain => \inst2|Add1~18_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	regout => \inst2|div\(9));

-- Location: LCCOMB_X30_Y13_N28
\inst2|Add1~20\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst2|Add1~20_combout\ = (\inst2|div\(10) & (\inst2|Add1~19\ $ (GND))) # (!\inst2|div\(10) & (!\inst2|Add1~19\ & VCC))
-- \inst2|Add1~21\ = CARRY((\inst2|div\(10) & !\inst2|Add1~19\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \inst2|div\(10),
	datad => VCC,
	cin => \inst2|Add1~19\,
	combout => \inst2|Add1~20_combout\,
	cout => \inst2|Add1~21\);

-- Location: LCFF_X30_Y13_N29
\inst2|div[10]\ : cycloneii_lcell_ff
PORT MAP (
	clk => \inst|y_out~clkctrl_outclk\,
	datain => \inst2|Add1~20_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	regout => \inst2|div\(10));

-- Location: LCCOMB_X30_Y13_N30
\inst2|Add1~22\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst2|Add1~22_combout\ = (\inst2|div\(11) & (!\inst2|Add1~21\)) # (!\inst2|div\(11) & ((\inst2|Add1~21\) # (GND)))
-- \inst2|Add1~23\ = CARRY((!\inst2|Add1~21\) # (!\inst2|div\(11)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \inst2|div\(11),
	datad => VCC,
	cin => \inst2|Add1~21\,
	combout => \inst2|Add1~22_combout\,
	cout => \inst2|Add1~23\);

-- Location: LCCOMB_X30_Y13_N4
\inst2|div~2\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst2|div~2_combout\ = (\inst2|Add1~22_combout\ & !\inst2|Equal0~7_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \inst2|Add1~22_combout\,
	datad => \inst2|Equal0~7_combout\,
	combout => \inst2|div~2_combout\);

-- Location: LCFF_X30_Y13_N5
\inst2|div[11]\ : cycloneii_lcell_ff
PORT MAP (
	clk => \inst|y_out~clkctrl_outclk\,
	datain => \inst2|div~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	regout => \inst2|div\(11));

-- Location: LCCOMB_X30_Y12_N0
\inst2|Add1~24\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst2|Add1~24_combout\ = (\inst2|div\(12) & (\inst2|Add1~23\ $ (GND))) # (!\inst2|div\(12) & (!\inst2|Add1~23\ & VCC))
-- \inst2|Add1~25\ = CARRY((\inst2|div\(12) & !\inst2|Add1~23\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \inst2|div\(12),
	datad => VCC,
	cin => \inst2|Add1~23\,
	combout => \inst2|Add1~24_combout\,
	cout => \inst2|Add1~25\);

-- Location: LCCOMB_X31_Y12_N0
\inst2|div~3\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst2|div~3_combout\ = (\inst2|Add1~24_combout\ & !\inst2|Equal0~7_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \inst2|Add1~24_combout\,
	datad => \inst2|Equal0~7_combout\,
	combout => \inst2|div~3_combout\);

-- Location: LCFF_X31_Y12_N1
\inst2|div[12]\ : cycloneii_lcell_ff
PORT MAP (
	clk => \inst|y_out~clkctrl_outclk\,
	datain => \inst2|div~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	regout => \inst2|div\(12));

-- Location: LCCOMB_X30_Y12_N2
\inst2|Add1~26\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst2|Add1~26_combout\ = (\inst2|div\(13) & (!\inst2|Add1~25\)) # (!\inst2|div\(13) & ((\inst2|Add1~25\) # (GND)))
-- \inst2|Add1~27\ = CARRY((!\inst2|Add1~25\) # (!\inst2|div\(13)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \inst2|div\(13),
	datad => VCC,
	cin => \inst2|Add1~25\,
	combout => \inst2|Add1~26_combout\,
	cout => \inst2|Add1~27\);

-- Location: LCCOMB_X31_Y12_N14
\inst2|div~4\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst2|div~4_combout\ = (!\inst2|Equal0~7_combout\ & \inst2|Add1~26_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \inst2|Equal0~7_combout\,
	datad => \inst2|Add1~26_combout\,
	combout => \inst2|div~4_combout\);

-- Location: LCFF_X31_Y12_N15
\inst2|div[13]\ : cycloneii_lcell_ff
PORT MAP (
	clk => \inst|y_out~clkctrl_outclk\,
	datain => \inst2|div~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	regout => \inst2|div\(13));

-- Location: LCCOMB_X30_Y12_N4
\inst2|Add1~28\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst2|Add1~28_combout\ = (\inst2|div\(14) & (\inst2|Add1~27\ $ (GND))) # (!\inst2|div\(14) & (!\inst2|Add1~27\ & VCC))
-- \inst2|Add1~29\ = CARRY((\inst2|div\(14) & !\inst2|Add1~27\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \inst2|div\(14),
	datad => VCC,
	cin => \inst2|Add1~27\,
	combout => \inst2|Add1~28_combout\,
	cout => \inst2|Add1~29\);

-- Location: LCCOMB_X31_Y12_N24
\inst2|div~5\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst2|div~5_combout\ = (\inst2|Add1~28_combout\ & !\inst2|Equal0~7_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \inst2|Add1~28_combout\,
	datad => \inst2|Equal0~7_combout\,
	combout => \inst2|div~5_combout\);

-- Location: LCFF_X31_Y12_N25
\inst2|div[14]\ : cycloneii_lcell_ff
PORT MAP (
	clk => \inst|y_out~clkctrl_outclk\,
	datain => \inst2|div~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	regout => \inst2|div\(14));

-- Location: LCCOMB_X30_Y12_N8
\inst2|Add1~32\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst2|Add1~32_combout\ = (\inst2|div\(16) & (\inst2|Add1~31\ $ (GND))) # (!\inst2|div\(16) & (!\inst2|Add1~31\ & VCC))
-- \inst2|Add1~33\ = CARRY((\inst2|div\(16) & !\inst2|Add1~31\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \inst2|div\(16),
	datad => VCC,
	cin => \inst2|Add1~31\,
	combout => \inst2|Add1~32_combout\,
	cout => \inst2|Add1~33\);

-- Location: LCCOMB_X31_Y12_N30
\inst2|div~6\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst2|div~6_combout\ = (!\inst2|Equal0~7_combout\ & \inst2|Add1~32_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \inst2|Equal0~7_combout\,
	datad => \inst2|Add1~32_combout\,
	combout => \inst2|div~6_combout\);

-- Location: LCFF_X31_Y12_N31
\inst2|div[16]\ : cycloneii_lcell_ff
PORT MAP (
	clk => \inst|y_out~clkctrl_outclk\,
	datain => \inst2|div~6_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	regout => \inst2|div\(16));

-- Location: LCCOMB_X30_Y12_N12
\inst2|Add1~36\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst2|Add1~36_combout\ = (\inst2|div\(18) & (\inst2|Add1~35\ $ (GND))) # (!\inst2|div\(18) & (!\inst2|Add1~35\ & VCC))
-- \inst2|Add1~37\ = CARRY((\inst2|div\(18) & !\inst2|Add1~35\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \inst2|div\(18),
	datad => VCC,
	cin => \inst2|Add1~35\,
	combout => \inst2|Add1~36_combout\,
	cout => \inst2|Add1~37\);

-- Location: LCCOMB_X31_Y12_N8
\inst2|div~7\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst2|div~7_combout\ = (!\inst2|Equal0~7_combout\ & \inst2|Add1~36_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \inst2|Equal0~7_combout\,
	datad => \inst2|Add1~36_combout\,
	combout => \inst2|div~7_combout\);

-- Location: LCFF_X31_Y12_N9
\inst2|div[18]\ : cycloneii_lcell_ff
PORT MAP (
	clk => \inst|y_out~clkctrl_outclk\,
	datain => \inst2|div~7_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	regout => \inst2|div\(18));

-- Location: LCCOMB_X30_Y12_N14
\inst2|Add1~38\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst2|Add1~38_combout\ = (\inst2|div\(19) & (!\inst2|Add1~37\)) # (!\inst2|div\(19) & ((\inst2|Add1~37\) # (GND)))
-- \inst2|Add1~39\ = CARRY((!\inst2|Add1~37\) # (!\inst2|div\(19)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \inst2|div\(19),
	datad => VCC,
	cin => \inst2|Add1~37\,
	combout => \inst2|Add1~38_combout\,
	cout => \inst2|Add1~39\);

-- Location: LCCOMB_X31_Y12_N18
\inst2|div~8\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst2|div~8_combout\ = (!\inst2|Equal0~7_combout\ & \inst2|Add1~38_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \inst2|Equal0~7_combout\,
	datad => \inst2|Add1~38_combout\,
	combout => \inst2|div~8_combout\);

-- Location: LCFF_X31_Y12_N19
\inst2|div[19]\ : cycloneii_lcell_ff
PORT MAP (
	clk => \inst|y_out~clkctrl_outclk\,
	datain => \inst2|div~8_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	regout => \inst2|div\(19));

-- Location: LCCOMB_X30_Y12_N16
\inst2|Add1~40\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst2|Add1~40_combout\ = (\inst2|div\(20) & (\inst2|Add1~39\ $ (GND))) # (!\inst2|div\(20) & (!\inst2|Add1~39\ & VCC))
-- \inst2|Add1~41\ = CARRY((\inst2|div\(20) & !\inst2|Add1~39\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \inst2|div\(20),
	datad => VCC,
	cin => \inst2|Add1~39\,
	combout => \inst2|Add1~40_combout\,
	cout => \inst2|Add1~41\);

-- Location: LCCOMB_X31_Y12_N10
\inst2|div~10\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst2|div~10_combout\ = (!\inst2|Equal0~7_combout\ & \inst2|Add1~40_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \inst2|Equal0~7_combout\,
	datad => \inst2|Add1~40_combout\,
	combout => \inst2|div~10_combout\);

-- Location: LCFF_X31_Y12_N11
\inst2|div[20]\ : cycloneii_lcell_ff
PORT MAP (
	clk => \inst|y_out~clkctrl_outclk\,
	datain => \inst2|div~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	regout => \inst2|div\(20));

-- Location: LCCOMB_X30_Y12_N18
\inst2|Add1~42\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst2|Add1~42_combout\ = (\inst2|div\(21) & (!\inst2|Add1~41\)) # (!\inst2|div\(21) & ((\inst2|Add1~41\) # (GND)))
-- \inst2|Add1~43\ = CARRY((!\inst2|Add1~41\) # (!\inst2|div\(21)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \inst2|div\(21),
	datad => VCC,
	cin => \inst2|Add1~41\,
	combout => \inst2|Add1~42_combout\,
	cout => \inst2|Add1~43\);

-- Location: LCCOMB_X30_Y12_N28
\inst2|div~11\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst2|div~11_combout\ = (!\inst2|Equal0~7_combout\ & \inst2|Add1~42_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \inst2|Equal0~7_combout\,
	datad => \inst2|Add1~42_combout\,
	combout => \inst2|div~11_combout\);

-- Location: LCFF_X30_Y12_N29
\inst2|div[21]\ : cycloneii_lcell_ff
PORT MAP (
	clk => \inst|y_out~clkctrl_outclk\,
	datain => \inst2|div~11_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	regout => \inst2|div\(21));

-- Location: LCCOMB_X30_Y12_N20
\inst2|Add1~44\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst2|Add1~44_combout\ = (\inst2|div\(22) & (\inst2|Add1~43\ $ (GND))) # (!\inst2|div\(22) & (!\inst2|Add1~43\ & VCC))
-- \inst2|Add1~45\ = CARRY((\inst2|div\(22) & !\inst2|Add1~43\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \inst2|div\(22),
	datad => VCC,
	cin => \inst2|Add1~43\,
	combout => \inst2|Add1~44_combout\,
	cout => \inst2|Add1~45\);

-- Location: LCCOMB_X30_Y12_N26
\inst2|div~12\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst2|div~12_combout\ = (\inst2|Add1~44_combout\ & !\inst2|Equal0~7_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \inst2|Add1~44_combout\,
	datad => \inst2|Equal0~7_combout\,
	combout => \inst2|div~12_combout\);

-- Location: LCFF_X30_Y12_N27
\inst2|div[22]\ : cycloneii_lcell_ff
PORT MAP (
	clk => \inst|y_out~clkctrl_outclk\,
	datain => \inst2|div~12_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	regout => \inst2|div\(22));

-- Location: LCCOMB_X30_Y12_N22
\inst2|Add1~46\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst2|Add1~46_combout\ = (\inst2|div\(23) & (!\inst2|Add1~45\)) # (!\inst2|div\(23) & ((\inst2|Add1~45\) # (GND)))
-- \inst2|Add1~47\ = CARRY((!\inst2|Add1~45\) # (!\inst2|div\(23)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \inst2|div\(23),
	datad => VCC,
	cin => \inst2|Add1~45\,
	combout => \inst2|Add1~46_combout\,
	cout => \inst2|Add1~47\);

-- Location: LCFF_X30_Y12_N23
\inst2|div[23]\ : cycloneii_lcell_ff
PORT MAP (
	clk => \inst|y_out~clkctrl_outclk\,
	datain => \inst2|Add1~46_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	regout => \inst2|div\(23));

-- Location: LCCOMB_X31_Y12_N4
\inst2|Equal0~6\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst2|Equal0~6_combout\ = (\inst2|div\(20) & (\inst2|div\(22) & (\inst2|div\(21) & !\inst2|div\(23))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000010000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \inst2|div\(20),
	datab => \inst2|div\(22),
	datac => \inst2|div\(21),
	datad => \inst2|div\(23),
	combout => \inst2|Equal0~6_combout\);

-- Location: LCCOMB_X30_Y12_N24
\inst2|Add1~48\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst2|Add1~48_combout\ = \inst2|Add1~47\ $ (!\inst2|div\(24))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000001111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datad => \inst2|div\(24),
	cin => \inst2|Add1~47\,
	combout => \inst2|Add1~48_combout\);

-- Location: LCCOMB_X30_Y12_N30
\inst2|div~9\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst2|div~9_combout\ = (\inst2|Add1~48_combout\ & !\inst2|Equal0~7_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \inst2|Add1~48_combout\,
	datad => \inst2|Equal0~7_combout\,
	combout => \inst2|div~9_combout\);

-- Location: LCFF_X30_Y12_N31
\inst2|div[24]\ : cycloneii_lcell_ff
PORT MAP (
	clk => \inst|y_out~clkctrl_outclk\,
	datain => \inst2|div~9_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	regout => \inst2|div\(24));

-- Location: LCFF_X30_Y13_N13
\inst2|div[2]\ : cycloneii_lcell_ff
PORT MAP (
	clk => \inst|y_out~clkctrl_outclk\,
	datain => \inst2|Add1~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	regout => \inst2|div\(2));

-- Location: LCCOMB_X30_Y13_N2
\inst2|Equal0~0\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst2|Equal0~0_combout\ = (!\inst2|div\(1) & (!\inst2|div\(0) & (!\inst2|div\(3) & !\inst2|div\(2))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \inst2|div\(1),
	datab => \inst2|div\(0),
	datac => \inst2|div\(3),
	datad => \inst2|div\(2),
	combout => \inst2|Equal0~0_combout\);

-- Location: LCCOMB_X30_Y13_N6
\inst2|Equal0~2\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst2|Equal0~2_combout\ = (!\inst2|div\(8) & (!\inst2|div\(9) & (\inst2|div\(11) & !\inst2|div\(10))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \inst2|div\(8),
	datab => \inst2|div\(9),
	datac => \inst2|div\(11),
	datad => \inst2|div\(10),
	combout => \inst2|Equal0~2_combout\);

-- Location: LCFF_X30_Y13_N17
\inst2|div[4]\ : cycloneii_lcell_ff
PORT MAP (
	clk => \inst|y_out~clkctrl_outclk\,
	datain => \inst2|Add1~8_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	regout => \inst2|div\(4));

-- Location: LCCOMB_X31_Y13_N18
\inst2|Equal0~1\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst2|Equal0~1_combout\ = (\inst2|div\(6) & (!\inst2|div\(5) & (!\inst2|div\(4) & !\inst2|div\(7))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \inst2|div\(6),
	datab => \inst2|div\(5),
	datac => \inst2|div\(4),
	datad => \inst2|div\(7),
	combout => \inst2|Equal0~1_combout\);

-- Location: LCCOMB_X31_Y12_N28
\inst2|Equal0~4\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst2|Equal0~4_combout\ = (\inst2|Equal0~3_combout\ & (\inst2|Equal0~0_combout\ & (\inst2|Equal0~2_combout\ & \inst2|Equal0~1_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \inst2|Equal0~3_combout\,
	datab => \inst2|Equal0~0_combout\,
	datac => \inst2|Equal0~2_combout\,
	datad => \inst2|Equal0~1_combout\,
	combout => \inst2|Equal0~4_combout\);

-- Location: LCCOMB_X31_Y12_N2
\inst2|Equal0~7\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst2|Equal0~7_combout\ = (\inst2|Equal0~5_combout\ & (\inst2|Equal0~6_combout\ & (\inst2|div\(24) & \inst2|Equal0~4_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \inst2|Equal0~5_combout\,
	datab => \inst2|Equal0~6_combout\,
	datac => \inst2|div\(24),
	datad => \inst2|Equal0~4_combout\,
	combout => \inst2|Equal0~7_combout\);

-- Location: LCFF_X31_Y12_N23
\inst2|i[0]\ : cycloneii_lcell_ff
PORT MAP (
	clk => \inst|y_out~clkctrl_outclk\,
	datain => \inst2|i[0]~3_combout\,
	ena => \inst2|Equal0~7_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	regout => \inst2|i\(0));

-- Location: LCCOMB_X31_Y12_N26
\inst2|i[2]~1\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst2|i[2]~1_combout\ = \inst2|i\(2) $ (((\inst2|i\(1) & (\inst2|i\(0) & \inst2|Equal0~7_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111100011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \inst2|i\(1),
	datab => \inst2|i\(0),
	datac => \inst2|i\(2),
	datad => \inst2|Equal0~7_combout\,
	combout => \inst2|i[2]~1_combout\);

-- Location: LCFF_X31_Y12_N27
\inst2|i[2]\ : cycloneii_lcell_ff
PORT MAP (
	clk => \inst|y_out~clkctrl_outclk\,
	datain => \inst2|i[2]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	regout => \inst2|i\(2));

-- Location: LCCOMB_X31_Y12_N16
\inst2|i~0\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst2|i~0_combout\ = (\inst2|i\(1) & (\inst2|i\(3) $ (((\inst2|i\(2) & \inst2|i\(0)))))) # (!\inst2|i\(1) & (\inst2|i\(3) & ((\inst2|i\(2)) # (!\inst2|i\(0)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \inst2|i\(1),
	datab => \inst2|i\(2),
	datac => \inst2|i\(3),
	datad => \inst2|i\(0),
	combout => \inst2|i~0_combout\);

-- Location: LCFF_X31_Y12_N17
\inst2|i[3]\ : cycloneii_lcell_ff
PORT MAP (
	clk => \inst|y_out~clkctrl_outclk\,
	datain => \inst2|i~0_combout\,
	ena => \inst2|Equal0~7_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	regout => \inst2|i\(3));

-- Location: LCCOMB_X31_Y12_N20
\inst2|i~2\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst2|i~2_combout\ = (\inst2|i\(1) & (((!\inst2|i\(0))))) # (!\inst2|i\(1) & (\inst2|i\(0) & ((\inst2|i\(2)) # (!\inst2|i\(3)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000110111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \inst2|i\(3),
	datab => \inst2|i\(2),
	datac => \inst2|i\(1),
	datad => \inst2|i\(0),
	combout => \inst2|i~2_combout\);

-- Location: LCFF_X31_Y12_N21
\inst2|i[1]\ : cycloneii_lcell_ff
PORT MAP (
	clk => \inst|y_out~clkctrl_outclk\,
	datain => \inst2|i~2_combout\,
	ena => \inst2|Equal0~7_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	regout => \inst2|i\(1));

-- Location: PIN_AD15,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
\PIN_AE23~I\ : cycloneii_io
-- pragma translate_off
GENERIC MAP (
	input_async_reset => "none",
	input_power_up => "low",
	input_register_mode => "none",
	input_sync_reset => "none",
	oe_async_reset => "none",
	oe_power_up => "low",
	oe_register_mode => "none",
	oe_sync_reset => "none",
	operation_mode => "output",
	output_async_reset => "none",
	output_power_up => "low",
	output_register_mode => "none",
	output_sync_reset => "none")
-- pragma translate_on
PORT MAP (
	datain => \inst|y_out~regout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	devoe => ww_devoe,
	oe => VCC,
	padio => ww_PIN_AE23);

-- Location: PIN_AF13,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
\LED[3]~I\ : cycloneii_io
-- pragma translate_off
GENERIC MAP (
	input_async_reset => "none",
	input_power_up => "low",
	input_register_mode => "none",
	input_sync_reset => "none",
	oe_async_reset => "none",
	oe_power_up => "low",
	oe_register_mode => "none",
	oe_sync_reset => "none",
	operation_mode => "output",
	output_async_reset => "none",
	output_power_up => "low",
	output_register_mode => "none",
	output_sync_reset => "none")
-- pragma translate_on
PORT MAP (
	datain => \inst2|i\(3),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	devoe => ww_devoe,
	oe => VCC,
	padio => ww_LED(3));

-- Location: PIN_AE13,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
\LED[2]~I\ : cycloneii_io
-- pragma translate_off
GENERIC MAP (
	input_async_reset => "none",
	input_power_up => "low",
	input_register_mode => "none",
	input_sync_reset => "none",
	oe_async_reset => "none",
	oe_power_up => "low",
	oe_register_mode => "none",
	oe_sync_reset => "none",
	operation_mode => "output",
	output_async_reset => "none",
	output_power_up => "low",
	output_register_mode => "none",
	output_sync_reset => "none")
-- pragma translate_on
PORT MAP (
	datain => \inst2|i\(2),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	devoe => ww_devoe,
	oe => VCC,
	padio => ww_LED(2));

-- Location: PIN_AE12,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
\LED[1]~I\ : cycloneii_io
-- pragma translate_off
GENERIC MAP (
	input_async_reset => "none",
	input_power_up => "low",
	input_register_mode => "none",
	input_sync_reset => "none",
	oe_async_reset => "none",
	oe_power_up => "low",
	oe_register_mode => "none",
	oe_sync_reset => "none",
	operation_mode => "output",
	output_async_reset => "none",
	output_power_up => "low",
	output_register_mode => "none",
	output_sync_reset => "none")
-- pragma translate_on
PORT MAP (
	datain => \inst2|i\(1),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	devoe => ww_devoe,
	oe => VCC,
	padio => ww_LED(1));

-- Location: PIN_AD12,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
\LED[0]~I\ : cycloneii_io
-- pragma translate_off
GENERIC MAP (
	input_async_reset => "none",
	input_power_up => "low",
	input_register_mode => "none",
	input_sync_reset => "none",
	oe_async_reset => "none",
	oe_power_up => "low",
	oe_register_mode => "none",
	oe_sync_reset => "none",
	operation_mode => "output",
	output_async_reset => "none",
	output_power_up => "low",
	output_register_mode => "none",
	output_sync_reset => "none")
-- pragma translate_on
PORT MAP (
	datain => \inst2|i\(0),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	devoe => ww_devoe,
	oe => VCC,
	padio => ww_LED(0));
END structure;


