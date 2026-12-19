module Main(L_LOCK_I, L_LOCK_O, L_D_SPRAY, L_PRESS, TRG_T1, L_DE_PRESS, TRG_T2, TRG_T3, TRG_T4, S_00, S_01, S_02, S_03, S_04, S_05, S_06, S_07, S_08, S_09, S_10, S_11, CLOCK, BTN_I, BTN_O, BTN_SRV, BTN_SOS, T1_DONE, T2_DONE, T3_DONE, T4_DONE, RESET);

  output L_LOCK_I,  L_LOCK_O,  L_D_SPRAY,  L_PRESS,  TRG_T1,  L_DE_PRESS,  TRG_T2,  TRG_T3,  TRG_T4,  S_00,  S_01,  S_02,  S_03,  S_04,  S_05,  S_06,  S_07,  S_08,  S_09,  S_10,  S_11;
  input BTN_I, BTN_O, BTN_SRV, BTN_SOS, T1_DONE, T2_DONE, T3_DONE, T4_DONE, RESET, CLOCK;
  

  wire w_BTN_I;
  wire w_BTN_O;
  wire w_BTN_SRV;
  wire w_BTN_SOS;

  wire w_T1_DONE;
  wire w_T2_DONE;
  wire w_T3_DONE;
  wire w_T4_DONE;

  wire w_RESET;

    // Instantiate Decounce Filter
    debounce_btn_i InstanceBTN_I
    (.CLOCK(CLOCK),
     .BTN_I(BTN_I),
     .o_BTN_I(w_BTN_I));

    debounce_btn_o InstanceBTN_O
    (.CLOCK(CLOCK),
     .BTN_O(BTN_O),
     .o_BTN_O(w_BTN_O));

    debounce_btn_srv_single_cycle InstanceBTN_SRV
    (.CLOCK(CLOCK),
     .BTN_SRV(BTN_SRV),
     .o_BTN_SRV(w_BTN_SRV));

    debounce_btn_sos InstanceBTN_SOS
    (.CLOCK(CLOCK),
     .BTN_SOS(BTN_SOS),
     .o_BTN_SOS(w_BTN_SOS));

    debounce_t1_done InstanceT1_DONE
    (.CLOCK(CLOCK),
     .T1_DONE(T1_DONE),
     .o_T1_DONE(w_T1_DONE));

    debounce_t2_done InstanceT2_DONE
    (.CLOCK(CLOCK),
     .T2_DONE(T2_DONE),
     .o_T2_DONE(w_T2_DONE));

    debounce_t3_done InstanceT3_DONE
    (.CLOCK(CLOCK),
     .T3_DONE(T3_DONE),
     .o_T3_DONE(w_T3_DONE));

    debounce_t4_done_single_cycle InstanceT4_DONE
    (.CLOCK(CLOCK),
     .T4_DONE(T4_DONE),
     .o_T4_DONE(w_T4_DONE));

    debounce_reset InstanceRESET
    (.CLOCK(CLOCK),
     .RESET(RESET),
     .o_RESET(w_RESET));

  wire r_inactive;
  wire r_enabled;

  assign r_inactive = 1'b0;
  assign r_enabled = 1'b1;

  wire S00_Q, g_33_out, g_35_out, g_36_out, g_37_out, S06_Q, g_14_out, g_15_out, g_16_out, S07_Q, g_13_out, g_10_out, g_11_out, g_12_out, S08_Q, g_60_out, g_61_out, g_9_out, g_6_out, g_7_out, g_8_out, S09_Q, g_5_out, g_52_out, g_53_out, g_54_out, g_55_out, g_45_out, g_73_out, g_67_out, g_64_out, g_72_out, g_66_out, g_70_out, g_58_out, g_59_out, g_34_out, g_69_out, g_63_out, g_65_out, g_38_out, g_40_out, g_41_out, g_42_out, S01_Q, g_30_out, g_31_out, g_32_out, S02_Q, g_68_out, g_62_out, g_29_out, g_26_out, g_27_out, g_28_out, S03_Q, g_25_out, g_22_out, g_23_out, g_24_out, S04_Q, g_21_out, g_18_out, g_19_out, g_20_out, S05_Q, g_17_out, g_51_out, g_71_out, g_39_out, g_57_out, g_47_out, g_49_out, g_50_out, g_46_out, g_48_out, S10_Q, g_3_out, g_4_out, g_43_out, g_44_out, S11_Q, g_1_out, g_2_out, T4_DONE_BAR_out, T3_DONE_BAR_out, T2_DONE_BAR_out, T1_DONE_BAR_out, BTN_SOS_BAR_out, g_56_out, BTN_SRV_BAR_out, BTN_O_BAR_out, BTN_I_BAR_out;


  DflipFlop S00(S00_Q, CLOCK, g_73_out, r_inactive, w_RESET, r_enabled); 
  assign S_00 = S00_Q;
  assign g_33_out = S00_Q & BTN_I_BAR_out;
  assign g_35_out = g_33_out & w_BTN_O;
  assign g_36_out = g_35_out | g_34_out;
  assign g_37_out = g_56_out & g_36_out;
  DflipFlop S06(S06_Q, CLOCK, g_37_out, w_RESET, r_inactive , r_enabled);
  assign S_06 = S06_Q;
  assign g_14_out = S06_Q & w_T1_DONE;
  assign g_15_out = g_13_out | g_14_out;
  assign g_16_out = g_56_out & g_15_out;
 DflipFlop S07(S07_Q, CLOCK, g_16_out, w_RESET, r_inactive , r_enabled);
  assign S_07 = S07_Q;
  assign g_13_out = S07_Q & T3_DONE_BAR_out;
  assign g_10_out = S07_Q & w_T3_DONE;
  assign g_11_out = g_9_out | g_10_out;
  assign g_12_out = g_56_out & g_11_out;
 DflipFlop S08(S08_Q, CLOCK, g_12_out, w_RESET, r_inactive , r_enabled);
  assign g_60_out = g_59_out | S08_Q;
  assign g_61_out = S06_Q | g_60_out;
  assign L_LOCK_I = g_61_out;
  assign S_08 = S08_Q;
  assign g_9_out = S08_Q & T4_DONE_BAR_out;
  assign g_6_out = S08_Q & w_T4_DONE;
  assign g_7_out = g_5_out | g_6_out;
  assign g_8_out = g_56_out & g_7_out;
 DflipFlop S09(S09_Q, CLOCK, g_8_out, w_RESET, r_inactive , r_enabled);
  assign S_09 = S09_Q;
  assign g_5_out = S09_Q & T4_DONE_BAR_out;
  assign g_52_out = S09_Q & w_T4_DONE;
  assign g_53_out = g_51_out | g_52_out;
  assign g_54_out = g_50_out | g_53_out;
  assign g_55_out = g_54_out & g_56_out;
  assign g_45_out = g_44_out | g_55_out;
  assign g_73_out = g_45_out | w_RESET;
  assign g_67_out = S09_Q | S08_Q;
  assign g_64_out = g_63_out | g_67_out;
  assign L_LOCK_O = g_64_out;
  assign g_72_out = g_67_out | g_71_out;
  assign TRG_T4 = g_72_out;
  assign g_66_out = S08_Q | g_65_out;
  assign L_PRESS = g_66_out;
  assign g_70_out = S03_Q | S07_Q;
  assign g_58_out = g_57_out | g_70_out;
  assign g_59_out = g_58_out | g_71_out;
  assign TRG_T3 = g_70_out;
  assign g_34_out = S06_Q & T1_DONE_BAR_out;
  assign g_69_out = S06_Q | S04_Q;
  assign g_63_out = g_62_out | g_69_out;
  assign g_65_out = S06_Q | S01_Q;
  assign TRG_T1 = g_65_out;
  assign g_38_out = S00_Q & w_BTN_I;
  assign g_40_out = g_38_out & BTN_O_BAR_out;
  assign g_41_out = g_40_out | g_39_out;
  assign g_42_out = g_56_out & g_41_out;
  DflipFlop S01(S01_Q, CLOCK, g_42_out, w_RESET, r_inactive , r_enabled);
  assign S_01 = S01_Q;
  assign g_30_out = S01_Q & w_T1_DONE;
  assign g_31_out = g_29_out | g_30_out;
  assign g_32_out = g_56_out & g_31_out;
  DflipFlop S02(S02_Q, CLOCK, g_32_out, w_RESET, r_inactive , r_enabled);
  assign g_68_out = S03_Q | S02_Q;
  assign g_62_out = g_57_out | g_68_out;
  assign TRG_T2 = S02_Q;
  assign S_02 = S02_Q;
  assign g_29_out = S02_Q & T2_DONE_BAR_out;
  assign g_26_out = S02_Q & w_T2_DONE;
  assign g_27_out = g_25_out | g_26_out;
  assign g_28_out = g_56_out & g_27_out;
 DflipFlop S03(S03_Q, CLOCK, g_28_out, w_RESET, r_inactive , r_enabled);
  assign S_03 = S03_Q;
  assign g_25_out = S03_Q & T3_DONE_BAR_out;
  assign g_22_out = S03_Q & w_T3_DONE;
  assign g_23_out = g_21_out | g_22_out;
  assign g_24_out = g_56_out & g_23_out;
 DflipFlop S04(S04_Q, CLOCK, g_24_out, w_RESET, r_inactive , r_enabled);
  assign S_04 = S04_Q;
  assign g_21_out = S04_Q & T4_DONE_BAR_out;
  assign g_18_out = S04_Q & w_T4_DONE;
  assign g_19_out = g_17_out | g_18_out;
  assign g_20_out = g_56_out & g_19_out;
 DflipFlop S05(S05_Q, CLOCK, g_20_out, w_RESET, r_inactive , r_enabled);
  assign S_05 = S05_Q;
  assign g_17_out = S05_Q & T4_DONE_BAR_out;
  assign g_51_out = S05_Q & w_T4_DONE;
  assign g_71_out = S05_Q | S04_Q;
  assign L_DE_PRESS = S04_Q;
  assign L_D_SPRAY = S03_Q;
  assign g_39_out = S01_Q & T1_DONE_BAR_out;
  assign g_57_out = S01_Q | S00_Q;
  assign g_47_out = S00_Q & w_BTN_I;
  assign g_49_out = g_47_out & w_BTN_O;
  assign g_50_out = g_48_out | g_49_out;
  assign g_46_out = S00_Q & BTN_I_BAR_out;
  assign g_48_out = g_46_out & BTN_O_BAR_out;
 DflipFlop S10(S10_Q, CLOCK, g_4_out, w_RESET, r_inactive , r_enabled);
  assign S_10 = S10_Q;
  assign g_3_out = S10_Q ^ w_BTN_SRV;
  assign g_4_out = BTN_SOS_BAR_out & g_3_out;
  assign g_43_out = S10_Q & w_BTN_SRV;
  assign g_44_out = g_43_out & BTN_SOS_BAR_out;
 DflipFlop S11(S11_Q, CLOCK, g_2_out, w_RESET, r_inactive , r_enabled);
  assign S_11 = S11_Q;
  assign g_1_out = S11_Q & BTN_SRV_BAR_out;
  assign g_2_out = w_BTN_SOS | g_1_out;
  assign T4_DONE_BAR_out = ~w_T4_DONE;
  assign T3_DONE_BAR_out = ~w_T3_DONE;
  assign T2_DONE_BAR_out = ~w_T2_DONE;
  assign T1_DONE_BAR_out = ~w_T1_DONE;
  assign BTN_SOS_BAR_out = ~w_BTN_SOS;
  assign g_56_out = BTN_SRV_BAR_out & BTN_SOS_BAR_out;
  assign BTN_SRV_BAR_out = ~w_BTN_SRV;
  assign BTN_O_BAR_out = ~w_BTN_O;
  assign BTN_I_BAR_out = ~w_BTN_I;

endmodule
    
