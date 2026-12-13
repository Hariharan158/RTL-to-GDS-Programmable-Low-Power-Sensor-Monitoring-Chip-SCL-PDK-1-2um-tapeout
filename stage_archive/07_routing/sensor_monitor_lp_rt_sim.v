module sensor_monitor_lp (clk,
    en,
    high_alert,
    load_high,
    load_low,
    low_alert,
    rst_n,
    data_in);
 input clk;
 input en;
 output high_alert;
 input load_high;
 input load_low;
 output low_alert;
 input rst_n;
 input [7:0] data_in;

 wire _000_;
 wire _002_;
 wire _005_;
 wire _006_;
 wire _007_;
 wire _008_;
 wire _009_;
 wire _010_;
 wire _011_;
 wire _012_;
 wire _013_;
 wire _014_;
 wire _015_;
 wire _016_;
 wire _017_;
 wire _018_;
 wire _019_;
 wire _020_;
 wire _021_;
 wire _022_;
 wire _023_;
 wire _024_;
 wire _025_;
 wire _026_;
 wire _027_;
 wire _028_;
 wire _029_;
 wire _030_;
 wire _031_;
 wire _032_;
 wire _033_;
 wire _034_;
 wire _035_;
 wire _036_;
 wire _037_;
 wire _038_;
 wire _039_;
 wire _040_;
 wire _041_;
 wire _042_;
 wire _043_;
 wire _044_;
 wire _045_;
 wire _046_;
 wire _047_;
 wire _048_;
 wire _049_;
 wire _050_;
 wire _051_;
 wire _052_;
 wire _053_;
 wire _054_;
 wire _055_;
 wire _056_;
 wire _057_;
 wire _058_;
 wire _059_;
 wire _060_;
 wire _061_;
 wire _062_;
 wire _063_;
 wire _064_;
 wire _065_;
 wire _066_;
 wire _067_;
 wire _068_;
 wire _069_;
 wire _070_;
 wire _071_;
 wire _072_;
 wire _073_;
 wire _074_;
 wire _075_;
 wire _076_;
 wire _077_;
 wire _078_;
 wire _079_;
 wire _080_;
 wire _081_;
 wire _082_;
 wire _083_;
 wire _084_;
 wire _085_;
 wire _086_;
 wire _087_;
 wire _088_;
 wire _089_;
 wire _090_;
 wire _091_;
 wire _092_;
 wire _093_;
 wire _094_;
 wire _095_;
 wire _096_;
 wire _097_;
 wire _098_;
 wire _099_;
 wire _100_;
 wire _101_;
 wire _102_;
 wire _103_;
 wire _104_;
 wire _105_;
 wire clknet_0_clk;
 wire clknet_1_0__leaf_clk;
 wire clknet_1_1__leaf_clk;
 wire [7:0] _001_;
 wire [7:0] _003_;
 wire [7:0] _004_;
 wire [7:0] high_thresh;
 wire [7:0] high_thresh_n;
 wire [7:0] low_thresh;
 wire [7:0] sensor_reg;

 INVR01 _106_ (.OUT1(_068_),
    .IN1(en));
 INVR01 _107_ (.OUT1(_069_),
    .IN1(sensor_reg[0]));
 INVR01 _108_ (.OUT1(_070_),
    .IN1(sensor_reg[1]));
 INVR01 _109_ (.OUT1(_071_),
    .IN1(sensor_reg[2]));
 INVR01 _110_ (.OUT1(_072_),
    .IN1(sensor_reg[3]));
 INVR01 _111_ (.OUT1(_073_),
    .IN1(sensor_reg[5]));
 INVR01 _112_ (.OUT1(_074_),
    .IN1(high_thresh[2]));
 INVR01 _113_ (.OUT1(_075_),
    .IN1(high_thresh[3]));
 INVR01 _114_ (.OUT1(_076_),
    .IN1(high_thresh[4]));
 INVR01 _115_ (.OUT1(_077_),
    .IN1(high_thresh[5]));
 INVR01 _116_ (.OUT1(_078_),
    .IN1(high_thresh[6]));
 INVR01 _117_ (.OUT1(_079_),
    .IN1(high_thresh[7]));
 INVR01 _118_ (.OUT1(_080_),
    .IN1(low_thresh[3]));
 INVR01 _119_ (.OUT1(_081_),
    .IN1(low_thresh[7]));
 NOR200 _120_ (.OUT1(_082_),
    .IN1(load_low),
    .IN2(load_high));
 OR2101 _121_ (.OUT1(_083_),
    .IN1(load_low),
    .IN2(load_high));
 NOR200 _122_ (.OUT1(_084_),
    .IN1(_068_),
    .IN2(_083_));
 OR2101 _123_ (.OUT1(_085_),
    .IN1(_068_),
    .IN2(_083_));
 MX2101 _124_ (.D0(sensor_reg[0]),
    .OUT1(_004_[0]),
    .A0(_084_),
    .D1(data_in[0]));
 MX2101 _125_ (.D0(sensor_reg[1]),
    .OUT1(_004_[1]),
    .A0(_084_),
    .D1(data_in[1]));
 MX2101 _126_ (.D0(sensor_reg[2]),
    .OUT1(_004_[2]),
    .A0(_084_),
    .D1(data_in[2]));
 MX2101 _127_ (.D0(sensor_reg[3]),
    .OUT1(_004_[3]),
    .A0(_084_),
    .D1(data_in[3]));
 MX2101 _128_ (.D0(sensor_reg[4]),
    .OUT1(_004_[4]),
    .A0(_084_),
    .D1(data_in[4]));
 MX2101 _129_ (.D0(sensor_reg[5]),
    .OUT1(_004_[5]),
    .A0(_084_),
    .D1(data_in[5]));
 MX2101 _130_ (.D0(sensor_reg[6]),
    .OUT1(_004_[6]),
    .A0(_084_),
    .D1(data_in[6]));
 MX2101 _131_ (.D0(sensor_reg[7]),
    .OUT1(_004_[7]),
    .A0(_084_),
    .D1(data_in[7]));
 AND201 _132_ (.OUT1(_086_),
    .IN1(low_alert),
    .IN2(_085_));
 ADNR01 _133_ (.A(sensor_reg[7]),
    .B(_081_),
    .C(_085_),
    .OUT1(_087_));
 OR2101 _134_ (.OUT1(_005_),
    .IN1(_071_),
    .IN2(_085_));
 NND300 _135_ (.OUT1(_006_),
    .IN1(_069_),
    .IN2(low_thresh[0]),
    .IN3(low_thresh[1]));
 ADNR01 _136_ (.A(_069_),
    .B(low_thresh[0]),
    .C(low_thresh[1]),
    .OUT1(_007_));
 NND300 _137_ (.OUT1(_008_),
    .IN1(sensor_reg[1]),
    .IN2(_084_),
    .IN3(_006_));
 ORND01 _138_ (.A(low_thresh[2]),
    .B(_005_),
    .C(_008_),
    .OUT1(_009_));
 NOR200 _139_ (.OUT1(_010_),
    .IN1(sensor_reg[3]),
    .IN2(_080_));
 ADNR01 _140_ (.A(low_thresh[2]),
    .B(_005_),
    .C(_010_),
    .OUT1(_011_));
 ORND01 _141_ (.A(_007_),
    .B(_009_),
    .C(_011_),
    .OUT1(_012_));
 NND300 _142_ (.OUT1(_013_),
    .IN1(en),
    .IN2(sensor_reg[4]),
    .IN3(_082_));
 NOR200 _143_ (.OUT1(_014_),
    .IN1(low_thresh[4]),
    .IN2(_013_));
 ADNR01 _144_ (.A(sensor_reg[3]),
    .B(_080_),
    .C(_014_),
    .OUT1(_015_));
 OR2101 _145_ (.OUT1(_016_),
    .IN1(_073_),
    .IN2(_085_));
 ADOR16 _146_ (.A(low_thresh[4]),
    .B(_013_),
    .C(_015_),
    .D(_012_),
    .OUT1(_017_),
    .E(_016_),
    .F(low_thresh[5]));
 NND300 _147_ (.OUT1(_018_),
    .IN1(en),
    .IN2(sensor_reg[6]),
    .IN3(_082_));
 NOR200 _148_ (.OUT1(_019_),
    .IN1(low_thresh[6]),
    .IN2(_018_));
 NOR200 _149_ (.OUT1(_020_),
    .IN1(low_thresh[5]),
    .IN2(_016_));
 NOR200 _150_ (.OUT1(_021_),
    .IN1(_019_),
    .IN2(_020_));
 NND300 _151_ (.OUT1(_022_),
    .IN1(en),
    .IN2(sensor_reg[7]),
    .IN3(_082_));
 ADOR16 _152_ (.A(low_thresh[6]),
    .B(_018_),
    .C(_021_),
    .D(_017_),
    .OUT1(_023_),
    .E(_022_),
    .F(low_thresh[7]));
 ADNR01 _153_ (.A(_087_),
    .B(_023_),
    .C(_086_),
    .OUT1(_024_));
 NOR200 _154_ (.OUT1(_002_),
    .IN1(_068_),
    .IN2(_024_));
 ORND01 _155_ (.A(_068_),
    .B(_083_),
    .C(high_alert),
    .OUT1(_025_));
 NOR300 _156_ (.OUT1(_026_),
    .IN1(sensor_reg[6]),
    .IN2(_078_),
    .IN3(_085_));
 OR2101 _157_ (.OUT1(_027_),
    .IN1(high_thresh[5]),
    .IN2(_016_));
 NOR300 _158_ (.OUT1(_028_),
    .IN1(sensor_reg[5]),
    .IN2(_077_),
    .IN3(_085_));
 NND300 _159_ (.OUT1(_029_),
    .IN1(_073_),
    .IN2(high_thresh[5]),
    .IN3(_084_));
 NOR200 _160_ (.OUT1(_030_),
    .IN1(high_thresh[4]),
    .IN2(_013_));
 NOR300 _161_ (.OUT1(_031_),
    .IN1(sensor_reg[4]),
    .IN2(_076_),
    .IN3(_085_));
 OR4101 _162_ (.OUT1(_032_),
    .IN1(_068_),
    .IN2(_071_),
    .IN3(high_thresh[2]),
    .IN4(_083_));
 OR4101 _163_ (.OUT1(_033_),
    .IN1(_068_),
    .IN2(_072_),
    .IN3(high_thresh[3]),
    .IN4(_083_));
 NOR200 _164_ (.OUT1(_034_),
    .IN1(sensor_reg[3]),
    .IN2(_075_));
 OR4101 _165_ (.OUT1(_035_),
    .IN1(_068_),
    .IN2(sensor_reg[3]),
    .IN3(_075_),
    .IN4(_083_));
 OR4101 _166_ (.OUT1(_036_),
    .IN1(_068_),
    .IN2(sensor_reg[2]),
    .IN3(_074_),
    .IN4(_083_));
 AND401 _167_ (.OUT1(_037_),
    .IN1(_032_),
    .IN2(_033_),
    .IN3(_035_),
    .IN4(_036_));
 NOR300 _168_ (.OUT1(_038_),
    .IN1(_070_),
    .IN2(high_thresh[1]),
    .IN3(_085_));
 AND201 _169_ (.OUT1(_039_),
    .IN1(_069_),
    .IN2(high_thresh[0]));
 AND201 _170_ (.OUT1(_040_),
    .IN1(_070_),
    .IN2(high_thresh[1]));
 ORND01 _171_ (.A(_039_),
    .B(_040_),
    .C(_084_),
    .OUT1(_041_));
 ORND01 _172_ (.A(_038_),
    .B(_041_),
    .C(_037_),
    .OUT1(_042_));
 OR2101 _173_ (.OUT1(_043_),
    .IN1(_032_),
    .IN2(_034_));
 AND201 _174_ (.OUT1(_044_),
    .IN1(_033_),
    .IN2(_043_));
 ADNR01 _175_ (.A(_042_),
    .B(_044_),
    .C(_031_),
    .OUT1(_045_));
 ORND01 _176_ (.A(_030_),
    .B(_045_),
    .C(_029_),
    .OUT1(_046_));
 ADNR01 _177_ (.A(_027_),
    .B(_046_),
    .C(_026_),
    .OUT1(_047_));
 OR2101 _178_ (.OUT1(_048_),
    .IN1(high_thresh[7]),
    .IN2(_022_));
 NOR200 _179_ (.OUT1(_049_),
    .IN1(high_thresh[6]),
    .IN2(_018_));
 ORND01 _180_ (.A(high_thresh[6]),
    .B(_018_),
    .C(_048_),
    .OUT1(_050_));
 NOR300 _181_ (.OUT1(_051_),
    .IN1(sensor_reg[7]),
    .IN2(_079_),
    .IN3(_085_));
 NOR300 _182_ (.OUT1(_052_),
    .IN1(_030_),
    .IN2(_038_),
    .IN3(_049_));
 NOR200 _183_ (.OUT1(_053_),
    .IN1(_026_),
    .IN2(_028_));
 NOR300 _184_ (.OUT1(_054_),
    .IN1(_069_),
    .IN2(high_thresh[0]),
    .IN3(_085_));
 NOR200 _185_ (.OUT1(_055_),
    .IN1(_031_),
    .IN2(_054_));
 AND401 _186_ (.OUT1(_056_),
    .IN1(_027_),
    .IN2(_041_),
    .IN3(_053_),
    .IN4(_055_));
 AND301 _187_ (.OUT1(_057_),
    .IN1(_037_),
    .IN2(_052_),
    .IN3(_056_));
 ORND01 _188_ (.A(_051_),
    .B(_057_),
    .C(_048_),
    .OUT1(_058_));
 ORND01 _189_ (.A(_047_),
    .B(_050_),
    .C(_058_),
    .OUT1(_059_));
 ADNR01 _190_ (.A(_025_),
    .B(_059_),
    .C(_068_),
    .OUT1(_000_));
 MX2101 _191_ (.D0(low_thresh[0]),
    .OUT1(_003_[0]),
    .A0(load_low),
    .D1(data_in[0]));
 MX2101 _192_ (.D0(low_thresh[1]),
    .OUT1(_003_[1]),
    .A0(load_low),
    .D1(data_in[1]));
 MX2101 _193_ (.D0(low_thresh[2]),
    .OUT1(_003_[2]),
    .A0(load_low),
    .D1(data_in[2]));
 MX2101 _194_ (.D0(low_thresh[3]),
    .OUT1(_003_[3]),
    .A0(load_low),
    .D1(data_in[3]));
 MX2101 _195_ (.D0(low_thresh[4]),
    .OUT1(_003_[4]),
    .A0(load_low),
    .D1(data_in[4]));
 MX2101 _196_ (.D0(low_thresh[5]),
    .OUT1(_003_[5]),
    .A0(load_low),
    .D1(data_in[5]));
 MX2101 _197_ (.D0(low_thresh[6]),
    .OUT1(_003_[6]),
    .A0(load_low),
    .D1(data_in[6]));
 MX2101 _198_ (.D0(low_thresh[7]),
    .OUT1(_003_[7]),
    .A0(load_low),
    .D1(data_in[7]));
 NOR200 _199_ (.OUT1(_060_),
    .IN1(load_high),
    .IN2(high_thresh_n[0]));
 ADNR01 _200_ (.A(load_high),
    .B(data_in[0]),
    .C(_060_),
    .OUT1(_001_[0]));
 NOR200 _201_ (.OUT1(_061_),
    .IN1(load_high),
    .IN2(high_thresh_n[1]));
 ADNR01 _202_ (.A(load_high),
    .B(data_in[1]),
    .C(_061_),
    .OUT1(_001_[1]));
 NOR200 _203_ (.OUT1(_062_),
    .IN1(load_high),
    .IN2(high_thresh_n[2]));
 ADNR01 _204_ (.A(load_high),
    .B(data_in[2]),
    .C(_062_),
    .OUT1(_001_[2]));
 NOR200 _205_ (.OUT1(_063_),
    .IN1(load_high),
    .IN2(high_thresh_n[3]));
 ADNR01 _206_ (.A(load_high),
    .B(data_in[3]),
    .C(_063_),
    .OUT1(_001_[3]));
 NOR200 _207_ (.OUT1(_064_),
    .IN1(load_high),
    .IN2(high_thresh_n[4]));
 ADNR01 _208_ (.A(load_high),
    .B(data_in[4]),
    .C(_064_),
    .OUT1(_001_[4]));
 NOR200 _209_ (.OUT1(_065_),
    .IN1(load_high),
    .IN2(high_thresh_n[5]));
 ADNR01 _210_ (.A(load_high),
    .B(data_in[5]),
    .C(_065_),
    .OUT1(_001_[5]));
 NOR200 _211_ (.OUT1(_066_),
    .IN1(load_high),
    .IN2(high_thresh_n[6]));
 ADNR01 _212_ (.A(load_high),
    .B(data_in[6]),
    .C(_066_),
    .OUT1(_001_[6]));
 NOR200 _213_ (.OUT1(_067_),
    .IN1(load_high),
    .IN2(high_thresh_n[7]));
 ADNR01 _214_ (.A(load_high),
    .B(data_in[7]),
    .C(_067_),
    .OUT1(_001_[7]));
 DFCL11 _215_ (.Q(high_alert),
    .C(clknet_1_0__leaf_clk),
    .D(_000_),
    .QB(_088_),
    .CLRB(rst_n));
 DFCL11 _216_ (.Q(low_alert),
    .C(clknet_1_0__leaf_clk),
    .D(_002_),
    .QB(_089_),
    .CLRB(rst_n));
 DFCL11 _217_ (.Q(sensor_reg[0]),
    .C(clknet_1_1__leaf_clk),
    .D(_004_[0]),
    .QB(_090_),
    .CLRB(rst_n));
 DFCL11 _218_ (.Q(sensor_reg[1]),
    .C(clknet_1_1__leaf_clk),
    .D(_004_[1]),
    .QB(_091_),
    .CLRB(rst_n));
 DFCL11 _219_ (.Q(sensor_reg[2]),
    .C(clknet_1_0__leaf_clk),
    .D(_004_[2]),
    .QB(_092_),
    .CLRB(rst_n));
 DFCL11 _220_ (.Q(sensor_reg[3]),
    .C(clknet_1_0__leaf_clk),
    .D(_004_[3]),
    .QB(_093_),
    .CLRB(rst_n));
 DFCL11 _221_ (.Q(sensor_reg[4]),
    .C(clknet_1_0__leaf_clk),
    .D(_004_[4]),
    .QB(_094_),
    .CLRB(rst_n));
 DFCL11 _222_ (.Q(sensor_reg[5]),
    .C(clknet_1_1__leaf_clk),
    .D(_004_[5]),
    .QB(_095_),
    .CLRB(rst_n));
 DFCL11 _223_ (.Q(sensor_reg[6]),
    .C(clknet_1_1__leaf_clk),
    .D(_004_[6]),
    .QB(_096_),
    .CLRB(rst_n));
 DFCL11 _224_ (.Q(sensor_reg[7]),
    .C(clknet_1_1__leaf_clk),
    .D(_004_[7]),
    .QB(_097_),
    .CLRB(rst_n));
 DFCL11 _225_ (.Q(high_thresh_n[0]),
    .C(clknet_1_1__leaf_clk),
    .D(_001_[0]),
    .QB(high_thresh[0]),
    .CLRB(rst_n));
 DFCL11 _226_ (.Q(high_thresh_n[1]),
    .C(clknet_1_1__leaf_clk),
    .D(_001_[1]),
    .QB(high_thresh[1]),
    .CLRB(rst_n));
 DFCL11 _227_ (.Q(high_thresh_n[2]),
    .C(clknet_1_0__leaf_clk),
    .D(_001_[2]),
    .QB(high_thresh[2]),
    .CLRB(rst_n));
 DFCL11 _228_ (.Q(high_thresh_n[3]),
    .C(clknet_1_0__leaf_clk),
    .D(_001_[3]),
    .QB(high_thresh[3]),
    .CLRB(rst_n));
 DFCL11 _229_ (.Q(high_thresh_n[4]),
    .C(clknet_1_0__leaf_clk),
    .D(_001_[4]),
    .QB(high_thresh[4]),
    .CLRB(rst_n));
 DFCL11 _230_ (.Q(high_thresh_n[5]),
    .C(clknet_1_1__leaf_clk),
    .D(_001_[5]),
    .QB(high_thresh[5]),
    .CLRB(rst_n));
 DFCL11 _231_ (.Q(high_thresh_n[6]),
    .C(clknet_1_1__leaf_clk),
    .D(_001_[6]),
    .QB(high_thresh[6]),
    .CLRB(rst_n));
 DFCL11 _232_ (.Q(high_thresh_n[7]),
    .C(clknet_1_1__leaf_clk),
    .D(_001_[7]),
    .QB(high_thresh[7]),
    .CLRB(rst_n));
 DFCL11 _233_ (.Q(low_thresh[0]),
    .C(clknet_1_1__leaf_clk),
    .D(_003_[0]),
    .QB(_098_),
    .CLRB(rst_n));
 DFCL11 _234_ (.Q(low_thresh[1]),
    .C(clknet_1_1__leaf_clk),
    .D(_003_[1]),
    .QB(_099_),
    .CLRB(rst_n));
 DFCL11 _235_ (.Q(low_thresh[2]),
    .C(clknet_1_0__leaf_clk),
    .D(_003_[2]),
    .QB(_100_),
    .CLRB(rst_n));
 DFCL11 _236_ (.Q(low_thresh[3]),
    .C(clknet_1_0__leaf_clk),
    .D(_003_[3]),
    .QB(_101_),
    .CLRB(rst_n));
 DFCL11 _237_ (.Q(low_thresh[4]),
    .C(clknet_1_0__leaf_clk),
    .D(_003_[4]),
    .QB(_102_),
    .CLRB(rst_n));
 DFCL11 _238_ (.Q(low_thresh[5]),
    .C(clknet_1_1__leaf_clk),
    .D(_003_[5]),
    .QB(_103_),
    .CLRB(rst_n));
 DFCL11 _239_ (.Q(low_thresh[6]),
    .C(clknet_1_0__leaf_clk),
    .D(_003_[6]),
    .QB(_104_),
    .CLRB(rst_n));
 DFCL11 _240_ (.Q(low_thresh[7]),
    .C(clknet_1_0__leaf_clk),
    .D(_003_[7]),
    .QB(_105_),
    .CLRB(rst_n));
 INVR01 clkbuf_0_clk (.OUT1(clknet_0_clk),
    .IN1(clk));
 INVR01 clkbuf_1_0__f_clk (.OUT1(clknet_1_0__leaf_clk),
    .IN1(clknet_0_clk));
 INVR01 clkbuf_1_1__f_clk (.OUT1(clknet_1_1__leaf_clk),
    .IN1(clknet_0_clk));
endmodule
