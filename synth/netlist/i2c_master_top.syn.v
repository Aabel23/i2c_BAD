module i2c_master_top (irq,
    pclk,
    penable,
    pready,
    presetn,
    psel,
    pslverr,
    pwrite,
    scl_i,
    scl_o,
    scl_oe,
    sda_i,
    sda_o,
    sda_oe,
    paddr,
    prdata,
    pwdata);
 output irq;
 input pclk;
 input penable;
 output pready;
 input presetn;
 input psel;
 output pslverr;
 input pwrite;
 input scl_i;
 output scl_o;
 output scl_oe;
 input sda_i;
 output sda_o;
 output sda_oe;
 input [7:0] paddr;
 output [31:0] prdata;
 input [31:0] pwdata;

 wire _0000_;
 wire _0001_;
 wire _0002_;
 wire _0003_;
 wire _0004_;
 wire _0005_;
 wire _0006_;
 wire _0007_;
 wire _0008_;
 wire _0009_;
 wire _0010_;
 wire _0011_;
 wire _0012_;
 wire _0013_;
 wire _0014_;
 wire _0015_;
 wire _0016_;
 wire _0017_;
 wire _0018_;
 wire _0019_;
 wire _0020_;
 wire _0021_;
 wire _0022_;
 wire _0023_;
 wire _0024_;
 wire _0025_;
 wire _0026_;
 wire _0027_;
 wire _0028_;
 wire _0029_;
 wire _0030_;
 wire _0031_;
 wire _0032_;
 wire _0033_;
 wire _0034_;
 wire _0035_;
 wire _0036_;
 wire _0037_;
 wire _0038_;
 wire _0039_;
 wire _0040_;
 wire _0041_;
 wire _0042_;
 wire _0043_;
 wire _0044_;
 wire _0045_;
 wire _0046_;
 wire _0047_;
 wire _0048_;
 wire _0049_;
 wire _0050_;
 wire _0051_;
 wire _0052_;
 wire _0053_;
 wire _0054_;
 wire _0055_;
 wire _0056_;
 wire _0057_;
 wire _0058_;
 wire _0059_;
 wire _0060_;
 wire _0061_;
 wire _0062_;
 wire _0063_;
 wire _0064_;
 wire _0065_;
 wire _0066_;
 wire _0067_;
 wire _0068_;
 wire _0069_;
 wire _0070_;
 wire _0071_;
 wire _0072_;
 wire _0073_;
 wire _0074_;
 wire _0075_;
 wire _0076_;
 wire _0077_;
 wire _0078_;
 wire _0079_;
 wire _0080_;
 wire _0081_;
 wire _0082_;
 wire _0083_;
 wire _0084_;
 wire _0085_;
 wire _0086_;
 wire _0087_;
 wire _0088_;
 wire _0089_;
 wire _0090_;
 wire _0091_;
 wire _0092_;
 wire _0093_;
 wire _0094_;
 wire _0095_;
 wire _0096_;
 wire _0097_;
 wire _0098_;
 wire _0099_;
 wire _0100_;
 wire _0101_;
 wire _0102_;
 wire _0103_;
 wire _0104_;
 wire _0105_;
 wire _0106_;
 wire _0107_;
 wire _0108_;
 wire _0109_;
 wire _0110_;
 wire _0111_;
 wire _0112_;
 wire _0113_;
 wire _0114_;
 wire _0115_;
 wire _0116_;
 wire _0117_;
 wire _0118_;
 wire _0119_;
 wire _0120_;
 wire _0121_;
 wire _0122_;
 wire _0123_;
 wire _0124_;
 wire _0125_;
 wire _0126_;
 wire _0127_;
 wire _0128_;
 wire _0129_;
 wire _0130_;
 wire _0131_;
 wire _0132_;
 wire _0133_;
 wire _0134_;
 wire _0135_;
 wire _0136_;
 wire _0137_;
 wire _0138_;
 wire _0139_;
 wire _0140_;
 wire _0141_;
 wire _0142_;
 wire _0143_;
 wire _0144_;
 wire _0145_;
 wire _0146_;
 wire _0147_;
 wire _0148_;
 wire _0149_;
 wire _0150_;
 wire _0151_;
 wire _0152_;
 wire _0153_;
 wire _0154_;
 wire _0155_;
 wire _0156_;
 wire _0157_;
 wire _0158_;
 wire _0159_;
 wire _0160_;
 wire _0161_;
 wire _0162_;
 wire _0163_;
 wire _0164_;
 wire _0165_;
 wire _0166_;
 wire _0167_;
 wire _0168_;
 wire _0169_;
 wire _0170_;
 wire _0171_;
 wire _0172_;
 wire _0173_;
 wire _0174_;
 wire _0175_;
 wire _0176_;
 wire _0177_;
 wire _0178_;
 wire _0179_;
 wire _0180_;
 wire _0181_;
 wire _0182_;
 wire _0183_;
 wire _0184_;
 wire _0185_;
 wire _0186_;
 wire _0187_;
 wire _0188_;
 wire _0189_;
 wire _0190_;
 wire _0191_;
 wire _0192_;
 wire _0193_;
 wire _0194_;
 wire _0195_;
 wire _0196_;
 wire _0197_;
 wire _0198_;
 wire _0199_;
 wire _0200_;
 wire _0201_;
 wire _0202_;
 wire _0203_;
 wire _0204_;
 wire _0205_;
 wire _0206_;
 wire _0207_;
 wire _0208_;
 wire _0209_;
 wire _0210_;
 wire _0211_;
 wire _0212_;
 wire _0213_;
 wire _0214_;
 wire _0215_;
 wire _0216_;
 wire _0217_;
 wire _0218_;
 wire _0219_;
 wire _0220_;
 wire _0221_;
 wire _0222_;
 wire _0223_;
 wire _0224_;
 wire _0225_;
 wire _0226_;
 wire _0227_;
 wire _0228_;
 wire _0229_;
 wire _0230_;
 wire _0231_;
 wire _0232_;
 wire _0233_;
 wire _0234_;
 wire _0235_;
 wire _0236_;
 wire _0237_;
 wire _0238_;
 wire _0239_;
 wire _0240_;
 wire _0241_;
 wire _0242_;
 wire _0243_;
 wire _0244_;
 wire _0245_;
 wire _0246_;
 wire _0247_;
 wire _0248_;
 wire _0249_;
 wire _0250_;
 wire _0251_;
 wire _0252_;
 wire _0253_;
 wire _0254_;
 wire _0255_;
 wire _0256_;
 wire _0257_;
 wire _0258_;
 wire _0259_;
 wire _0260_;
 wire _0261_;
 wire _0262_;
 wire _0263_;
 wire _0264_;
 wire _0265_;
 wire _0266_;
 wire _0267_;
 wire _0268_;
 wire _0269_;
 wire _0270_;
 wire _0271_;
 wire _0272_;
 wire _0273_;
 wire _0274_;
 wire _0275_;
 wire _0276_;
 wire _0277_;
 wire _0278_;
 wire _0279_;
 wire _0280_;
 wire _0281_;
 wire _0282_;
 wire _0283_;
 wire _0284_;
 wire _0285_;
 wire _0286_;
 wire _0287_;
 wire _0288_;
 wire _0289_;
 wire _0290_;
 wire _0291_;
 wire _0292_;
 wire _0293_;
 wire _0294_;
 wire _0295_;
 wire _0296_;
 wire _0297_;
 wire _0298_;
 wire _0299_;
 wire _0300_;
 wire _0301_;
 wire _0302_;
 wire _0303_;
 wire _0304_;
 wire _0305_;
 wire _0306_;
 wire _0307_;
 wire _0308_;
 wire _0309_;
 wire _0310_;
 wire _0311_;
 wire _0312_;
 wire _0313_;
 wire _0314_;
 wire _0315_;
 wire _0316_;
 wire _0317_;
 wire _0318_;
 wire _0319_;
 wire _0320_;
 wire _0321_;
 wire _0322_;
 wire _0323_;
 wire _0324_;
 wire _0325_;
 wire _0326_;
 wire _0327_;
 wire _0328_;
 wire _0329_;
 wire _0330_;
 wire _0331_;
 wire _0332_;
 wire _0333_;
 wire _0334_;
 wire _0335_;
 wire _0336_;
 wire _0337_;
 wire _0338_;
 wire _0339_;
 wire _0340_;
 wire _0341_;
 wire _0342_;
 wire _0343_;
 wire _0344_;
 wire _0345_;
 wire _0346_;
 wire _0347_;
 wire _0348_;
 wire _0349_;
 wire _0350_;
 wire _0351_;
 wire _0352_;
 wire _0353_;
 wire _0354_;
 wire _0355_;
 wire _0356_;
 wire _0357_;
 wire _0358_;
 wire _0359_;
 wire _0360_;
 wire _0361_;
 wire _0362_;
 wire _0363_;
 wire _0364_;
 wire _0365_;
 wire _0366_;
 wire _0367_;
 wire _0368_;
 wire _0369_;
 wire _0370_;
 wire _0371_;
 wire _0372_;
 wire _0373_;
 wire _0374_;
 wire _0375_;
 wire _0376_;
 wire _0377_;
 wire _0378_;
 wire _0379_;
 wire _0380_;
 wire _0381_;
 wire _0382_;
 wire _0383_;
 wire _0384_;
 wire _0385_;
 wire _0386_;
 wire _0387_;
 wire _0388_;
 wire _0389_;
 wire _0390_;
 wire _0391_;
 wire _0392_;
 wire _0393_;
 wire _0394_;
 wire _0395_;
 wire _0396_;
 wire _0397_;
 wire _0398_;
 wire _0399_;
 wire _0400_;
 wire _0401_;
 wire _0402_;
 wire _0403_;
 wire _0404_;
 wire _0405_;
 wire _0406_;
 wire _0407_;
 wire _0408_;
 wire _0409_;
 wire _0410_;
 wire _0411_;
 wire _0412_;
 wire _0413_;
 wire _0414_;
 wire _0415_;
 wire _0416_;
 wire _0417_;
 wire _0418_;
 wire _0419_;
 wire _0420_;
 wire _0421_;
 wire _0422_;
 wire _0423_;
 wire _0424_;
 wire _0425_;
 wire _0426_;
 wire _0427_;
 wire _0428_;
 wire _0429_;
 wire _0430_;
 wire _0431_;
 wire _0432_;
 wire _0433_;
 wire _0434_;
 wire _0435_;
 wire _0436_;
 wire _0437_;
 wire _0438_;
 wire _0439_;
 wire _0440_;
 wire _0441_;
 wire _0442_;
 wire _0443_;
 wire _0444_;
 wire _0445_;
 wire _0446_;
 wire _0447_;
 wire _0448_;
 wire _0449_;
 wire _0450_;
 wire _0451_;
 wire _0452_;
 wire _0453_;
 wire _0454_;
 wire _0455_;
 wire _0456_;
 wire _0457_;
 wire _0458_;
 wire _0459_;
 wire _0460_;
 wire _0461_;
 wire _0462_;
 wire _0463_;
 wire _0464_;
 wire _0465_;
 wire _0466_;
 wire _0467_;
 wire _0468_;
 wire _0469_;
 wire _0470_;
 wire _0471_;
 wire _0472_;
 wire _0473_;
 wire _0474_;
 wire _0475_;
 wire _0476_;
 wire _0477_;
 wire _0478_;
 wire _0479_;
 wire _0480_;
 wire _0481_;
 wire _0482_;
 wire _0483_;
 wire _0484_;
 wire _0485_;
 wire _0486_;
 wire _0487_;
 wire _0488_;
 wire _0489_;
 wire _0490_;
 wire _0491_;
 wire _0492_;
 wire _0493_;
 wire _0494_;
 wire _0495_;
 wire _0496_;
 wire _0497_;
 wire _0498_;
 wire _0499_;
 wire _0500_;
 wire _0501_;
 wire _0502_;
 wire _0503_;
 wire _0504_;
 wire _0505_;
 wire _0506_;
 wire _0507_;
 wire _0508_;
 wire _0509_;
 wire _0510_;
 wire _0511_;
 wire _0512_;
 wire _0513_;
 wire _0514_;
 wire _0515_;
 wire _0516_;
 wire _0517_;
 wire _0518_;
 wire _0519_;
 wire _0520_;
 wire _0521_;
 wire _0522_;
 wire _0523_;
 wire _0524_;
 wire _0525_;
 wire _0526_;
 wire _0527_;
 wire _0528_;
 wire _0529_;
 wire _0530_;
 wire _0531_;
 wire _0532_;
 wire _0533_;
 wire _0534_;
 wire _0535_;
 wire _0536_;
 wire _0537_;
 wire _0538_;
 wire _0539_;
 wire _0540_;
 wire _0541_;
 wire _0542_;
 wire _0543_;
 wire _0544_;
 wire _0545_;
 wire _0546_;
 wire _0547_;
 wire _0548_;
 wire _0549_;
 wire _0550_;
 wire _0551_;
 wire _0552_;
 wire _0553_;
 wire _0554_;
 wire _0555_;
 wire _0556_;
 wire _0557_;
 wire _0558_;
 wire _0559_;
 wire _0560_;
 wire _0561_;
 wire _0562_;
 wire _0563_;
 wire _0564_;
 wire _0565_;
 wire _0566_;
 wire _0567_;
 wire _0568_;
 wire _0569_;
 wire _0570_;
 wire _0571_;
 wire _0572_;
 wire _0573_;
 wire _0574_;
 wire _0575_;
 wire _0576_;
 wire _0577_;
 wire _0578_;
 wire _0579_;
 wire _0580_;
 wire _0581_;
 wire _0582_;
 wire _0583_;
 wire _0584_;
 wire _0585_;
 wire _0586_;
 wire _0587_;
 wire _0588_;
 wire _0589_;
 wire _0590_;
 wire _0591_;
 wire _0592_;
 wire _0593_;
 wire _0594_;
 wire _0595_;
 wire _0596_;
 wire _0597_;
 wire _0598_;
 wire _0599_;
 wire _0600_;
 wire _0601_;
 wire _0602_;
 wire _0603_;
 wire _0604_;
 wire _0605_;
 wire _0606_;
 wire _0607_;
 wire _0608_;
 wire _0609_;
 wire _0610_;
 wire _0611_;
 wire _0612_;
 wire _0613_;
 wire _0614_;
 wire _0615_;
 wire _0616_;
 wire _0617_;
 wire _0618_;
 wire _0619_;
 wire _0620_;
 wire _0621_;
 wire _0622_;
 wire _0623_;
 wire _0624_;
 wire _0625_;
 wire _0626_;
 wire _0627_;
 wire _0628_;
 wire _0629_;
 wire _0630_;
 wire _0631_;
 wire _0632_;
 wire _0633_;
 wire _0634_;
 wire _0635_;
 wire _0636_;
 wire _0637_;
 wire _0638_;
 wire _0639_;
 wire _0640_;
 wire _0641_;
 wire _0642_;
 wire _0643_;
 wire _0644_;
 wire _0645_;
 wire _0646_;
 wire _0647_;
 wire _0648_;
 wire _0649_;
 wire _0650_;
 wire _0651_;
 wire _0652_;
 wire _0653_;
 wire _0654_;
 wire _0655_;
 wire _0656_;
 wire _0657_;
 wire _0658_;
 wire _0659_;
 wire _0660_;
 wire _0661_;
 wire _0662_;
 wire _0663_;
 wire _0664_;
 wire _0665_;
 wire _0666_;
 wire _0667_;
 wire _0668_;
 wire _0669_;
 wire _0670_;
 wire _0671_;
 wire _0672_;
 wire _0673_;
 wire _0674_;
 wire _0675_;
 wire _0676_;
 wire _0677_;
 wire _0678_;
 wire _0679_;
 wire _0680_;
 wire _0681_;
 wire _0682_;
 wire _0683_;
 wire _0684_;
 wire _0685_;
 wire _0686_;
 wire _0687_;
 wire _0688_;
 wire _0689_;
 wire _0690_;
 wire _0691_;
 wire _0692_;
 wire _0693_;
 wire _0694_;
 wire _0695_;
 wire _0696_;
 wire _0697_;
 wire _0698_;
 wire _0699_;
 wire _0700_;
 wire _0701_;
 wire _0702_;
 wire _0703_;
 wire _0704_;
 wire _0705_;
 wire _0706_;
 wire _0707_;
 wire _0708_;
 wire _0709_;
 wire _0710_;
 wire _0711_;
 wire _0712_;
 wire _0713_;
 wire _0714_;
 wire _0715_;
 wire _0716_;
 wire _0717_;
 wire _0718_;
 wire _0719_;
 wire _0720_;
 wire _0721_;
 wire _0722_;
 wire _0723_;
 wire _0724_;
 wire _0725_;
 wire _0726_;
 wire _0727_;
 wire _0728_;
 wire _0729_;
 wire _0730_;
 wire _0731_;
 wire _0732_;
 wire _0733_;
 wire _0734_;
 wire _0735_;
 wire _0736_;
 wire _0737_;
 wire _0738_;
 wire _0739_;
 wire _0740_;
 wire _0741_;
 wire _0742_;
 wire _0743_;
 wire _0744_;
 wire _0745_;
 wire _0746_;
 wire _0747_;
 wire _0748_;
 wire _0749_;
 wire _0750_;
 wire _0751_;
 wire _0752_;
 wire _0753_;
 wire _0754_;
 wire _0755_;
 wire _0756_;
 wire _0757_;
 wire _0758_;
 wire _0759_;
 wire _0760_;
 wire _0761_;
 wire _0762_;
 wire _0763_;
 wire _0764_;
 wire _0765_;
 wire _0766_;
 wire _0767_;
 wire _0768_;
 wire _0769_;
 wire _0770_;
 wire _0771_;
 wire _0772_;
 wire _0773_;
 wire _0774_;
 wire _0775_;
 wire _0776_;
 wire _0777_;
 wire _0778_;
 wire _0779_;
 wire _0780_;
 wire _0781_;
 wire _0782_;
 wire _0783_;
 wire _0784_;
 wire _0785_;
 wire _0786_;
 wire _0787_;
 wire _0788_;
 wire _0789_;
 wire _0790_;
 wire _0791_;
 wire _0792_;
 wire _0793_;
 wire _0794_;
 wire _0795_;
 wire _0796_;
 wire _0797_;
 wire _0798_;
 wire _0799_;
 wire _0800_;
 wire _0801_;
 wire _0802_;
 wire _0803_;
 wire _0804_;
 wire _0805_;
 wire _0806_;
 wire _0807_;
 wire _0808_;
 wire _0809_;
 wire _0810_;
 wire _0811_;
 wire _0812_;
 wire _0813_;
 wire _0814_;
 wire _0815_;
 wire _0816_;
 wire _0817_;
 wire _0818_;
 wire _0819_;
 wire _0820_;
 wire _0821_;
 wire _0822_;
 wire _0823_;
 wire _0824_;
 wire _0825_;
 wire _0826_;
 wire _0827_;
 wire _0828_;
 wire _0829_;
 wire _0830_;
 wire _0831_;
 wire _0832_;
 wire _0833_;
 wire _0834_;
 wire _0835_;
 wire _0836_;
 wire _0837_;
 wire _0838_;
 wire _0839_;
 wire _0840_;
 wire _0841_;
 wire _0842_;
 wire _0843_;
 wire _0844_;
 wire _0845_;
 wire _0846_;
 wire _0847_;
 wire _0848_;
 wire _0849_;
 wire _0850_;
 wire _0851_;
 wire _0852_;
 wire _0853_;
 wire _0854_;
 wire _0855_;
 wire _0856_;
 wire _0857_;
 wire _0858_;
 wire _0859_;
 wire _0860_;
 wire _0861_;
 wire _0862_;
 wire _0863_;
 wire _0864_;
 wire _0865_;
 wire _0866_;
 wire _0867_;
 wire _0868_;
 wire _0869_;
 wire _0870_;
 wire _0871_;
 wire _0872_;
 wire _0873_;
 wire _0874_;
 wire _0875_;
 wire _0876_;
 wire _0877_;
 wire _0878_;
 wire _0879_;
 wire _0880_;
 wire _0881_;
 wire _0882_;
 wire _0883_;
 wire _0884_;
 wire _0885_;
 wire _0886_;
 wire _0887_;
 wire _0888_;
 wire _0889_;
 wire _0890_;
 wire _0891_;
 wire _0892_;
 wire _0893_;
 wire _0894_;
 wire _0895_;
 wire _0896_;
 wire _0897_;
 wire _0898_;
 wire _0899_;
 wire _0900_;
 wire _0901_;
 wire _0902_;
 wire _0903_;
 wire _0904_;
 wire _0905_;
 wire _0906_;
 wire _0907_;
 wire _0908_;
 wire _0909_;
 wire _0910_;
 wire _0911_;
 wire _0912_;
 wire _0913_;
 wire _0914_;
 wire _0915_;
 wire _0916_;
 wire _0917_;
 wire _0918_;
 wire _0919_;
 wire _0920_;
 wire _0921_;
 wire _0922_;
 wire _0923_;
 wire _0924_;
 wire _0925_;
 wire _0926_;
 wire _0927_;
 wire _0928_;
 wire _0929_;
 wire _0930_;
 wire _0931_;
 wire _0932_;
 wire _0933_;
 wire _0934_;
 wire _0935_;
 wire _0936_;
 wire _0937_;
 wire _0938_;
 wire _0939_;
 wire _0940_;
 wire _0941_;
 wire _0942_;
 wire _0943_;
 wire _0944_;
 wire _0945_;
 wire _0946_;
 wire _0947_;
 wire _0948_;
 wire _0949_;
 wire _0950_;
 wire _0951_;
 wire _0952_;
 wire _0953_;
 wire _0954_;
 wire _0955_;
 wire _0956_;
 wire _0957_;
 wire _0958_;
 wire _0959_;
 wire _0960_;
 wire _0961_;
 wire _0962_;
 wire _0963_;
 wire _0964_;
 wire _0965_;
 wire _0966_;
 wire _0967_;
 wire _0968_;
 wire _0969_;
 wire _0970_;
 wire _0971_;
 wire _0972_;
 wire _0973_;
 wire _0974_;
 wire _0975_;
 wire _0976_;
 wire _0977_;
 wire _0978_;
 wire _0979_;
 wire _0980_;
 wire _0981_;
 wire _0982_;
 wire _0983_;
 wire _0984_;
 wire _0985_;
 wire _0986_;
 wire _0987_;
 wire _0988_;
 wire _0989_;
 wire _0990_;
 wire _0991_;
 wire _0992_;
 wire _0993_;
 wire _0994_;
 wire _0995_;
 wire _0996_;
 wire _0997_;
 wire _0998_;
 wire _0999_;
 wire _1000_;
 wire _1001_;
 wire _1002_;
 wire _1003_;
 wire _1004_;
 wire _1005_;
 wire _1006_;
 wire _1007_;
 wire _1008_;
 wire _1009_;
 wire _1010_;
 wire _1011_;
 wire _1012_;
 wire _1013_;
 wire _1014_;
 wire _1015_;
 wire _1016_;
 wire _1017_;
 wire _1018_;
 wire _1019_;
 wire _1020_;
 wire _1021_;
 wire _1022_;
 wire _1023_;
 wire _1024_;
 wire _1025_;
 wire _1026_;
 wire _1027_;
 wire _1028_;
 wire _1029_;
 wire _1030_;
 wire _1031_;
 wire _1032_;
 wire _1033_;
 wire _1034_;
 wire _1035_;
 wire _1036_;
 wire _1037_;
 wire _1038_;
 wire _1039_;
 wire _1040_;
 wire _1041_;
 wire _1042_;
 wire _1043_;
 wire _1044_;
 wire _1045_;
 wire _1046_;
 wire _1047_;
 wire _1048_;
 wire _1049_;
 wire _1050_;
 wire _1051_;
 wire _1052_;
 wire _1053_;
 wire _1054_;
 wire _1055_;
 wire _1056_;
 wire _1057_;
 wire _1058_;
 wire _1059_;
 wire _1060_;
 wire _1061_;
 wire _1062_;
 wire _1063_;
 wire _1064_;
 wire _1065_;
 wire _1066_;
 wire _1067_;
 wire _1068_;
 wire _1069_;
 wire _1070_;
 wire _1071_;
 wire _1072_;
 wire _1073_;
 wire _1074_;
 wire _1075_;
 wire _1076_;
 wire _1077_;
 wire _1078_;
 wire _1079_;
 wire _1080_;
 wire _1081_;
 wire _1082_;
 wire _1083_;
 wire _1084_;
 wire _1085_;
 wire _1086_;
 wire _1087_;
 wire _1088_;
 wire _1089_;
 wire _1090_;
 wire _1091_;
 wire _1092_;
 wire _1093_;
 wire _1094_;
 wire _1095_;
 wire _1096_;
 wire _1097_;
 wire _1098_;
 wire _1099_;
 wire _1100_;
 wire _1101_;
 wire _1102_;
 wire _1103_;
 wire _1104_;
 wire _1105_;
 wire _1106_;
 wire _1107_;
 wire _1108_;
 wire _1109_;
 wire _1110_;
 wire _1111_;
 wire _1112_;
 wire _1113_;
 wire _1114_;
 wire _1115_;
 wire _1116_;
 wire _1117_;
 wire _1118_;
 wire _1119_;
 wire _1120_;
 wire _1121_;
 wire _1122_;
 wire _1123_;
 wire _1124_;
 wire _1125_;
 wire _1126_;
 wire _1127_;
 wire _1128_;
 wire _1129_;
 wire _1130_;
 wire _1131_;
 wire _1132_;
 wire _1133_;
 wire _1134_;
 wire _1135_;
 wire _1136_;
 wire _1137_;
 wire _1138_;
 wire _1139_;
 wire _1140_;
 wire _1141_;
 wire _1142_;
 wire _1143_;
 wire _1144_;
 wire _1145_;
 wire _1146_;
 wire _1147_;
 wire _1148_;
 wire _1149_;
 wire _1150_;
 wire _1151_;
 wire _1152_;
 wire _1153_;
 wire _1154_;
 wire _1155_;
 wire _1156_;
 wire _1157_;
 wire _1158_;
 wire _1159_;
 wire _1160_;
 wire _1161_;
 wire _1162_;
 wire _1163_;
 wire _1164_;
 wire _1165_;
 wire _1166_;
 wire _1167_;
 wire _1168_;
 wire _1169_;
 wire _1170_;
 wire _1171_;
 wire _1172_;
 wire _1173_;
 wire _1174_;
 wire _1175_;
 wire _1176_;
 wire _1177_;
 wire _1178_;
 wire _1179_;
 wire _1180_;
 wire _1181_;
 wire _1182_;
 wire _1183_;
 wire _1184_;
 wire _1185_;
 wire _1186_;
 wire _1187_;
 wire _1188_;
 wire _1189_;
 wire _1190_;
 wire _1191_;
 wire _1192_;
 wire _1193_;
 wire _1194_;
 wire _1195_;
 wire _1196_;
 wire _1197_;
 wire _1198_;
 wire _1199_;
 wire _1200_;
 wire _1201_;
 wire _1202_;
 wire _1203_;
 wire _1204_;
 wire _1205_;
 wire _1206_;
 wire _1207_;
 wire _1208_;
 wire _1209_;
 wire _1210_;
 wire _1211_;
 wire _1212_;
 wire _1213_;
 wire _1214_;
 wire _1215_;
 wire _1216_;
 wire _1217_;
 wire _1218_;
 wire _1219_;
 wire _1220_;
 wire _1221_;
 wire _1222_;
 wire _1223_;
 wire _1224_;
 wire _1225_;
 wire _1226_;
 wire _1227_;
 wire _1228_;
 wire _1229_;
 wire _1230_;
 wire _1231_;
 wire _1232_;
 wire _1233_;
 wire _1234_;
 wire _1235_;
 wire _1236_;
 wire _1237_;
 wire _1238_;
 wire _1239_;
 wire _1240_;
 wire _1241_;
 wire _1242_;
 wire _1243_;
 wire _1244_;
 wire _1245_;
 wire _1246_;
 wire _1247_;
 wire _1248_;
 wire _1249_;
 wire _1250_;
 wire _1251_;
 wire _1252_;
 wire _1253_;
 wire _1254_;
 wire _1255_;
 wire _1256_;
 wire _1257_;
 wire _1258_;
 wire _1259_;
 wire _1260_;
 wire _1261_;
 wire _1262_;
 wire _1263_;
 wire _1264_;
 wire _1265_;
 wire _1266_;
 wire _1267_;
 wire _1268_;
 wire _1269_;
 wire _1270_;
 wire _1271_;
 wire _1272_;
 wire _1273_;
 wire _1274_;
 wire _1275_;
 wire _1276_;
 wire _1277_;
 wire _1278_;
 wire _1279_;
 wire _1280_;
 wire _1281_;
 wire _1282_;
 wire _1283_;
 wire _1284_;
 wire _1285_;
 wire _1286_;
 wire _1287_;
 wire _1288_;
 wire auto_rec;
 wire be_chk;
 wire be_done;
 wire be_rbit;
 wire be_valid;
 wire be_wbit;
 wire bus_busy;
 wire ev_arb;
 wire ev_done;
 wire ev_nack;
 wire ev_rdone;
 wire ev_rfail;
 wire ev_stuck;
 wire ev_tout;
 wire flt_en;
 wire own;
 wire presetn_ft1_0;
 wire presetn_ft1_1;
 wire presetn_ft1_10;
 wire presetn_ft1_11;
 wire presetn_ft1_12;
 wire presetn_ft1_13;
 wire presetn_ft1_14;
 wire presetn_ft1_15;
 wire presetn_ft1_16;
 wire presetn_ft1_17;
 wire presetn_ft1_18;
 wire presetn_ft1_19;
 wire presetn_ft1_2;
 wire presetn_ft1_20;
 wire presetn_ft1_21;
 wire presetn_ft1_22;
 wire presetn_ft1_23;
 wire presetn_ft1_24;
 wire presetn_ft1_25;
 wire presetn_ft1_26;
 wire presetn_ft1_3;
 wire presetn_ft1_4;
 wire presetn_ft1_5;
 wire presetn_ft1_6;
 wire presetn_ft1_7;
 wire presetn_ft1_8;
 wire presetn_ft1_9;
 wire presetn_ft2_0;
 wire presetn_ft2_1;
 wire presetn_ft2_2;
 wire rx_nack;
 wire scl_f;
 wire sda_f;
 wire sda_f_ft1_0;
 wire sda_f_ft1_1;
 wire \u_bit.ck ;
 wire \u_bit.wb ;
 wire \u_ctrl.hto ;
 wire \u_ctrl.nack ;
 wire \u_ctrl.pend ;
 wire \u_ctrl.sto ;
 wire \u_ctrl.wr ;
 wire \u_fscl.s ;
 wire \u_fsda.s ;
 wire \u_mon.sda_d ;
 wire \u_regs.en ;
 wire \u_regs.soft_rst ;
 wire net1;
 wire net2;
 wire net3;
 wire [1:0] be_cmd;
 wire [1:0] be_err;
 wire [7:0] rxd;
 wire [23:0] tout;
 wire [7:0] txd;
 wire [17:0] \u_bit.cnt ;
 wire [3:0] \u_bit.ret ;
 wire [3:0] \u_bit.state ;
 wire [23:0] \u_bit.ucnt ;
 wire [23:0] \u_ctrl.hcnt ;
 wire [3:0] \u_ctrl.n ;
 wire [7:0] \u_ctrl.sh ;
 wire [2:0] \u_ctrl.state ;
 wire [3:0] \u_fscl.cnt ;
 wire [0:0] \u_fscl.sync ;
 wire [3:0] \u_fsda.cnt ;
 wire [0:0] \u_fsda.sync ;
 wire [18:0] \u_mon.bf_cnt ;
 wire [11:0] \u_mon.idle_cnt ;
 wire [23:0] \u_mon.nf_cnt ;
 wire [7:0] \u_regs.flags ;
 wire [7:0] \u_regs.int_en ;
 wire [15:0] \u_regs.presc ;

 sky130_fd_sc_hd__inv_2 _1289_ (.A(\u_bit.state [3]),
    .Y(_0909_));
 sky130_fd_sc_hd__nand3_2 _1290_ (.A(\u_bit.state [1]),
    .B(_0909_),
    .C(\u_bit.state [2]),
    .Y(_0910_));
 sky130_fd_sc_hd__nor2_2 _1291_ (.A(_0913_),
    .B(_0918_),
    .Y(_0919_));
 sky130_fd_sc_hd__o22a_2 _1292_ (.A1(\u_bit.cnt [7]),
    .A2(_0948_),
    .B1(_0951_),
    .B2(\u_bit.cnt [6]),
    .X(_1009_));
 sky130_fd_sc_hd__o21a_2 _1293_ (.A1(\u_bit.ucnt [16]),
    .A2(_0667_),
    .B1(_0685_),
    .X(_0083_));
 sky130_fd_sc_hd__and3_2 _1294_ (.A(\u_bit.ucnt [14]),
    .B(\u_bit.ucnt [13]),
    .C(_0665_),
    .X(_0686_));
 sky130_fd_sc_hd__or2_2 _1295_ (.A(\u_bit.ucnt [15]),
    .B(_0686_),
    .X(_0687_));
 sky130_fd_sc_hd__and3b_2 _1296_ (.A_N(_0667_),
    .B(_0673_),
    .C(_0687_),
    .X(_0688_));
 sky130_fd_sc_hd__buf_2 _1297_ (.A(_0688_),
    .X(_0082_));
 sky130_fd_sc_hd__a21o_2 _1298_ (.A1(\u_bit.ucnt [13]),
    .A2(_0665_),
    .B1(\u_bit.ucnt [14]),
    .X(_0689_));
 sky130_fd_sc_hd__and3b_2 _1299_ (.A_N(_0686_),
    .B(_0673_),
    .C(_0689_),
    .X(_0690_));
 sky130_fd_sc_hd__buf_2 _1300_ (.A(_0690_),
    .X(_0081_));
 sky130_fd_sc_hd__a21oi_2 _1301_ (.A1(\u_bit.ucnt [13]),
    .A2(_0665_),
    .B1(_0678_),
    .Y(_0691_));
 sky130_fd_sc_hd__o21a_2 _1302_ (.A1(\u_bit.ucnt [13]),
    .A2(_0665_),
    .B1(_0691_),
    .X(_0080_));
 sky130_fd_sc_hd__o21a_2 _1303_ (.A1(_1007_),
    .A2(_1008_),
    .B1(_1009_),
    .X(_1010_));
 sky130_fd_sc_hd__a31o_2 _1304_ (.A1(\u_bit.ucnt [10]),
    .A2(\u_bit.ucnt [11]),
    .A3(_0664_),
    .B1(\u_bit.ucnt [12]),
    .X(_0692_));
 sky130_fd_sc_hd__and3b_2 _1305_ (.A_N(_0665_),
    .B(_0673_),
    .C(_0692_),
    .X(_0693_));
 sky130_fd_sc_hd__buf_2 _1306_ (.A(_0693_),
    .X(_0079_));
 sky130_fd_sc_hd__and2_2 _1307_ (.A(\u_bit.ucnt [10]),
    .B(_0664_),
    .X(_0694_));
 sky130_fd_sc_hd__a31o_2 _1308_ (.A1(\u_bit.ucnt [10]),
    .A2(\u_bit.ucnt [11]),
    .A3(_0664_),
    .B1(_0678_),
    .X(_0695_));
 sky130_fd_sc_hd__o21ba_2 _1309_ (.A1(\u_bit.ucnt [11]),
    .A2(_0694_),
    .B1_N(_0695_),
    .X(_0078_));
 sky130_fd_sc_hd__nor2_2 _1310_ (.A(_0694_),
    .B(_0678_),
    .Y(_0696_));
 sky130_fd_sc_hd__o21a_2 _1311_ (.A1(\u_bit.ucnt [10]),
    .A2(_0664_),
    .B1(_0696_),
    .X(_0077_));
 sky130_fd_sc_hd__nor2_2 _1312_ (.A(_1078_),
    .B(_0663_),
    .Y(_0697_));
 sky130_fd_sc_hd__a21oi_2 _1313_ (.A1(\u_bit.ucnt [8]),
    .A2(_0697_),
    .B1(\u_bit.ucnt [9]),
    .Y(_0698_));
 sky130_fd_sc_hd__a22o_2 _1314_ (.A1(\u_bit.cnt [8]),
    .A2(_0946_),
    .B1(_0948_),
    .B2(\u_bit.cnt [7]),
    .X(_1011_));
 sky130_fd_sc_hd__nor3_2 _1315_ (.A(_0664_),
    .B(_0678_),
    .C(_0698_),
    .Y(_0076_));
 sky130_fd_sc_hd__a22o_2 _1316_ (.A1(_1078_),
    .A2(_0916_),
    .B1(_0663_),
    .B2(_0672_),
    .X(_0699_));
 sky130_fd_sc_hd__nor2_2 _1317_ (.A(\u_bit.ucnt [8]),
    .B(_1033_),
    .Y(_0700_));
 sky130_fd_sc_hd__o22a_2 _1318_ (.A1(\u_bit.ucnt [8]),
    .A2(_0697_),
    .B1(_0699_),
    .B2(_0700_),
    .X(_0075_));
 sky130_fd_sc_hd__a21boi_2 _1319_ (.A1(_1078_),
    .A2(_0663_),
    .B1_N(_0699_),
    .Y(_0074_));
 sky130_fd_sc_hd__and3_2 _1320_ (.A(\u_bit.ucnt [4]),
    .B(\u_bit.ucnt [5]),
    .C(_0662_),
    .X(_0701_));
 sky130_fd_sc_hd__or2_2 _1321_ (.A(\u_bit.ucnt [6]),
    .B(_0701_),
    .X(_0702_));
 sky130_fd_sc_hd__and3_2 _1322_ (.A(_0663_),
    .B(_0673_),
    .C(_0702_),
    .X(_0703_));
 sky130_fd_sc_hd__buf_2 _1323_ (.A(_0703_),
    .X(_0073_));
 sky130_fd_sc_hd__and2_2 _1324_ (.A(\u_bit.ucnt [4]),
    .B(_0662_),
    .X(_0704_));
 sky130_fd_sc_hd__o22a_2 _1325_ (.A1(\u_bit.cnt [8]),
    .A2(_0946_),
    .B1(_0979_),
    .B2(\u_bit.cnt [9]),
    .X(_1012_));
 sky130_fd_sc_hd__or2_2 _1326_ (.A(\u_bit.ucnt [5]),
    .B(_0704_),
    .X(_0705_));
 sky130_fd_sc_hd__and3b_2 _1327_ (.A_N(_0701_),
    .B(_0673_),
    .C(_0705_),
    .X(_0706_));
 sky130_fd_sc_hd__buf_2 _1328_ (.A(_0706_),
    .X(_0072_));
 sky130_fd_sc_hd__nor2_2 _1329_ (.A(_0704_),
    .B(_0678_),
    .Y(_0707_));
 sky130_fd_sc_hd__o21a_2 _1330_ (.A1(\u_bit.ucnt [4]),
    .A2(_0662_),
    .B1(_0707_),
    .X(_0071_));
 sky130_fd_sc_hd__nand2_2 _1331_ (.A(\u_bit.ucnt [1]),
    .B(_0661_),
    .Y(_0708_));
 sky130_fd_sc_hd__nor2_2 _1332_ (.A(_1070_),
    .B(_0708_),
    .Y(_0709_));
 sky130_fd_sc_hd__or2_2 _1333_ (.A(\u_bit.ucnt [3]),
    .B(_0709_),
    .X(_0710_));
 sky130_fd_sc_hd__and3b_2 _1334_ (.A_N(_0662_),
    .B(_0673_),
    .C(_0710_),
    .X(_0711_));
 sky130_fd_sc_hd__buf_2 _1335_ (.A(_0711_),
    .X(_0070_));
 sky130_fd_sc_hd__o21a_2 _1336_ (.A1(_1010_),
    .A2(_1011_),
    .B1(_1012_),
    .X(_1013_));
 sky130_fd_sc_hd__nand2_2 _1337_ (.A(_1070_),
    .B(_0708_),
    .Y(_0712_));
 sky130_fd_sc_hd__and3b_2 _1338_ (.A_N(_0709_),
    .B(_0672_),
    .C(_0712_),
    .X(_0713_));
 sky130_fd_sc_hd__buf_2 _1339_ (.A(_0713_),
    .X(_0069_));
 sky130_fd_sc_hd__or2_2 _1340_ (.A(\u_bit.ucnt [1]),
    .B(_0661_),
    .X(_0714_));
 sky130_fd_sc_hd__and3_2 _1341_ (.A(_0708_),
    .B(_0673_),
    .C(_0714_),
    .X(_0715_));
 sky130_fd_sc_hd__buf_2 _1342_ (.A(_0715_),
    .X(_0068_));
 sky130_fd_sc_hd__a31o_2 _1343_ (.A1(_0660_),
    .A2(_0671_),
    .A3(_0659_),
    .B1(\u_bit.ucnt [0]),
    .X(_0716_));
 sky130_fd_sc_hd__and3b_2 _1344_ (.A_N(_0661_),
    .B(_0672_),
    .C(_0716_),
    .X(_0717_));
 sky130_fd_sc_hd__buf_2 _1345_ (.A(_0717_),
    .X(_0067_));
 sky130_fd_sc_hd__a31o_2 _1346_ (.A1(_1110_),
    .A2(\u_bit.ret [2]),
    .A3(_0916_),
    .B1(_0657_),
    .X(_0718_));
 sky130_fd_sc_hd__a22o_2 _1347_ (.A1(\u_bit.cnt [9]),
    .A2(_0979_),
    .B1(_0982_),
    .B2(\u_bit.cnt [10]),
    .X(_1014_));
 sky130_fd_sc_hd__o21ai_2 _1348_ (.A1(_0913_),
    .A2(\u_bit.state [2]),
    .B1(\u_bit.state [3]),
    .Y(_0719_));
 sky130_fd_sc_hd__o211a_2 _1349_ (.A1(_0913_),
    .A2(_0655_),
    .B1(_0719_),
    .C1(_1028_),
    .X(_0720_));
 sky130_fd_sc_hd__o21a_2 _1350_ (.A1(_1118_),
    .A2(_0718_),
    .B1(_0720_),
    .X(_0721_));
 sky130_fd_sc_hd__and3_2 _1351_ (.A(_1114_),
    .B(\u_bit.ck ),
    .C(\u_bit.wb ),
    .X(_0722_));
 sky130_fd_sc_hd__or2_2 _1352_ (.A(_0925_),
    .B(_0915_),
    .X(_0723_));
 sky130_fd_sc_hd__nand2_2 _1353_ (.A(scl_f),
    .B(_1025_),
    .Y(_0724_));
 sky130_fd_sc_hd__or2_2 _1354_ (.A(_0723_),
    .B(_0724_),
    .X(_0725_));
 sky130_fd_sc_hd__and3_2 _1355_ (.A(_1028_),
    .B(_0996_),
    .C(_0656_),
    .X(_0726_));
 sky130_fd_sc_hd__or2_2 _1356_ (.A(_0925_),
    .B(_0918_),
    .X(_0727_));
 sky130_fd_sc_hd__or3b_2 _1357_ (.A(_0925_),
    .B(\u_bit.state [2]),
    .C_N(_0914_),
    .X(_0728_));
 sky130_fd_sc_hd__or2_2 _1358_ (.A(\u_bit.cnt [11]),
    .B(_0945_),
    .X(_1015_));
 sky130_fd_sc_hd__a31o_2 _1359_ (.A1(_1031_),
    .A2(_0727_),
    .A3(_0728_),
    .B1(_1032_),
    .X(_0729_));
 sky130_fd_sc_hd__nor2_2 _1360_ (.A(_0922_),
    .B(_1033_),
    .Y(_0730_));
 sky130_fd_sc_hd__or3b_2 _1361_ (.A(_1106_),
    .B(scl_f),
    .C_N(_0730_),
    .X(_0731_));
 sky130_fd_sc_hd__and3b_2 _1362_ (.A_N(_0726_),
    .B(_0729_),
    .C(_0731_),
    .X(_0732_));
 sky130_fd_sc_hd__o311a_2 _1363_ (.A1(_0923_),
    .A2(_0722_),
    .A3(_0725_),
    .B1(_0732_),
    .C1(_1029_),
    .X(_0733_));
 sky130_fd_sc_hd__a21bo_2 _1364_ (.A1(_1028_),
    .A2(_1112_),
    .B1_N(_0733_),
    .X(_0734_));
 sky130_fd_sc_hd__mux2_2 _1365_ (.A0(_0721_),
    .A1(\u_bit.state [2]),
    .S(_0734_),
    .X(_0735_));
 sky130_fd_sc_hd__buf_2 _1366_ (.A(_0735_),
    .X(_0066_));
 sky130_fd_sc_hd__nor2_2 _1367_ (.A(_0925_),
    .B(_0915_),
    .Y(_0736_));
 sky130_fd_sc_hd__nand2_2 _1368_ (.A(_0736_),
    .B(_0724_),
    .Y(_0737_));
 sky130_fd_sc_hd__o221a_2 _1369_ (.A1(\u_bit.cnt [10]),
    .A2(_0982_),
    .B1(_1013_),
    .B2(_1014_),
    .C1(_1015_),
    .X(_1016_));
 sky130_fd_sc_hd__inv_2 _1370_ (.A(_0737_),
    .Y(_0738_));
 sky130_fd_sc_hd__o21a_2 _1371_ (.A1(be_cmd[0]),
    .A2(be_cmd[1]),
    .B1(_1117_),
    .X(_0739_));
 sky130_fd_sc_hd__inv_2 _1372_ (.A(_0728_),
    .Y(_0740_));
 sky130_fd_sc_hd__a31o_2 _1373_ (.A1(_1110_),
    .A2(\u_bit.ret [1]),
    .A3(_0916_),
    .B1(_0740_),
    .X(_0741_));
 sky130_fd_sc_hd__o41a_2 _1374_ (.A1(_0926_),
    .A2(_0738_),
    .A3(_0739_),
    .A4(_0741_),
    .B1(_0720_),
    .X(_0742_));
 sky130_fd_sc_hd__mux2_2 _1375_ (.A0(_0742_),
    .A1(\u_bit.state [1]),
    .S(_0734_),
    .X(_0743_));
 sky130_fd_sc_hd__buf_2 _1376_ (.A(_0743_),
    .X(_0065_));
 sky130_fd_sc_hd__a211o_2 _1377_ (.A1(sda_f_ft1_0),
    .A2(_1115_),
    .B1(_1117_),
    .C1(_0926_),
    .X(_0744_));
 sky130_fd_sc_hd__a31o_2 _1378_ (.A1(_1110_),
    .A2(\u_bit.ret [0]),
    .A3(_0916_),
    .B1(_0744_),
    .X(_0745_));
 sky130_fd_sc_hd__o21a_2 _1379_ (.A1(_0919_),
    .A2(_0745_),
    .B1(_0720_),
    .X(_0746_));
 sky130_fd_sc_hd__o22a_2 _1380_ (.A1(\u_bit.cnt [12]),
    .A2(_0943_),
    .B1(_0998_),
    .B2(_1016_),
    .X(_1017_));
 sky130_fd_sc_hd__mux2_2 _1381_ (.A0(_0746_),
    .A1(_0913_),
    .S(_0734_),
    .X(_0747_));
 sky130_fd_sc_hd__buf_2 _1382_ (.A(_0747_),
    .X(_0064_));
 sky130_fd_sc_hd__and2_2 _1383_ (.A(tout[21]),
    .B(_0640_),
    .X(_0748_));
 sky130_fd_sc_hd__buf_2 _1384_ (.A(_0748_),
    .X(prdata[21]));
 sky130_fd_sc_hd__a22o_2 _1385_ (.A1(\u_regs.presc [13]),
    .A2(_0645_),
    .B1(_0641_),
    .B2(tout[13]),
    .X(prdata[13]));
 sky130_fd_sc_hd__and2_2 _1386_ (.A(tout[18]),
    .B(_0640_),
    .X(_0749_));
 sky130_fd_sc_hd__buf_2 _1387_ (.A(_0749_),
    .X(prdata[18]));
 sky130_fd_sc_hd__a22o_2 _1388_ (.A1(_1110_),
    .A2(_0648_),
    .B1(_0646_),
    .B2(rxd[3]),
    .X(_0750_));
 sky130_fd_sc_hd__a221o_2 _1389_ (.A1(auto_rec),
    .A2(_1187_),
    .B1(_0298_),
    .B2(txd[3]),
    .C1(_0750_),
    .X(_0751_));
 sky130_fd_sc_hd__a22o_2 _1390_ (.A1(\u_regs.int_en [3]),
    .A2(_1259_),
    .B1(_0270_),
    .B2(tout[3]),
    .X(_0752_));
 sky130_fd_sc_hd__a22o_2 _1391_ (.A1(\u_bit.cnt [12]),
    .A2(_0943_),
    .B1(_0988_),
    .B2(\u_bit.cnt [13]),
    .X(_1018_));
 sky130_fd_sc_hd__a221o_2 _1392_ (.A1(\u_regs.flags [3]),
    .A2(_1206_),
    .B1(_1273_),
    .B2(\u_regs.presc [3]),
    .C1(_0752_),
    .X(_0753_));
 sky130_fd_sc_hd__or2_2 _1393_ (.A(_0751_),
    .B(_0753_),
    .X(_0754_));
 sky130_fd_sc_hd__buf_2 _1394_ (.A(_0754_),
    .X(prdata[3]));
 sky130_fd_sc_hd__a22o_2 _1395_ (.A1(\u_regs.flags [6]),
    .A2(_1206_),
    .B1(_0640_),
    .B2(tout[6]),
    .X(_0755_));
 sky130_fd_sc_hd__a22o_2 _1396_ (.A1(\u_regs.presc [6]),
    .A2(_1273_),
    .B1(_0298_),
    .B2(txd[6]),
    .X(_0756_));
 sky130_fd_sc_hd__a22o_2 _1397_ (.A1(\u_regs.int_en [6]),
    .A2(_1259_),
    .B1(_0646_),
    .B2(rxd[6]),
    .X(_0757_));
 sky130_fd_sc_hd__or3_2 _1398_ (.A(_0755_),
    .B(_0756_),
    .C(_0757_),
    .X(_0758_));
 sky130_fd_sc_hd__buf_2 _1399_ (.A(_0758_),
    .X(prdata[6]));
 sky130_fd_sc_hd__inv_2 _1400_ (.A(\u_bit.cnt [3]),
    .Y(_0759_));
 sky130_fd_sc_hd__inv_2 _1401_ (.A(\u_bit.cnt [4]),
    .Y(_0760_));
 sky130_fd_sc_hd__a2111o_2 _1402_ (.A1(be_wbit),
    .A2(_0911_),
    .B1(_0912_),
    .C1(_0916_),
    .D1(_0919_),
    .X(_0920_));
 sky130_fd_sc_hd__o22a_2 _1403_ (.A1(\u_bit.cnt [13]),
    .A2(_0988_),
    .B1(_0991_),
    .B2(\u_bit.cnt [14]),
    .X(_1019_));
 sky130_fd_sc_hd__inv_2 _1404_ (.A(\u_bit.cnt [0]),
    .Y(_0761_));
 sky130_fd_sc_hd__and2b_2 _1405_ (.A_N(_0996_),
    .B(_0656_),
    .X(_0762_));
 sky130_fd_sc_hd__and2_2 _1406_ (.A(_0722_),
    .B(_0736_),
    .X(_0763_));
 sky130_fd_sc_hd__and3_2 _1407_ (.A(scl_f),
    .B(_1025_),
    .C(_0763_),
    .X(_0764_));
 sky130_fd_sc_hd__or2_2 _1408_ (.A(_1025_),
    .B(_0727_),
    .X(_0765_));
 sky130_fd_sc_hd__o221a_2 _1409_ (.A1(_0909_),
    .A2(_0917_),
    .B1(_1033_),
    .B2(scl_f),
    .C1(_0660_),
    .X(_0766_));
 sky130_fd_sc_hd__and3b_2 _1410_ (.A_N(_0764_),
    .B(_0765_),
    .C(_0766_),
    .X(_0767_));
 sky130_fd_sc_hd__or4b_2 _1411_ (.A(_0761_),
    .B(_0965_),
    .C(_0762_),
    .D_N(_0767_),
    .X(_0768_));
 sky130_fd_sc_hd__nor4_4 _1412_ (.A(_0954_),
    .B(_0759_),
    .C(_0760_),
    .D(_0768_),
    .Y(_0769_));
 sky130_fd_sc_hd__and4_2 _1413_ (.A(\u_bit.cnt [5]),
    .B(\u_bit.cnt [6]),
    .C(\u_bit.cnt [7]),
    .D(_0769_),
    .X(_0770_));
 sky130_fd_sc_hd__o21a_2 _1414_ (.A1(_1017_),
    .A2(_1018_),
    .B1(_1019_),
    .X(_1020_));
 sky130_fd_sc_hd__and4_2 _1415_ (.A(\u_bit.cnt [8]),
    .B(\u_bit.cnt [9]),
    .C(\u_bit.cnt [10]),
    .D(_0770_),
    .X(_0771_));
 sky130_fd_sc_hd__and3_2 _1416_ (.A(\u_bit.cnt [12]),
    .B(\u_bit.cnt [11]),
    .C(_0771_),
    .X(_0772_));
 sky130_fd_sc_hd__and2_2 _1417_ (.A(\u_bit.cnt [13]),
    .B(_0772_),
    .X(_0773_));
 sky130_fd_sc_hd__and3_2 _1418_ (.A(\u_bit.cnt [15]),
    .B(\u_bit.cnt [14]),
    .C(_0773_),
    .X(_0774_));
 sky130_fd_sc_hd__nand2_2 _1419_ (.A(\u_bit.cnt [16]),
    .B(_0774_),
    .Y(_0775_));
 sky130_fd_sc_hd__inv_2 _1420_ (.A(_0997_),
    .Y(_0776_));
 sky130_fd_sc_hd__and2b_2 _1421_ (.A_N(_0762_),
    .B(_0767_),
    .X(_0777_));
 sky130_fd_sc_hd__o31ai_2 _1422_ (.A1(_0919_),
    .A2(_1115_),
    .A3(_0740_),
    .B1(_1025_),
    .Y(_0778_));
 sky130_fd_sc_hd__and4_2 _1423_ (.A(_0655_),
    .B(_0725_),
    .C(_0719_),
    .D(_0778_),
    .X(_0779_));
 sky130_fd_sc_hd__nand3_2 _1424_ (.A(_0776_),
    .B(_0777_),
    .C(_0779_),
    .Y(_0780_));
 sky130_fd_sc_hd__a22o_2 _1425_ (.A1(\u_bit.cnt [15]),
    .A2(_0940_),
    .B1(_0991_),
    .B2(\u_bit.cnt [14]),
    .X(_1021_));
 sky130_fd_sc_hd__o211a_2 _1426_ (.A1(\u_bit.cnt [16]),
    .A2(_0774_),
    .B1(_0775_),
    .C1(_0780_),
    .X(_0063_));
 sky130_fd_sc_hd__a31o_2 _1427_ (.A1(\u_bit.cnt [13]),
    .A2(\u_bit.cnt [14]),
    .A3(_0772_),
    .B1(\u_bit.cnt [15]),
    .X(_0781_));
 sky130_fd_sc_hd__and3b_2 _1428_ (.A_N(_0774_),
    .B(_0780_),
    .C(_0781_),
    .X(_0782_));
 sky130_fd_sc_hd__buf_2 _1429_ (.A(_0782_),
    .X(_0062_));
 sky130_fd_sc_hd__inv_2 _1430_ (.A(_0780_),
    .Y(_0783_));
 sky130_fd_sc_hd__buf_2 _1431_ (.A(_0783_),
    .X(_0784_));
 sky130_fd_sc_hd__a31o_2 _1432_ (.A1(\u_bit.cnt [13]),
    .A2(\u_bit.cnt [14]),
    .A3(_0772_),
    .B1(_0784_),
    .X(_0785_));
 sky130_fd_sc_hd__o21ba_2 _1433_ (.A1(\u_bit.cnt [14]),
    .A2(_0773_),
    .B1_N(_0785_),
    .X(_0061_));
 sky130_fd_sc_hd__or2_2 _1434_ (.A(\u_bit.cnt [13]),
    .B(_0772_),
    .X(_0786_));
 sky130_fd_sc_hd__and3b_2 _1435_ (.A_N(_0773_),
    .B(_0780_),
    .C(_0786_),
    .X(_0787_));
 sky130_fd_sc_hd__o22a_2 _1436_ (.A1(\u_bit.cnt [16]),
    .A2(_0937_),
    .B1(_0940_),
    .B2(\u_bit.cnt [15]),
    .X(_1022_));
 sky130_fd_sc_hd__buf_2 _1437_ (.A(_0787_),
    .X(_0060_));
 sky130_fd_sc_hd__a21o_2 _1438_ (.A1(\u_bit.cnt [11]),
    .A2(_0771_),
    .B1(\u_bit.cnt [12]),
    .X(_0788_));
 sky130_fd_sc_hd__and3b_2 _1439_ (.A_N(_0772_),
    .B(_0780_),
    .C(_0788_),
    .X(_0789_));
 sky130_fd_sc_hd__buf_2 _1440_ (.A(_0789_),
    .X(_0059_));
 sky130_fd_sc_hd__a21oi_2 _1441_ (.A1(\u_bit.cnt [11]),
    .A2(_0771_),
    .B1(_0784_),
    .Y(_0790_));
 sky130_fd_sc_hd__o21a_2 _1442_ (.A1(\u_bit.cnt [11]),
    .A2(_0771_),
    .B1(_0790_),
    .X(_0058_));
 sky130_fd_sc_hd__and3_2 _1443_ (.A(\u_bit.cnt [8]),
    .B(\u_bit.cnt [9]),
    .C(_0770_),
    .X(_0791_));
 sky130_fd_sc_hd__or2_2 _1444_ (.A(\u_bit.cnt [10]),
    .B(_0791_),
    .X(_0792_));
 sky130_fd_sc_hd__and3b_2 _1445_ (.A_N(_0771_),
    .B(_0780_),
    .C(_0792_),
    .X(_0793_));
 sky130_fd_sc_hd__buf_2 _1446_ (.A(_0793_),
    .X(_0057_));
 sky130_fd_sc_hd__o21a_2 _1447_ (.A1(_1020_),
    .A2(_1021_),
    .B1(_1022_),
    .X(_1023_));
 sky130_fd_sc_hd__and2_2 _1448_ (.A(\u_bit.cnt [8]),
    .B(_0770_),
    .X(_0794_));
 sky130_fd_sc_hd__or2_2 _1449_ (.A(\u_bit.cnt [9]),
    .B(_0794_),
    .X(_0795_));
 sky130_fd_sc_hd__and3b_2 _1450_ (.A_N(_0791_),
    .B(_0780_),
    .C(_0795_),
    .X(_0796_));
 sky130_fd_sc_hd__buf_2 _1451_ (.A(_0796_),
    .X(_0056_));
 sky130_fd_sc_hd__nor2_2 _1452_ (.A(_0794_),
    .B(_0784_),
    .Y(_0797_));
 sky130_fd_sc_hd__o21a_2 _1453_ (.A1(\u_bit.cnt [8]),
    .A2(_0770_),
    .B1(_0797_),
    .X(_0055_));
 sky130_fd_sc_hd__and3_2 _1454_ (.A(\u_bit.cnt [5]),
    .B(\u_bit.cnt [6]),
    .C(_0769_),
    .X(_0798_));
 sky130_fd_sc_hd__nor2_2 _1455_ (.A(_0770_),
    .B(_0784_),
    .Y(_0799_));
 sky130_fd_sc_hd__o21a_2 _1456_ (.A1(\u_bit.cnt [7]),
    .A2(_0798_),
    .B1(_0799_),
    .X(_0054_));
 sky130_fd_sc_hd__and2_2 _1457_ (.A(\u_bit.cnt [5]),
    .B(_0769_),
    .X(_0800_));
 sky130_fd_sc_hd__a22o_2 _1458_ (.A1(\u_bit.cnt [17]),
    .A2(_0935_),
    .B1(_0937_),
    .B2(\u_bit.cnt [16]),
    .X(_1024_));
 sky130_fd_sc_hd__nor2_2 _1459_ (.A(_0798_),
    .B(_0784_),
    .Y(_0801_));
 sky130_fd_sc_hd__o21a_2 _1460_ (.A1(\u_bit.cnt [6]),
    .A2(_0800_),
    .B1(_0801_),
    .X(_0053_));
 sky130_fd_sc_hd__nor2_2 _1461_ (.A(\u_bit.cnt [5]),
    .B(_0769_),
    .Y(_0802_));
 sky130_fd_sc_hd__nor3_2 _1462_ (.A(_0800_),
    .B(_0784_),
    .C(_0802_),
    .Y(_0052_));
 sky130_fd_sc_hd__nor2_2 _1463_ (.A(_0954_),
    .B(_0768_),
    .Y(_0803_));
 sky130_fd_sc_hd__and2_2 _1464_ (.A(\u_bit.cnt [3]),
    .B(_0803_),
    .X(_0804_));
 sky130_fd_sc_hd__or2_2 _1465_ (.A(_0769_),
    .B(_0783_),
    .X(_0805_));
 sky130_fd_sc_hd__o21ba_2 _1466_ (.A1(\u_bit.cnt [4]),
    .A2(_0804_),
    .B1_N(_0805_),
    .X(_0051_));
 sky130_fd_sc_hd__nor2_2 _1467_ (.A(_0804_),
    .B(_0784_),
    .Y(_0806_));
 sky130_fd_sc_hd__o21a_2 _1468_ (.A1(\u_bit.cnt [3]),
    .A2(_0803_),
    .B1(_0806_),
    .X(_0050_));
 sky130_fd_sc_hd__o21ai_2 _1469_ (.A1(_1023_),
    .A2(_1024_),
    .B1(_0936_),
    .Y(_1025_));
 sky130_fd_sc_hd__or2_2 _1470_ (.A(_0803_),
    .B(_0784_),
    .X(_0807_));
 sky130_fd_sc_hd__a21oi_2 _1471_ (.A1(_0954_),
    .A2(_0768_),
    .B1(_0807_),
    .Y(_0049_));
 sky130_fd_sc_hd__and2_2 _1472_ (.A(\u_bit.cnt [0]),
    .B(_0777_),
    .X(_0808_));
 sky130_fd_sc_hd__and2_2 _1473_ (.A(_0768_),
    .B(_0780_),
    .X(_0809_));
 sky130_fd_sc_hd__o21a_2 _1474_ (.A1(\u_bit.cnt [1]),
    .A2(_0808_),
    .B1(_0809_),
    .X(_0048_));
 sky130_fd_sc_hd__nor2_2 _1475_ (.A(\u_bit.cnt [0]),
    .B(_0777_),
    .Y(_0810_));
 sky130_fd_sc_hd__nor3_2 _1476_ (.A(_0808_),
    .B(_0784_),
    .C(_0810_),
    .Y(_0047_));
 sky130_fd_sc_hd__a22o_2 _1477_ (.A1(\u_regs.presc [8]),
    .A2(_0645_),
    .B1(_0641_),
    .B2(tout[8]),
    .X(prdata[8]));
 sky130_fd_sc_hd__o32a_2 _1478_ (.A1(_1114_),
    .A2(_0913_),
    .A3(_0910_),
    .B1(_0722_),
    .B2(_0723_),
    .X(_0811_));
 sky130_fd_sc_hd__nand3_2 _1479_ (.A(_0915_),
    .B(_1031_),
    .C(_1111_),
    .Y(_0812_));
 sky130_fd_sc_hd__and2_2 _1480_ (.A(_1025_),
    .B(_0919_),
    .X(_1026_));
 sky130_fd_sc_hd__a41o_2 _1481_ (.A1(_1113_),
    .A2(_0737_),
    .A3(_0811_),
    .A4(_0812_),
    .B1(_0923_),
    .X(_0813_));
 sky130_fd_sc_hd__and2_2 _1482_ (.A(_1109_),
    .B(_0813_),
    .X(_0814_));
 sky130_fd_sc_hd__mux2_2 _1483_ (.A0(be_err[0]),
    .A1(_0730_),
    .S(_0814_),
    .X(_0815_));
 sky130_fd_sc_hd__buf_2 _1484_ (.A(_0815_),
    .X(_0046_));
 sky130_fd_sc_hd__and2_2 _1485_ (.A(tout[23]),
    .B(_0640_),
    .X(_0816_));
 sky130_fd_sc_hd__buf_2 _1486_ (.A(_0816_),
    .X(prdata[23]));
 sky130_fd_sc_hd__a21oi_2 _1487_ (.A1(\u_mon.idle_cnt [11]),
    .A2(_0338_),
    .B1(_1183_),
    .Y(_0817_));
 sky130_fd_sc_hd__o21a_2 _1488_ (.A1(\u_mon.idle_cnt [11]),
    .A2(_0338_),
    .B1(_0817_),
    .X(_0045_));
 sky130_fd_sc_hd__nand2_2 _1489_ (.A(_0913_),
    .B(_1030_),
    .Y(_0818_));
 sky130_fd_sc_hd__a21boi_2 _1490_ (.A1(be_cmd[0]),
    .A2(be_cmd[1]),
    .B1_N(_0739_),
    .Y(_0819_));
 sky130_fd_sc_hd__and2b_2 _1491_ (.A_N(\u_regs.soft_rst ),
    .B(\u_regs.en ),
    .X(_1027_));
 sky130_fd_sc_hd__o211a_2 _1492_ (.A1(_0926_),
    .A2(_0819_),
    .B1(_0660_),
    .C1(_0776_),
    .X(_0820_));
 sky130_fd_sc_hd__mux2_2 _1493_ (.A0(\u_bit.ret [2]),
    .A1(_0818_),
    .S(_0820_),
    .X(_0821_));
 sky130_fd_sc_hd__buf_2 _1494_ (.A(_0821_),
    .X(_0044_));
 sky130_fd_sc_hd__nor2_2 _1495_ (.A(_0926_),
    .B(_0911_),
    .Y(_0822_));
 sky130_fd_sc_hd__mux2_2 _1496_ (.A0(\u_bit.ret [1]),
    .A1(_0822_),
    .S(_0820_),
    .X(_0823_));
 sky130_fd_sc_hd__buf_2 _1497_ (.A(_0823_),
    .X(_0043_));
 sky130_fd_sc_hd__and2b_2 _1498_ (.A_N(_0820_),
    .B(\u_bit.ret [0]),
    .X(_0824_));
 sky130_fd_sc_hd__a31o_2 _1499_ (.A1(_0818_),
    .A2(_0911_),
    .A3(_0820_),
    .B1(_0824_),
    .X(_0042_));
 sky130_fd_sc_hd__nand2_2 _1500_ (.A(\u_mon.nf_cnt [10]),
    .B(_1165_),
    .Y(_0825_));
 sky130_fd_sc_hd__or2_2 _1501_ (.A(\u_mon.nf_cnt [10]),
    .B(_1165_),
    .X(_0826_));
 sky130_fd_sc_hd__buf_2 _1502_ (.A(_1027_),
    .X(_1028_));
 sky130_fd_sc_hd__a31o_2 _1503_ (.A1(_1175_),
    .A2(_0825_),
    .A3(_0826_),
    .B1(_0327_),
    .X(_0041_));
 sky130_fd_sc_hd__o21ba_2 _1504_ (.A1(paddr[2]),
    .A2(\u_regs.int_en [1]),
    .B1_N(_1258_),
    .X(_0827_));
 sky130_fd_sc_hd__a221o_2 _1505_ (.A1(\u_regs.flags [1]),
    .A2(_1206_),
    .B1(_0648_),
    .B2(bus_busy),
    .C1(_0827_),
    .X(_0828_));
 sky130_fd_sc_hd__a22o_2 _1506_ (.A1(flt_en),
    .A2(_1187_),
    .B1(_0270_),
    .B2(tout[1]),
    .X(_0829_));
 sky130_fd_sc_hd__a221o_2 _1507_ (.A1(txd[1]),
    .A2(_0298_),
    .B1(_0646_),
    .B2(rxd[1]),
    .C1(_0829_),
    .X(_0830_));
 sky130_fd_sc_hd__a211o_2 _1508_ (.A1(\u_regs.presc [1]),
    .A2(_0645_),
    .B1(_0828_),
    .C1(_0830_),
    .X(prdata[1]));
 sky130_fd_sc_hd__a22o_2 _1509_ (.A1(\u_regs.int_en [5]),
    .A2(_1259_),
    .B1(_0298_),
    .B2(txd[5]),
    .X(_0831_));
 sky130_fd_sc_hd__a22o_2 _1510_ (.A1(tout[5]),
    .A2(_0270_),
    .B1(_0646_),
    .B2(rxd[5]),
    .X(_0832_));
 sky130_fd_sc_hd__a22o_2 _1511_ (.A1(\u_regs.flags [5]),
    .A2(_1206_),
    .B1(_1273_),
    .B2(\u_regs.presc [5]),
    .X(_0833_));
 sky130_fd_sc_hd__or3_2 _1512_ (.A(_0831_),
    .B(_0832_),
    .C(_0833_),
    .X(_0834_));
 sky130_fd_sc_hd__or2b_2 _1513_ (.A(\u_regs.soft_rst ),
    .B_N(\u_regs.en ),
    .X(_0921_));
 sky130_fd_sc_hd__o21ai_2 _1514_ (.A1(_0997_),
    .A2(_1026_),
    .B1(_1028_),
    .Y(_1029_));
 sky130_fd_sc_hd__buf_2 _1515_ (.A(_0834_),
    .X(prdata[5]));
 sky130_fd_sc_hd__a22o_2 _1516_ (.A1(\u_regs.presc [9]),
    .A2(_0645_),
    .B1(_0641_),
    .B2(tout[9]),
    .X(prdata[9]));
 sky130_fd_sc_hd__a22o_2 _1517_ (.A1(\u_regs.int_en [7]),
    .A2(_1259_),
    .B1(_1273_),
    .B2(\u_regs.presc [7]),
    .X(_0835_));
 sky130_fd_sc_hd__a22o_2 _1518_ (.A1(tout[7]),
    .A2(_0270_),
    .B1(_0646_),
    .B2(rxd[7]),
    .X(_0836_));
 sky130_fd_sc_hd__a22o_2 _1519_ (.A1(\u_regs.flags [7]),
    .A2(_1206_),
    .B1(_0298_),
    .B2(txd[7]),
    .X(_0837_));
 sky130_fd_sc_hd__or3_2 _1520_ (.A(_0835_),
    .B(_0836_),
    .C(_0837_),
    .X(_0838_));
 sky130_fd_sc_hd__buf_2 _1521_ (.A(_0838_),
    .X(prdata[7]));
 sky130_fd_sc_hd__or2_2 _1522_ (.A(\u_mon.sda_d ),
    .B(_1183_),
    .X(_0839_));
 sky130_fd_sc_hd__a32o_2 _1523_ (.A1(bus_busy),
    .A2(_1202_),
    .A3(_0839_),
    .B1(_0437_),
    .B2(\u_mon.sda_d ),
    .X(_0040_));
 sky130_fd_sc_hd__a22o_2 _1524_ (.A1(\u_regs.presc [15]),
    .A2(_0645_),
    .B1(_0641_),
    .B2(tout[15]),
    .X(prdata[15]));
 sky130_fd_sc_hd__and3_2 _1525_ (.A(\u_bit.state [1]),
    .B(_0909_),
    .C(\u_bit.state [2]),
    .X(_1030_));
 sky130_fd_sc_hd__a22o_2 _1526_ (.A1(\u_regs.flags [2]),
    .A2(_1206_),
    .B1(_0646_),
    .B2(rxd[2]),
    .X(_0840_));
 sky130_fd_sc_hd__a22o_2 _1527_ (.A1(\u_regs.presc [2]),
    .A2(_1273_),
    .B1(_0648_),
    .B2(rx_nack),
    .X(_0841_));
 sky130_fd_sc_hd__a221o_2 _1528_ (.A1(tout[2]),
    .A2(_0640_),
    .B1(_0298_),
    .B2(txd[2]),
    .C1(_0841_),
    .X(_0842_));
 sky130_fd_sc_hd__a211o_2 _1529_ (.A1(\u_regs.int_en [2]),
    .A2(_1259_),
    .B1(_0840_),
    .C1(_0842_),
    .X(prdata[2]));
 sky130_fd_sc_hd__and2_2 _1530_ (.A(tout[22]),
    .B(_0640_),
    .X(_0843_));
 sky130_fd_sc_hd__buf_2 _1531_ (.A(_0843_),
    .X(prdata[22]));
 sky130_fd_sc_hd__a22o_2 _1532_ (.A1(\u_regs.presc [12]),
    .A2(_0645_),
    .B1(_0641_),
    .B2(tout[12]),
    .X(prdata[12]));
 sky130_fd_sc_hd__a22o_2 _1533_ (.A1(\u_regs.en ),
    .A2(_1187_),
    .B1(_0298_),
    .B2(txd[0]),
    .X(_0844_));
 sky130_fd_sc_hd__a221o_2 _1534_ (.A1(\u_regs.flags [0]),
    .A2(_1206_),
    .B1(_0640_),
    .B2(tout[0]),
    .C1(_0844_),
    .X(_0845_));
 sky130_fd_sc_hd__a22o_2 _1535_ (.A1(\u_regs.int_en [0]),
    .A2(_1259_),
    .B1(_0430_),
    .B2(_0648_),
    .X(_0846_));
 sky130_fd_sc_hd__nand2_2 _1536_ (.A(_0925_),
    .B(_1030_),
    .Y(_1031_));
 sky130_fd_sc_hd__a221o_2 _1537_ (.A1(\u_regs.presc [0]),
    .A2(_1273_),
    .B1(_0646_),
    .B2(rxd[0]),
    .C1(_0846_),
    .X(_0847_));
 sky130_fd_sc_hd__or2_2 _1538_ (.A(_0845_),
    .B(_0847_),
    .X(_0848_));
 sky130_fd_sc_hd__buf_2 _1539_ (.A(_0848_),
    .X(prdata[0]));
 sky130_fd_sc_hd__and3_2 _1540_ (.A(be_valid),
    .B(_1028_),
    .C(_1117_),
    .X(_0849_));
 sky130_fd_sc_hd__mux2_2 _1541_ (.A0(\u_bit.ck ),
    .A1(be_chk),
    .S(_0849_),
    .X(_0850_));
 sky130_fd_sc_hd__buf_2 _1542_ (.A(_0850_),
    .X(_0039_));
 sky130_fd_sc_hd__or2_2 _1543_ (.A(_0922_),
    .B(_0657_),
    .X(_0851_));
 sky130_fd_sc_hd__nor2_2 _1544_ (.A(_0916_),
    .B(_0851_),
    .Y(_0852_));
 sky130_fd_sc_hd__a211o_2 _1545_ (.A1(be_cmd[0]),
    .A2(be_cmd[1]),
    .B1(_0922_),
    .C1(_1111_),
    .X(_0853_));
 sky130_fd_sc_hd__o221a_2 _1546_ (.A1(_0922_),
    .A2(_1113_),
    .B1(_0851_),
    .B2(_0914_),
    .C1(_0853_),
    .X(_0854_));
 sky130_fd_sc_hd__nand2_2 _1547_ (.A(_1028_),
    .B(_1025_),
    .Y(_1032_));
 sky130_fd_sc_hd__o211a_2 _1548_ (.A1(_1032_),
    .A2(_0728_),
    .B1(_0854_),
    .C1(_1108_),
    .X(_0855_));
 sky130_fd_sc_hd__nand2_2 _1549_ (.A(_0913_),
    .B(_0726_),
    .Y(_0856_));
 sky130_fd_sc_hd__o211a_2 _1550_ (.A1(_0923_),
    .A2(_0725_),
    .B1(_0855_),
    .C1(_0856_),
    .X(_0857_));
 sky130_fd_sc_hd__mux2_2 _1551_ (.A0(scl_oe),
    .A1(_0852_),
    .S(_0857_),
    .X(_0858_));
 sky130_fd_sc_hd__buf_2 _1552_ (.A(_0858_),
    .X(_0038_));
 sky130_fd_sc_hd__and2_2 _1553_ (.A(_1155_),
    .B(_1170_),
    .X(_0859_));
 sky130_fd_sc_hd__o31ai_2 _1554_ (.A1(_1153_),
    .A2(_1171_),
    .A3(_0859_),
    .B1(_1180_),
    .Y(_0037_));
 sky130_fd_sc_hd__mux2_2 _1555_ (.A0(\u_bit.ret [3]),
    .A1(_0926_),
    .S(_0820_),
    .X(_0860_));
 sky130_fd_sc_hd__buf_2 _1556_ (.A(_0860_),
    .X(_0036_));
 sky130_fd_sc_hd__and3_2 _1557_ (.A(be_rbit),
    .B(_1225_),
    .C(_0551_),
    .X(_0861_));
 sky130_fd_sc_hd__or2_2 _1558_ (.A(_0913_),
    .B(_0915_),
    .X(_1033_));
 sky130_fd_sc_hd__buf_2 _1559_ (.A(_0861_),
    .X(_0005_));
 sky130_fd_sc_hd__a21oi_2 _1560_ (.A1(_1031_),
    .A2(_0723_),
    .B1(_0923_),
    .Y(_0862_));
 sky130_fd_sc_hd__mux2_2 _1561_ (.A0(be_err[1]),
    .A1(_0862_),
    .S(_0814_),
    .X(_0863_));
 sky130_fd_sc_hd__buf_2 _1562_ (.A(_0863_),
    .X(_0035_));
 sky130_fd_sc_hd__a22o_2 _1563_ (.A1(\u_regs.presc [10]),
    .A2(_0645_),
    .B1(_0641_),
    .B2(tout[10]),
    .X(prdata[10]));
 sky130_fd_sc_hd__inv_2 _1564_ (.A(\u_bit.cnt [17]),
    .Y(_0864_));
 sky130_fd_sc_hd__a21oi_2 _1565_ (.A1(_0864_),
    .A2(_0775_),
    .B1(_0784_),
    .Y(_0034_));
 sky130_fd_sc_hd__a21oi_2 _1566_ (.A1(_1114_),
    .A2(_0918_),
    .B1(_0919_),
    .Y(_0865_));
 sky130_fd_sc_hd__a2bb2o_2 _1567_ (.A1_N(sda_f_ft1_0),
    .A2_N(_0727_),
    .B1(_0723_),
    .B2(_0918_),
    .X(_0866_));
 sky130_fd_sc_hd__or4_2 _1568_ (.A(_0922_),
    .B(_1026_),
    .C(_0763_),
    .D(_0866_),
    .X(_0867_));
 sky130_fd_sc_hd__inv_2 _1569_ (.A(\u_bit.ucnt [23]),
    .Y(_1034_));
 sky130_fd_sc_hd__and3b_2 _1570_ (.A_N(_0867_),
    .B(_0765_),
    .C(_0737_),
    .X(_0868_));
 sky130_fd_sc_hd__mux2_2 _1571_ (.A0(be_rbit),
    .A1(_0865_),
    .S(_0868_),
    .X(_0869_));
 sky130_fd_sc_hd__buf_2 _1572_ (.A(_0869_),
    .X(_0033_));
 sky130_fd_sc_hd__mux2_2 _1573_ (.A0(\u_bit.wb ),
    .A1(be_wbit),
    .S(_0849_),
    .X(_0870_));
 sky130_fd_sc_hd__buf_2 _1574_ (.A(_0870_),
    .X(_0032_));
 sky130_fd_sc_hd__a31o_2 _1575_ (.A1(_1110_),
    .A2(\u_bit.ret [3]),
    .A3(_0916_),
    .B1(_0919_),
    .X(_0871_));
 sky130_fd_sc_hd__a21oi_2 _1576_ (.A1(_0720_),
    .A2(_0871_),
    .B1(_0734_),
    .Y(_0872_));
 sky130_fd_sc_hd__a21oi_2 _1577_ (.A1(_0909_),
    .A2(_0734_),
    .B1(_0872_),
    .Y(_0031_));
 sky130_fd_sc_hd__or2_2 _1578_ (.A(\u_mon.nf_cnt [4]),
    .B(_1160_),
    .X(_0873_));
 sky130_fd_sc_hd__a31o_2 _1579_ (.A1(_1175_),
    .A2(_1161_),
    .A3(_0873_),
    .B1(_0327_),
    .X(_0030_));
 sky130_fd_sc_hd__inv_2 _1580_ (.A(tout[22]),
    .Y(_1035_));
 sky130_fd_sc_hd__a21oi_2 _1581_ (.A1(\u_bit.ucnt [22]),
    .A2(_0670_),
    .B1(\u_bit.ucnt [23]),
    .Y(_0874_));
 sky130_fd_sc_hd__nor2_2 _1582_ (.A(_0678_),
    .B(_0874_),
    .Y(_0029_));
 sky130_fd_sc_hd__and3_2 _1583_ (.A(\u_mon.bf_cnt [5]),
    .B(\u_mon.bf_cnt [4]),
    .C(_1210_),
    .X(_0875_));
 sky130_fd_sc_hd__o21ai_2 _1584_ (.A1(\u_mon.bf_cnt [5]),
    .A2(_0629_),
    .B1(_1197_),
    .Y(_0876_));
 sky130_fd_sc_hd__nor2_2 _1585_ (.A(_0875_),
    .B(_0876_),
    .Y(_0028_));
 sky130_fd_sc_hd__o21ai_2 _1586_ (.A1(\u_mon.bf_cnt [6]),
    .A2(_0875_),
    .B1(_1197_),
    .Y(_0877_));
 sky130_fd_sc_hd__nor2_2 _1587_ (.A(_1211_),
    .B(_0877_),
    .Y(_0027_));
 sky130_fd_sc_hd__and3_2 _1588_ (.A(\u_fsda.cnt [2]),
    .B(\u_fsda.cnt [0]),
    .C(\u_fsda.cnt [1]),
    .X(_0878_));
 sky130_fd_sc_hd__a21o_2 _1589_ (.A1(\u_fsda.cnt [0]),
    .A2(\u_fsda.cnt [1]),
    .B1(\u_fsda.cnt [2]),
    .X(_0879_));
 sky130_fd_sc_hd__nor2_2 _1590_ (.A(sda_f_ft1_0),
    .B(\u_fsda.s ),
    .Y(_0880_));
 sky130_fd_sc_hd__a2bb2o_2 _1591_ (.A1_N(\u_bit.ucnt [22]),
    .A2_N(_1035_),
    .B1(tout[23]),
    .B2(_1034_),
    .X(_1036_));
 sky130_fd_sc_hd__and2_2 _1592_ (.A(sda_f_ft1_0),
    .B(\u_fsda.s ),
    .X(_0881_));
 sky130_fd_sc_hd__nor3_2 _1593_ (.A(_1125_),
    .B(_0880_),
    .C(_0881_),
    .Y(_0882_));
 sky130_fd_sc_hd__and3b_2 _1594_ (.A_N(_0878_),
    .B(_0879_),
    .C(_0882_),
    .X(_0883_));
 sky130_fd_sc_hd__buf_2 _1595_ (.A(_0883_),
    .X(_0016_));
 sky130_fd_sc_hd__or3_2 _1596_ (.A(_1125_),
    .B(_0880_),
    .C(_0881_),
    .X(_0884_));
 sky130_fd_sc_hd__xnor2_2 _1597_ (.A(\u_fsda.cnt [3]),
    .B(_0878_),
    .Y(_0885_));
 sky130_fd_sc_hd__nor2_2 _1598_ (.A(_0884_),
    .B(_0885_),
    .Y(_0017_));
 sky130_fd_sc_hd__o21ai_2 _1599_ (.A1(\u_fsda.cnt [0]),
    .A2(\u_fsda.cnt [1]),
    .B1(_0882_),
    .Y(_0886_));
 sky130_fd_sc_hd__a21oi_2 _1600_ (.A1(\u_fsda.cnt [0]),
    .A2(\u_fsda.cnt [1]),
    .B1(_0886_),
    .Y(_0015_));
 sky130_fd_sc_hd__nor2_2 _1601_ (.A(\u_fsda.cnt [0]),
    .B(_0884_),
    .Y(_0014_));
 sky130_fd_sc_hd__inv_2 _1602_ (.A(tout[21]),
    .Y(_1037_));
 sky130_fd_sc_hd__a21boi_2 _1603_ (.A1(pwdata[4]),
    .A2(_1208_),
    .B1_N(\u_regs.flags [4]),
    .Y(_0887_));
 sky130_fd_sc_hd__o21ba_2 _1604_ (.A1(ev_stuck),
    .A2(_0887_),
    .B1_N(\u_regs.soft_rst ),
    .X(_0022_));
 sky130_fd_sc_hd__o21a_2 _1605_ (.A1(sda_f_ft1_0),
    .A2(_1031_),
    .B1(_0727_),
    .X(_0888_));
 sky130_fd_sc_hd__nor2_2 _1606_ (.A(_1025_),
    .B(_0888_),
    .Y(_0889_));
 sky130_fd_sc_hd__a32o_2 _1607_ (.A1(_1195_),
    .A2(_0916_),
    .A3(_1106_),
    .B1(_0762_),
    .B2(_0925_),
    .X(_0890_));
 sky130_fd_sc_hd__o31a_2 _1608_ (.A1(_0764_),
    .A2(_0889_),
    .A3(_0890_),
    .B1(_1028_),
    .X(_0000_));
 sky130_fd_sc_hd__nor2_2 _1609_ (.A(_1110_),
    .B(\u_fscl.s ),
    .Y(_0891_));
 sky130_fd_sc_hd__and2_2 _1610_ (.A(_1110_),
    .B(\u_fscl.s ),
    .X(_0892_));
 sky130_fd_sc_hd__or3_2 _1611_ (.A(_1128_),
    .B(_0891_),
    .C(_0892_),
    .X(_0893_));
 sky130_fd_sc_hd__nor2_2 _1612_ (.A(\u_fscl.cnt [0]),
    .B(_0893_),
    .Y(_0010_));
 sky130_fd_sc_hd__inv_2 _1613_ (.A(tout[20]),
    .Y(_1038_));
 sky130_fd_sc_hd__a21oi_2 _1614_ (.A1(\u_fscl.cnt [0]),
    .A2(\u_fscl.cnt [1]),
    .B1(_0893_),
    .Y(_0894_));
 sky130_fd_sc_hd__o21a_2 _1615_ (.A1(\u_fscl.cnt [0]),
    .A2(\u_fscl.cnt [1]),
    .B1(_0894_),
    .X(_0011_));
 sky130_fd_sc_hd__and3_2 _1616_ (.A(\u_fscl.cnt [0]),
    .B(\u_fscl.cnt [1]),
    .C(\u_fscl.cnt [2]),
    .X(_0895_));
 sky130_fd_sc_hd__a21oi_2 _1617_ (.A1(\u_fscl.cnt [0]),
    .A2(\u_fscl.cnt [1]),
    .B1(\u_fscl.cnt [2]),
    .Y(_0896_));
 sky130_fd_sc_hd__nor3_2 _1618_ (.A(_0893_),
    .B(_0895_),
    .C(_0896_),
    .Y(_0012_));
 sky130_fd_sc_hd__xnor2_2 _1619_ (.A(\u_fscl.cnt [3]),
    .B(_0895_),
    .Y(_0897_));
 sky130_fd_sc_hd__nor2_2 _1620_ (.A(_0893_),
    .B(_0897_),
    .Y(_0013_));
 sky130_fd_sc_hd__and4_2 _1621_ (.A(_0428_),
    .B(_0488_),
    .C(_0592_),
    .D(_0437_),
    .X(_0898_));
 sky130_fd_sc_hd__buf_2 _1622_ (.A(_0898_),
    .X(_0007_));
 sky130_fd_sc_hd__nand2_2 _1623_ (.A(be_done),
    .B(be_err[1]),
    .Y(_0899_));
 sky130_fd_sc_hd__buf_2 _1624_ (.A(_0921_),
    .X(_0922_));
 sky130_fd_sc_hd__o22a_2 _1625_ (.A1(\u_bit.ucnt [21]),
    .A2(_1037_),
    .B1(\u_bit.ucnt [20]),
    .B2(_1038_),
    .X(_1039_));
 sky130_fd_sc_hd__nor2_2 _1626_ (.A(_1221_),
    .B(_1218_),
    .Y(_0900_));
 sky130_fd_sc_hd__nand2_2 _1627_ (.A(_0488_),
    .B(_0592_),
    .Y(_0901_));
 sky130_fd_sc_hd__nor2_2 _1628_ (.A(_0437_),
    .B(_0901_),
    .Y(_0902_));
 sky130_fd_sc_hd__a221o_2 _1629_ (.A1(be_done),
    .A2(be_err[0]),
    .B1(_0900_),
    .B2(\u_ctrl.hto ),
    .C1(_0902_),
    .X(_0903_));
 sky130_fd_sc_hd__and3_2 _1630_ (.A(_1028_),
    .B(_0899_),
    .C(_0903_),
    .X(_0904_));
 sky130_fd_sc_hd__buf_2 _1631_ (.A(_0904_),
    .X(_0008_));
 sky130_fd_sc_hd__inv_2 _1632_ (.A(be_done),
    .Y(_0905_));
 sky130_fd_sc_hd__a31o_2 _1633_ (.A1(_0905_),
    .A2(\u_ctrl.pend ),
    .A3(_1028_),
    .B1(_0001_),
    .X(_0009_));
 sky130_fd_sc_hd__or4b_2 _1634_ (.A(be_rbit),
    .B(_1218_),
    .C(\u_ctrl.hto ),
    .D_N(_1225_),
    .X(_0906_));
 sky130_fd_sc_hd__o31ai_2 _1635_ (.A1(be_err[0]),
    .A2(_0923_),
    .A3(_0899_),
    .B1(_0906_),
    .Y(_0002_));
 sky130_fd_sc_hd__inv_2 _1636_ (.A(tout[17]),
    .Y(_1040_));
 sky130_fd_sc_hd__and3_2 _1637_ (.A(be_rbit),
    .B(rx_nack),
    .C(\u_ctrl.wr ),
    .X(_0907_));
 sky130_fd_sc_hd__and3_2 _1638_ (.A(_0428_),
    .B(_0900_),
    .C(_0907_),
    .X(_0908_));
 sky130_fd_sc_hd__buf_2 _1639_ (.A(_0908_),
    .X(_0004_));
 sky130_fd_sc_hd__nor3_2 _1640_ (.A(_1221_),
    .B(_0554_),
    .C(_0552_),
    .Y(_0006_));
 sky130_fd_sc_hd__inv_2 _1641_ (.A(tout[16]),
    .Y(_1041_));
 sky130_fd_sc_hd__a22o_2 _1642_ (.A1(_1040_),
    .A2(\u_bit.ucnt [17]),
    .B1(_1041_),
    .B2(\u_bit.ucnt [16]),
    .X(_1042_));
 sky130_fd_sc_hd__inv_2 _1643_ (.A(tout[18]),
    .Y(_1043_));
 sky130_fd_sc_hd__inv_2 _1644_ (.A(tout[19]),
    .Y(_1044_));
 sky130_fd_sc_hd__a22oi_2 _1645_ (.A1(\u_bit.ucnt [19]),
    .A2(_1044_),
    .B1(\u_bit.ucnt [18]),
    .B2(_1043_),
    .Y(_1045_));
 sky130_fd_sc_hd__nor2_2 _1646_ (.A(\u_bit.ucnt [19]),
    .B(_1044_),
    .Y(_1046_));
 sky130_fd_sc_hd__inv_2 _1647_ (.A(_1046_),
    .Y(_1047_));
 sky130_fd_sc_hd__o211a_2 _1648_ (.A1(_1043_),
    .A2(\u_bit.ucnt [18]),
    .B1(_1045_),
    .C1(_1047_),
    .X(_1048_));
 sky130_fd_sc_hd__buf_2 _1649_ (.A(_0922_),
    .X(_0923_));
 sky130_fd_sc_hd__or2_2 _1650_ (.A(_1040_),
    .B(\u_bit.ucnt [17]),
    .X(_1049_));
 sky130_fd_sc_hd__nor2_2 _1651_ (.A(_1045_),
    .B(_1046_),
    .Y(_1050_));
 sky130_fd_sc_hd__and2_2 _1652_ (.A(_1038_),
    .B(\u_bit.ucnt [20]),
    .X(_1051_));
 sky130_fd_sc_hd__a311o_2 _1653_ (.A1(_1042_),
    .A2(_1048_),
    .A3(_1049_),
    .B1(_1050_),
    .C1(_1051_),
    .X(_1052_));
 sky130_fd_sc_hd__a22o_2 _1654_ (.A1(\u_bit.ucnt [22]),
    .A2(_1035_),
    .B1(\u_bit.ucnt [21]),
    .B2(_1037_),
    .X(_1053_));
 sky130_fd_sc_hd__a21oi_2 _1655_ (.A1(_1039_),
    .A2(_1052_),
    .B1(_1053_),
    .Y(_1054_));
 sky130_fd_sc_hd__inv_2 _1656_ (.A(tout[13]),
    .Y(_1055_));
 sky130_fd_sc_hd__inv_2 _1657_ (.A(\u_bit.ucnt [12]),
    .Y(_1056_));
 sky130_fd_sc_hd__inv_2 _1658_ (.A(\u_bit.ucnt [8]),
    .Y(_1057_));
 sky130_fd_sc_hd__inv_2 _1659_ (.A(\u_bit.ucnt [9]),
    .Y(_1058_));
 sky130_fd_sc_hd__a21oi_2 _1660_ (.A1(_0910_),
    .A2(_0920_),
    .B1(_0923_),
    .Y(_0924_));
 sky130_fd_sc_hd__o22a_2 _1661_ (.A1(tout[8]),
    .A2(_1057_),
    .B1(_1058_),
    .B2(tout[9]),
    .X(_1059_));
 sky130_fd_sc_hd__inv_2 _1662_ (.A(tout[6]),
    .Y(_1060_));
 sky130_fd_sc_hd__inv_2 _1663_ (.A(tout[7]),
    .Y(_1061_));
 sky130_fd_sc_hd__o22a_2 _1664_ (.A1(\u_bit.ucnt [6]),
    .A2(_1060_),
    .B1(\u_bit.ucnt [7]),
    .B2(_1061_),
    .X(_1062_));
 sky130_fd_sc_hd__inv_2 _1665_ (.A(tout[5]),
    .Y(_1063_));
 sky130_fd_sc_hd__inv_2 _1666_ (.A(tout[3]),
    .Y(_1064_));
 sky130_fd_sc_hd__inv_2 _1667_ (.A(tout[0]),
    .Y(_1065_));
 sky130_fd_sc_hd__inv_2 _1668_ (.A(tout[1]),
    .Y(_1066_));
 sky130_fd_sc_hd__o22a_2 _1669_ (.A1(_1065_),
    .A2(\u_bit.ucnt [0]),
    .B1(\u_bit.ucnt [1]),
    .B2(_1066_),
    .X(_1067_));
 sky130_fd_sc_hd__inv_2 _1670_ (.A(tout[2]),
    .Y(_1068_));
 sky130_fd_sc_hd__inv_2 _1671_ (.A(\u_bit.state [0]),
    .Y(_0925_));
 sky130_fd_sc_hd__a22o_2 _1672_ (.A1(\u_bit.ucnt [2]),
    .A2(_1068_),
    .B1(_1066_),
    .B2(\u_bit.ucnt [1]),
    .X(_1069_));
 sky130_fd_sc_hd__inv_2 _1673_ (.A(\u_bit.ucnt [2]),
    .Y(_1070_));
 sky130_fd_sc_hd__nand2_2 _1674_ (.A(_1070_),
    .B(tout[2]),
    .Y(_1071_));
 sky130_fd_sc_hd__o221a_2 _1675_ (.A1(_1064_),
    .A2(\u_bit.ucnt [3]),
    .B1(_1067_),
    .B2(_1069_),
    .C1(_1071_),
    .X(_1072_));
 sky130_fd_sc_hd__inv_2 _1676_ (.A(tout[4]),
    .Y(_1073_));
 sky130_fd_sc_hd__a22o_2 _1677_ (.A1(\u_bit.ucnt [4]),
    .A2(_1073_),
    .B1(_1064_),
    .B2(\u_bit.ucnt [3]),
    .X(_1074_));
 sky130_fd_sc_hd__o22a_2 _1678_ (.A1(\u_bit.ucnt [4]),
    .A2(_1073_),
    .B1(\u_bit.ucnt [5]),
    .B2(_1063_),
    .X(_1075_));
 sky130_fd_sc_hd__o21a_2 _1679_ (.A1(_1072_),
    .A2(_1074_),
    .B1(_1075_),
    .X(_1076_));
 sky130_fd_sc_hd__a221o_2 _1680_ (.A1(\u_bit.ucnt [6]),
    .A2(_1060_),
    .B1(_1063_),
    .B2(\u_bit.ucnt [5]),
    .C1(_1076_),
    .X(_1077_));
 sky130_fd_sc_hd__inv_2 _1681_ (.A(\u_bit.ucnt [7]),
    .Y(_1078_));
 sky130_fd_sc_hd__nor2_2 _1682_ (.A(_0925_),
    .B(_0910_),
    .Y(_0926_));
 sky130_fd_sc_hd__o2bb2a_2 _1683_ (.A1_N(_1062_),
    .A2_N(_1077_),
    .B1(_1078_),
    .B2(tout[7]),
    .X(_1079_));
 sky130_fd_sc_hd__a21o_2 _1684_ (.A1(tout[8]),
    .A2(_1057_),
    .B1(_1079_),
    .X(_1080_));
 sky130_fd_sc_hd__inv_2 _1685_ (.A(tout[10]),
    .Y(_1081_));
 sky130_fd_sc_hd__inv_2 _1686_ (.A(tout[11]),
    .Y(_1082_));
 sky130_fd_sc_hd__a22o_2 _1687_ (.A1(\u_bit.ucnt [10]),
    .A2(_1081_),
    .B1(\u_bit.ucnt [11]),
    .B2(_1082_),
    .X(_1083_));
 sky130_fd_sc_hd__inv_2 _1688_ (.A(tout[9]),
    .Y(_1084_));
 sky130_fd_sc_hd__o22a_2 _1689_ (.A1(_1082_),
    .A2(\u_bit.ucnt [11]),
    .B1(\u_bit.ucnt [9]),
    .B2(_1084_),
    .X(_1085_));
 sky130_fd_sc_hd__o21ai_2 _1690_ (.A1(\u_bit.ucnt [10]),
    .A2(_1081_),
    .B1(_1085_),
    .Y(_1086_));
 sky130_fd_sc_hd__a211o_2 _1691_ (.A1(_1059_),
    .A2(_1080_),
    .B1(_1083_),
    .C1(_1086_),
    .X(_1087_));
 sky130_fd_sc_hd__o21ai_2 _1692_ (.A1(_1082_),
    .A2(\u_bit.ucnt [11]),
    .B1(_1083_),
    .Y(_1088_));
 sky130_fd_sc_hd__and3_2 _1693_ (.A(\u_regs.presc [2]),
    .B(\u_regs.presc [1]),
    .C(\u_regs.presc [0]),
    .X(_0927_));
 sky130_fd_sc_hd__o211a_2 _1694_ (.A1(_1056_),
    .A2(tout[12]),
    .B1(_1087_),
    .C1(_1088_),
    .X(_1089_));
 sky130_fd_sc_hd__inv_2 _1695_ (.A(\u_bit.ucnt [13]),
    .Y(_1090_));
 sky130_fd_sc_hd__inv_2 _1696_ (.A(tout[14]),
    .Y(_1091_));
 sky130_fd_sc_hd__inv_2 _1697_ (.A(tout[15]),
    .Y(_1092_));
 sky130_fd_sc_hd__a22o_2 _1698_ (.A1(\u_bit.ucnt [14]),
    .A2(_1091_),
    .B1(\u_bit.ucnt [15]),
    .B2(_1092_),
    .X(_1093_));
 sky130_fd_sc_hd__o22a_2 _1699_ (.A1(\u_bit.ucnt [14]),
    .A2(_1091_),
    .B1(\u_bit.ucnt [15]),
    .B2(_1092_),
    .X(_1094_));
 sky130_fd_sc_hd__or2b_2 _1700_ (.A(_1093_),
    .B_N(_1094_),
    .X(_1095_));
 sky130_fd_sc_hd__a221o_2 _1701_ (.A1(_1090_),
    .A2(tout[13]),
    .B1(tout[12]),
    .B2(_1056_),
    .C1(_1095_),
    .X(_1096_));
 sky130_fd_sc_hd__a211o_2 _1702_ (.A1(\u_bit.ucnt [13]),
    .A2(_1055_),
    .B1(_1089_),
    .C1(_1096_),
    .X(_1097_));
 sky130_fd_sc_hd__o21ai_2 _1703_ (.A1(_1092_),
    .A2(\u_bit.ucnt [15]),
    .B1(_1093_),
    .Y(_1098_));
 sky130_fd_sc_hd__and2_2 _1704_ (.A(\u_regs.presc [3]),
    .B(_0927_),
    .X(_0928_));
 sky130_fd_sc_hd__o31a_2 _1705_ (.A1(_1090_),
    .A2(tout[13]),
    .A3(_1095_),
    .B1(_1098_),
    .X(_1099_));
 sky130_fd_sc_hd__or4b_2 _1706_ (.A(_1053_),
    .B(_1042_),
    .C(_1036_),
    .D_N(_1039_),
    .X(_1100_));
 sky130_fd_sc_hd__inv_2 _1707_ (.A(tout[23]),
    .Y(_1101_));
 sky130_fd_sc_hd__a21oi_2 _1708_ (.A1(_1101_),
    .A2(\u_bit.ucnt [23]),
    .B1(_1051_),
    .Y(_1102_));
 sky130_fd_sc_hd__o211a_2 _1709_ (.A1(_1041_),
    .A2(\u_bit.ucnt [16]),
    .B1(_1102_),
    .C1(_1049_),
    .X(_1103_));
 sky130_fd_sc_hd__and3b_2 _1710_ (.A_N(_1100_),
    .B(_1048_),
    .C(_1103_),
    .X(_1104_));
 sky130_fd_sc_hd__a21bo_2 _1711_ (.A1(_1097_),
    .A2(_1099_),
    .B1_N(_1104_),
    .X(_1105_));
 sky130_fd_sc_hd__o221ai_2 _1712_ (.A1(tout[23]),
    .A2(_1034_),
    .B1(_1036_),
    .B2(_1054_),
    .C1(_1105_),
    .Y(_1106_));
 sky130_fd_sc_hd__nor3_2 _1713_ (.A(_0922_),
    .B(_1033_),
    .C(_1106_),
    .Y(_1107_));
 sky130_fd_sc_hd__inv_2 _1714_ (.A(_1107_),
    .Y(_1108_));
 sky130_fd_sc_hd__and2b_2 _1715_ (.A_N(be_cmd[0]),
    .B(be_cmd[1]),
    .X(_0911_));
 sky130_fd_sc_hd__and4_2 _1716_ (.A(\u_regs.presc [4]),
    .B(\u_regs.presc [6]),
    .C(\u_regs.presc [5]),
    .D(_0928_),
    .X(_0929_));
 sky130_fd_sc_hd__o21a_2 _1717_ (.A1(_1031_),
    .A2(_1032_),
    .B1(_1108_),
    .X(_1109_));
 sky130_fd_sc_hd__buf_2 _1718_ (.A(scl_f),
    .X(_1110_));
 sky130_fd_sc_hd__or4_2 _1719_ (.A(\u_bit.state [0]),
    .B(\u_bit.state [1]),
    .C(\u_bit.state [3]),
    .D(\u_bit.state [2]),
    .X(_1111_));
 sky130_fd_sc_hd__nor2_2 _1720_ (.A(be_valid),
    .B(_1111_),
    .Y(_1112_));
 sky130_fd_sc_hd__a21oi_2 _1721_ (.A1(_1110_),
    .A2(_0916_),
    .B1(_1112_),
    .Y(_1113_));
 sky130_fd_sc_hd__inv_2 _1722_ (.A(sda_f_ft1_1),
    .Y(_1114_));
 sky130_fd_sc_hd__nor2_2 _1723_ (.A(_0913_),
    .B(_0910_),
    .Y(_1115_));
 sky130_fd_sc_hd__and2_2 _1724_ (.A(_0925_),
    .B(_0914_),
    .X(_1116_));
 sky130_fd_sc_hd__and2b_2 _1725_ (.A_N(\u_bit.state [2]),
    .B(_1116_),
    .X(_1117_));
 sky130_fd_sc_hd__and3_2 _1726_ (.A(be_cmd[0]),
    .B(be_cmd[1]),
    .C(_1117_),
    .X(_1118_));
 sky130_fd_sc_hd__and3_2 _1727_ (.A(\u_regs.presc [8]),
    .B(\u_regs.presc [7]),
    .C(_0929_),
    .X(_0930_));
 sky130_fd_sc_hd__a21oi_2 _1728_ (.A1(_1114_),
    .A2(_1115_),
    .B1(_1118_),
    .Y(_1119_));
 sky130_fd_sc_hd__or3_2 _1729_ (.A(_1030_),
    .B(_0919_),
    .C(_1116_),
    .X(_1120_));
 sky130_fd_sc_hd__a31o_2 _1730_ (.A1(_1113_),
    .A2(_1119_),
    .A3(_1120_),
    .B1(_0923_),
    .X(_1121_));
 sky130_fd_sc_hd__and3_2 _1731_ (.A(_1029_),
    .B(_1109_),
    .C(_1121_),
    .X(_1122_));
 sky130_fd_sc_hd__mux2_2 _1732_ (.A0(sda_oe),
    .A1(_0924_),
    .S(_1122_),
    .X(_1123_));
 sky130_fd_sc_hd__buf_2 _1733_ (.A(_1123_),
    .X(_0257_));
 sky130_fd_sc_hd__or4b_2 _1734_ (.A(\u_fsda.cnt [2]),
    .B(\u_fsda.cnt [3]),
    .C(\u_fsda.cnt [0]),
    .D_N(\u_fsda.cnt [1]),
    .X(_1124_));
 sky130_fd_sc_hd__nand2_2 _1735_ (.A(flt_en),
    .B(_1124_),
    .Y(_1125_));
 sky130_fd_sc_hd__mux2_2 _1736_ (.A0(sda_f_ft1_1),
    .A1(\u_fsda.s ),
    .S(_1125_),
    .X(_1126_));
 sky130_fd_sc_hd__buf_2 _1737_ (.A(_1126_),
    .X(_0256_));
 sky130_fd_sc_hd__and2_2 _1738_ (.A(\u_regs.presc [9]),
    .B(_0930_),
    .X(_0931_));
 sky130_fd_sc_hd__or4b_2 _1739_ (.A(\u_fscl.cnt [0]),
    .B(\u_fscl.cnt [2]),
    .C(\u_fscl.cnt [3]),
    .D_N(\u_fscl.cnt [1]),
    .X(_1127_));
 sky130_fd_sc_hd__nand2_2 _1740_ (.A(flt_en),
    .B(_1127_),
    .Y(_1128_));
 sky130_fd_sc_hd__mux2_2 _1741_ (.A0(_1110_),
    .A1(\u_fscl.s ),
    .S(_1128_),
    .X(_1129_));
 sky130_fd_sc_hd__buf_2 _1742_ (.A(_1129_),
    .X(_0255_));
 sky130_fd_sc_hd__nand2_2 _1743_ (.A(_0960_),
    .B(_0964_),
    .Y(_1130_));
 sky130_fd_sc_hd__o22a_2 _1744_ (.A1(\u_mon.bf_cnt [3]),
    .A2(_1130_),
    .B1(_0999_),
    .B2(\u_mon.bf_cnt [2]),
    .X(_1131_));
 sky130_fd_sc_hd__a221o_2 _1745_ (.A1(\u_mon.bf_cnt [4]),
    .A2(_1004_),
    .B1(_1130_),
    .B2(\u_mon.bf_cnt [3]),
    .C1(_1131_),
    .X(_1132_));
 sky130_fd_sc_hd__o221a_2 _1746_ (.A1(\u_mon.bf_cnt [4]),
    .A2(_1004_),
    .B1(_0971_),
    .B2(\u_mon.bf_cnt [5]),
    .C1(_1132_),
    .X(_1133_));
 sky130_fd_sc_hd__a221o_2 _1747_ (.A1(\u_mon.bf_cnt [5]),
    .A2(_0971_),
    .B1(_0952_),
    .B2(\u_mon.bf_cnt [6]),
    .C1(_1133_),
    .X(_1134_));
 sky130_fd_sc_hd__o22a_2 _1748_ (.A1(\u_mon.bf_cnt [6]),
    .A2(_0952_),
    .B1(_0951_),
    .B2(\u_mon.bf_cnt [7]),
    .X(_1135_));
 sky130_fd_sc_hd__and3_2 _1749_ (.A(\u_regs.presc [10]),
    .B(\u_regs.presc [11]),
    .C(_0931_),
    .X(_0932_));
 sky130_fd_sc_hd__a22o_2 _1750_ (.A1(\u_mon.bf_cnt [8]),
    .A2(_0948_),
    .B1(_0951_),
    .B2(\u_mon.bf_cnt [7]),
    .X(_1136_));
 sky130_fd_sc_hd__a21o_2 _1751_ (.A1(_1134_),
    .A2(_1135_),
    .B1(_1136_),
    .X(_1137_));
 sky130_fd_sc_hd__o221a_2 _1752_ (.A1(\u_mon.bf_cnt [9]),
    .A2(_0946_),
    .B1(_0948_),
    .B2(\u_mon.bf_cnt [8]),
    .C1(_1137_),
    .X(_1138_));
 sky130_fd_sc_hd__a221o_2 _1753_ (.A1(\u_mon.bf_cnt [9]),
    .A2(_0946_),
    .B1(_0979_),
    .B2(\u_mon.bf_cnt [10]),
    .C1(_1138_),
    .X(_1139_));
 sky130_fd_sc_hd__o221a_2 _1754_ (.A1(\u_mon.bf_cnt [10]),
    .A2(_0979_),
    .B1(_0982_),
    .B2(\u_mon.bf_cnt [11]),
    .C1(_1139_),
    .X(_1140_));
 sky130_fd_sc_hd__a22o_2 _1755_ (.A1(\u_mon.bf_cnt [12]),
    .A2(_0945_),
    .B1(_0982_),
    .B2(\u_mon.bf_cnt [11]),
    .X(_1141_));
 sky130_fd_sc_hd__o22a_2 _1756_ (.A1(\u_mon.bf_cnt [13]),
    .A2(_0943_),
    .B1(_0945_),
    .B2(\u_mon.bf_cnt [12]),
    .X(_1142_));
 sky130_fd_sc_hd__o21a_2 _1757_ (.A1(_1140_),
    .A2(_1141_),
    .B1(_1142_),
    .X(_1143_));
 sky130_fd_sc_hd__a221o_2 _1758_ (.A1(\u_mon.bf_cnt [13]),
    .A2(_0943_),
    .B1(_0988_),
    .B2(\u_mon.bf_cnt [14]),
    .C1(_1143_),
    .X(_1144_));
 sky130_fd_sc_hd__o221a_2 _1759_ (.A1(\u_mon.bf_cnt [14]),
    .A2(_0988_),
    .B1(_0991_),
    .B2(\u_mon.bf_cnt [15]),
    .C1(_1144_),
    .X(_1145_));
 sky130_fd_sc_hd__and2_2 _1760_ (.A(\u_regs.presc [12]),
    .B(_0932_),
    .X(_0933_));
 sky130_fd_sc_hd__a22o_2 _1761_ (.A1(\u_mon.bf_cnt [16]),
    .A2(_0940_),
    .B1(_0991_),
    .B2(\u_mon.bf_cnt [15]),
    .X(_1146_));
 sky130_fd_sc_hd__or2_2 _1762_ (.A(\u_mon.bf_cnt [17]),
    .B(_0937_),
    .X(_1147_));
 sky130_fd_sc_hd__o221a_2 _1763_ (.A1(\u_mon.bf_cnt [16]),
    .A2(_0940_),
    .B1(_1145_),
    .B2(_1146_),
    .C1(_1147_),
    .X(_1148_));
 sky130_fd_sc_hd__a22o_2 _1764_ (.A1(\u_mon.bf_cnt [18]),
    .A2(_0935_),
    .B1(_0937_),
    .B2(\u_mon.bf_cnt [17]),
    .X(_1149_));
 sky130_fd_sc_hd__o22ai_2 _1765_ (.A1(\u_mon.bf_cnt [18]),
    .A2(_0935_),
    .B1(_1148_),
    .B2(_1149_),
    .Y(_1150_));
 sky130_fd_sc_hd__nor2_2 _1766_ (.A(bus_busy),
    .B(_1150_),
    .Y(_1151_));
 sky130_fd_sc_hd__or3_2 _1767_ (.A(sda_oe),
    .B(scl_oe),
    .C(_1151_),
    .X(_1152_));
 sky130_fd_sc_hd__buf_2 _1768_ (.A(_1152_),
    .X(_1153_));
 sky130_fd_sc_hd__buf_2 _1769_ (.A(_1153_),
    .X(_1154_));
 sky130_fd_sc_hd__inv_2 _1770_ (.A(\u_mon.nf_cnt [17]),
    .Y(_1155_));
 sky130_fd_sc_hd__and3_2 _1771_ (.A(\u_regs.presc [13]),
    .B(\u_regs.presc [14]),
    .C(_0933_),
    .X(_0934_));
 sky130_fd_sc_hd__inv_2 _1772_ (.A(\u_mon.nf_cnt [5]),
    .Y(_1156_));
 sky130_fd_sc_hd__inv_2 _1773_ (.A(\u_mon.nf_cnt [2]),
    .Y(_1157_));
 sky130_fd_sc_hd__nand2_2 _1774_ (.A(\u_mon.nf_cnt [0]),
    .B(\u_mon.nf_cnt [1]),
    .Y(_1158_));
 sky130_fd_sc_hd__nor2_2 _1775_ (.A(_1157_),
    .B(_1158_),
    .Y(_1159_));
 sky130_fd_sc_hd__and2_2 _1776_ (.A(\u_mon.nf_cnt [3]),
    .B(_1159_),
    .X(_1160_));
 sky130_fd_sc_hd__nand2_2 _1777_ (.A(\u_mon.nf_cnt [4]),
    .B(_1160_),
    .Y(_1161_));
 sky130_fd_sc_hd__nor2_2 _1778_ (.A(_1156_),
    .B(_1161_),
    .Y(_1162_));
 sky130_fd_sc_hd__and2_2 _1779_ (.A(\u_mon.nf_cnt [6]),
    .B(_1162_),
    .X(_1163_));
 sky130_fd_sc_hd__and3_2 _1780_ (.A(\u_mon.nf_cnt [7]),
    .B(\u_mon.nf_cnt [8]),
    .C(_1163_),
    .X(_1164_));
 sky130_fd_sc_hd__and2_2 _1781_ (.A(\u_mon.nf_cnt [9]),
    .B(_1164_),
    .X(_1165_));
 sky130_fd_sc_hd__nand2_2 _1782_ (.A(\u_regs.presc [15]),
    .B(_0934_),
    .Y(_0935_));
 sky130_fd_sc_hd__and3_2 _1783_ (.A(\u_mon.nf_cnt [11]),
    .B(\u_mon.nf_cnt [10]),
    .C(_1165_),
    .X(_1166_));
 sky130_fd_sc_hd__and2_2 _1784_ (.A(\u_mon.nf_cnt [12]),
    .B(_1166_),
    .X(_1167_));
 sky130_fd_sc_hd__and3_2 _1785_ (.A(\u_mon.nf_cnt [13]),
    .B(\u_mon.nf_cnt [14]),
    .C(_1167_),
    .X(_1168_));
 sky130_fd_sc_hd__and2_2 _1786_ (.A(\u_mon.nf_cnt [15]),
    .B(_1168_),
    .X(_1169_));
 sky130_fd_sc_hd__nand2_2 _1787_ (.A(\u_mon.nf_cnt [16]),
    .B(_1169_),
    .Y(_1170_));
 sky130_fd_sc_hd__nor2_2 _1788_ (.A(_1155_),
    .B(_1170_),
    .Y(_1171_));
 sky130_fd_sc_hd__nor2_2 _1789_ (.A(\u_mon.nf_cnt [18]),
    .B(_1171_),
    .Y(_1172_));
 sky130_fd_sc_hd__and2_2 _1790_ (.A(\u_mon.nf_cnt [18]),
    .B(_1171_),
    .X(_1173_));
 sky130_fd_sc_hd__nor3_2 _1791_ (.A(sda_oe),
    .B(scl_oe),
    .C(_1151_),
    .Y(_1174_));
 sky130_fd_sc_hd__buf_2 _1792_ (.A(_1174_),
    .X(_1175_));
 sky130_fd_sc_hd__or2_2 _1793_ (.A(\u_bit.cnt [17]),
    .B(_0935_),
    .X(_0936_));
 sky130_fd_sc_hd__inv_2 _1794_ (.A(\u_mon.nf_cnt [20]),
    .Y(_1176_));
 sky130_fd_sc_hd__nand2_2 _1795_ (.A(\u_mon.nf_cnt [19]),
    .B(_1173_),
    .Y(_1177_));
 sky130_fd_sc_hd__nor2_2 _1796_ (.A(_1176_),
    .B(_1177_),
    .Y(_1178_));
 sky130_fd_sc_hd__and3_2 _1797_ (.A(\u_mon.nf_cnt [21]),
    .B(\u_mon.nf_cnt [22]),
    .C(_1178_),
    .X(_1179_));
 sky130_fd_sc_hd__nand3_2 _1798_ (.A(\u_mon.nf_cnt [23]),
    .B(_1175_),
    .C(_1179_),
    .Y(_1180_));
 sky130_fd_sc_hd__buf_2 _1799_ (.A(_1180_),
    .X(_1181_));
 sky130_fd_sc_hd__o31ai_2 _1800_ (.A1(_1154_),
    .A2(_1172_),
    .A3(_1173_),
    .B1(_1181_),
    .Y(_0254_));
 sky130_fd_sc_hd__a21oi_2 _1801_ (.A1(\u_mon.idle_cnt [0]),
    .A2(\u_mon.idle_cnt [1]),
    .B1(\u_mon.idle_cnt [2]),
    .Y(_1182_));
 sky130_fd_sc_hd__nand2_2 _1802_ (.A(sda_f_ft1_1),
    .B(_1110_),
    .Y(_1183_));
 sky130_fd_sc_hd__a31o_2 _1803_ (.A1(\u_mon.idle_cnt [2]),
    .A2(\u_mon.idle_cnt [0]),
    .A3(\u_mon.idle_cnt [1]),
    .B1(_1183_),
    .X(_1184_));
 sky130_fd_sc_hd__xnor2_2 _1804_ (.A(\u_regs.presc [15]),
    .B(_0934_),
    .Y(_0937_));
 sky130_fd_sc_hd__nor2_2 _1805_ (.A(_1182_),
    .B(_1184_),
    .Y(_0253_));
 sky130_fd_sc_hd__buf_2 _1806_ (.A(pwdata[2]),
    .X(_1185_));
 sky130_fd_sc_hd__and3_2 _1807_ (.A(penable),
    .B(pwrite),
    .C(psel),
    .X(_1186_));
 sky130_fd_sc_hd__nor4_2 _1808_ (.A(paddr[2]),
    .B(paddr[3]),
    .C(paddr[4]),
    .D(paddr[5]),
    .Y(_1187_));
 sky130_fd_sc_hd__and3_2 _1809_ (.A(_1185_),
    .B(_1186_),
    .C(_1187_),
    .X(_1188_));
 sky130_fd_sc_hd__buf_2 _1810_ (.A(_1188_),
    .X(_0026_));
 sky130_fd_sc_hd__and3_2 _1811_ (.A(\u_mon.bf_cnt [0]),
    .B(\u_mon.bf_cnt [1]),
    .C(_1150_),
    .X(_1189_));
 sky130_fd_sc_hd__buf_2 _1812_ (.A(_1189_),
    .X(_1190_));
 sky130_fd_sc_hd__and4_2 _1813_ (.A(\u_mon.bf_cnt [10]),
    .B(\u_mon.bf_cnt [8]),
    .C(\u_mon.bf_cnt [7]),
    .D(\u_mon.bf_cnt [6]),
    .X(_1191_));
 sky130_fd_sc_hd__and4_2 _1814_ (.A(\u_mon.bf_cnt [11]),
    .B(\u_mon.bf_cnt [9]),
    .C(\u_mon.bf_cnt [2]),
    .D(\u_mon.bf_cnt [3]),
    .X(_1192_));
 sky130_fd_sc_hd__a221o_2 _1815_ (.A1(\u_bit.cnt [16]),
    .A2(_0935_),
    .B1(_0937_),
    .B2(\u_bit.cnt [15]),
    .C1(\u_bit.cnt [17]),
    .X(_0938_));
 sky130_fd_sc_hd__and4_2 _1816_ (.A(\u_mon.bf_cnt [5]),
    .B(\u_mon.bf_cnt [4]),
    .C(_1191_),
    .D(_1192_),
    .X(_1193_));
 sky130_fd_sc_hd__and3_2 _1817_ (.A(\u_mon.bf_cnt [12]),
    .B(_1190_),
    .C(_1193_),
    .X(_1194_));
 sky130_fd_sc_hd__inv_2 _1818_ (.A(scl_f),
    .Y(_1195_));
 sky130_fd_sc_hd__nor2_2 _1819_ (.A(_1114_),
    .B(_1195_),
    .Y(_1196_));
 sky130_fd_sc_hd__buf_2 _1820_ (.A(_1196_),
    .X(_1197_));
 sky130_fd_sc_hd__o21ai_2 _1821_ (.A1(\u_mon.bf_cnt [13]),
    .A2(_1194_),
    .B1(_1197_),
    .Y(_1198_));
 sky130_fd_sc_hd__a21oi_2 _1822_ (.A1(\u_mon.bf_cnt [13]),
    .A2(_1194_),
    .B1(_1198_),
    .Y(_0252_));
 sky130_fd_sc_hd__or4b_2 _1823_ (.A(\u_mon.idle_cnt [3]),
    .B(\u_mon.idle_cnt [4]),
    .C(\u_mon.idle_cnt [9]),
    .D_N(\u_mon.idle_cnt [2]),
    .X(_1199_));
 sky130_fd_sc_hd__or4_2 _1824_ (.A(\u_mon.idle_cnt [10]),
    .B(\u_mon.idle_cnt [5]),
    .C(\u_mon.idle_cnt [0]),
    .D(\u_mon.idle_cnt [1]),
    .X(_1200_));
 sky130_fd_sc_hd__and4_2 _1825_ (.A(\u_mon.idle_cnt [8]),
    .B(\u_mon.idle_cnt [7]),
    .C(\u_mon.idle_cnt [6]),
    .D(\u_mon.idle_cnt [11]),
    .X(_1201_));
 sky130_fd_sc_hd__and2b_2 _1826_ (.A_N(be_cmd[1]),
    .B(be_cmd[0]),
    .X(_0912_));
 sky130_fd_sc_hd__a31o_2 _1827_ (.A1(\u_regs.presc [13]),
    .A2(\u_regs.presc [12]),
    .A3(_0932_),
    .B1(\u_regs.presc [14]),
    .X(_0939_));
 sky130_fd_sc_hd__or3b_2 _1828_ (.A(_1199_),
    .B(_1200_),
    .C_N(_1201_),
    .X(_1202_));
 sky130_fd_sc_hd__and3b_2 _1829_ (.A_N(\u_mon.idle_cnt [0]),
    .B(_1196_),
    .C(_1202_),
    .X(_1203_));
 sky130_fd_sc_hd__buf_2 _1830_ (.A(_1203_),
    .X(_0251_));
 sky130_fd_sc_hd__buf_2 _1831_ (.A(pwdata[0]),
    .X(_1204_));
 sky130_fd_sc_hd__and2b_2 _1832_ (.A_N(paddr[5]),
    .B(paddr[4]),
    .X(_1205_));
 sky130_fd_sc_hd__and3_2 _1833_ (.A(paddr[2]),
    .B(paddr[3]),
    .C(_1205_),
    .X(_1206_));
 sky130_fd_sc_hd__and2_2 _1834_ (.A(_1186_),
    .B(_1206_),
    .X(_1207_));
 sky130_fd_sc_hd__buf_2 _1835_ (.A(_1207_),
    .X(_1208_));
 sky130_fd_sc_hd__a21boi_2 _1836_ (.A1(_1204_),
    .A2(_1208_),
    .B1_N(\u_regs.flags [0]),
    .Y(_1209_));
 sky130_fd_sc_hd__o21ba_2 _1837_ (.A1(ev_done),
    .A2(_1209_),
    .B1_N(\u_regs.soft_rst ),
    .X(_0018_));
 sky130_fd_sc_hd__nand2b_2 _1838_ (.A_N(_0934_),
    .B(_0939_),
    .Y(_0940_));
 sky130_fd_sc_hd__and3_2 _1839_ (.A(\u_mon.bf_cnt [2]),
    .B(\u_mon.bf_cnt [3]),
    .C(_1190_),
    .X(_1210_));
 sky130_fd_sc_hd__and4_2 _1840_ (.A(\u_mon.bf_cnt [6]),
    .B(\u_mon.bf_cnt [5]),
    .C(\u_mon.bf_cnt [4]),
    .D(_1210_),
    .X(_1211_));
 sky130_fd_sc_hd__and3_2 _1841_ (.A(\u_mon.bf_cnt [8]),
    .B(\u_mon.bf_cnt [7]),
    .C(_1211_),
    .X(_1212_));
 sky130_fd_sc_hd__o21ai_2 _1842_ (.A1(\u_mon.bf_cnt [9]),
    .A2(_1212_),
    .B1(_1197_),
    .Y(_1213_));
 sky130_fd_sc_hd__and2_2 _1843_ (.A(\u_mon.bf_cnt [9]),
    .B(_1212_),
    .X(_1214_));
 sky130_fd_sc_hd__nor2_2 _1844_ (.A(_1213_),
    .B(_1214_),
    .Y(_0250_));
 sky130_fd_sc_hd__or2b_2 _1845_ (.A(\u_ctrl.state [0]),
    .B_N(\u_ctrl.state [2]),
    .X(_1215_));
 sky130_fd_sc_hd__a21oi_2 _1846_ (.A1(be_rbit),
    .A2(\u_ctrl.wr ),
    .B1(\u_ctrl.sto ),
    .Y(_1216_));
 sky130_fd_sc_hd__or3b_2 _1847_ (.A(_1215_),
    .B(\u_ctrl.state [1]),
    .C_N(_1216_),
    .X(_1217_));
 sky130_fd_sc_hd__nand3b_2 _1848_ (.A_N(\u_ctrl.state [1]),
    .B(\u_ctrl.state [2]),
    .C(\u_ctrl.state [0]),
    .Y(_1218_));
 sky130_fd_sc_hd__and2_2 _1849_ (.A(\u_bit.cnt [14]),
    .B(_0940_),
    .X(_0941_));
 sky130_fd_sc_hd__or3b_2 _1850_ (.A(\u_ctrl.hto ),
    .B(_1218_),
    .C_N(be_rbit),
    .X(_1219_));
 sky130_fd_sc_hd__or2_2 _1851_ (.A(\u_ctrl.pend ),
    .B(be_valid),
    .X(_1220_));
 sky130_fd_sc_hd__nand2_2 _1852_ (.A(be_done),
    .B(_1220_),
    .Y(_1221_));
 sky130_fd_sc_hd__o21a_2 _1853_ (.A1(be_err[1]),
    .A2(be_err[0]),
    .B1(be_done),
    .X(_1222_));
 sky130_fd_sc_hd__or2_2 _1854_ (.A(_0922_),
    .B(_1222_),
    .X(_1223_));
 sky130_fd_sc_hd__buf_2 _1855_ (.A(_1223_),
    .X(_1224_));
 sky130_fd_sc_hd__nor2_2 _1856_ (.A(_1221_),
    .B(_1224_),
    .Y(_1225_));
 sky130_fd_sc_hd__a21boi_2 _1857_ (.A1(_1217_),
    .A2(_1219_),
    .B1_N(_1225_),
    .Y(_0003_));
 sky130_fd_sc_hd__a21boi_2 _1858_ (.A1(_1185_),
    .A2(_1208_),
    .B1_N(\u_regs.flags [2]),
    .Y(_1226_));
 sky130_fd_sc_hd__o21ba_2 _1859_ (.A1(ev_arb),
    .A2(_1226_),
    .B1_N(\u_regs.soft_rst ),
    .X(_0020_));
 sky130_fd_sc_hd__a21oi_2 _1860_ (.A1(\u_regs.presc [10]),
    .A2(_0931_),
    .B1(\u_regs.presc [11]),
    .Y(_0942_));
 sky130_fd_sc_hd__and2_2 _1861_ (.A(_1156_),
    .B(_1161_),
    .X(_1227_));
 sky130_fd_sc_hd__o31ai_2 _1862_ (.A1(_1154_),
    .A2(_1162_),
    .A3(_1227_),
    .B1(_1181_),
    .Y(_0249_));
 sky130_fd_sc_hd__and4_2 _1863_ (.A(\u_mon.idle_cnt [2]),
    .B(\u_mon.idle_cnt [3]),
    .C(\u_mon.idle_cnt [0]),
    .D(\u_mon.idle_cnt [1]),
    .X(_1228_));
 sky130_fd_sc_hd__and3_2 _1864_ (.A(\u_mon.idle_cnt [5]),
    .B(\u_mon.idle_cnt [4]),
    .C(_1228_),
    .X(_1229_));
 sky130_fd_sc_hd__and2_2 _1865_ (.A(\u_mon.idle_cnt [6]),
    .B(_1229_),
    .X(_1230_));
 sky130_fd_sc_hd__buf_2 _1866_ (.A(_1196_),
    .X(_1231_));
 sky130_fd_sc_hd__o21ai_2 _1867_ (.A1(\u_mon.idle_cnt [6]),
    .A2(_1229_),
    .B1(_1231_),
    .Y(_1232_));
 sky130_fd_sc_hd__nor2_2 _1868_ (.A(_1230_),
    .B(_1232_),
    .Y(_0248_));
 sky130_fd_sc_hd__and3_2 _1869_ (.A(\u_mon.bf_cnt [14]),
    .B(\u_mon.bf_cnt [13]),
    .C(_1194_),
    .X(_1233_));
 sky130_fd_sc_hd__and3_2 _1870_ (.A(\u_mon.bf_cnt [16]),
    .B(\u_mon.bf_cnt [15]),
    .C(_1233_),
    .X(_1234_));
 sky130_fd_sc_hd__or2_2 _1871_ (.A(_0932_),
    .B(_0942_),
    .X(_0943_));
 sky130_fd_sc_hd__o21ai_2 _1872_ (.A1(\u_mon.bf_cnt [17]),
    .A2(_1234_),
    .B1(_1197_),
    .Y(_1235_));
 sky130_fd_sc_hd__and2_2 _1873_ (.A(\u_mon.bf_cnt [17]),
    .B(_1234_),
    .X(_1236_));
 sky130_fd_sc_hd__nor2_2 _1874_ (.A(_1235_),
    .B(_1236_),
    .Y(_0247_));
 sky130_fd_sc_hd__a21o_2 _1875_ (.A1(_1190_),
    .A2(_1193_),
    .B1(\u_mon.bf_cnt [12]),
    .X(_1237_));
 sky130_fd_sc_hd__and3b_2 _1876_ (.A_N(_1194_),
    .B(_1237_),
    .C(_1196_),
    .X(_1238_));
 sky130_fd_sc_hd__buf_2 _1877_ (.A(_1238_),
    .X(_0246_));
 sky130_fd_sc_hd__and3_2 _1878_ (.A(\u_mon.idle_cnt [7]),
    .B(\u_mon.idle_cnt [6]),
    .C(_1229_),
    .X(_1239_));
 sky130_fd_sc_hd__and3_2 _1879_ (.A(\u_mon.idle_cnt [8]),
    .B(\u_mon.idle_cnt [9]),
    .C(_1239_),
    .X(_1240_));
 sky130_fd_sc_hd__and2_2 _1880_ (.A(\u_mon.idle_cnt [8]),
    .B(_1239_),
    .X(_1241_));
 sky130_fd_sc_hd__o21ai_2 _1881_ (.A1(\u_mon.idle_cnt [9]),
    .A2(_1241_),
    .B1(_1231_),
    .Y(_1242_));
 sky130_fd_sc_hd__and2_2 _1882_ (.A(\u_bit.cnt [11]),
    .B(_0943_),
    .X(_0944_));
 sky130_fd_sc_hd__nor2_2 _1883_ (.A(_1240_),
    .B(_1242_),
    .Y(_0245_));
 sky130_fd_sc_hd__and2_2 _1884_ (.A(\u_mon.bf_cnt [0]),
    .B(_1150_),
    .X(_1243_));
 sky130_fd_sc_hd__o21ai_2 _1885_ (.A1(\u_mon.bf_cnt [0]),
    .A2(_1150_),
    .B1(_1231_),
    .Y(_1244_));
 sky130_fd_sc_hd__nor2_2 _1886_ (.A(_1243_),
    .B(_1244_),
    .Y(_0244_));
 sky130_fd_sc_hd__and2_2 _1887_ (.A(\u_mon.bf_cnt [15]),
    .B(_1233_),
    .X(_1245_));
 sky130_fd_sc_hd__o21ai_2 _1888_ (.A1(\u_mon.bf_cnt [16]),
    .A2(_1245_),
    .B1(_1231_),
    .Y(_1246_));
 sky130_fd_sc_hd__nor2_2 _1889_ (.A(_1234_),
    .B(_1246_),
    .Y(_0243_));
 sky130_fd_sc_hd__o21ai_2 _1890_ (.A1(\u_mon.bf_cnt [10]),
    .A2(_1214_),
    .B1(_1196_),
    .Y(_1247_));
 sky130_fd_sc_hd__a21oi_2 _1891_ (.A1(\u_mon.bf_cnt [10]),
    .A2(_1214_),
    .B1(_1247_),
    .Y(_0242_));
 sky130_fd_sc_hd__nor2_2 _1892_ (.A(\u_mon.nf_cnt [12]),
    .B(_1166_),
    .Y(_1248_));
 sky130_fd_sc_hd__xnor2_2 _1893_ (.A(\u_regs.presc [10]),
    .B(_0931_),
    .Y(_0945_));
 sky130_fd_sc_hd__o31ai_2 _1894_ (.A1(_1154_),
    .A2(_1167_),
    .A3(_1248_),
    .B1(_1181_),
    .Y(_0241_));
 sky130_fd_sc_hd__a21o_2 _1895_ (.A1(\u_mon.bf_cnt [7]),
    .A2(_1211_),
    .B1(\u_mon.bf_cnt [8]),
    .X(_1249_));
 sky130_fd_sc_hd__and3b_2 _1896_ (.A_N(_1212_),
    .B(_1249_),
    .C(_1196_),
    .X(_1250_));
 sky130_fd_sc_hd__buf_2 _1897_ (.A(_1250_),
    .X(_0240_));
 sky130_fd_sc_hd__o21ai_2 _1898_ (.A1(\u_mon.idle_cnt [7]),
    .A2(_1230_),
    .B1(_1231_),
    .Y(_1251_));
 sky130_fd_sc_hd__nor2_2 _1899_ (.A(_1239_),
    .B(_1251_),
    .Y(_0239_));
 sky130_fd_sc_hd__o21ai_2 _1900_ (.A1(\u_mon.idle_cnt [8]),
    .A2(_1239_),
    .B1(_1231_),
    .Y(_1252_));
 sky130_fd_sc_hd__nor2_2 _1901_ (.A(_1241_),
    .B(_1252_),
    .Y(_0238_));
 sky130_fd_sc_hd__nand2_2 _1902_ (.A(_1190_),
    .B(_1193_),
    .Y(_1253_));
 sky130_fd_sc_hd__a31o_2 _1903_ (.A1(\u_mon.bf_cnt [9]),
    .A2(\u_mon.bf_cnt [10]),
    .A3(_1212_),
    .B1(\u_mon.bf_cnt [11]),
    .X(_1254_));
 sky130_fd_sc_hd__xnor2_2 _1904_ (.A(\u_regs.presc [7]),
    .B(_0929_),
    .Y(_0946_));
 sky130_fd_sc_hd__and3_2 _1905_ (.A(_1196_),
    .B(_1253_),
    .C(_1254_),
    .X(_1255_));
 sky130_fd_sc_hd__buf_2 _1906_ (.A(_1255_),
    .X(_0237_));
 sky130_fd_sc_hd__a31o_2 _1907_ (.A1(\u_mon.idle_cnt [2]),
    .A2(\u_mon.idle_cnt [0]),
    .A3(\u_mon.idle_cnt [1]),
    .B1(\u_mon.idle_cnt [3]),
    .X(_1256_));
 sky130_fd_sc_hd__and3b_2 _1908_ (.A_N(_1228_),
    .B(_1256_),
    .C(_1196_),
    .X(_1257_));
 sky130_fd_sc_hd__buf_2 _1909_ (.A(_1257_),
    .X(_0236_));
 sky130_fd_sc_hd__or3b_2 _1910_ (.A(paddr[3]),
    .B(paddr[4]),
    .C_N(paddr[5]),
    .X(_1258_));
 sky130_fd_sc_hd__nor2_2 _1911_ (.A(paddr[2]),
    .B(_1258_),
    .Y(_1259_));
 sky130_fd_sc_hd__and2_2 _1912_ (.A(_1186_),
    .B(_1259_),
    .X(_1260_));
 sky130_fd_sc_hd__buf_2 _1913_ (.A(_1260_),
    .X(_1261_));
 sky130_fd_sc_hd__mux2_2 _1914_ (.A0(\u_regs.int_en [6]),
    .A1(pwdata[6]),
    .S(_1261_),
    .X(_1262_));
 sky130_fd_sc_hd__a31o_2 _1915_ (.A1(\u_regs.presc [4]),
    .A2(\u_regs.presc [5]),
    .A3(_0928_),
    .B1(\u_regs.presc [6]),
    .X(_0947_));
 sky130_fd_sc_hd__buf_2 _1916_ (.A(_1262_),
    .X(_0235_));
 sky130_fd_sc_hd__buf_2 _1917_ (.A(pwdata[5]),
    .X(_1263_));
 sky130_fd_sc_hd__mux2_2 _1918_ (.A0(\u_regs.int_en [5]),
    .A1(_1263_),
    .S(_1261_),
    .X(_1264_));
 sky130_fd_sc_hd__buf_2 _1919_ (.A(_1264_),
    .X(_0234_));
 sky130_fd_sc_hd__mux2_2 _1920_ (.A0(\u_regs.int_en [4]),
    .A1(pwdata[4]),
    .S(_1261_),
    .X(_1265_));
 sky130_fd_sc_hd__buf_2 _1921_ (.A(_1265_),
    .X(_0233_));
 sky130_fd_sc_hd__buf_2 _1922_ (.A(pwdata[3]),
    .X(_1266_));
 sky130_fd_sc_hd__mux2_2 _1923_ (.A0(\u_regs.int_en [3]),
    .A1(_1266_),
    .S(_1261_),
    .X(_1267_));
 sky130_fd_sc_hd__buf_2 _1924_ (.A(_1267_),
    .X(_0232_));
 sky130_fd_sc_hd__mux2_2 _1925_ (.A0(\u_regs.int_en [2]),
    .A1(_1185_),
    .S(_1261_),
    .X(_1268_));
 sky130_fd_sc_hd__or2b_2 _1926_ (.A(_0929_),
    .B_N(_0947_),
    .X(_0948_));
 sky130_fd_sc_hd__buf_2 _1927_ (.A(_1268_),
    .X(_0231_));
 sky130_fd_sc_hd__mux2_2 _1928_ (.A0(\u_regs.int_en [1]),
    .A1(pwdata[1]),
    .S(_1261_),
    .X(_1269_));
 sky130_fd_sc_hd__buf_2 _1929_ (.A(_1269_),
    .X(_0230_));
 sky130_fd_sc_hd__mux2_2 _1930_ (.A0(\u_regs.int_en [0]),
    .A1(_1204_),
    .S(_1261_),
    .X(_1270_));
 sky130_fd_sc_hd__buf_2 _1931_ (.A(_1270_),
    .X(_0229_));
 sky130_fd_sc_hd__nor2_2 _1932_ (.A(paddr[4]),
    .B(paddr[5]),
    .Y(_1271_));
 sky130_fd_sc_hd__and3b_2 _1933_ (.A_N(paddr[3]),
    .B(_1271_),
    .C(paddr[2]),
    .X(_1272_));
 sky130_fd_sc_hd__buf_2 _1934_ (.A(_1272_),
    .X(_1273_));
 sky130_fd_sc_hd__and2_2 _1935_ (.A(_1186_),
    .B(_1273_),
    .X(_1274_));
 sky130_fd_sc_hd__buf_2 _1936_ (.A(_1274_),
    .X(_1275_));
 sky130_fd_sc_hd__buf_2 _1937_ (.A(\u_bit.state [0]),
    .X(_0913_));
 sky130_fd_sc_hd__and2_2 _1938_ (.A(\u_bit.cnt [6]),
    .B(_0948_),
    .X(_0949_));
 sky130_fd_sc_hd__buf_2 _1939_ (.A(_1275_),
    .X(_1276_));
 sky130_fd_sc_hd__mux2_2 _1940_ (.A0(\u_regs.presc [14]),
    .A1(pwdata[14]),
    .S(_1276_),
    .X(_1277_));
 sky130_fd_sc_hd__buf_2 _1941_ (.A(_1277_),
    .X(_0228_));
 sky130_fd_sc_hd__mux2_2 _1942_ (.A0(\u_regs.presc [13]),
    .A1(pwdata[13]),
    .S(_1276_),
    .X(_1278_));
 sky130_fd_sc_hd__buf_2 _1943_ (.A(_1278_),
    .X(_0227_));
 sky130_fd_sc_hd__mux2_2 _1944_ (.A0(\u_regs.presc [12]),
    .A1(pwdata[12]),
    .S(_1276_),
    .X(_1279_));
 sky130_fd_sc_hd__buf_2 _1945_ (.A(_1279_),
    .X(_0226_));
 sky130_fd_sc_hd__mux2_2 _1946_ (.A0(\u_regs.presc [11]),
    .A1(pwdata[11]),
    .S(_1276_),
    .X(_1280_));
 sky130_fd_sc_hd__buf_2 _1947_ (.A(_1280_),
    .X(_0225_));
 sky130_fd_sc_hd__mux2_2 _1948_ (.A0(\u_regs.presc [10]),
    .A1(pwdata[10]),
    .S(_1276_),
    .X(_1281_));
 sky130_fd_sc_hd__nand2_2 _1949_ (.A(\u_regs.presc [4]),
    .B(_0928_),
    .Y(_0950_));
 sky130_fd_sc_hd__buf_2 _1950_ (.A(_1281_),
    .X(_0224_));
 sky130_fd_sc_hd__mux2_2 _1951_ (.A0(\u_regs.presc [9]),
    .A1(pwdata[9]),
    .S(_1276_),
    .X(_1282_));
 sky130_fd_sc_hd__buf_2 _1952_ (.A(_1282_),
    .X(_0223_));
 sky130_fd_sc_hd__mux2_2 _1953_ (.A0(\u_regs.presc [8]),
    .A1(pwdata[8]),
    .S(_1276_),
    .X(_1283_));
 sky130_fd_sc_hd__buf_2 _1954_ (.A(_1283_),
    .X(_0222_));
 sky130_fd_sc_hd__mux2_2 _1955_ (.A0(\u_regs.presc [7]),
    .A1(pwdata[7]),
    .S(_1276_),
    .X(_1284_));
 sky130_fd_sc_hd__buf_2 _1956_ (.A(_1284_),
    .X(_0221_));
 sky130_fd_sc_hd__mux2_2 _1957_ (.A0(\u_regs.presc [6]),
    .A1(pwdata[6]),
    .S(_1276_),
    .X(_1285_));
 sky130_fd_sc_hd__buf_2 _1958_ (.A(_1285_),
    .X(_0220_));
 sky130_fd_sc_hd__mux2_2 _1959_ (.A0(\u_regs.presc [5]),
    .A1(_1263_),
    .S(_1276_),
    .X(_1286_));
 sky130_fd_sc_hd__xor2_2 _1960_ (.A(\u_regs.presc [5]),
    .B(_0950_),
    .X(_0951_));
 sky130_fd_sc_hd__buf_2 _1961_ (.A(_1286_),
    .X(_0219_));
 sky130_fd_sc_hd__mux2_2 _1962_ (.A0(\u_regs.presc [4]),
    .A1(pwdata[4]),
    .S(_1275_),
    .X(_1287_));
 sky130_fd_sc_hd__buf_2 _1963_ (.A(_1287_),
    .X(_0218_));
 sky130_fd_sc_hd__mux2_2 _1964_ (.A0(\u_regs.presc [3]),
    .A1(_1266_),
    .S(_1275_),
    .X(_1288_));
 sky130_fd_sc_hd__buf_2 _1965_ (.A(_1288_),
    .X(_0217_));
 sky130_fd_sc_hd__mux2_2 _1966_ (.A0(\u_regs.presc [2]),
    .A1(_1185_),
    .S(_1275_),
    .X(_0258_));
 sky130_fd_sc_hd__buf_2 _1967_ (.A(_0258_),
    .X(_0216_));
 sky130_fd_sc_hd__mux2_2 _1968_ (.A0(\u_regs.presc [1]),
    .A1(pwdata[1]),
    .S(_1275_),
    .X(_0259_));
 sky130_fd_sc_hd__buf_2 _1969_ (.A(_0259_),
    .X(_0215_));
 sky130_fd_sc_hd__mux2_2 _1970_ (.A0(\u_regs.presc [0]),
    .A1(_1204_),
    .S(_1275_),
    .X(_0260_));
 sky130_fd_sc_hd__xnor2_2 _1971_ (.A(\u_regs.presc [4]),
    .B(_0928_),
    .Y(_0952_));
 sky130_fd_sc_hd__buf_2 _1972_ (.A(_0260_),
    .X(_0214_));
 sky130_fd_sc_hd__or4_2 _1973_ (.A(pwdata[2]),
    .B(pwdata[3]),
    .C(pwdata[1]),
    .D(_1204_),
    .X(_0261_));
 sky130_fd_sc_hd__or3_2 _1974_ (.A(pwdata[20]),
    .B(pwdata[6]),
    .C(pwdata[12]),
    .X(_0262_));
 sky130_fd_sc_hd__or4_2 _1975_ (.A(pwdata[21]),
    .B(pwdata[22]),
    .C(pwdata[15]),
    .D(_0262_),
    .X(_0263_));
 sky130_fd_sc_hd__or4_2 _1976_ (.A(pwdata[4]),
    .B(pwdata[7]),
    .C(pwdata[13]),
    .D(pwdata[5]),
    .X(_0264_));
 sky130_fd_sc_hd__or4_2 _1977_ (.A(pwdata[8]),
    .B(pwdata[9]),
    .C(pwdata[14]),
    .D(_0264_),
    .X(_0265_));
 sky130_fd_sc_hd__or3_2 _1978_ (.A(pwdata[17]),
    .B(pwdata[10]),
    .C(pwdata[11]),
    .X(_0266_));
 sky130_fd_sc_hd__or4_2 _1979_ (.A(pwdata[18]),
    .B(pwdata[19]),
    .C(pwdata[16]),
    .D(_0266_),
    .X(_0267_));
 sky130_fd_sc_hd__or4_2 _1980_ (.A(pwdata[23]),
    .B(_0263_),
    .C(_0265_),
    .D(_0267_),
    .X(_0268_));
 sky130_fd_sc_hd__and3b_2 _1981_ (.A_N(paddr[2]),
    .B(paddr[3]),
    .C(_1271_),
    .X(_0269_));
 sky130_fd_sc_hd__a22o_2 _1982_ (.A1(\u_bit.cnt [4]),
    .A2(_0952_),
    .B1(_0951_),
    .B2(\u_bit.cnt [5]),
    .X(_0953_));
 sky130_fd_sc_hd__buf_2 _1983_ (.A(_0269_),
    .X(_0270_));
 sky130_fd_sc_hd__o211a_2 _1984_ (.A1(_0261_),
    .A2(_0268_),
    .B1(_0270_),
    .C1(_1186_),
    .X(_0271_));
 sky130_fd_sc_hd__buf_2 _1985_ (.A(_0271_),
    .X(_0272_));
 sky130_fd_sc_hd__mux2_2 _1986_ (.A0(tout[22]),
    .A1(pwdata[22]),
    .S(_0272_),
    .X(_0273_));
 sky130_fd_sc_hd__buf_2 _1987_ (.A(_0273_),
    .X(_0213_));
 sky130_fd_sc_hd__mux2_2 _1988_ (.A0(tout[21]),
    .A1(pwdata[21]),
    .S(_0272_),
    .X(_0274_));
 sky130_fd_sc_hd__buf_2 _1989_ (.A(_0274_),
    .X(_0212_));
 sky130_fd_sc_hd__mux2_2 _1990_ (.A0(tout[20]),
    .A1(pwdata[20]),
    .S(_0272_),
    .X(_0275_));
 sky130_fd_sc_hd__buf_2 _1991_ (.A(_0275_),
    .X(_0211_));
 sky130_fd_sc_hd__mux2_2 _1992_ (.A0(tout[19]),
    .A1(pwdata[19]),
    .S(_0272_),
    .X(_0276_));
 sky130_fd_sc_hd__inv_2 _1993_ (.A(\u_bit.cnt [2]),
    .Y(_0954_));
 sky130_fd_sc_hd__buf_2 _1994_ (.A(_0276_),
    .X(_0210_));
 sky130_fd_sc_hd__mux2_2 _1995_ (.A0(tout[18]),
    .A1(pwdata[18]),
    .S(_0272_),
    .X(_0277_));
 sky130_fd_sc_hd__buf_2 _1996_ (.A(_0277_),
    .X(_0209_));
 sky130_fd_sc_hd__mux2_2 _1997_ (.A0(tout[17]),
    .A1(pwdata[17]),
    .S(_0272_),
    .X(_0278_));
 sky130_fd_sc_hd__buf_2 _1998_ (.A(_0278_),
    .X(_0208_));
 sky130_fd_sc_hd__mux2_2 _1999_ (.A0(tout[16]),
    .A1(pwdata[16]),
    .S(_0272_),
    .X(_0279_));
 sky130_fd_sc_hd__buf_2 _2000_ (.A(_0279_),
    .X(_0207_));
 sky130_fd_sc_hd__mux2_2 _2001_ (.A0(tout[15]),
    .A1(pwdata[15]),
    .S(_0272_),
    .X(_0280_));
 sky130_fd_sc_hd__buf_2 _2002_ (.A(_0280_),
    .X(_0206_));
 sky130_fd_sc_hd__mux2_2 _2003_ (.A0(tout[14]),
    .A1(pwdata[14]),
    .S(_0272_),
    .X(_0281_));
 sky130_fd_sc_hd__or2_2 _2004_ (.A(\u_regs.presc [15]),
    .B(\u_regs.presc [2]),
    .X(_0955_));
 sky130_fd_sc_hd__buf_2 _2005_ (.A(_0281_),
    .X(_0205_));
 sky130_fd_sc_hd__mux2_2 _2006_ (.A0(tout[13]),
    .A1(pwdata[13]),
    .S(_0272_),
    .X(_0282_));
 sky130_fd_sc_hd__buf_2 _2007_ (.A(_0282_),
    .X(_0204_));
 sky130_fd_sc_hd__buf_2 _2008_ (.A(_0271_),
    .X(_0283_));
 sky130_fd_sc_hd__mux2_2 _2009_ (.A0(tout[12]),
    .A1(pwdata[12]),
    .S(_0283_),
    .X(_0284_));
 sky130_fd_sc_hd__buf_2 _2010_ (.A(_0284_),
    .X(_0203_));
 sky130_fd_sc_hd__mux2_2 _2011_ (.A0(tout[11]),
    .A1(pwdata[11]),
    .S(_0283_),
    .X(_0285_));
 sky130_fd_sc_hd__buf_2 _2012_ (.A(_0285_),
    .X(_0202_));
 sky130_fd_sc_hd__mux2_2 _2013_ (.A0(tout[10]),
    .A1(pwdata[10]),
    .S(_0283_),
    .X(_0286_));
 sky130_fd_sc_hd__buf_2 _2014_ (.A(_0286_),
    .X(_0201_));
 sky130_fd_sc_hd__or4_2 _2015_ (.A(\u_regs.presc [3]),
    .B(\u_regs.presc [4]),
    .C(\u_regs.presc [6]),
    .D(\u_regs.presc [10]),
    .X(_0956_));
 sky130_fd_sc_hd__mux2_2 _2016_ (.A0(tout[9]),
    .A1(pwdata[9]),
    .S(_0283_),
    .X(_0287_));
 sky130_fd_sc_hd__buf_2 _2017_ (.A(_0287_),
    .X(_0200_));
 sky130_fd_sc_hd__mux2_2 _2018_ (.A0(tout[8]),
    .A1(pwdata[8]),
    .S(_0283_),
    .X(_0288_));
 sky130_fd_sc_hd__buf_2 _2019_ (.A(_0288_),
    .X(_0199_));
 sky130_fd_sc_hd__mux2_2 _2020_ (.A0(tout[7]),
    .A1(pwdata[7]),
    .S(_0283_),
    .X(_0289_));
 sky130_fd_sc_hd__buf_2 _2021_ (.A(_0289_),
    .X(_0198_));
 sky130_fd_sc_hd__mux2_2 _2022_ (.A0(tout[6]),
    .A1(pwdata[6]),
    .S(_0283_),
    .X(_0290_));
 sky130_fd_sc_hd__buf_2 _2023_ (.A(_0290_),
    .X(_0197_));
 sky130_fd_sc_hd__mux2_2 _2024_ (.A0(tout[5]),
    .A1(_1263_),
    .S(_0283_),
    .X(_0291_));
 sky130_fd_sc_hd__buf_2 _2025_ (.A(_0291_),
    .X(_0196_));
 sky130_fd_sc_hd__or4_2 _2026_ (.A(\u_regs.presc [8]),
    .B(\u_regs.presc [13]),
    .C(\u_regs.presc [14]),
    .D(\u_regs.presc [12]),
    .X(_0957_));
 sky130_fd_sc_hd__mux2_2 _2027_ (.A0(tout[4]),
    .A1(pwdata[4]),
    .S(_0283_),
    .X(_0292_));
 sky130_fd_sc_hd__buf_2 _2028_ (.A(_0292_),
    .X(_0195_));
 sky130_fd_sc_hd__mux2_2 _2029_ (.A0(tout[3]),
    .A1(_1266_),
    .S(_0283_),
    .X(_0293_));
 sky130_fd_sc_hd__buf_2 _2030_ (.A(_0293_),
    .X(_0194_));
 sky130_fd_sc_hd__mux2_2 _2031_ (.A0(tout[2]),
    .A1(_1185_),
    .S(_0271_),
    .X(_0294_));
 sky130_fd_sc_hd__buf_2 _2032_ (.A(_0294_),
    .X(_0193_));
 sky130_fd_sc_hd__mux2_2 _2033_ (.A0(tout[1]),
    .A1(pwdata[1]),
    .S(_0271_),
    .X(_0295_));
 sky130_fd_sc_hd__buf_2 _2034_ (.A(_0295_),
    .X(_0192_));
 sky130_fd_sc_hd__mux2_2 _2035_ (.A0(tout[0]),
    .A1(_1204_),
    .S(_0271_),
    .X(_0296_));
 sky130_fd_sc_hd__buf_2 _2036_ (.A(_0296_),
    .X(_0191_));
 sky130_fd_sc_hd__or4_2 _2037_ (.A(\u_regs.presc [11]),
    .B(\u_regs.presc [7]),
    .C(\u_regs.presc [9]),
    .D(\u_regs.presc [5]),
    .X(_0958_));
 sky130_fd_sc_hd__and3_2 _2038_ (.A(paddr[2]),
    .B(paddr[3]),
    .C(_1271_),
    .X(_0297_));
 sky130_fd_sc_hd__buf_2 _2039_ (.A(_0297_),
    .X(_0298_));
 sky130_fd_sc_hd__nand2_2 _2040_ (.A(_1186_),
    .B(_0298_),
    .Y(_0299_));
 sky130_fd_sc_hd__mux2_2 _2041_ (.A0(pwdata[6]),
    .A1(txd[6]),
    .S(_0299_),
    .X(_0300_));
 sky130_fd_sc_hd__buf_2 _2042_ (.A(_0300_),
    .X(_0190_));
 sky130_fd_sc_hd__mux2_2 _2043_ (.A0(_1263_),
    .A1(txd[5]),
    .S(_0299_),
    .X(_0301_));
 sky130_fd_sc_hd__buf_2 _2044_ (.A(_0301_),
    .X(_0189_));
 sky130_fd_sc_hd__mux2_2 _2045_ (.A0(pwdata[4]),
    .A1(txd[4]),
    .S(_0299_),
    .X(_0302_));
 sky130_fd_sc_hd__buf_2 _2046_ (.A(_0302_),
    .X(_0188_));
 sky130_fd_sc_hd__mux2_2 _2047_ (.A0(_1266_),
    .A1(txd[3]),
    .S(_0299_),
    .X(_0303_));
 sky130_fd_sc_hd__nor2_2 _2048_ (.A(\u_bit.state [1]),
    .B(\u_bit.state [3]),
    .Y(_0914_));
 sky130_fd_sc_hd__or4_2 _2049_ (.A(_0955_),
    .B(_0956_),
    .C(_0957_),
    .D(_0958_),
    .X(_0959_));
 sky130_fd_sc_hd__buf_2 _2050_ (.A(_0303_),
    .X(_0187_));
 sky130_fd_sc_hd__mux2_2 _2051_ (.A0(_1185_),
    .A1(txd[2]),
    .S(_0299_),
    .X(_0304_));
 sky130_fd_sc_hd__buf_2 _2052_ (.A(_0304_),
    .X(_0186_));
 sky130_fd_sc_hd__mux2_2 _2053_ (.A0(pwdata[1]),
    .A1(txd[1]),
    .S(_0299_),
    .X(_0305_));
 sky130_fd_sc_hd__buf_2 _2054_ (.A(_0305_),
    .X(_0185_));
 sky130_fd_sc_hd__mux2_2 _2055_ (.A0(_1204_),
    .A1(txd[0]),
    .S(_0299_),
    .X(_0306_));
 sky130_fd_sc_hd__buf_2 _2056_ (.A(_0306_),
    .X(_0184_));
 sky130_fd_sc_hd__a21o_2 _2057_ (.A1(\u_mon.bf_cnt [13]),
    .A2(_1194_),
    .B1(\u_mon.bf_cnt [14]),
    .X(_0307_));
 sky130_fd_sc_hd__and3b_2 _2058_ (.A_N(_1233_),
    .B(_0307_),
    .C(_1196_),
    .X(_0308_));
 sky130_fd_sc_hd__buf_2 _2059_ (.A(_0308_),
    .X(_0183_));
 sky130_fd_sc_hd__buf_2 _2060_ (.A(_0959_),
    .X(_0960_));
 sky130_fd_sc_hd__and2_2 _2061_ (.A(\u_mon.idle_cnt [4]),
    .B(_1228_),
    .X(_0309_));
 sky130_fd_sc_hd__o21ai_2 _2062_ (.A1(\u_mon.idle_cnt [5]),
    .A2(_0309_),
    .B1(_1231_),
    .Y(_0310_));
 sky130_fd_sc_hd__nor2_2 _2063_ (.A(_1229_),
    .B(_0310_),
    .Y(_0182_));
 sky130_fd_sc_hd__nand2_2 _2064_ (.A(pwdata[7]),
    .B(_1208_),
    .Y(_0311_));
 sky130_fd_sc_hd__and4b_2 _2065_ (.A_N(paddr[3]),
    .B(_1186_),
    .C(_1205_),
    .D(paddr[2]),
    .X(_0312_));
 sky130_fd_sc_hd__inv_2 _2066_ (.A(pwdata[4]),
    .Y(_0313_));
 sky130_fd_sc_hd__a211o_2 _2067_ (.A1(_0313_),
    .A2(pwdata[1]),
    .B1(pwdata[5]),
    .C1(_1185_),
    .X(_0314_));
 sky130_fd_sc_hd__nand2_2 _2068_ (.A(_1266_),
    .B(_0314_),
    .Y(_0315_));
 sky130_fd_sc_hd__o21bai_2 _2069_ (.A1(pwdata[4]),
    .A2(_1263_),
    .B1_N(_1266_),
    .Y(_0316_));
 sky130_fd_sc_hd__mux2_2 _2070_ (.A0(own),
    .A1(pwdata[2]),
    .S(pwdata[0]),
    .X(_0317_));
 sky130_fd_sc_hd__a21oi_2 _2071_ (.A1(\u_regs.presc [1]),
    .A2(\u_regs.presc [0]),
    .B1(\u_regs.presc [2]),
    .Y(_0961_));
 sky130_fd_sc_hd__o311a_2 _2072_ (.A1(_1185_),
    .A2(_1266_),
    .A3(pwdata[1]),
    .B1(_0316_),
    .C1(_0317_),
    .X(_0318_));
 sky130_fd_sc_hd__nor2_2 _2073_ (.A(pwdata[4]),
    .B(_0261_),
    .Y(_0319_));
 sky130_fd_sc_hd__a22o_2 _2074_ (.A1(_0315_),
    .A2(_0318_),
    .B1(_0319_),
    .B2(_1263_),
    .X(_0320_));
 sky130_fd_sc_hd__or2_2 _2075_ (.A(\u_ctrl.state [0]),
    .B(\u_ctrl.state [1]),
    .X(_0321_));
 sky130_fd_sc_hd__nor2_2 _2076_ (.A(\u_ctrl.state [2]),
    .B(_0321_),
    .Y(_0322_));
 sky130_fd_sc_hd__nand4_2 _2077_ (.A(\u_regs.en ),
    .B(_0312_),
    .C(_0320_),
    .D(_0322_),
    .Y(_0323_));
 sky130_fd_sc_hd__a22oi_2 _2078_ (.A1(\u_regs.flags [7]),
    .A2(_0311_),
    .B1(_0312_),
    .B2(_0323_),
    .Y(_0324_));
 sky130_fd_sc_hd__nor2_2 _2079_ (.A(\u_regs.soft_rst ),
    .B(_0324_),
    .Y(_0025_));
 sky130_fd_sc_hd__or2_2 _2080_ (.A(\u_mon.nf_cnt [19]),
    .B(_1173_),
    .X(_0325_));
 sky130_fd_sc_hd__and3_2 _2081_ (.A(\u_mon.nf_cnt [23]),
    .B(_1174_),
    .C(_1179_),
    .X(_0326_));
 sky130_fd_sc_hd__or2_2 _2082_ (.A(_0927_),
    .B(_0961_),
    .X(_0962_));
 sky130_fd_sc_hd__buf_2 _2083_ (.A(_0326_),
    .X(_0327_));
 sky130_fd_sc_hd__a31o_2 _2084_ (.A1(_1175_),
    .A2(_1177_),
    .A3(_0325_),
    .B1(_0327_),
    .X(_0181_));
 sky130_fd_sc_hd__o21ai_2 _2085_ (.A1(\u_mon.idle_cnt [0]),
    .A2(\u_mon.idle_cnt [1]),
    .B1(_1196_),
    .Y(_0328_));
 sky130_fd_sc_hd__a21oi_2 _2086_ (.A1(\u_mon.idle_cnt [0]),
    .A2(\u_mon.idle_cnt [1]),
    .B1(_0328_),
    .Y(_0180_));
 sky130_fd_sc_hd__o21ai_2 _2087_ (.A1(\u_mon.bf_cnt [15]),
    .A2(_1233_),
    .B1(_1231_),
    .Y(_0329_));
 sky130_fd_sc_hd__nor2_2 _2088_ (.A(_1245_),
    .B(_0329_),
    .Y(_0179_));
 sky130_fd_sc_hd__mux2_2 _2089_ (.A0(pwdata[7]),
    .A1(txd[7]),
    .S(_0299_),
    .X(_0330_));
 sky130_fd_sc_hd__buf_2 _2090_ (.A(_0330_),
    .X(_0178_));
 sky130_fd_sc_hd__mux2_2 _2091_ (.A0(tout[23]),
    .A1(pwdata[23]),
    .S(_0271_),
    .X(_0331_));
 sky130_fd_sc_hd__buf_2 _2092_ (.A(_0331_),
    .X(_0177_));
 sky130_fd_sc_hd__nand2_2 _2093_ (.A(_0960_),
    .B(_0962_),
    .Y(_0963_));
 sky130_fd_sc_hd__mux2_2 _2094_ (.A0(\u_regs.presc [15]),
    .A1(pwdata[15]),
    .S(_1275_),
    .X(_0332_));
 sky130_fd_sc_hd__buf_2 _2095_ (.A(_0332_),
    .X(_0176_));
 sky130_fd_sc_hd__mux2_2 _2096_ (.A0(\u_regs.int_en [7]),
    .A1(pwdata[7]),
    .S(_1261_),
    .X(_0333_));
 sky130_fd_sc_hd__buf_2 _2097_ (.A(_0333_),
    .X(_0175_));
 sky130_fd_sc_hd__and2_2 _2098_ (.A(_1186_),
    .B(_1187_),
    .X(_0334_));
 sky130_fd_sc_hd__mux2_2 _2099_ (.A0(\u_regs.en ),
    .A1(_1204_),
    .S(_0334_),
    .X(_0335_));
 sky130_fd_sc_hd__buf_2 _2100_ (.A(_0335_),
    .X(_0174_));
 sky130_fd_sc_hd__mux2_2 _2101_ (.A0(flt_en),
    .A1(pwdata[1]),
    .S(_0334_),
    .X(_0336_));
 sky130_fd_sc_hd__buf_2 _2102_ (.A(_0336_),
    .X(_0173_));
 sky130_fd_sc_hd__mux2_2 _2103_ (.A0(auto_rec),
    .A1(_1266_),
    .S(_0334_),
    .X(_0337_));
 sky130_fd_sc_hd__xor2_2 _2104_ (.A(\u_regs.presc [1]),
    .B(\u_regs.presc [0]),
    .X(_0964_));
 sky130_fd_sc_hd__buf_2 _2105_ (.A(_0337_),
    .X(_0172_));
 sky130_fd_sc_hd__and3_2 _2106_ (.A(\u_mon.idle_cnt [10]),
    .B(\u_mon.idle_cnt [9]),
    .C(_1241_),
    .X(_0338_));
 sky130_fd_sc_hd__o21ai_2 _2107_ (.A1(\u_mon.idle_cnt [10]),
    .A2(_1240_),
    .B1(_1231_),
    .Y(_0339_));
 sky130_fd_sc_hd__nor2_2 _2108_ (.A(_0338_),
    .B(_0339_),
    .Y(_0171_));
 sky130_fd_sc_hd__o21ai_2 _2109_ (.A1(\u_mon.idle_cnt [4]),
    .A2(_1228_),
    .B1(_1197_),
    .Y(_0340_));
 sky130_fd_sc_hd__nor2_2 _2110_ (.A(_0309_),
    .B(_0340_),
    .Y(_0170_));
 sky130_fd_sc_hd__a21oi_2 _2111_ (.A1(\u_mon.bf_cnt [7]),
    .A2(_1211_),
    .B1(_1183_),
    .Y(_0341_));
 sky130_fd_sc_hd__o21a_2 _2112_ (.A1(\u_mon.bf_cnt [7]),
    .A2(_1211_),
    .B1(_0341_),
    .X(_0169_));
 sky130_fd_sc_hd__o21ai_2 _2113_ (.A1(\u_mon.bf_cnt [1]),
    .A2(_1243_),
    .B1(_1197_),
    .Y(_0342_));
 sky130_fd_sc_hd__nor2_2 _2114_ (.A(_1190_),
    .B(_0342_),
    .Y(_0168_));
 sky130_fd_sc_hd__inv_2 _2115_ (.A(\u_bit.cnt [1]),
    .Y(_0965_));
 sky130_fd_sc_hd__and2_2 _2116_ (.A(\u_mon.bf_cnt [2]),
    .B(_1190_),
    .X(_0343_));
 sky130_fd_sc_hd__o21ai_2 _2117_ (.A1(\u_mon.bf_cnt [2]),
    .A2(_1190_),
    .B1(_1197_),
    .Y(_0344_));
 sky130_fd_sc_hd__nor2_2 _2118_ (.A(_0343_),
    .B(_0344_),
    .Y(_0167_));
 sky130_fd_sc_hd__and2_2 _2119_ (.A(_1176_),
    .B(_1177_),
    .X(_0345_));
 sky130_fd_sc_hd__o31ai_2 _2120_ (.A1(_1154_),
    .A2(_1178_),
    .A3(_0345_),
    .B1(_1181_),
    .Y(_0166_));
 sky130_fd_sc_hd__and2_2 _2121_ (.A(\u_mon.nf_cnt [21]),
    .B(_1178_),
    .X(_0346_));
 sky130_fd_sc_hd__nor2_2 _2122_ (.A(\u_mon.nf_cnt [21]),
    .B(_1178_),
    .Y(_0347_));
 sky130_fd_sc_hd__o31ai_2 _2123_ (.A1(_1154_),
    .A2(_0346_),
    .A3(_0347_),
    .B1(_1181_),
    .Y(_0165_));
 sky130_fd_sc_hd__nand2_2 _2124_ (.A(\u_mon.nf_cnt [13]),
    .B(_1167_),
    .Y(_0348_));
 sky130_fd_sc_hd__or2_2 _2125_ (.A(\u_mon.nf_cnt [13]),
    .B(_1167_),
    .X(_0349_));
 sky130_fd_sc_hd__a21o_2 _2126_ (.A1(_0960_),
    .A2(_0964_),
    .B1(_0965_),
    .X(_0966_));
 sky130_fd_sc_hd__a31o_2 _2127_ (.A1(_1175_),
    .A2(_0348_),
    .A3(_0349_),
    .B1(_0327_),
    .X(_0164_));
 sky130_fd_sc_hd__a21oi_2 _2128_ (.A1(\u_mon.nf_cnt [13]),
    .A2(_1167_),
    .B1(\u_mon.nf_cnt [14]),
    .Y(_0350_));
 sky130_fd_sc_hd__o31ai_2 _2129_ (.A1(_1154_),
    .A2(_1168_),
    .A3(_0350_),
    .B1(_1181_),
    .Y(_0163_));
 sky130_fd_sc_hd__nor2_2 _2130_ (.A(\u_mon.nf_cnt [6]),
    .B(_1162_),
    .Y(_0351_));
 sky130_fd_sc_hd__o31ai_2 _2131_ (.A1(_1154_),
    .A2(_1163_),
    .A3(_0351_),
    .B1(_1181_),
    .Y(_0162_));
 sky130_fd_sc_hd__nand2_2 _2132_ (.A(\u_mon.nf_cnt [7]),
    .B(_1163_),
    .Y(_0352_));
 sky130_fd_sc_hd__or2_2 _2133_ (.A(\u_mon.nf_cnt [7]),
    .B(_1163_),
    .X(_0353_));
 sky130_fd_sc_hd__a31o_2 _2134_ (.A1(_1175_),
    .A2(_0352_),
    .A3(_0353_),
    .B1(_0327_),
    .X(_0161_));
 sky130_fd_sc_hd__o21ai_2 _2135_ (.A1(\u_mon.nf_cnt [0]),
    .A2(_1154_),
    .B1(_1181_),
    .Y(_0160_));
 sky130_fd_sc_hd__or2_2 _2136_ (.A(\u_ctrl.state [1]),
    .B(_1215_),
    .X(_0354_));
 sky130_fd_sc_hd__a21oi_2 _2137_ (.A1(\u_regs.presc [0]),
    .A2(_0960_),
    .B1(\u_bit.cnt [0]),
    .Y(_0967_));
 sky130_fd_sc_hd__or4_2 _2138_ (.A(\u_ctrl.wr ),
    .B(_1221_),
    .C(_1223_),
    .D(_0354_),
    .X(_0355_));
 sky130_fd_sc_hd__buf_2 _2139_ (.A(_0355_),
    .X(_0356_));
 sky130_fd_sc_hd__mux2_2 _2140_ (.A0(\u_ctrl.sh [6]),
    .A1(rxd[6]),
    .S(_0356_),
    .X(_0357_));
 sky130_fd_sc_hd__buf_2 _2141_ (.A(_0357_),
    .X(_0159_));
 sky130_fd_sc_hd__mux2_2 _2142_ (.A0(\u_ctrl.sh [5]),
    .A1(rxd[5]),
    .S(_0356_),
    .X(_0358_));
 sky130_fd_sc_hd__buf_2 _2143_ (.A(_0358_),
    .X(_0158_));
 sky130_fd_sc_hd__mux2_2 _2144_ (.A0(\u_ctrl.sh [4]),
    .A1(rxd[4]),
    .S(_0356_),
    .X(_0359_));
 sky130_fd_sc_hd__buf_2 _2145_ (.A(_0359_),
    .X(_0157_));
 sky130_fd_sc_hd__mux2_2 _2146_ (.A0(\u_ctrl.sh [3]),
    .A1(rxd[3]),
    .S(_0356_),
    .X(_0360_));
 sky130_fd_sc_hd__buf_2 _2147_ (.A(_0360_),
    .X(_0156_));
 sky130_fd_sc_hd__and3_2 _2148_ (.A(_0965_),
    .B(_0960_),
    .C(_0964_),
    .X(_0968_));
 sky130_fd_sc_hd__mux2_2 _2149_ (.A0(\u_ctrl.sh [2]),
    .A1(rxd[2]),
    .S(_0356_),
    .X(_0361_));
 sky130_fd_sc_hd__buf_2 _2150_ (.A(_0361_),
    .X(_0155_));
 sky130_fd_sc_hd__mux2_2 _2151_ (.A0(\u_ctrl.sh [1]),
    .A1(rxd[1]),
    .S(_0356_),
    .X(_0362_));
 sky130_fd_sc_hd__buf_2 _2152_ (.A(_0362_),
    .X(_0154_));
 sky130_fd_sc_hd__mux2_2 _2153_ (.A0(\u_ctrl.sh [0]),
    .A1(rxd[0]),
    .S(_0356_),
    .X(_0363_));
 sky130_fd_sc_hd__buf_2 _2154_ (.A(_0363_),
    .X(_0153_));
 sky130_fd_sc_hd__and3_2 _2155_ (.A(\u_ctrl.hcnt [2]),
    .B(\u_ctrl.hcnt [1]),
    .C(\u_ctrl.hcnt [0]),
    .X(_0364_));
 sky130_fd_sc_hd__and2_2 _2156_ (.A(\u_ctrl.hcnt [3]),
    .B(_0364_),
    .X(_0365_));
 sky130_fd_sc_hd__and3_2 _2157_ (.A(\u_ctrl.hcnt [5]),
    .B(\u_ctrl.hcnt [4]),
    .C(_0365_),
    .X(_0366_));
 sky130_fd_sc_hd__and2_2 _2158_ (.A(\u_ctrl.hcnt [6]),
    .B(_0366_),
    .X(_0367_));
 sky130_fd_sc_hd__nand2_2 _2159_ (.A(\u_bit.state [2]),
    .B(_0914_),
    .Y(_0915_));
 sky130_fd_sc_hd__a221o_2 _2160_ (.A1(_0954_),
    .A2(_0963_),
    .B1(_0966_),
    .B2(_0967_),
    .C1(_0968_),
    .X(_0969_));
 sky130_fd_sc_hd__and3_2 _2161_ (.A(\u_ctrl.hcnt [8]),
    .B(\u_ctrl.hcnt [7]),
    .C(_0367_),
    .X(_0368_));
 sky130_fd_sc_hd__and2_2 _2162_ (.A(\u_ctrl.hcnt [9]),
    .B(_0368_),
    .X(_0369_));
 sky130_fd_sc_hd__and3_2 _2163_ (.A(\u_ctrl.hcnt [11]),
    .B(\u_ctrl.hcnt [10]),
    .C(_0369_),
    .X(_0370_));
 sky130_fd_sc_hd__and2_2 _2164_ (.A(\u_ctrl.hcnt [12]),
    .B(_0370_),
    .X(_0371_));
 sky130_fd_sc_hd__and3_2 _2165_ (.A(\u_ctrl.hcnt [13]),
    .B(\u_ctrl.hcnt [14]),
    .C(_0371_),
    .X(_0372_));
 sky130_fd_sc_hd__and2_2 _2166_ (.A(\u_ctrl.hcnt [15]),
    .B(_0372_),
    .X(_0373_));
 sky130_fd_sc_hd__and3_2 _2167_ (.A(\u_ctrl.hcnt [17]),
    .B(\u_ctrl.hcnt [16]),
    .C(_0373_),
    .X(_0374_));
 sky130_fd_sc_hd__and2_2 _2168_ (.A(\u_ctrl.hcnt [18]),
    .B(_0374_),
    .X(_0375_));
 sky130_fd_sc_hd__and3_2 _2169_ (.A(\u_ctrl.hcnt [19]),
    .B(\u_ctrl.hcnt [20]),
    .C(_0375_),
    .X(_0376_));
 sky130_fd_sc_hd__and2_2 _2170_ (.A(\u_ctrl.hcnt [21]),
    .B(_0376_),
    .X(_0377_));
 sky130_fd_sc_hd__nor2_2 _2171_ (.A(\u_regs.presc [3]),
    .B(_0927_),
    .Y(_0970_));
 sky130_fd_sc_hd__inv_2 _2172_ (.A(\u_ctrl.hcnt [23]),
    .Y(_0378_));
 sky130_fd_sc_hd__and3_2 _2173_ (.A(\u_ctrl.hcnt [21]),
    .B(\u_ctrl.hcnt [22]),
    .C(_0376_),
    .X(_0379_));
 sky130_fd_sc_hd__inv_2 _2174_ (.A(own),
    .Y(_0380_));
 sky130_fd_sc_hd__nand2_2 _2175_ (.A(_0322_),
    .B(_0323_),
    .Y(_0381_));
 sky130_fd_sc_hd__or3_2 _2176_ (.A(_0380_),
    .B(_0923_),
    .C(_0381_),
    .X(_0382_));
 sky130_fd_sc_hd__buf_2 _2177_ (.A(_0382_),
    .X(_0383_));
 sky130_fd_sc_hd__a21oi_2 _2178_ (.A1(_0378_),
    .A2(_0379_),
    .B1(_0383_),
    .Y(_0384_));
 sky130_fd_sc_hd__o21a_2 _2179_ (.A1(\u_ctrl.hcnt [22]),
    .A2(_0377_),
    .B1(_0384_),
    .X(_0152_));
 sky130_fd_sc_hd__buf_2 _2180_ (.A(_0383_),
    .X(_0385_));
 sky130_fd_sc_hd__nor2_2 _2181_ (.A(\u_ctrl.hcnt [21]),
    .B(_0376_),
    .Y(_0386_));
 sky130_fd_sc_hd__or2_2 _2182_ (.A(_0928_),
    .B(_0970_),
    .X(_0971_));
 sky130_fd_sc_hd__nand2_2 _2183_ (.A(\u_ctrl.hcnt [23]),
    .B(_0379_),
    .Y(_0387_));
 sky130_fd_sc_hd__buf_2 _2184_ (.A(_0387_),
    .X(_0388_));
 sky130_fd_sc_hd__o21a_2 _2185_ (.A1(_0377_),
    .A2(_0386_),
    .B1(_0388_),
    .X(_0389_));
 sky130_fd_sc_hd__nor2_2 _2186_ (.A(_0385_),
    .B(_0389_),
    .Y(_0151_));
 sky130_fd_sc_hd__buf_2 _2187_ (.A(_0387_),
    .X(_0390_));
 sky130_fd_sc_hd__a21oi_2 _2188_ (.A1(\u_ctrl.hcnt [19]),
    .A2(_0375_),
    .B1(\u_ctrl.hcnt [20]),
    .Y(_0391_));
 sky130_fd_sc_hd__or2_2 _2189_ (.A(_0376_),
    .B(_0391_),
    .X(_0392_));
 sky130_fd_sc_hd__a21oi_2 _2190_ (.A1(_0390_),
    .A2(_0392_),
    .B1(_0385_),
    .Y(_0150_));
 sky130_fd_sc_hd__xnor2_2 _2191_ (.A(\u_ctrl.hcnt [19]),
    .B(_0375_),
    .Y(_0393_));
 sky130_fd_sc_hd__a21oi_2 _2192_ (.A1(_0390_),
    .A2(_0393_),
    .B1(_0385_),
    .Y(_0149_));
 sky130_fd_sc_hd__o2bb2a_2 _2193_ (.A1_N(_0971_),
    .A2_N(\u_bit.cnt [3]),
    .B1(_0954_),
    .B2(_0963_),
    .X(_0972_));
 sky130_fd_sc_hd__nor2_2 _2194_ (.A(\u_ctrl.hcnt [18]),
    .B(_0374_),
    .Y(_0394_));
 sky130_fd_sc_hd__o21a_2 _2195_ (.A1(_0375_),
    .A2(_0394_),
    .B1(_0388_),
    .X(_0395_));
 sky130_fd_sc_hd__nor2_2 _2196_ (.A(_0385_),
    .B(_0395_),
    .Y(_0148_));
 sky130_fd_sc_hd__a21oi_2 _2197_ (.A1(\u_ctrl.hcnt [16]),
    .A2(_0373_),
    .B1(\u_ctrl.hcnt [17]),
    .Y(_0396_));
 sky130_fd_sc_hd__or2_2 _2198_ (.A(_0374_),
    .B(_0396_),
    .X(_0397_));
 sky130_fd_sc_hd__a21oi_2 _2199_ (.A1(_0390_),
    .A2(_0397_),
    .B1(_0385_),
    .Y(_0147_));
 sky130_fd_sc_hd__xnor2_2 _2200_ (.A(\u_ctrl.hcnt [16]),
    .B(_0373_),
    .Y(_0398_));
 sky130_fd_sc_hd__a21oi_2 _2201_ (.A1(_0390_),
    .A2(_0398_),
    .B1(_0385_),
    .Y(_0146_));
 sky130_fd_sc_hd__nor2_2 _2202_ (.A(\u_ctrl.hcnt [15]),
    .B(_0372_),
    .Y(_0399_));
 sky130_fd_sc_hd__o21a_2 _2203_ (.A1(_0373_),
    .A2(_0399_),
    .B1(_0388_),
    .X(_0400_));
 sky130_fd_sc_hd__o22ai_2 _2204_ (.A1(\u_bit.cnt [3]),
    .A2(_0971_),
    .B1(_0952_),
    .B2(\u_bit.cnt [4]),
    .Y(_0973_));
 sky130_fd_sc_hd__nor2_2 _2205_ (.A(_0385_),
    .B(_0400_),
    .Y(_0145_));
 sky130_fd_sc_hd__a21oi_2 _2206_ (.A1(\u_ctrl.hcnt [13]),
    .A2(_0371_),
    .B1(\u_ctrl.hcnt [14]),
    .Y(_0401_));
 sky130_fd_sc_hd__or2_2 _2207_ (.A(_0372_),
    .B(_0401_),
    .X(_0402_));
 sky130_fd_sc_hd__a21oi_2 _2208_ (.A1(_0390_),
    .A2(_0402_),
    .B1(_0385_),
    .Y(_0144_));
 sky130_fd_sc_hd__xnor2_2 _2209_ (.A(\u_ctrl.hcnt [13]),
    .B(_0371_),
    .Y(_0403_));
 sky130_fd_sc_hd__buf_2 _2210_ (.A(_0383_),
    .X(_0404_));
 sky130_fd_sc_hd__a21oi_2 _2211_ (.A1(_0390_),
    .A2(_0403_),
    .B1(_0404_),
    .Y(_0143_));
 sky130_fd_sc_hd__nor2_2 _2212_ (.A(\u_ctrl.hcnt [12]),
    .B(_0370_),
    .Y(_0405_));
 sky130_fd_sc_hd__o21a_2 _2213_ (.A1(_0371_),
    .A2(_0405_),
    .B1(_0387_),
    .X(_0406_));
 sky130_fd_sc_hd__nor2_2 _2214_ (.A(_0385_),
    .B(_0406_),
    .Y(_0142_));
 sky130_fd_sc_hd__a21oi_2 _2215_ (.A1(_0969_),
    .A2(_0972_),
    .B1(_0973_),
    .Y(_0974_));
 sky130_fd_sc_hd__a21oi_2 _2216_ (.A1(\u_ctrl.hcnt [10]),
    .A2(_0369_),
    .B1(\u_ctrl.hcnt [11]),
    .Y(_0407_));
 sky130_fd_sc_hd__or2_2 _2217_ (.A(_0370_),
    .B(_0407_),
    .X(_0408_));
 sky130_fd_sc_hd__a21oi_2 _2218_ (.A1(_0390_),
    .A2(_0408_),
    .B1(_0404_),
    .Y(_0141_));
 sky130_fd_sc_hd__xnor2_2 _2219_ (.A(\u_ctrl.hcnt [10]),
    .B(_0369_),
    .Y(_0409_));
 sky130_fd_sc_hd__a21oi_2 _2220_ (.A1(_0390_),
    .A2(_0409_),
    .B1(_0404_),
    .Y(_0140_));
 sky130_fd_sc_hd__nor2_2 _2221_ (.A(\u_ctrl.hcnt [9]),
    .B(_0368_),
    .Y(_0410_));
 sky130_fd_sc_hd__o21a_2 _2222_ (.A1(_0369_),
    .A2(_0410_),
    .B1(_0387_),
    .X(_0411_));
 sky130_fd_sc_hd__nor2_2 _2223_ (.A(_0385_),
    .B(_0411_),
    .Y(_0139_));
 sky130_fd_sc_hd__a21oi_2 _2224_ (.A1(\u_ctrl.hcnt [7]),
    .A2(_0367_),
    .B1(\u_ctrl.hcnt [8]),
    .Y(_0412_));
 sky130_fd_sc_hd__or2_2 _2225_ (.A(_0368_),
    .B(_0412_),
    .X(_0413_));
 sky130_fd_sc_hd__or2_2 _2226_ (.A(\u_bit.cnt [6]),
    .B(_0948_),
    .X(_0975_));
 sky130_fd_sc_hd__a21oi_2 _2227_ (.A1(_0390_),
    .A2(_0413_),
    .B1(_0404_),
    .Y(_0138_));
 sky130_fd_sc_hd__xnor2_2 _2228_ (.A(\u_ctrl.hcnt [7]),
    .B(_0367_),
    .Y(_0414_));
 sky130_fd_sc_hd__a21oi_2 _2229_ (.A1(_0388_),
    .A2(_0414_),
    .B1(_0404_),
    .Y(_0137_));
 sky130_fd_sc_hd__nor2_2 _2230_ (.A(\u_ctrl.hcnt [6]),
    .B(_0366_),
    .Y(_0415_));
 sky130_fd_sc_hd__or2_2 _2231_ (.A(_0367_),
    .B(_0415_),
    .X(_0416_));
 sky130_fd_sc_hd__a21oi_2 _2232_ (.A1(_0388_),
    .A2(_0416_),
    .B1(_0404_),
    .Y(_0136_));
 sky130_fd_sc_hd__a21oi_2 _2233_ (.A1(\u_ctrl.hcnt [4]),
    .A2(_0365_),
    .B1(\u_ctrl.hcnt [5]),
    .Y(_0417_));
 sky130_fd_sc_hd__or2_2 _2234_ (.A(_0366_),
    .B(_0417_),
    .X(_0418_));
 sky130_fd_sc_hd__a21oi_2 _2235_ (.A1(_0388_),
    .A2(_0418_),
    .B1(_0404_),
    .Y(_0135_));
 sky130_fd_sc_hd__xnor2_2 _2236_ (.A(\u_ctrl.hcnt [4]),
    .B(_0365_),
    .Y(_0419_));
 sky130_fd_sc_hd__o221a_2 _2237_ (.A1(\u_bit.cnt [5]),
    .A2(_0951_),
    .B1(_0953_),
    .B2(_0974_),
    .C1(_0975_),
    .X(_0976_));
 sky130_fd_sc_hd__a21oi_2 _2238_ (.A1(_0388_),
    .A2(_0419_),
    .B1(_0404_),
    .Y(_0134_));
 sky130_fd_sc_hd__nor2_2 _2239_ (.A(\u_ctrl.hcnt [3]),
    .B(_0364_),
    .Y(_0420_));
 sky130_fd_sc_hd__or2_2 _2240_ (.A(_0365_),
    .B(_0420_),
    .X(_0421_));
 sky130_fd_sc_hd__a21oi_2 _2241_ (.A1(_0388_),
    .A2(_0421_),
    .B1(_0404_),
    .Y(_0133_));
 sky130_fd_sc_hd__a21oi_2 _2242_ (.A1(\u_ctrl.hcnt [1]),
    .A2(\u_ctrl.hcnt [0]),
    .B1(\u_ctrl.hcnt [2]),
    .Y(_0422_));
 sky130_fd_sc_hd__or2_2 _2243_ (.A(_0364_),
    .B(_0422_),
    .X(_0423_));
 sky130_fd_sc_hd__a21oi_2 _2244_ (.A1(_0388_),
    .A2(_0423_),
    .B1(_0404_),
    .Y(_0132_));
 sky130_fd_sc_hd__xnor2_2 _2245_ (.A(\u_ctrl.hcnt [1]),
    .B(\u_ctrl.hcnt [0]),
    .Y(_0424_));
 sky130_fd_sc_hd__a21oi_2 _2246_ (.A1(_0388_),
    .A2(_0424_),
    .B1(_0383_),
    .Y(_0131_));
 sky130_fd_sc_hd__a21oi_2 _2247_ (.A1(\u_ctrl.hcnt [0]),
    .A2(_0390_),
    .B1(_0383_),
    .Y(_0130_));
 sky130_fd_sc_hd__o22a_2 _2248_ (.A1(\u_bit.cnt [7]),
    .A2(_0946_),
    .B1(_0949_),
    .B2(_0976_),
    .X(_0977_));
 sky130_fd_sc_hd__and3b_2 _2249_ (.A_N(\u_ctrl.state [2]),
    .B(\u_ctrl.state [1]),
    .C(\u_ctrl.state [0]),
    .X(_0425_));
 sky130_fd_sc_hd__buf_2 _2250_ (.A(_0425_),
    .X(_0426_));
 sky130_fd_sc_hd__mux2_2 _2251_ (.A0(txd[2]),
    .A1(\u_ctrl.sh [1]),
    .S(_0426_),
    .X(_0427_));
 sky130_fd_sc_hd__nor2_2 _2252_ (.A(_0923_),
    .B(_1222_),
    .Y(_0428_));
 sky130_fd_sc_hd__nand2_2 _2253_ (.A(_0428_),
    .B(_0381_),
    .Y(_0429_));
 sky130_fd_sc_hd__or2_2 _2254_ (.A(\u_ctrl.state [2]),
    .B(_0321_),
    .X(_0430_));
 sky130_fd_sc_hd__mux2_2 _2255_ (.A0(_0430_),
    .A1(_1221_),
    .S(_0425_),
    .X(_0431_));
 sky130_fd_sc_hd__nor2_2 _2256_ (.A(_0429_),
    .B(_0431_),
    .Y(_0432_));
 sky130_fd_sc_hd__mux2_2 _2257_ (.A0(\u_ctrl.sh [2]),
    .A1(_0427_),
    .S(_0432_),
    .X(_0433_));
 sky130_fd_sc_hd__buf_2 _2258_ (.A(_0433_),
    .X(_0129_));
 sky130_fd_sc_hd__a21oi_2 _2259_ (.A1(\u_regs.presc [7]),
    .A2(_0929_),
    .B1(\u_regs.presc [8]),
    .Y(_0978_));
 sky130_fd_sc_hd__or2b_2 _2260_ (.A(\u_ctrl.state [2]),
    .B_N(\u_ctrl.state [1]),
    .X(_0434_));
 sky130_fd_sc_hd__or2_2 _2261_ (.A(\u_ctrl.state [0]),
    .B(_0434_),
    .X(_0435_));
 sky130_fd_sc_hd__or3b_2 _2262_ (.A(\u_ctrl.state [1]),
    .B(\u_ctrl.state [2]),
    .C_N(\u_ctrl.state [0]),
    .X(_0436_));
 sky130_fd_sc_hd__nor2_2 _2263_ (.A(sda_f_ft1_1),
    .B(_1195_),
    .Y(_0437_));
 sky130_fd_sc_hd__a21oi_2 _2264_ (.A1(auto_rec),
    .A2(_0437_),
    .B1(_1151_),
    .Y(_0438_));
 sky130_fd_sc_hd__a21oi_2 _2265_ (.A1(_1204_),
    .A2(own),
    .B1(_1263_),
    .Y(_0439_));
 sky130_fd_sc_hd__nor2_2 _2266_ (.A(_1185_),
    .B(_1266_),
    .Y(_0440_));
 sky130_fd_sc_hd__or3_2 _2267_ (.A(_1204_),
    .B(_0440_),
    .C(_0323_),
    .X(_0441_));
 sky130_fd_sc_hd__o221a_2 _2268_ (.A1(_0436_),
    .A2(_0438_),
    .B1(_0439_),
    .B2(_0323_),
    .C1(_0441_),
    .X(_0442_));
 sky130_fd_sc_hd__a21oi_2 _2269_ (.A1(\u_ctrl.state [2]),
    .A2(_0321_),
    .B1(_1224_),
    .Y(_0443_));
 sky130_fd_sc_hd__nor2_4 _2270_ (.A(_0913_),
    .B(_0915_),
    .Y(_0916_));
 sky130_fd_sc_hd__or2_2 _2271_ (.A(_0930_),
    .B(_0978_),
    .X(_0979_));
 sky130_fd_sc_hd__a21boi_2 _2272_ (.A1(_0435_),
    .A2(_0442_),
    .B1_N(_0443_),
    .Y(_0444_));
 sky130_fd_sc_hd__a22o_2 _2273_ (.A1(_1035_),
    .A2(\u_mon.nf_cnt [22]),
    .B1(_1101_),
    .B2(\u_mon.nf_cnt [23]),
    .X(_0445_));
 sky130_fd_sc_hd__or2_2 _2274_ (.A(_1101_),
    .B(\u_mon.nf_cnt [23]),
    .X(_0446_));
 sky130_fd_sc_hd__o221a_2 _2275_ (.A1(_1037_),
    .A2(\u_mon.nf_cnt [21]),
    .B1(\u_mon.nf_cnt [22]),
    .B2(_1035_),
    .C1(_0446_),
    .X(_0447_));
 sky130_fd_sc_hd__or2b_2 _2276_ (.A(_0445_),
    .B_N(_0447_),
    .X(_0448_));
 sky130_fd_sc_hd__a21o_2 _2277_ (.A1(_1176_),
    .A2(tout[20]),
    .B1(_0448_),
    .X(_0449_));
 sky130_fd_sc_hd__inv_2 _2278_ (.A(\u_mon.nf_cnt [18]),
    .Y(_0450_));
 sky130_fd_sc_hd__o2bb2a_2 _2279_ (.A1_N(_1044_),
    .A2_N(\u_mon.nf_cnt [19]),
    .B1(_0450_),
    .B2(tout[18]),
    .X(_0451_));
 sky130_fd_sc_hd__nor2_2 _2280_ (.A(_1044_),
    .B(\u_mon.nf_cnt [19]),
    .Y(_0452_));
 sky130_fd_sc_hd__a221oi_2 _2281_ (.A1(_0450_),
    .A2(tout[18]),
    .B1(_1155_),
    .B2(tout[17]),
    .C1(_0452_),
    .Y(_0453_));
 sky130_fd_sc_hd__a22o_2 _2282_ (.A1(\u_bit.cnt [7]),
    .A2(_0946_),
    .B1(_0979_),
    .B2(\u_bit.cnt [8]),
    .X(_0980_));
 sky130_fd_sc_hd__xnor2_2 _2283_ (.A(tout[15]),
    .B(\u_mon.nf_cnt [15]),
    .Y(_0454_));
 sky130_fd_sc_hd__xnor2_2 _2284_ (.A(tout[14]),
    .B(\u_mon.nf_cnt [14]),
    .Y(_0455_));
 sky130_fd_sc_hd__o211a_2 _2285_ (.A1(_1055_),
    .A2(\u_mon.nf_cnt [13]),
    .B1(_0454_),
    .C1(_0455_),
    .X(_0456_));
 sky130_fd_sc_hd__inv_2 _2286_ (.A(tout[12]),
    .Y(_0457_));
 sky130_fd_sc_hd__nor2_2 _2287_ (.A(\u_mon.nf_cnt [9]),
    .B(_1084_),
    .Y(_0458_));
 sky130_fd_sc_hd__or3b_2 _2288_ (.A(tout[8]),
    .B(_0458_),
    .C_N(\u_mon.nf_cnt [8]),
    .X(_0459_));
 sky130_fd_sc_hd__inv_2 _2289_ (.A(\u_mon.nf_cnt [6]),
    .Y(_0460_));
 sky130_fd_sc_hd__inv_2 _2290_ (.A(\u_mon.nf_cnt [7]),
    .Y(_0461_));
 sky130_fd_sc_hd__nand2_2 _2291_ (.A(\u_mon.nf_cnt [5]),
    .B(_1063_),
    .Y(_0462_));
 sky130_fd_sc_hd__inv_2 _2292_ (.A(\u_mon.nf_cnt [4]),
    .Y(_0463_));
 sky130_fd_sc_hd__nor2_2 _2293_ (.A(\u_regs.presc [9]),
    .B(_0930_),
    .Y(_0981_));
 sky130_fd_sc_hd__inv_2 _2294_ (.A(\u_mon.nf_cnt [3]),
    .Y(_0464_));
 sky130_fd_sc_hd__o22a_2 _2295_ (.A1(\u_mon.nf_cnt [1]),
    .A2(_1066_),
    .B1(_1065_),
    .B2(\u_mon.nf_cnt [0]),
    .X(_0465_));
 sky130_fd_sc_hd__a221oi_2 _2296_ (.A1(\u_mon.nf_cnt [1]),
    .A2(_1066_),
    .B1(\u_mon.nf_cnt [2]),
    .B2(_1068_),
    .C1(_0465_),
    .Y(_0466_));
 sky130_fd_sc_hd__a221o_2 _2297_ (.A1(tout[2]),
    .A2(_1157_),
    .B1(_0464_),
    .B2(tout[3]),
    .C1(_0466_),
    .X(_0467_));
 sky130_fd_sc_hd__o221a_2 _2298_ (.A1(tout[4]),
    .A2(_0463_),
    .B1(_0464_),
    .B2(tout[3]),
    .C1(_0467_),
    .X(_0468_));
 sky130_fd_sc_hd__a221o_2 _2299_ (.A1(_1156_),
    .A2(tout[5]),
    .B1(tout[4]),
    .B2(_0463_),
    .C1(_0468_),
    .X(_0469_));
 sky130_fd_sc_hd__a22o_2 _2300_ (.A1(_0460_),
    .A2(tout[6]),
    .B1(_0462_),
    .B2(_0469_),
    .X(_0470_));
 sky130_fd_sc_hd__o221a_2 _2301_ (.A1(_0460_),
    .A2(tout[6]),
    .B1(_0461_),
    .B2(tout[7]),
    .C1(_0470_),
    .X(_0471_));
 sky130_fd_sc_hd__xor2_2 _2302_ (.A(tout[8]),
    .B(\u_mon.nf_cnt [8]),
    .X(_0472_));
 sky130_fd_sc_hd__a221o_2 _2303_ (.A1(tout[7]),
    .A2(_0461_),
    .B1(\u_mon.nf_cnt [11]),
    .B2(_1082_),
    .C1(_0458_),
    .X(_0473_));
 sky130_fd_sc_hd__or2_2 _2304_ (.A(_0931_),
    .B(_0981_),
    .X(_0982_));
 sky130_fd_sc_hd__inv_2 _2305_ (.A(\u_mon.nf_cnt [9]),
    .Y(_0474_));
 sky130_fd_sc_hd__o32a_2 _2306_ (.A1(_0471_),
    .A2(_0472_),
    .A3(_0473_),
    .B1(tout[9]),
    .B2(_0474_),
    .X(_0475_));
 sky130_fd_sc_hd__o2bb2a_2 _2307_ (.A1_N(_0459_),
    .A2_N(_0475_),
    .B1(_1081_),
    .B2(\u_mon.nf_cnt [10]),
    .X(_0476_));
 sky130_fd_sc_hd__a221o_2 _2308_ (.A1(_1082_),
    .A2(\u_mon.nf_cnt [11]),
    .B1(\u_mon.nf_cnt [10]),
    .B2(_1081_),
    .C1(_0476_),
    .X(_0477_));
 sky130_fd_sc_hd__o221a_2 _2309_ (.A1(\u_mon.nf_cnt [12]),
    .A2(_0457_),
    .B1(_1082_),
    .B2(\u_mon.nf_cnt [11]),
    .C1(_0477_),
    .X(_0478_));
 sky130_fd_sc_hd__a221o_2 _2310_ (.A1(\u_mon.nf_cnt [12]),
    .A2(_0457_),
    .B1(\u_mon.nf_cnt [13]),
    .B2(_1055_),
    .C1(_0478_),
    .X(_0479_));
 sky130_fd_sc_hd__o211a_2 _2311_ (.A1(_1092_),
    .A2(\u_mon.nf_cnt [15]),
    .B1(\u_mon.nf_cnt [14]),
    .C1(_1091_),
    .X(_0480_));
 sky130_fd_sc_hd__a221o_2 _2312_ (.A1(_1092_),
    .A2(\u_mon.nf_cnt [15]),
    .B1(_0456_),
    .B2(_0479_),
    .C1(_0480_),
    .X(_0481_));
 sky130_fd_sc_hd__o2bb2a_2 _2313_ (.A1_N(_1037_),
    .A2_N(\u_mon.nf_cnt [21]),
    .B1(_1176_),
    .B2(tout[20]),
    .X(_0482_));
 sky130_fd_sc_hd__o211a_2 _2314_ (.A1(_1041_),
    .A2(\u_mon.nf_cnt [16]),
    .B1(_0481_),
    .C1(_0482_),
    .X(_0483_));
 sky130_fd_sc_hd__o22a_2 _2315_ (.A1(\u_bit.cnt [8]),
    .A2(_0979_),
    .B1(_0982_),
    .B2(\u_bit.cnt [9]),
    .X(_0983_));
 sky130_fd_sc_hd__a221o_2 _2316_ (.A1(_1040_),
    .A2(\u_mon.nf_cnt [17]),
    .B1(\u_mon.nf_cnt [16]),
    .B2(_1041_),
    .C1(_0483_),
    .X(_0484_));
 sky130_fd_sc_hd__nand4b_2 _2317_ (.A_N(_0449_),
    .B(_0451_),
    .C(_0453_),
    .D(_0484_),
    .Y(_0485_));
 sky130_fd_sc_hd__o2bb2a_2 _2318_ (.A1_N(_0445_),
    .A2_N(_0446_),
    .B1(_0448_),
    .B2(_0482_),
    .X(_0486_));
 sky130_fd_sc_hd__o31a_2 _2319_ (.A1(_0449_),
    .A2(_0451_),
    .A3(_0452_),
    .B1(_0486_),
    .X(_0487_));
 sky130_fd_sc_hd__nand2_2 _2320_ (.A(_0485_),
    .B(_0487_),
    .Y(_0488_));
 sky130_fd_sc_hd__nor2_2 _2321_ (.A(_1220_),
    .B(_1215_),
    .Y(_0489_));
 sky130_fd_sc_hd__and4b_2 _2322_ (.A_N(\u_ctrl.n [3]),
    .B(\u_ctrl.n [2]),
    .C(\u_ctrl.n [0]),
    .D(\u_ctrl.n [1]),
    .X(_0490_));
 sky130_fd_sc_hd__a2bb2o_2 _2323_ (.A1_N(_0425_),
    .A2_N(_0489_),
    .B1(_0490_),
    .B2(_1220_),
    .X(_0491_));
 sky130_fd_sc_hd__o31a_2 _2324_ (.A1(_1151_),
    .A2(_0488_),
    .A3(_0436_),
    .B1(_0491_),
    .X(_0492_));
 sky130_fd_sc_hd__or2_2 _2325_ (.A(_1223_),
    .B(_0381_),
    .X(_0493_));
 sky130_fd_sc_hd__o21a_2 _2326_ (.A1(_0977_),
    .A2(_0980_),
    .B1(_0983_),
    .X(_0984_));
 sky130_fd_sc_hd__nor2_2 _2327_ (.A(_1101_),
    .B(\u_ctrl.hcnt [23]),
    .Y(_0494_));
 sky130_fd_sc_hd__o2bb2a_2 _2328_ (.A1_N(\u_ctrl.hcnt [22]),
    .A2_N(_1035_),
    .B1(tout[23]),
    .B2(_0378_),
    .X(_0495_));
 sky130_fd_sc_hd__o21ai_2 _2329_ (.A1(\u_ctrl.hcnt [22]),
    .A2(_1035_),
    .B1(_0495_),
    .Y(_0496_));
 sky130_fd_sc_hd__nor2_2 _2330_ (.A(\u_ctrl.hcnt [20]),
    .B(_1038_),
    .Y(_0497_));
 sky130_fd_sc_hd__a22o_2 _2331_ (.A1(\u_ctrl.hcnt [20]),
    .A2(_1038_),
    .B1(_1037_),
    .B2(\u_ctrl.hcnt [21]),
    .X(_0498_));
 sky130_fd_sc_hd__or2_2 _2332_ (.A(\u_ctrl.hcnt [21]),
    .B(_1037_),
    .X(_0499_));
 sky130_fd_sc_hd__or3b_2 _2333_ (.A(_0497_),
    .B(_0498_),
    .C_N(_0499_),
    .X(_0500_));
 sky130_fd_sc_hd__and2_2 _2334_ (.A(\u_ctrl.hcnt [19]),
    .B(_1044_),
    .X(_0501_));
 sky130_fd_sc_hd__and2_2 _2335_ (.A(\u_ctrl.hcnt [18]),
    .B(_1043_),
    .X(_0502_));
 sky130_fd_sc_hd__nor2_2 _2336_ (.A(\u_ctrl.hcnt [19]),
    .B(_1044_),
    .Y(_0503_));
 sky130_fd_sc_hd__a22o_2 _2337_ (.A1(\u_bit.cnt [10]),
    .A2(_0945_),
    .B1(_0982_),
    .B2(\u_bit.cnt [9]),
    .X(_0985_));
 sky130_fd_sc_hd__nor2_2 _2338_ (.A(\u_ctrl.hcnt [18]),
    .B(_1043_),
    .Y(_0504_));
 sky130_fd_sc_hd__or4_2 _2339_ (.A(_0501_),
    .B(_0502_),
    .C(_0503_),
    .D(_0504_),
    .X(_0505_));
 sky130_fd_sc_hd__or4_2 _2340_ (.A(_0494_),
    .B(_0496_),
    .C(_0500_),
    .D(_0505_),
    .X(_0506_));
 sky130_fd_sc_hd__or2_2 _2341_ (.A(_1091_),
    .B(\u_ctrl.hcnt [14]),
    .X(_0507_));
 sky130_fd_sc_hd__inv_2 _2342_ (.A(\u_ctrl.hcnt [8]),
    .Y(_0508_));
 sky130_fd_sc_hd__a22o_2 _2343_ (.A1(\u_ctrl.hcnt [11]),
    .A2(_1082_),
    .B1(_1081_),
    .B2(\u_ctrl.hcnt [10]),
    .X(_0509_));
 sky130_fd_sc_hd__o22a_2 _2344_ (.A1(\u_ctrl.hcnt [11]),
    .A2(_1082_),
    .B1(_1081_),
    .B2(\u_ctrl.hcnt [10]),
    .X(_0510_));
 sky130_fd_sc_hd__or2b_2 _2345_ (.A(_0509_),
    .B_N(_0510_),
    .X(_0511_));
 sky130_fd_sc_hd__a221o_2 _2346_ (.A1(\u_ctrl.hcnt [9]),
    .A2(_1084_),
    .B1(tout[8]),
    .B2(_0508_),
    .C1(_0511_),
    .X(_0512_));
 sky130_fd_sc_hd__nor2_2 _2347_ (.A(\u_ctrl.hcnt [9]),
    .B(_1084_),
    .Y(_0513_));
 sky130_fd_sc_hd__o22a_2 _2348_ (.A1(\u_bit.cnt [10]),
    .A2(_0945_),
    .B1(_0984_),
    .B2(_0985_),
    .X(_0986_));
 sky130_fd_sc_hd__nand2_2 _2349_ (.A(_1063_),
    .B(\u_ctrl.hcnt [5]),
    .Y(_0514_));
 sky130_fd_sc_hd__o22a_2 _2350_ (.A1(_1066_),
    .A2(\u_ctrl.hcnt [1]),
    .B1(\u_ctrl.hcnt [0]),
    .B2(_1065_),
    .X(_0515_));
 sky130_fd_sc_hd__a22o_2 _2351_ (.A1(_1068_),
    .A2(\u_ctrl.hcnt [2]),
    .B1(\u_ctrl.hcnt [1]),
    .B2(_1066_),
    .X(_0516_));
 sky130_fd_sc_hd__o22a_2 _2352_ (.A1(_1068_),
    .A2(\u_ctrl.hcnt [2]),
    .B1(_0515_),
    .B2(_0516_),
    .X(_0517_));
 sky130_fd_sc_hd__o21a_2 _2353_ (.A1(_1064_),
    .A2(\u_ctrl.hcnt [3]),
    .B1(_0517_),
    .X(_0518_));
 sky130_fd_sc_hd__a22o_2 _2354_ (.A1(_1073_),
    .A2(\u_ctrl.hcnt [4]),
    .B1(\u_ctrl.hcnt [3]),
    .B2(_1064_),
    .X(_0519_));
 sky130_fd_sc_hd__o22a_2 _2355_ (.A1(_1063_),
    .A2(\u_ctrl.hcnt [5]),
    .B1(\u_ctrl.hcnt [4]),
    .B2(_1073_),
    .X(_0520_));
 sky130_fd_sc_hd__o21ai_2 _2356_ (.A1(_0518_),
    .A2(_0519_),
    .B1(_0520_),
    .Y(_0521_));
 sky130_fd_sc_hd__o2bb2a_2 _2357_ (.A1_N(_0514_),
    .A2_N(_0521_),
    .B1(_1060_),
    .B2(\u_ctrl.hcnt [6]),
    .X(_0522_));
 sky130_fd_sc_hd__a221o_2 _2358_ (.A1(_1060_),
    .A2(\u_ctrl.hcnt [6]),
    .B1(\u_ctrl.hcnt [7]),
    .B2(_1061_),
    .C1(_0522_),
    .X(_0523_));
 sky130_fd_sc_hd__nor2_2 _2359_ (.A(\u_regs.presc [12]),
    .B(_0932_),
    .Y(_0987_));
 sky130_fd_sc_hd__o22a_2 _2360_ (.A1(tout[8]),
    .A2(_0508_),
    .B1(\u_ctrl.hcnt [7]),
    .B2(_1061_),
    .X(_0524_));
 sky130_fd_sc_hd__and4bb_2 _2361_ (.A_N(_0512_),
    .B_N(_0513_),
    .C(_0523_),
    .D(_0524_),
    .X(_0525_));
 sky130_fd_sc_hd__nand2_2 _2362_ (.A(\u_ctrl.hcnt [9]),
    .B(_1084_),
    .Y(_0526_));
 sky130_fd_sc_hd__or3_2 _2363_ (.A(tout[8]),
    .B(_0508_),
    .C(_0513_),
    .X(_0527_));
 sky130_fd_sc_hd__a21oi_2 _2364_ (.A1(_0526_),
    .A2(_0527_),
    .B1(_0511_),
    .Y(_0528_));
 sky130_fd_sc_hd__o21a_2 _2365_ (.A1(\u_ctrl.hcnt [11]),
    .A2(_1082_),
    .B1(_0509_),
    .X(_0529_));
 sky130_fd_sc_hd__a2111o_2 _2366_ (.A1(\u_ctrl.hcnt [12]),
    .A2(_0457_),
    .B1(_0525_),
    .C1(_0528_),
    .D1(_0529_),
    .X(_0530_));
 sky130_fd_sc_hd__o22a_2 _2367_ (.A1(\u_ctrl.hcnt [13]),
    .A2(_1055_),
    .B1(_0457_),
    .B2(\u_ctrl.hcnt [12]),
    .X(_0531_));
 sky130_fd_sc_hd__a22o_2 _2368_ (.A1(\u_ctrl.hcnt [13]),
    .A2(_1055_),
    .B1(_0530_),
    .B2(_0531_),
    .X(_0532_));
 sky130_fd_sc_hd__and2_2 _2369_ (.A(_1091_),
    .B(\u_ctrl.hcnt [14]),
    .X(_0533_));
 sky130_fd_sc_hd__or2_2 _2370_ (.A(_0933_),
    .B(_0987_),
    .X(_0988_));
 sky130_fd_sc_hd__a221o_2 _2371_ (.A1(\u_ctrl.hcnt [15]),
    .A2(_1092_),
    .B1(_0507_),
    .B2(_0532_),
    .C1(_0533_),
    .X(_0534_));
 sky130_fd_sc_hd__nor2_2 _2372_ (.A(_1040_),
    .B(\u_ctrl.hcnt [17]),
    .Y(_0535_));
 sky130_fd_sc_hd__inv_2 _2373_ (.A(\u_ctrl.hcnt [16]),
    .Y(_0536_));
 sky130_fd_sc_hd__o2bb2a_2 _2374_ (.A1_N(_1040_),
    .A2_N(\u_ctrl.hcnt [17]),
    .B1(_0536_),
    .B2(tout[16]),
    .X(_0537_));
 sky130_fd_sc_hd__nand2_2 _2375_ (.A(_0536_),
    .B(tout[16]),
    .Y(_0538_));
 sky130_fd_sc_hd__or2_2 _2376_ (.A(\u_ctrl.hcnt [15]),
    .B(_1092_),
    .X(_0539_));
 sky130_fd_sc_hd__and4b_2 _2377_ (.A_N(_0535_),
    .B(_0537_),
    .C(_0538_),
    .D(_0539_),
    .X(_0540_));
 sky130_fd_sc_hd__and3b_2 _2378_ (.A_N(_0506_),
    .B(_0534_),
    .C(_0540_),
    .X(_0541_));
 sky130_fd_sc_hd__nor2_2 _2379_ (.A(_0501_),
    .B(_0502_),
    .Y(_0542_));
 sky130_fd_sc_hd__o32a_2 _2380_ (.A1(_0537_),
    .A2(_0535_),
    .A3(_0505_),
    .B1(_0503_),
    .B2(_0542_),
    .X(_0543_));
 sky130_fd_sc_hd__nor2_2 _2381_ (.A(\u_bit.state [1]),
    .B(\u_bit.state [2]),
    .Y(_0917_));
 sky130_fd_sc_hd__o22a_2 _2382_ (.A1(\u_bit.cnt [11]),
    .A2(_0943_),
    .B1(_0988_),
    .B2(\u_bit.cnt [12]),
    .X(_0989_));
 sky130_fd_sc_hd__o2bb2a_2 _2383_ (.A1_N(_0498_),
    .A2_N(_0499_),
    .B1(_0500_),
    .B2(_0543_),
    .X(_0544_));
 sky130_fd_sc_hd__or3_2 _2384_ (.A(_0494_),
    .B(_0496_),
    .C(_0544_),
    .X(_0545_));
 sky130_fd_sc_hd__o21ai_2 _2385_ (.A1(_0495_),
    .A2(_0494_),
    .B1(_0545_),
    .Y(_0546_));
 sky130_fd_sc_hd__o21a_2 _2386_ (.A1(_0541_),
    .A2(_0546_),
    .B1(own),
    .X(_0547_));
 sky130_fd_sc_hd__and3_2 _2387_ (.A(_1215_),
    .B(_1218_),
    .C(_0434_),
    .X(_0548_));
 sky130_fd_sc_hd__and2_2 _2388_ (.A(_1218_),
    .B(_0435_),
    .X(_0549_));
 sky130_fd_sc_hd__or3_2 _2389_ (.A(_1220_),
    .B(_1223_),
    .C(_0549_),
    .X(_0550_));
 sky130_fd_sc_hd__and3b_2 _2390_ (.A_N(\u_ctrl.state [0]),
    .B(\u_ctrl.state [1]),
    .C(\u_ctrl.state [2]),
    .X(_0551_));
 sky130_fd_sc_hd__or3b_2 _2391_ (.A(be_rbit),
    .B(_1223_),
    .C_N(_0551_),
    .X(_0552_));
 sky130_fd_sc_hd__or2_2 _2392_ (.A(\u_ctrl.n [0]),
    .B(\u_ctrl.n [1]),
    .X(_0553_));
 sky130_fd_sc_hd__o21ai_2 _2393_ (.A1(_0944_),
    .A2(_0986_),
    .B1(_0989_),
    .Y(_0990_));
 sky130_fd_sc_hd__or3b_2 _2394_ (.A(\u_ctrl.n [2]),
    .B(_0553_),
    .C_N(\u_ctrl.n [3]),
    .X(_0554_));
 sky130_fd_sc_hd__or2b_2 _2395_ (.A(_0552_),
    .B_N(_0554_),
    .X(_0555_));
 sky130_fd_sc_hd__o311a_2 _2396_ (.A1(be_done),
    .A2(_0922_),
    .A3(_0548_),
    .B1(_0550_),
    .C1(_0555_),
    .X(_0556_));
 sky130_fd_sc_hd__o21a_2 _2397_ (.A1(_0493_),
    .A2(_0547_),
    .B1(_0556_),
    .X(_0557_));
 sky130_fd_sc_hd__o21a_2 _2398_ (.A1(_1224_),
    .A2(_0492_),
    .B1(_0557_),
    .X(_0558_));
 sky130_fd_sc_hd__mux2_2 _2399_ (.A0(\u_ctrl.state [1]),
    .A1(_0444_),
    .S(_0558_),
    .X(_0559_));
 sky130_fd_sc_hd__buf_2 _2400_ (.A(_0559_),
    .X(_0128_));
 sky130_fd_sc_hd__inv_2 _2401_ (.A(_0435_),
    .Y(_0560_));
 sky130_fd_sc_hd__o21a_2 _2402_ (.A1(_0323_),
    .A2(_0439_),
    .B1(_0322_),
    .X(_0561_));
 sky130_fd_sc_hd__nor2_2 _2403_ (.A(_1216_),
    .B(_0354_),
    .Y(_0562_));
 sky130_fd_sc_hd__xnor2_2 _2404_ (.A(\u_regs.presc [13]),
    .B(_0933_),
    .Y(_0991_));
 sky130_fd_sc_hd__o31a_2 _2405_ (.A1(_0560_),
    .A2(_0561_),
    .A3(_0562_),
    .B1(_0443_),
    .X(_0563_));
 sky130_fd_sc_hd__mux2_2 _2406_ (.A0(\u_ctrl.state [0]),
    .A1(_0563_),
    .S(_0558_),
    .X(_0564_));
 sky130_fd_sc_hd__buf_2 _2407_ (.A(_0564_),
    .X(_0127_));
 sky130_fd_sc_hd__nor2_2 _2408_ (.A(\u_ctrl.state [0]),
    .B(_0380_),
    .Y(_0565_));
 sky130_fd_sc_hd__o21a_2 _2409_ (.A1(_0434_),
    .A2(_0565_),
    .B1(_0354_),
    .X(_0566_));
 sky130_fd_sc_hd__or3_2 _2410_ (.A(_1220_),
    .B(_1224_),
    .C(_0548_),
    .X(_0567_));
 sky130_fd_sc_hd__mux2_2 _2411_ (.A0(_0566_),
    .A1(be_cmd[0]),
    .S(_0567_),
    .X(_0568_));
 sky130_fd_sc_hd__buf_2 _2412_ (.A(_0568_),
    .X(_0126_));
 sky130_fd_sc_hd__o21bai_2 _2413_ (.A1(_0425_),
    .A2(_0551_),
    .B1_N(_1221_),
    .Y(_0569_));
 sky130_fd_sc_hd__nor3_2 _2414_ (.A(_1224_),
    .B(_0322_),
    .C(_0569_),
    .Y(_0570_));
 sky130_fd_sc_hd__a22oi_2 _2415_ (.A1(\u_bit.cnt [12]),
    .A2(_0988_),
    .B1(_0991_),
    .B2(\u_bit.cnt [13]),
    .Y(_0992_));
 sky130_fd_sc_hd__a21o_2 _2416_ (.A1(_0430_),
    .A2(_0569_),
    .B1(_0429_),
    .X(_0571_));
 sky130_fd_sc_hd__mux2_2 _2417_ (.A0(_0570_),
    .A1(_0571_),
    .S(\u_ctrl.n [0]),
    .X(_0572_));
 sky130_fd_sc_hd__buf_2 _2418_ (.A(_0572_),
    .X(_0125_));
 sky130_fd_sc_hd__a22o_2 _2419_ (.A1(\u_regs.int_en [6]),
    .A2(\u_regs.flags [6]),
    .B1(\u_regs.flags [5]),
    .B2(\u_regs.int_en [5]),
    .X(_0573_));
 sky130_fd_sc_hd__a221o_2 _2420_ (.A1(\u_regs.int_en [0]),
    .A2(\u_regs.flags [0]),
    .B1(\u_regs.flags [4]),
    .B2(\u_regs.int_en [4]),
    .C1(_0573_),
    .X(_0574_));
 sky130_fd_sc_hd__a22o_2 _2421_ (.A1(\u_regs.flags [2]),
    .A2(\u_regs.int_en [2]),
    .B1(\u_regs.flags [7]),
    .B2(\u_regs.int_en [7]),
    .X(_0575_));
 sky130_fd_sc_hd__a221o_2 _2422_ (.A1(\u_regs.int_en [1]),
    .A2(\u_regs.flags [1]),
    .B1(\u_regs.flags [3]),
    .B2(\u_regs.int_en [3]),
    .C1(_0575_),
    .X(_0576_));
 sky130_fd_sc_hd__or2_2 _2423_ (.A(_0574_),
    .B(_0576_),
    .X(_0577_));
 sky130_fd_sc_hd__buf_2 _2424_ (.A(_0577_),
    .X(irq));
 sky130_fd_sc_hd__mux2_2 _2425_ (.A0(txd[4]),
    .A1(\u_ctrl.sh [3]),
    .S(_0426_),
    .X(_0578_));
 sky130_fd_sc_hd__o22ai_2 _2426_ (.A1(\u_bit.cnt [14]),
    .A2(_0940_),
    .B1(_0991_),
    .B2(\u_bit.cnt [13]),
    .Y(_0993_));
 sky130_fd_sc_hd__mux2_2 _2427_ (.A0(\u_ctrl.sh [4]),
    .A1(_0578_),
    .S(_0432_),
    .X(_0579_));
 sky130_fd_sc_hd__buf_2 _2428_ (.A(_0579_),
    .X(_0124_));
 sky130_fd_sc_hd__mux2_2 _2429_ (.A0(txd[0]),
    .A1(be_rbit),
    .S(_0426_),
    .X(_0580_));
 sky130_fd_sc_hd__mux2_2 _2430_ (.A0(\u_ctrl.sh [0]),
    .A1(_0580_),
    .S(_0432_),
    .X(_0581_));
 sky130_fd_sc_hd__buf_2 _2431_ (.A(_0581_),
    .X(_0123_));
 sky130_fd_sc_hd__mux2_2 _2432_ (.A0(txd[5]),
    .A1(\u_ctrl.sh [4]),
    .S(_0426_),
    .X(_0582_));
 sky130_fd_sc_hd__mux2_2 _2433_ (.A0(\u_ctrl.sh [5]),
    .A1(_0582_),
    .S(_0432_),
    .X(_0583_));
 sky130_fd_sc_hd__buf_2 _2434_ (.A(_0583_),
    .X(_0122_));
 sky130_fd_sc_hd__mux2_2 _2435_ (.A0(txd[1]),
    .A1(\u_ctrl.sh [0]),
    .S(_0426_),
    .X(_0584_));
 sky130_fd_sc_hd__mux2_2 _2436_ (.A0(\u_ctrl.sh [1]),
    .A1(_0584_),
    .S(_0432_),
    .X(_0585_));
 sky130_fd_sc_hd__a21oi_2 _2437_ (.A1(_0990_),
    .A2(_0992_),
    .B1(_0993_),
    .Y(_0994_));
 sky130_fd_sc_hd__buf_2 _2438_ (.A(_0585_),
    .X(_0121_));
 sky130_fd_sc_hd__nand2_2 _2439_ (.A(\u_ctrl.n [0]),
    .B(\u_ctrl.n [1]),
    .Y(_0586_));
 sky130_fd_sc_hd__a32o_2 _2440_ (.A1(_0586_),
    .A2(_0553_),
    .A3(_0570_),
    .B1(_0571_),
    .B2(\u_ctrl.n [1]),
    .X(_0120_));
 sky130_fd_sc_hd__mux2_2 _2441_ (.A0(txd[6]),
    .A1(\u_ctrl.sh [5]),
    .S(_0426_),
    .X(_0587_));
 sky130_fd_sc_hd__mux2_2 _2442_ (.A0(\u_ctrl.sh [6]),
    .A1(_0587_),
    .S(_0432_),
    .X(_0588_));
 sky130_fd_sc_hd__buf_2 _2443_ (.A(_0588_),
    .X(_0119_));
 sky130_fd_sc_hd__inv_2 _2444_ (.A(_0567_),
    .Y(_0001_));
 sky130_fd_sc_hd__nor2_2 _2445_ (.A(\u_ctrl.wr ),
    .B(\u_ctrl.nack ),
    .Y(_0589_));
 sky130_fd_sc_hd__and3b_2 _2446_ (.A_N(\u_ctrl.sh [7]),
    .B(\u_ctrl.wr ),
    .C(\u_ctrl.state [0]),
    .X(_0590_));
 sky130_fd_sc_hd__o221a_2 _2447_ (.A1(_0354_),
    .A2(_0589_),
    .B1(_0590_),
    .B2(_0434_),
    .C1(_0001_),
    .X(_0591_));
 sky130_fd_sc_hd__o22a_2 _2448_ (.A1(\u_bit.cnt [15]),
    .A2(_0937_),
    .B1(_0941_),
    .B2(_0994_),
    .X(_0995_));
 sky130_fd_sc_hd__o21ba_2 _2449_ (.A1(be_wbit),
    .A2(_0001_),
    .B1_N(_0591_),
    .X(_0118_));
 sky130_fd_sc_hd__nor2_2 _2450_ (.A(_1151_),
    .B(_0436_),
    .Y(_0592_));
 sky130_fd_sc_hd__and2b_2 _2451_ (.A_N(_1204_),
    .B(_0440_),
    .X(_0593_));
 sky130_fd_sc_hd__o21a_2 _2452_ (.A1(_1263_),
    .A2(_0593_),
    .B1(_0322_),
    .X(_0594_));
 sky130_fd_sc_hd__a2111o_2 _2453_ (.A1(_0322_),
    .A2(_0323_),
    .B1(_0426_),
    .C1(_0562_),
    .D1(_0594_),
    .X(_0595_));
 sky130_fd_sc_hd__a31o_2 _2454_ (.A1(auto_rec),
    .A2(_0592_),
    .A3(_0437_),
    .B1(_0595_),
    .X(_0596_));
 sky130_fd_sc_hd__and2b_2 _2455_ (.A_N(_0558_),
    .B(\u_ctrl.state [2]),
    .X(_0597_));
 sky130_fd_sc_hd__a31o_2 _2456_ (.A1(_0558_),
    .A2(_0443_),
    .A3(_0596_),
    .B1(_0597_),
    .X(_0117_));
 sky130_fd_sc_hd__o21ba_2 _2457_ (.A1(\u_ctrl.hcnt [23]),
    .A2(_0379_),
    .B1_N(_0383_),
    .X(_0116_));
 sky130_fd_sc_hd__and2_2 _2458_ (.A(be_chk),
    .B(_0567_),
    .X(_0598_));
 sky130_fd_sc_hd__o22ai_2 _2459_ (.A1(\u_bit.cnt [16]),
    .A2(_0936_),
    .B1(_0938_),
    .B2(_0995_),
    .Y(_0996_));
 sky130_fd_sc_hd__a31o_2 _2460_ (.A1(\u_ctrl.wr ),
    .A2(_0426_),
    .A3(_0001_),
    .B1(_0598_),
    .X(_0115_));
 sky130_fd_sc_hd__mux2_2 _2461_ (.A0(\u_ctrl.sh [7]),
    .A1(rxd[7]),
    .S(_0356_),
    .X(_0599_));
 sky130_fd_sc_hd__buf_2 _2462_ (.A(_0599_),
    .X(_0114_));
 sky130_fd_sc_hd__inv_2 _2463_ (.A(_0547_),
    .Y(_0600_));
 sky130_fd_sc_hd__a211o_2 _2464_ (.A1(_0323_),
    .A2(_0600_),
    .B1(_1222_),
    .C1(_0430_),
    .X(_0601_));
 sky130_fd_sc_hd__inv_2 _2465_ (.A(_0493_),
    .Y(_0602_));
 sky130_fd_sc_hd__a32o_2 _2466_ (.A1(\u_ctrl.hto ),
    .A2(_1028_),
    .A3(_0601_),
    .B1(_0547_),
    .B2(_0602_),
    .X(_0113_));
 sky130_fd_sc_hd__nor2_2 _2467_ (.A(_1224_),
    .B(_0435_),
    .Y(_0603_));
 sky130_fd_sc_hd__inv_2 _2468_ (.A(_0549_),
    .Y(_0604_));
 sky130_fd_sc_hd__or3_2 _2469_ (.A(be_done),
    .B(_0922_),
    .C(_0549_),
    .X(_0605_));
 sky130_fd_sc_hd__and2_2 _2470_ (.A(_0926_),
    .B(_0996_),
    .X(_0997_));
 sky130_fd_sc_hd__o311a_2 _2471_ (.A1(_1263_),
    .A2(_1224_),
    .A3(_0430_),
    .B1(_0550_),
    .C1(_0605_),
    .X(_0606_));
 sky130_fd_sc_hd__o311a_2 _2472_ (.A1(_1224_),
    .A2(_0322_),
    .A3(_0604_),
    .B1(_0606_),
    .C1(_0493_),
    .X(_0607_));
 sky130_fd_sc_hd__mux2_2 _2473_ (.A0(own),
    .A1(_0603_),
    .S(_0607_),
    .X(_0608_));
 sky130_fd_sc_hd__buf_2 _2474_ (.A(_0608_),
    .X(_0112_));
 sky130_fd_sc_hd__inv_2 _2475_ (.A(_0323_),
    .Y(_0609_));
 sky130_fd_sc_hd__o21a_2 _2476_ (.A1(_0923_),
    .A2(_0601_),
    .B1(\u_ctrl.wr ),
    .X(_0610_));
 sky130_fd_sc_hd__a41o_2 _2477_ (.A1(_1185_),
    .A2(_0428_),
    .A3(_0322_),
    .A4(_0609_),
    .B1(_0610_),
    .X(_0111_));
 sky130_fd_sc_hd__inv_2 _2478_ (.A(\u_ctrl.wr ),
    .Y(_0611_));
 sky130_fd_sc_hd__or4_2 _2479_ (.A(_0611_),
    .B(_1221_),
    .C(_1224_),
    .D(_0354_),
    .X(_0612_));
 sky130_fd_sc_hd__mux2_2 _2480_ (.A0(be_rbit),
    .A1(rx_nack),
    .S(_0612_),
    .X(_0613_));
 sky130_fd_sc_hd__and2_2 _2481_ (.A(\u_bit.cnt [11]),
    .B(_0945_),
    .X(_0998_));
 sky130_fd_sc_hd__buf_2 _2482_ (.A(_0613_),
    .X(_0110_));
 sky130_fd_sc_hd__nor2_2 _2483_ (.A(_1224_),
    .B(_0323_),
    .Y(_0614_));
 sky130_fd_sc_hd__mux2_2 _2484_ (.A0(\u_ctrl.nack ),
    .A1(pwdata[4]),
    .S(_0614_),
    .X(_0615_));
 sky130_fd_sc_hd__buf_2 _2485_ (.A(_0615_),
    .X(_0109_));
 sky130_fd_sc_hd__mux2_2 _2486_ (.A0(txd[7]),
    .A1(\u_ctrl.sh [6]),
    .S(_0426_),
    .X(_0616_));
 sky130_fd_sc_hd__mux2_2 _2487_ (.A0(\u_ctrl.sh [7]),
    .A1(_0616_),
    .S(_0432_),
    .X(_0617_));
 sky130_fd_sc_hd__buf_2 _2488_ (.A(_0617_),
    .X(_0108_));
 sky130_fd_sc_hd__mux2_2 _2489_ (.A0(\u_ctrl.sto ),
    .A1(pwdata[1]),
    .S(_0614_),
    .X(_0618_));
 sky130_fd_sc_hd__buf_2 _2490_ (.A(_0618_),
    .X(_0107_));
 sky130_fd_sc_hd__mux2_2 _2491_ (.A0(_0435_),
    .A1(be_cmd[1]),
    .S(_0567_),
    .X(_0619_));
 sky130_fd_sc_hd__nand2_2 _2492_ (.A(\u_bit.state [3]),
    .B(_0917_),
    .Y(_0918_));
 sky130_fd_sc_hd__and2_2 _2493_ (.A(\u_regs.presc [0]),
    .B(_0960_),
    .X(_0999_));
 sky130_fd_sc_hd__buf_2 _2494_ (.A(_0619_),
    .X(_0106_));
 sky130_fd_sc_hd__a21oi_2 _2495_ (.A1(_0430_),
    .A2(_0569_),
    .B1(_0429_),
    .Y(_0620_));
 sky130_fd_sc_hd__a31o_2 _2496_ (.A1(\u_ctrl.n [0]),
    .A2(\u_ctrl.n [1]),
    .A3(\u_ctrl.n [2]),
    .B1(_0322_),
    .X(_0621_));
 sky130_fd_sc_hd__nand2_2 _2497_ (.A(_0620_),
    .B(_0621_),
    .Y(_0622_));
 sky130_fd_sc_hd__a22o_2 _2498_ (.A1(_0490_),
    .A2(_0570_),
    .B1(_0622_),
    .B2(\u_ctrl.n [3]),
    .X(_0105_));
 sky130_fd_sc_hd__mux2_2 _2499_ (.A0(txd[3]),
    .A1(\u_ctrl.sh [2]),
    .S(_0426_),
    .X(_0623_));
 sky130_fd_sc_hd__mux2_2 _2500_ (.A0(\u_ctrl.sh [3]),
    .A1(_0623_),
    .S(_0432_),
    .X(_0624_));
 sky130_fd_sc_hd__buf_2 _2501_ (.A(_0624_),
    .X(_0104_));
 sky130_fd_sc_hd__a31o_2 _2502_ (.A1(\u_ctrl.n [0]),
    .A2(\u_ctrl.n [1]),
    .A3(_0620_),
    .B1(\u_ctrl.n [2]),
    .X(_0625_));
 sky130_fd_sc_hd__and2_2 _2503_ (.A(_0622_),
    .B(_0625_),
    .X(_0626_));
 sky130_fd_sc_hd__a21oi_2 _2504_ (.A1(_0960_),
    .A2(_0964_),
    .B1(_0954_),
    .Y(_1000_));
 sky130_fd_sc_hd__buf_2 _2505_ (.A(_0626_),
    .X(_0103_));
 sky130_fd_sc_hd__a21boi_2 _2506_ (.A1(pwdata[1]),
    .A2(_1208_),
    .B1_N(\u_regs.flags [1]),
    .Y(_0627_));
 sky130_fd_sc_hd__o21ba_2 _2507_ (.A1(ev_nack),
    .A2(_0627_),
    .B1_N(\u_regs.soft_rst ),
    .X(_0019_));
 sky130_fd_sc_hd__o21ai_2 _2508_ (.A1(\u_mon.bf_cnt [3]),
    .A2(_0343_),
    .B1(_1197_),
    .Y(_0628_));
 sky130_fd_sc_hd__nor2_2 _2509_ (.A(_1210_),
    .B(_0628_),
    .Y(_0102_));
 sky130_fd_sc_hd__and2_2 _2510_ (.A(\u_mon.bf_cnt [4]),
    .B(_1210_),
    .X(_0629_));
 sky130_fd_sc_hd__o21ai_2 _2511_ (.A1(\u_mon.bf_cnt [4]),
    .A2(_1210_),
    .B1(_1197_),
    .Y(_0630_));
 sky130_fd_sc_hd__nor2_2 _2512_ (.A(_0629_),
    .B(_0630_),
    .Y(_0101_));
 sky130_fd_sc_hd__or2b_2 _2513_ (.A(\u_mon.nf_cnt [23]),
    .B_N(_1179_),
    .X(_0631_));
 sky130_fd_sc_hd__o211a_2 _2514_ (.A1(\u_mon.nf_cnt [22]),
    .A2(_0346_),
    .B1(_0631_),
    .C1(_1175_),
    .X(_0100_));
 sky130_fd_sc_hd__a21o_2 _2515_ (.A1(_0960_),
    .A2(_0962_),
    .B1(\u_bit.cnt [3]),
    .X(_1001_));
 sky130_fd_sc_hd__nor2_2 _2516_ (.A(\u_mon.nf_cnt [15]),
    .B(_1168_),
    .Y(_0632_));
 sky130_fd_sc_hd__o31ai_2 _2517_ (.A1(_1154_),
    .A2(_1169_),
    .A3(_0632_),
    .B1(_1181_),
    .Y(_0099_));
 sky130_fd_sc_hd__or2_2 _2518_ (.A(\u_mon.nf_cnt [16]),
    .B(_1169_),
    .X(_0633_));
 sky130_fd_sc_hd__a31o_2 _2519_ (.A1(_1175_),
    .A2(_1170_),
    .A3(_0633_),
    .B1(_0327_),
    .X(_0098_));
 sky130_fd_sc_hd__a21oi_2 _2520_ (.A1(\u_mon.nf_cnt [7]),
    .A2(_1163_),
    .B1(\u_mon.nf_cnt [8]),
    .Y(_0634_));
 sky130_fd_sc_hd__o31ai_2 _2521_ (.A1(_1154_),
    .A2(_1164_),
    .A3(_0634_),
    .B1(_1181_),
    .Y(_0097_));
 sky130_fd_sc_hd__nor2_2 _2522_ (.A(\u_mon.nf_cnt [9]),
    .B(_1164_),
    .Y(_0635_));
 sky130_fd_sc_hd__o31ai_2 _2523_ (.A1(_1153_),
    .A2(_1165_),
    .A3(_0635_),
    .B1(_1180_),
    .Y(_0096_));
 sky130_fd_sc_hd__or2_2 _2524_ (.A(\u_mon.nf_cnt [0]),
    .B(\u_mon.nf_cnt [1]),
    .X(_0636_));
 sky130_fd_sc_hd__a31o_2 _2525_ (.A1(_1175_),
    .A2(_1158_),
    .A3(_0636_),
    .B1(_0327_),
    .X(_0095_));
 sky130_fd_sc_hd__nand3_2 _2526_ (.A(_0954_),
    .B(_0960_),
    .C(_0964_),
    .Y(_1002_));
 sky130_fd_sc_hd__and2_2 _2527_ (.A(_1157_),
    .B(_1158_),
    .X(_0637_));
 sky130_fd_sc_hd__o31ai_2 _2528_ (.A1(_1153_),
    .A2(_1159_),
    .A3(_0637_),
    .B1(_1180_),
    .Y(_0094_));
 sky130_fd_sc_hd__a21boi_2 _2529_ (.A1(pwdata[6]),
    .A2(_1208_),
    .B1_N(\u_regs.flags [6]),
    .Y(_0638_));
 sky130_fd_sc_hd__o21ba_2 _2530_ (.A1(ev_rfail),
    .A2(_0638_),
    .B1_N(\u_regs.soft_rst ),
    .X(_0024_));
 sky130_fd_sc_hd__a21boi_2 _2531_ (.A1(_1263_),
    .A2(_1208_),
    .B1_N(\u_regs.flags [5]),
    .Y(_0639_));
 sky130_fd_sc_hd__o21ba_2 _2532_ (.A1(ev_rdone),
    .A2(_0639_),
    .B1_N(\u_regs.soft_rst ),
    .X(_0023_));
 sky130_fd_sc_hd__buf_2 _2533_ (.A(_0270_),
    .X(_0640_));
 sky130_fd_sc_hd__buf_2 _2534_ (.A(_0640_),
    .X(_0641_));
 sky130_fd_sc_hd__and2_2 _2535_ (.A(tout[19]),
    .B(_0641_),
    .X(_0642_));
 sky130_fd_sc_hd__buf_2 _2536_ (.A(_0642_),
    .X(prdata[19]));
 sky130_fd_sc_hd__o311a_2 _2537_ (.A1(\u_bit.cnt [1]),
    .A2(_0999_),
    .A3(_1000_),
    .B1(_1001_),
    .C1(_1002_),
    .X(_1003_));
 sky130_fd_sc_hd__nor2_2 _2538_ (.A(\u_mon.nf_cnt [3]),
    .B(_1159_),
    .Y(_0643_));
 sky130_fd_sc_hd__o31ai_2 _2539_ (.A1(_1153_),
    .A2(_1160_),
    .A3(_0643_),
    .B1(_1180_),
    .Y(_0093_));
 sky130_fd_sc_hd__and2_2 _2540_ (.A(tout[16]),
    .B(_0641_),
    .X(_0644_));
 sky130_fd_sc_hd__buf_2 _2541_ (.A(_0644_),
    .X(prdata[16]));
 sky130_fd_sc_hd__buf_2 _2542_ (.A(_1273_),
    .X(_0645_));
 sky130_fd_sc_hd__nor3b_4 _2543_ (.A(paddr[2]),
    .B(paddr[3]),
    .C_N(_1205_),
    .Y(_0646_));
 sky130_fd_sc_hd__a22o_2 _2544_ (.A1(txd[4]),
    .A2(_0298_),
    .B1(_0646_),
    .B2(rxd[4]),
    .X(_0647_));
 sky130_fd_sc_hd__and3b_2 _2545_ (.A_N(paddr[2]),
    .B(paddr[3]),
    .C(_1205_),
    .X(_0648_));
 sky130_fd_sc_hd__a22o_2 _2546_ (.A1(\u_regs.int_en [4]),
    .A2(_1259_),
    .B1(_0270_),
    .B2(tout[4]),
    .X(_0649_));
 sky130_fd_sc_hd__a221o_2 _2547_ (.A1(\u_regs.flags [4]),
    .A2(_1206_),
    .B1(_0648_),
    .B2(sda_f_ft1_1),
    .C1(_0649_),
    .X(_0650_));
 sky130_fd_sc_hd__and2_2 _2548_ (.A(_0960_),
    .B(_0962_),
    .X(_1004_));
 sky130_fd_sc_hd__a211o_2 _2549_ (.A1(\u_regs.presc [4]),
    .A2(_0645_),
    .B1(_0647_),
    .C1(_0650_),
    .X(prdata[4]));
 sky130_fd_sc_hd__a22o_2 _2550_ (.A1(\u_regs.presc [14]),
    .A2(_0645_),
    .B1(_0641_),
    .B2(tout[14]),
    .X(prdata[14]));
 sky130_fd_sc_hd__and2_2 _2551_ (.A(tout[17]),
    .B(_0640_),
    .X(_0651_));
 sky130_fd_sc_hd__buf_2 _2552_ (.A(_0651_),
    .X(prdata[17]));
 sky130_fd_sc_hd__a21boi_2 _2553_ (.A1(_1266_),
    .A2(_1208_),
    .B1_N(\u_regs.flags [3]),
    .Y(_0652_));
 sky130_fd_sc_hd__o21ba_2 _2554_ (.A1(ev_tout),
    .A2(_0652_),
    .B1_N(\u_regs.soft_rst ),
    .X(_0021_));
 sky130_fd_sc_hd__a22o_2 _2555_ (.A1(\u_regs.presc [11]),
    .A2(_0645_),
    .B1(_0641_),
    .B2(tout[11]),
    .X(prdata[11]));
 sky130_fd_sc_hd__a21oi_2 _2556_ (.A1(\u_mon.nf_cnt [10]),
    .A2(_1165_),
    .B1(\u_mon.nf_cnt [11]),
    .Y(_0653_));
 sky130_fd_sc_hd__o31ai_2 _2557_ (.A1(_1153_),
    .A2(_1166_),
    .A3(_0653_),
    .B1(_1180_),
    .Y(_0092_));
 sky130_fd_sc_hd__o21a_2 _2558_ (.A1(\u_mon.nf_cnt [23]),
    .A2(_1179_),
    .B1(_1175_),
    .X(_0091_));
 sky130_fd_sc_hd__a22o_2 _2559_ (.A1(\u_bit.cnt [3]),
    .A2(_1004_),
    .B1(_0971_),
    .B2(\u_bit.cnt [4]),
    .X(_1005_));
 sky130_fd_sc_hd__o21a_2 _2560_ (.A1(\u_mon.bf_cnt [18]),
    .A2(_1236_),
    .B1(_1231_),
    .X(_0090_));
 sky130_fd_sc_hd__and2_2 _2561_ (.A(tout[20]),
    .B(_0640_),
    .X(_0654_));
 sky130_fd_sc_hd__buf_2 _2562_ (.A(_0654_),
    .X(prdata[20]));
 sky130_fd_sc_hd__or2b_2 _2563_ (.A(\u_bit.state [2]),
    .B_N(\u_bit.state [1]),
    .X(_0655_));
 sky130_fd_sc_hd__nor2_2 _2564_ (.A(\u_bit.state [3]),
    .B(_0655_),
    .Y(_0656_));
 sky130_fd_sc_hd__and2_2 _2565_ (.A(\u_bit.state [0]),
    .B(_0656_),
    .X(_0657_));
 sky130_fd_sc_hd__o221a_2 _2566_ (.A1(\u_bit.cnt [16]),
    .A2(_0936_),
    .B1(_0938_),
    .B2(_0995_),
    .C1(_0657_),
    .X(_0658_));
 sky130_fd_sc_hd__o21ai_2 _2567_ (.A1(scl_f),
    .A2(_1106_),
    .B1(_0916_),
    .Y(_0659_));
 sky130_fd_sc_hd__nor2_2 _2568_ (.A(_0921_),
    .B(_1112_),
    .Y(_0660_));
 sky130_fd_sc_hd__o2111a_2 _2569_ (.A1(_1116_),
    .A2(_0658_),
    .B1(_0659_),
    .C1(_0660_),
    .D1(\u_bit.ucnt [0]),
    .X(_0661_));
 sky130_fd_sc_hd__o22a_2 _2570_ (.A1(\u_bit.cnt [4]),
    .A2(_0971_),
    .B1(_0952_),
    .B2(\u_bit.cnt [5]),
    .X(_1006_));
 sky130_fd_sc_hd__and4_2 _2571_ (.A(\u_bit.ucnt [2]),
    .B(\u_bit.ucnt [3]),
    .C(\u_bit.ucnt [1]),
    .D(_0661_),
    .X(_0662_));
 sky130_fd_sc_hd__nand4_2 _2572_ (.A(\u_bit.ucnt [6]),
    .B(\u_bit.ucnt [4]),
    .C(\u_bit.ucnt [5]),
    .D(_0662_),
    .Y(_0663_));
 sky130_fd_sc_hd__nor4_4 _2573_ (.A(_1057_),
    .B(_1058_),
    .C(_1078_),
    .D(_0663_),
    .Y(_0664_));
 sky130_fd_sc_hd__and4_2 _2574_ (.A(\u_bit.ucnt [12]),
    .B(\u_bit.ucnt [10]),
    .C(\u_bit.ucnt [11]),
    .D(_0664_),
    .X(_0665_));
 sky130_fd_sc_hd__and4_2 _2575_ (.A(\u_bit.ucnt [14]),
    .B(\u_bit.ucnt [13]),
    .C(\u_bit.ucnt [15]),
    .D(_0665_),
    .X(_0666_));
 sky130_fd_sc_hd__buf_2 _2576_ (.A(_0666_),
    .X(_0667_));
 sky130_fd_sc_hd__and4_2 _2577_ (.A(\u_bit.ucnt [17]),
    .B(\u_bit.ucnt [18]),
    .C(\u_bit.ucnt [16]),
    .D(_0667_),
    .X(_0668_));
 sky130_fd_sc_hd__buf_2 _2578_ (.A(_0668_),
    .X(_0669_));
 sky130_fd_sc_hd__and4_2 _2579_ (.A(\u_bit.ucnt [19]),
    .B(\u_bit.ucnt [21]),
    .C(\u_bit.ucnt [20]),
    .D(_0669_),
    .X(_0670_));
 sky130_fd_sc_hd__or2_2 _2580_ (.A(_1116_),
    .B(_0658_),
    .X(_0671_));
 sky130_fd_sc_hd__o21a_2 _2581_ (.A1(_1003_),
    .A2(_1005_),
    .B1(_1006_),
    .X(_1007_));
 sky130_fd_sc_hd__nand3_2 _2582_ (.A(_1033_),
    .B(_0660_),
    .C(_0671_),
    .Y(_0672_));
 sky130_fd_sc_hd__buf_2 _2583_ (.A(_0672_),
    .X(_0673_));
 sky130_fd_sc_hd__o21ai_2 _2584_ (.A1(\u_bit.ucnt [22]),
    .A2(_0670_),
    .B1(_0673_),
    .Y(_0674_));
 sky130_fd_sc_hd__a21oi_2 _2585_ (.A1(\u_bit.ucnt [22]),
    .A2(_0670_),
    .B1(_0674_),
    .Y(_0089_));
 sky130_fd_sc_hd__a31o_2 _2586_ (.A1(\u_bit.ucnt [19]),
    .A2(\u_bit.ucnt [20]),
    .A3(_0669_),
    .B1(\u_bit.ucnt [21]),
    .X(_0675_));
 sky130_fd_sc_hd__and3b_2 _2587_ (.A_N(_0670_),
    .B(_0673_),
    .C(_0675_),
    .X(_0676_));
 sky130_fd_sc_hd__buf_2 _2588_ (.A(_0676_),
    .X(_0088_));
 sky130_fd_sc_hd__a21oi_2 _2589_ (.A1(\u_bit.ucnt [19]),
    .A2(_0669_),
    .B1(\u_bit.ucnt [20]),
    .Y(_0677_));
 sky130_fd_sc_hd__inv_2 _2590_ (.A(_0672_),
    .Y(_0678_));
 sky130_fd_sc_hd__a31o_2 _2591_ (.A1(\u_bit.ucnt [19]),
    .A2(\u_bit.ucnt [20]),
    .A3(_0669_),
    .B1(_0678_),
    .X(_0679_));
 sky130_fd_sc_hd__a22o_2 _2592_ (.A1(\u_bit.cnt [5]),
    .A2(_0952_),
    .B1(_0951_),
    .B2(\u_bit.cnt [6]),
    .X(_1008_));
 sky130_fd_sc_hd__nor2_2 _2593_ (.A(_0677_),
    .B(_0679_),
    .Y(_0087_));
 sky130_fd_sc_hd__a21oi_2 _2594_ (.A1(\u_bit.ucnt [19]),
    .A2(_0669_),
    .B1(_0678_),
    .Y(_0680_));
 sky130_fd_sc_hd__o21a_2 _2595_ (.A1(\u_bit.ucnt [19]),
    .A2(_0669_),
    .B1(_0680_),
    .X(_0086_));
 sky130_fd_sc_hd__a31o_2 _2596_ (.A1(\u_bit.ucnt [17]),
    .A2(\u_bit.ucnt [16]),
    .A3(_0667_),
    .B1(\u_bit.ucnt [18]),
    .X(_0681_));
 sky130_fd_sc_hd__and3b_2 _2597_ (.A_N(_0669_),
    .B(_0673_),
    .C(_0681_),
    .X(_0682_));
 sky130_fd_sc_hd__buf_2 _2598_ (.A(_0682_),
    .X(_0085_));
 sky130_fd_sc_hd__a21oi_2 _2599_ (.A1(\u_bit.ucnt [16]),
    .A2(_0667_),
    .B1(\u_bit.ucnt [17]),
    .Y(_0683_));
 sky130_fd_sc_hd__a31o_2 _2600_ (.A1(\u_bit.ucnt [17]),
    .A2(\u_bit.ucnt [16]),
    .A3(_0667_),
    .B1(_0678_),
    .X(_0684_));
 sky130_fd_sc_hd__nor2_2 _2601_ (.A(_0683_),
    .B(_0684_),
    .Y(_0084_));
 sky130_fd_sc_hd__a21oi_2 _2602_ (.A1(\u_bit.ucnt [16]),
    .A2(_0667_),
    .B1(_0678_),
    .Y(_0685_));
 sky130_fd_sc_hd__conb_1 _2603_ (.HI(pready));
 sky130_fd_sc_hd__conb_1 _2604_ (.LO(sda_o));
 sky130_fd_sc_hd__conb_1 _2605_ (.LO(scl_o));
 sky130_fd_sc_hd__conb_1 _2606_ (.LO(pslverr));
 sky130_fd_sc_hd__conb_1 _2607_ (.LO(prdata[24]));
 sky130_fd_sc_hd__conb_1 _2608_ (.LO(prdata[25]));
 sky130_fd_sc_hd__conb_1 _2609_ (.LO(prdata[26]));
 sky130_fd_sc_hd__conb_1 _2610_ (.LO(prdata[27]));
 sky130_fd_sc_hd__conb_1 _2611_ (.LO(prdata[28]));
 sky130_fd_sc_hd__conb_1 _2612_ (.LO(prdata[29]));
 sky130_fd_sc_hd__conb_1 _2613_ (.LO(prdata[30]));
 sky130_fd_sc_hd__conb_1 _2614_ (.LO(prdata[31]));
 sky130_fd_sc_hd__dfrtp_2 _2615_ (.CLK(pclk),
    .D(_0039_),
    .RESET_B(presetn_ft1_0),
    .Q(\u_bit.ck ));
 sky130_fd_sc_hd__dfrtp_2 _2616_ (.CLK(pclk),
    .D(_0038_),
    .RESET_B(presetn_ft1_0),
    .Q(scl_oe));
 sky130_fd_sc_hd__dfrtp_2 _2617_ (.CLK(pclk),
    .D(_0042_),
    .RESET_B(presetn_ft1_0),
    .Q(\u_bit.ret [0]));
 sky130_fd_sc_hd__dfrtp_2 _2618_ (.CLK(pclk),
    .D(_0043_),
    .RESET_B(presetn_ft1_0),
    .Q(\u_bit.ret [1]));
 sky130_fd_sc_hd__dfrtp_2 _2619_ (.CLK(pclk),
    .D(_0044_),
    .RESET_B(presetn_ft1_0),
    .Q(\u_bit.ret [2]));
 sky130_fd_sc_hd__dfrtp_2 _2620_ (.CLK(pclk),
    .D(_0036_),
    .RESET_B(presetn_ft1_0),
    .Q(\u_bit.ret [3]));
 sky130_fd_sc_hd__dfrtp_2 _2621_ (.CLK(pclk),
    .D(_0046_),
    .RESET_B(presetn_ft1_0),
    .Q(be_err[0]));
 sky130_fd_sc_hd__dfrtp_2 _2622_ (.CLK(pclk),
    .D(_0035_),
    .RESET_B(presetn_ft1_0),
    .Q(be_err[1]));
 sky130_fd_sc_hd__dfrtp_2 _2623_ (.CLK(pclk),
    .D(_0047_),
    .RESET_B(presetn_ft1_0),
    .Q(\u_bit.cnt [0]));
 sky130_fd_sc_hd__dfrtp_2 _2624_ (.CLK(pclk),
    .D(_0048_),
    .RESET_B(presetn_ft1_1),
    .Q(\u_bit.cnt [1]));
 sky130_fd_sc_hd__dfrtp_2 _2625_ (.CLK(pclk),
    .D(_0049_),
    .RESET_B(presetn_ft1_1),
    .Q(\u_bit.cnt [2]));
 sky130_fd_sc_hd__dfrtp_2 _2626_ (.CLK(pclk),
    .D(_0050_),
    .RESET_B(presetn_ft1_1),
    .Q(\u_bit.cnt [3]));
 sky130_fd_sc_hd__dfrtp_2 _2627_ (.CLK(pclk),
    .D(_0051_),
    .RESET_B(presetn_ft1_1),
    .Q(\u_bit.cnt [4]));
 sky130_fd_sc_hd__dfrtp_2 _2628_ (.CLK(pclk),
    .D(_0052_),
    .RESET_B(presetn_ft1_1),
    .Q(\u_bit.cnt [5]));
 sky130_fd_sc_hd__dfrtp_2 _2629_ (.CLK(pclk),
    .D(_0053_),
    .RESET_B(presetn_ft1_1),
    .Q(\u_bit.cnt [6]));
 sky130_fd_sc_hd__dfrtp_2 _2630_ (.CLK(pclk),
    .D(_0054_),
    .RESET_B(presetn_ft1_1),
    .Q(\u_bit.cnt [7]));
 sky130_fd_sc_hd__dfrtp_2 _2631_ (.CLK(pclk),
    .D(_0055_),
    .RESET_B(presetn_ft1_1),
    .Q(\u_bit.cnt [8]));
 sky130_fd_sc_hd__dfrtp_2 _2632_ (.CLK(pclk),
    .D(_0056_),
    .RESET_B(presetn_ft1_1),
    .Q(\u_bit.cnt [9]));
 sky130_fd_sc_hd__dfrtp_2 _2633_ (.CLK(pclk),
    .D(_0057_),
    .RESET_B(presetn_ft1_1),
    .Q(\u_bit.cnt [10]));
 sky130_fd_sc_hd__dfrtp_2 _2634_ (.CLK(pclk),
    .D(_0058_),
    .RESET_B(presetn_ft1_2),
    .Q(\u_bit.cnt [11]));
 sky130_fd_sc_hd__dfrtp_2 _2635_ (.CLK(pclk),
    .D(_0059_),
    .RESET_B(presetn_ft1_2),
    .Q(\u_bit.cnt [12]));
 sky130_fd_sc_hd__dfrtp_2 _2636_ (.CLK(pclk),
    .D(_0060_),
    .RESET_B(presetn_ft1_2),
    .Q(\u_bit.cnt [13]));
 sky130_fd_sc_hd__dfrtp_2 _2637_ (.CLK(pclk),
    .D(_0061_),
    .RESET_B(presetn_ft1_2),
    .Q(\u_bit.cnt [14]));
 sky130_fd_sc_hd__dfrtp_2 _2638_ (.CLK(pclk),
    .D(_0062_),
    .RESET_B(presetn_ft1_2),
    .Q(\u_bit.cnt [15]));
 sky130_fd_sc_hd__dfrtp_2 _2639_ (.CLK(pclk),
    .D(_0063_),
    .RESET_B(presetn_ft1_2),
    .Q(\u_bit.cnt [16]));
 sky130_fd_sc_hd__dfrtp_2 _2640_ (.CLK(pclk),
    .D(_0034_),
    .RESET_B(presetn_ft1_2),
    .Q(\u_bit.cnt [17]));
 sky130_fd_sc_hd__dfstp_2 _2641_ (.CLK(pclk),
    .D(_0033_),
    .SET_B(presetn_ft1_2),
    .Q(be_rbit));
 sky130_fd_sc_hd__dfstp_2 _2642_ (.CLK(pclk),
    .D(_0032_),
    .SET_B(presetn_ft1_2),
    .Q(\u_bit.wb ));
 sky130_fd_sc_hd__dfrtp_2 _2643_ (.CLK(pclk),
    .D(_0064_),
    .RESET_B(presetn_ft1_2),
    .Q(\u_bit.state [0]));
 sky130_fd_sc_hd__dfrtp_2 _2644_ (.CLK(pclk),
    .D(_0065_),
    .RESET_B(presetn_ft1_3),
    .Q(\u_bit.state [1]));
 sky130_fd_sc_hd__dfrtp_2 _2645_ (.CLK(pclk),
    .D(_0066_),
    .RESET_B(presetn_ft1_3),
    .Q(\u_bit.state [2]));
 sky130_fd_sc_hd__dfrtp_2 _2646_ (.CLK(pclk),
    .D(_0031_),
    .RESET_B(presetn_ft1_3),
    .Q(\u_bit.state [3]));
 sky130_fd_sc_hd__dfrtp_2 _2647_ (.CLK(pclk),
    .D(_0067_),
    .RESET_B(presetn_ft1_3),
    .Q(\u_bit.ucnt [0]));
 sky130_fd_sc_hd__dfrtp_2 _2648_ (.CLK(pclk),
    .D(_0068_),
    .RESET_B(presetn_ft1_3),
    .Q(\u_bit.ucnt [1]));
 sky130_fd_sc_hd__dfrtp_2 _2649_ (.CLK(pclk),
    .D(_0069_),
    .RESET_B(presetn_ft1_3),
    .Q(\u_bit.ucnt [2]));
 sky130_fd_sc_hd__dfrtp_2 _2650_ (.CLK(pclk),
    .D(_0070_),
    .RESET_B(presetn_ft1_3),
    .Q(\u_bit.ucnt [3]));
 sky130_fd_sc_hd__dfrtp_2 _2651_ (.CLK(pclk),
    .D(_0071_),
    .RESET_B(presetn_ft1_3),
    .Q(\u_bit.ucnt [4]));
 sky130_fd_sc_hd__dfrtp_2 _2652_ (.CLK(pclk),
    .D(_0072_),
    .RESET_B(presetn_ft1_3),
    .Q(\u_bit.ucnt [5]));
 sky130_fd_sc_hd__dfrtp_2 _2653_ (.CLK(pclk),
    .D(_0073_),
    .RESET_B(presetn_ft1_4),
    .Q(\u_bit.ucnt [6]));
 sky130_fd_sc_hd__dfrtp_2 _2654_ (.CLK(pclk),
    .D(_0074_),
    .RESET_B(presetn_ft1_4),
    .Q(\u_bit.ucnt [7]));
 sky130_fd_sc_hd__dfrtp_2 _2655_ (.CLK(pclk),
    .D(_0075_),
    .RESET_B(presetn_ft1_4),
    .Q(\u_bit.ucnt [8]));
 sky130_fd_sc_hd__dfrtp_2 _2656_ (.CLK(pclk),
    .D(_0076_),
    .RESET_B(presetn_ft1_4),
    .Q(\u_bit.ucnt [9]));
 sky130_fd_sc_hd__dfrtp_2 _2657_ (.CLK(pclk),
    .D(_0077_),
    .RESET_B(presetn_ft1_4),
    .Q(\u_bit.ucnt [10]));
 sky130_fd_sc_hd__dfrtp_2 _2658_ (.CLK(pclk),
    .D(_0078_),
    .RESET_B(presetn_ft1_4),
    .Q(\u_bit.ucnt [11]));
 sky130_fd_sc_hd__dfrtp_2 _2659_ (.CLK(pclk),
    .D(_0079_),
    .RESET_B(presetn_ft1_4),
    .Q(\u_bit.ucnt [12]));
 sky130_fd_sc_hd__dfrtp_2 _2660_ (.CLK(pclk),
    .D(_0080_),
    .RESET_B(presetn_ft1_4),
    .Q(\u_bit.ucnt [13]));
 sky130_fd_sc_hd__dfrtp_2 _2661_ (.CLK(pclk),
    .D(_0081_),
    .RESET_B(presetn_ft1_4),
    .Q(\u_bit.ucnt [14]));
 sky130_fd_sc_hd__dfrtp_2 _2662_ (.CLK(pclk),
    .D(_0082_),
    .RESET_B(presetn_ft1_4),
    .Q(\u_bit.ucnt [15]));
 sky130_fd_sc_hd__dfrtp_2 _2663_ (.CLK(pclk),
    .D(_0083_),
    .RESET_B(presetn_ft1_5),
    .Q(\u_bit.ucnt [16]));
 sky130_fd_sc_hd__dfrtp_2 _2664_ (.CLK(pclk),
    .D(_0084_),
    .RESET_B(presetn_ft1_5),
    .Q(\u_bit.ucnt [17]));
 sky130_fd_sc_hd__dfrtp_2 _2665_ (.CLK(pclk),
    .D(_0085_),
    .RESET_B(presetn_ft1_5),
    .Q(\u_bit.ucnt [18]));
 sky130_fd_sc_hd__dfrtp_2 _2666_ (.CLK(pclk),
    .D(_0086_),
    .RESET_B(presetn_ft1_5),
    .Q(\u_bit.ucnt [19]));
 sky130_fd_sc_hd__dfrtp_2 _2667_ (.CLK(pclk),
    .D(_0087_),
    .RESET_B(presetn_ft1_5),
    .Q(\u_bit.ucnt [20]));
 sky130_fd_sc_hd__dfrtp_2 _2668_ (.CLK(pclk),
    .D(_0088_),
    .RESET_B(presetn_ft1_5),
    .Q(\u_bit.ucnt [21]));
 sky130_fd_sc_hd__dfrtp_2 _2669_ (.CLK(pclk),
    .D(_0089_),
    .RESET_B(presetn_ft1_5),
    .Q(\u_bit.ucnt [22]));
 sky130_fd_sc_hd__dfrtp_2 _2670_ (.CLK(pclk),
    .D(_0029_),
    .RESET_B(presetn_ft1_5),
    .Q(\u_bit.ucnt [23]));
 sky130_fd_sc_hd__dfrtp_2 _2671_ (.CLK(pclk),
    .D(_0257_),
    .RESET_B(presetn_ft1_5),
    .Q(sda_oe));
 sky130_fd_sc_hd__dfrtp_2 _2672_ (.CLK(pclk),
    .D(_0000_),
    .RESET_B(presetn_ft1_5),
    .Q(be_done));
 sky130_fd_sc_hd__dfstp_2 _2673_ (.CLK(pclk),
    .D(_0118_),
    .SET_B(presetn_ft1_6),
    .Q(be_wbit));
 sky130_fd_sc_hd__dfrtp_2 _2674_ (.CLK(pclk),
    .D(_0127_),
    .RESET_B(presetn_ft1_6),
    .Q(\u_ctrl.state [0]));
 sky130_fd_sc_hd__dfrtp_2 _2675_ (.CLK(pclk),
    .D(_0128_),
    .RESET_B(presetn_ft1_6),
    .Q(\u_ctrl.state [1]));
 sky130_fd_sc_hd__dfrtp_2 _2676_ (.CLK(pclk),
    .D(_0117_),
    .RESET_B(presetn_ft1_6),
    .Q(\u_ctrl.state [2]));
 sky130_fd_sc_hd__dfrtp_2 _2677_ (.CLK(pclk),
    .D(_0130_),
    .RESET_B(presetn_ft1_6),
    .Q(\u_ctrl.hcnt [0]));
 sky130_fd_sc_hd__dfrtp_2 _2678_ (.CLK(pclk),
    .D(_0131_),
    .RESET_B(presetn_ft1_6),
    .Q(\u_ctrl.hcnt [1]));
 sky130_fd_sc_hd__dfrtp_2 _2679_ (.CLK(pclk),
    .D(_0132_),
    .RESET_B(presetn_ft1_6),
    .Q(\u_ctrl.hcnt [2]));
 sky130_fd_sc_hd__dfrtp_2 _2680_ (.CLK(pclk),
    .D(_0133_),
    .RESET_B(presetn_ft1_6),
    .Q(\u_ctrl.hcnt [3]));
 sky130_fd_sc_hd__dfrtp_2 _2681_ (.CLK(pclk),
    .D(_0134_),
    .RESET_B(presetn_ft1_6),
    .Q(\u_ctrl.hcnt [4]));
 sky130_fd_sc_hd__dfrtp_2 _2682_ (.CLK(pclk),
    .D(_0135_),
    .RESET_B(presetn_ft1_6),
    .Q(\u_ctrl.hcnt [5]));
 sky130_fd_sc_hd__dfrtp_2 _2683_ (.CLK(pclk),
    .D(_0136_),
    .RESET_B(presetn_ft1_7),
    .Q(\u_ctrl.hcnt [6]));
 sky130_fd_sc_hd__dfrtp_2 _2684_ (.CLK(pclk),
    .D(_0137_),
    .RESET_B(presetn_ft1_7),
    .Q(\u_ctrl.hcnt [7]));
 sky130_fd_sc_hd__dfrtp_2 _2685_ (.CLK(pclk),
    .D(_0138_),
    .RESET_B(presetn_ft1_7),
    .Q(\u_ctrl.hcnt [8]));
 sky130_fd_sc_hd__dfrtp_2 _2686_ (.CLK(pclk),
    .D(_0139_),
    .RESET_B(presetn_ft1_7),
    .Q(\u_ctrl.hcnt [9]));
 sky130_fd_sc_hd__dfrtp_2 _2687_ (.CLK(pclk),
    .D(_0140_),
    .RESET_B(presetn_ft1_7),
    .Q(\u_ctrl.hcnt [10]));
 sky130_fd_sc_hd__dfrtp_2 _2688_ (.CLK(pclk),
    .D(_0141_),
    .RESET_B(presetn_ft1_7),
    .Q(\u_ctrl.hcnt [11]));
 sky130_fd_sc_hd__dfrtp_2 _2689_ (.CLK(pclk),
    .D(_0142_),
    .RESET_B(presetn_ft1_7),
    .Q(\u_ctrl.hcnt [12]));
 sky130_fd_sc_hd__dfrtp_2 _2690_ (.CLK(pclk),
    .D(_0143_),
    .RESET_B(presetn_ft1_7),
    .Q(\u_ctrl.hcnt [13]));
 sky130_fd_sc_hd__dfrtp_2 _2691_ (.CLK(pclk),
    .D(_0144_),
    .RESET_B(presetn_ft1_7),
    .Q(\u_ctrl.hcnt [14]));
 sky130_fd_sc_hd__dfrtp_2 _2692_ (.CLK(pclk),
    .D(_0145_),
    .RESET_B(presetn_ft1_8),
    .Q(\u_ctrl.hcnt [15]));
 sky130_fd_sc_hd__dfrtp_2 _2693_ (.CLK(pclk),
    .D(_0146_),
    .RESET_B(presetn_ft1_8),
    .Q(\u_ctrl.hcnt [16]));
 sky130_fd_sc_hd__dfrtp_2 _2694_ (.CLK(pclk),
    .D(_0147_),
    .RESET_B(presetn_ft1_8),
    .Q(\u_ctrl.hcnt [17]));
 sky130_fd_sc_hd__dfrtp_2 _2695_ (.CLK(pclk),
    .D(_0148_),
    .RESET_B(presetn_ft1_8),
    .Q(\u_ctrl.hcnt [18]));
 sky130_fd_sc_hd__dfrtp_2 _2696_ (.CLK(pclk),
    .D(_0149_),
    .RESET_B(presetn_ft1_8),
    .Q(\u_ctrl.hcnt [19]));
 sky130_fd_sc_hd__dfrtp_2 _2697_ (.CLK(pclk),
    .D(_0150_),
    .RESET_B(presetn_ft1_8),
    .Q(\u_ctrl.hcnt [20]));
 sky130_fd_sc_hd__dfrtp_2 _2698_ (.CLK(pclk),
    .D(_0151_),
    .RESET_B(presetn_ft1_8),
    .Q(\u_ctrl.hcnt [21]));
 sky130_fd_sc_hd__dfrtp_2 _2699_ (.CLK(pclk),
    .D(_0152_),
    .RESET_B(presetn_ft1_8),
    .Q(\u_ctrl.hcnt [22]));
 sky130_fd_sc_hd__dfrtp_2 _2700_ (.CLK(pclk),
    .D(_0116_),
    .RESET_B(presetn_ft1_8),
    .Q(\u_ctrl.hcnt [23]));
 sky130_fd_sc_hd__dfrtp_2 _2701_ (.CLK(pclk),
    .D(_0115_),
    .RESET_B(presetn_ft1_8),
    .Q(be_chk));
 sky130_fd_sc_hd__dfrtp_2 _2702_ (.CLK(pclk),
    .D(_0153_),
    .RESET_B(presetn_ft1_9),
    .Q(rxd[0]));
 sky130_fd_sc_hd__dfrtp_2 _2703_ (.CLK(pclk),
    .D(_0154_),
    .RESET_B(presetn_ft1_9),
    .Q(rxd[1]));
 sky130_fd_sc_hd__dfrtp_2 _2704_ (.CLK(pclk),
    .D(_0155_),
    .RESET_B(presetn_ft1_9),
    .Q(rxd[2]));
 sky130_fd_sc_hd__dfrtp_2 _2705_ (.CLK(pclk),
    .D(_0156_),
    .RESET_B(presetn_ft1_9),
    .Q(rxd[3]));
 sky130_fd_sc_hd__dfrtp_2 _2706_ (.CLK(pclk),
    .D(_0157_),
    .RESET_B(presetn_ft1_9),
    .Q(rxd[4]));
 sky130_fd_sc_hd__dfrtp_2 _2707_ (.CLK(pclk),
    .D(_0158_),
    .RESET_B(presetn_ft1_9),
    .Q(rxd[5]));
 sky130_fd_sc_hd__dfrtp_2 _2708_ (.CLK(pclk),
    .D(_0159_),
    .RESET_B(presetn_ft1_9),
    .Q(rxd[6]));
 sky130_fd_sc_hd__dfrtp_2 _2709_ (.CLK(pclk),
    .D(_0114_),
    .RESET_B(presetn_ft1_9),
    .Q(rxd[7]));
 sky130_fd_sc_hd__dfrtp_2 _2710_ (.CLK(pclk),
    .D(_0113_),
    .RESET_B(presetn_ft1_9),
    .Q(\u_ctrl.hto ));
 sky130_fd_sc_hd__dfrtp_2 _2711_ (.CLK(pclk),
    .D(_0112_),
    .RESET_B(presetn_ft1_9),
    .Q(own));
 sky130_fd_sc_hd__dfrtp_2 _2712_ (.CLK(pclk),
    .D(_0111_),
    .RESET_B(presetn_ft1_10),
    .Q(\u_ctrl.wr ));
 sky130_fd_sc_hd__dfrtp_2 _2713_ (.CLK(pclk),
    .D(_0110_),
    .RESET_B(presetn_ft1_10),
    .Q(rx_nack));
 sky130_fd_sc_hd__dfrtp_2 _2714_ (.CLK(pclk),
    .D(_0109_),
    .RESET_B(presetn_ft1_10),
    .Q(\u_ctrl.nack ));
 sky130_fd_sc_hd__dfrtp_2 _2715_ (.CLK(pclk),
    .D(_0123_),
    .RESET_B(presetn_ft1_10),
    .Q(\u_ctrl.sh [0]));
 sky130_fd_sc_hd__dfrtp_2 _2716_ (.CLK(pclk),
    .D(_0121_),
    .RESET_B(presetn_ft1_10),
    .Q(\u_ctrl.sh [1]));
 sky130_fd_sc_hd__dfrtp_2 _2717_ (.CLK(pclk),
    .D(_0129_),
    .RESET_B(presetn_ft1_10),
    .Q(\u_ctrl.sh [2]));
 sky130_fd_sc_hd__dfrtp_2 _2718_ (.CLK(pclk),
    .D(_0104_),
    .RESET_B(presetn_ft1_10),
    .Q(\u_ctrl.sh [3]));
 sky130_fd_sc_hd__dfrtp_2 _2719_ (.CLK(pclk),
    .D(_0124_),
    .RESET_B(presetn_ft1_10),
    .Q(\u_ctrl.sh [4]));
 sky130_fd_sc_hd__dfrtp_2 _2720_ (.CLK(pclk),
    .D(_0122_),
    .RESET_B(presetn_ft1_10),
    .Q(\u_ctrl.sh [5]));
 sky130_fd_sc_hd__dfrtp_2 _2721_ (.CLK(pclk),
    .D(_0119_),
    .RESET_B(presetn_ft1_10),
    .Q(\u_ctrl.sh [6]));
 sky130_fd_sc_hd__dfrtp_2 _2722_ (.CLK(pclk),
    .D(_0108_),
    .RESET_B(presetn_ft1_11),
    .Q(\u_ctrl.sh [7]));
 sky130_fd_sc_hd__dfrtp_2 _2723_ (.CLK(pclk),
    .D(_0107_),
    .RESET_B(presetn_ft1_11),
    .Q(\u_ctrl.sto ));
 sky130_fd_sc_hd__dfrtp_2 _2724_ (.CLK(pclk),
    .D(_0126_),
    .RESET_B(presetn_ft1_11),
    .Q(be_cmd[0]));
 sky130_fd_sc_hd__dfrtp_2 _2725_ (.CLK(pclk),
    .D(_0106_),
    .RESET_B(presetn_ft1_11),
    .Q(be_cmd[1]));
 sky130_fd_sc_hd__dfrtp_2 _2726_ (.CLK(pclk),
    .D(_0125_),
    .RESET_B(presetn_ft1_11),
    .Q(\u_ctrl.n [0]));
 sky130_fd_sc_hd__dfrtp_2 _2727_ (.CLK(pclk),
    .D(_0120_),
    .RESET_B(presetn_ft1_11),
    .Q(\u_ctrl.n [1]));
 sky130_fd_sc_hd__dfrtp_2 _2728_ (.CLK(pclk),
    .D(_0103_),
    .RESET_B(presetn_ft1_11),
    .Q(\u_ctrl.n [2]));
 sky130_fd_sc_hd__dfrtp_2 _2729_ (.CLK(pclk),
    .D(_0105_),
    .RESET_B(presetn_ft1_11),
    .Q(\u_ctrl.n [3]));
 sky130_fd_sc_hd__dfrtp_2 _2730_ (.CLK(pclk),
    .D(_0003_),
    .RESET_B(presetn_ft1_11),
    .Q(ev_done));
 sky130_fd_sc_hd__dfrtp_2 _2731_ (.CLK(pclk),
    .D(_0004_),
    .RESET_B(presetn_ft1_12),
    .Q(ev_nack));
 sky130_fd_sc_hd__dfrtp_2 _2732_ (.CLK(pclk),
    .D(_0002_),
    .RESET_B(presetn_ft1_12),
    .Q(ev_arb));
 sky130_fd_sc_hd__dfrtp_2 _2733_ (.CLK(pclk),
    .D(_0008_),
    .RESET_B(presetn_ft1_12),
    .Q(ev_tout));
 sky130_fd_sc_hd__dfrtp_2 _2734_ (.CLK(pclk),
    .D(_0007_),
    .RESET_B(presetn_ft1_12),
    .Q(ev_stuck));
 sky130_fd_sc_hd__dfrtp_2 _2735_ (.CLK(pclk),
    .D(_0005_),
    .RESET_B(presetn_ft1_12),
    .Q(ev_rdone));
 sky130_fd_sc_hd__dfrtp_2 _2736_ (.CLK(pclk),
    .D(_0006_),
    .RESET_B(presetn_ft1_12),
    .Q(ev_rfail));
 sky130_fd_sc_hd__dfrtp_2 _2737_ (.CLK(pclk),
    .D(_0001_),
    .RESET_B(presetn_ft1_12),
    .Q(be_valid));
 sky130_fd_sc_hd__dfrtp_2 _2738_ (.CLK(pclk),
    .D(_0009_),
    .RESET_B(presetn_ft1_12),
    .Q(\u_ctrl.pend ));
 sky130_fd_sc_hd__dfstp_2 _2739_ (.CLK(pclk),
    .D(_0255_),
    .SET_B(presetn_ft1_12),
    .Q(scl_f));
 sky130_fd_sc_hd__dfstp_2 _2740_ (.CLK(pclk),
    .D(scl_i),
    .SET_B(presetn_ft1_12),
    .Q(\u_fscl.sync [0]));
 sky130_fd_sc_hd__dfstp_2 _2741_ (.CLK(pclk),
    .D(\u_fscl.sync [0]),
    .SET_B(presetn_ft1_13),
    .Q(\u_fscl.s ));
 sky130_fd_sc_hd__dfrtp_2 _2742_ (.CLK(pclk),
    .D(_0010_),
    .RESET_B(presetn_ft1_13),
    .Q(\u_fscl.cnt [0]));
 sky130_fd_sc_hd__dfrtp_2 _2743_ (.CLK(pclk),
    .D(_0011_),
    .RESET_B(presetn_ft1_13),
    .Q(\u_fscl.cnt [1]));
 sky130_fd_sc_hd__dfrtp_2 _2744_ (.CLK(pclk),
    .D(_0012_),
    .RESET_B(presetn_ft1_13),
    .Q(\u_fscl.cnt [2]));
 sky130_fd_sc_hd__dfrtp_2 _2745_ (.CLK(pclk),
    .D(_0013_),
    .RESET_B(presetn_ft1_13),
    .Q(\u_fscl.cnt [3]));
 sky130_fd_sc_hd__dfstp_2 _2746_ (.CLK(pclk),
    .D(_0256_),
    .SET_B(presetn_ft1_13),
    .Q(sda_f));
 sky130_fd_sc_hd__dfstp_2 _2747_ (.CLK(pclk),
    .D(sda_i),
    .SET_B(presetn_ft1_13),
    .Q(\u_fsda.sync [0]));
 sky130_fd_sc_hd__dfstp_2 _2748_ (.CLK(pclk),
    .D(\u_fsda.sync [0]),
    .SET_B(presetn_ft1_13),
    .Q(\u_fsda.s ));
 sky130_fd_sc_hd__dfrtp_2 _2749_ (.CLK(pclk),
    .D(_0014_),
    .RESET_B(presetn_ft1_13),
    .Q(\u_fsda.cnt [0]));
 sky130_fd_sc_hd__dfrtp_2 _2750_ (.CLK(pclk),
    .D(_0015_),
    .RESET_B(presetn_ft1_13),
    .Q(\u_fsda.cnt [1]));
 sky130_fd_sc_hd__dfrtp_2 _2751_ (.CLK(pclk),
    .D(_0016_),
    .RESET_B(presetn_ft1_14),
    .Q(\u_fsda.cnt [2]));
 sky130_fd_sc_hd__dfrtp_2 _2752_ (.CLK(pclk),
    .D(_0017_),
    .RESET_B(presetn_ft1_14),
    .Q(\u_fsda.cnt [3]));
 sky130_fd_sc_hd__dfrtp_2 _2753_ (.CLK(pclk),
    .D(_0040_),
    .RESET_B(presetn_ft1_14),
    .Q(bus_busy));
 sky130_fd_sc_hd__dfrtp_2 _2754_ (.CLK(pclk),
    .D(_0160_),
    .RESET_B(presetn_ft1_14),
    .Q(\u_mon.nf_cnt [0]));
 sky130_fd_sc_hd__dfrtp_2 _2755_ (.CLK(pclk),
    .D(_0095_),
    .RESET_B(presetn_ft1_14),
    .Q(\u_mon.nf_cnt [1]));
 sky130_fd_sc_hd__dfrtp_2 _2756_ (.CLK(pclk),
    .D(_0094_),
    .RESET_B(presetn_ft1_14),
    .Q(\u_mon.nf_cnt [2]));
 sky130_fd_sc_hd__dfrtp_2 _2757_ (.CLK(pclk),
    .D(_0093_),
    .RESET_B(presetn_ft1_14),
    .Q(\u_mon.nf_cnt [3]));
 sky130_fd_sc_hd__dfrtp_2 _2758_ (.CLK(pclk),
    .D(_0030_),
    .RESET_B(presetn_ft1_14),
    .Q(\u_mon.nf_cnt [4]));
 sky130_fd_sc_hd__dfrtp_2 _2759_ (.CLK(pclk),
    .D(_0249_),
    .RESET_B(presetn_ft1_14),
    .Q(\u_mon.nf_cnt [5]));
 sky130_fd_sc_hd__dfrtp_2 _2760_ (.CLK(pclk),
    .D(_0162_),
    .RESET_B(presetn_ft1_14),
    .Q(\u_mon.nf_cnt [6]));
 sky130_fd_sc_hd__dfrtp_2 _2761_ (.CLK(pclk),
    .D(_0161_),
    .RESET_B(presetn_ft1_15),
    .Q(\u_mon.nf_cnt [7]));
 sky130_fd_sc_hd__dfrtp_2 _2762_ (.CLK(pclk),
    .D(_0097_),
    .RESET_B(presetn_ft1_15),
    .Q(\u_mon.nf_cnt [8]));
 sky130_fd_sc_hd__dfrtp_2 _2763_ (.CLK(pclk),
    .D(_0096_),
    .RESET_B(presetn_ft1_15),
    .Q(\u_mon.nf_cnt [9]));
 sky130_fd_sc_hd__dfrtp_2 _2764_ (.CLK(pclk),
    .D(_0041_),
    .RESET_B(presetn_ft1_15),
    .Q(\u_mon.nf_cnt [10]));
 sky130_fd_sc_hd__dfrtp_2 _2765_ (.CLK(pclk),
    .D(_0092_),
    .RESET_B(presetn_ft1_15),
    .Q(\u_mon.nf_cnt [11]));
 sky130_fd_sc_hd__dfrtp_2 _2766_ (.CLK(pclk),
    .D(_0241_),
    .RESET_B(presetn_ft1_15),
    .Q(\u_mon.nf_cnt [12]));
 sky130_fd_sc_hd__dfrtp_2 _2767_ (.CLK(pclk),
    .D(_0164_),
    .RESET_B(presetn_ft1_15),
    .Q(\u_mon.nf_cnt [13]));
 sky130_fd_sc_hd__dfrtp_2 _2768_ (.CLK(pclk),
    .D(_0163_),
    .RESET_B(presetn_ft1_15),
    .Q(\u_mon.nf_cnt [14]));
 sky130_fd_sc_hd__dfrtp_2 _2769_ (.CLK(pclk),
    .D(_0099_),
    .RESET_B(presetn_ft1_15),
    .Q(\u_mon.nf_cnt [15]));
 sky130_fd_sc_hd__dfrtp_2 _2770_ (.CLK(pclk),
    .D(_0098_),
    .RESET_B(presetn_ft1_16),
    .Q(\u_mon.nf_cnt [16]));
 sky130_fd_sc_hd__dfrtp_2 _2771_ (.CLK(pclk),
    .D(_0037_),
    .RESET_B(presetn_ft1_16),
    .Q(\u_mon.nf_cnt [17]));
 sky130_fd_sc_hd__dfrtp_2 _2772_ (.CLK(pclk),
    .D(_0254_),
    .RESET_B(presetn_ft1_16),
    .Q(\u_mon.nf_cnt [18]));
 sky130_fd_sc_hd__dfrtp_2 _2773_ (.CLK(pclk),
    .D(_0181_),
    .RESET_B(presetn_ft1_16),
    .Q(\u_mon.nf_cnt [19]));
 sky130_fd_sc_hd__dfrtp_2 _2774_ (.CLK(pclk),
    .D(_0166_),
    .RESET_B(presetn_ft1_16),
    .Q(\u_mon.nf_cnt [20]));
 sky130_fd_sc_hd__dfrtp_2 _2775_ (.CLK(pclk),
    .D(_0165_),
    .RESET_B(presetn_ft1_16),
    .Q(\u_mon.nf_cnt [21]));
 sky130_fd_sc_hd__dfrtp_2 _2776_ (.CLK(pclk),
    .D(_0100_),
    .RESET_B(presetn_ft1_16),
    .Q(\u_mon.nf_cnt [22]));
 sky130_fd_sc_hd__dfrtp_2 _2777_ (.CLK(pclk),
    .D(_0091_),
    .RESET_B(presetn_ft1_16),
    .Q(\u_mon.nf_cnt [23]));
 sky130_fd_sc_hd__dfrtp_2 _2778_ (.CLK(pclk),
    .D(_0244_),
    .RESET_B(presetn_ft1_16),
    .Q(\u_mon.bf_cnt [0]));
 sky130_fd_sc_hd__dfrtp_2 _2779_ (.CLK(pclk),
    .D(_0168_),
    .RESET_B(presetn_ft1_16),
    .Q(\u_mon.bf_cnt [1]));
 sky130_fd_sc_hd__dfrtp_2 _2780_ (.CLK(pclk),
    .D(_0167_),
    .RESET_B(presetn_ft1_17),
    .Q(\u_mon.bf_cnt [2]));
 sky130_fd_sc_hd__dfrtp_2 _2781_ (.CLK(pclk),
    .D(_0102_),
    .RESET_B(presetn_ft1_17),
    .Q(\u_mon.bf_cnt [3]));
 sky130_fd_sc_hd__dfrtp_2 _2782_ (.CLK(pclk),
    .D(_0101_),
    .RESET_B(presetn_ft1_17),
    .Q(\u_mon.bf_cnt [4]));
 sky130_fd_sc_hd__dfrtp_2 _2783_ (.CLK(pclk),
    .D(_0028_),
    .RESET_B(presetn_ft1_17),
    .Q(\u_mon.bf_cnt [5]));
 sky130_fd_sc_hd__dfrtp_2 _2784_ (.CLK(pclk),
    .D(_0027_),
    .RESET_B(presetn_ft1_17),
    .Q(\u_mon.bf_cnt [6]));
 sky130_fd_sc_hd__dfrtp_2 _2785_ (.CLK(pclk),
    .D(_0169_),
    .RESET_B(presetn_ft1_17),
    .Q(\u_mon.bf_cnt [7]));
 sky130_fd_sc_hd__dfrtp_2 _2786_ (.CLK(pclk),
    .D(_0240_),
    .RESET_B(presetn_ft1_17),
    .Q(\u_mon.bf_cnt [8]));
 sky130_fd_sc_hd__dfrtp_2 _2787_ (.CLK(pclk),
    .D(_0250_),
    .RESET_B(presetn_ft1_17),
    .Q(\u_mon.bf_cnt [9]));
 sky130_fd_sc_hd__dfrtp_2 _2788_ (.CLK(pclk),
    .D(_0242_),
    .RESET_B(presetn_ft1_17),
    .Q(\u_mon.bf_cnt [10]));
 sky130_fd_sc_hd__dfrtp_2 _2789_ (.CLK(pclk),
    .D(_0237_),
    .RESET_B(presetn_ft1_17),
    .Q(\u_mon.bf_cnt [11]));
 sky130_fd_sc_hd__dfrtp_2 _2790_ (.CLK(pclk),
    .D(_0246_),
    .RESET_B(presetn_ft1_18),
    .Q(\u_mon.bf_cnt [12]));
 sky130_fd_sc_hd__dfrtp_2 _2791_ (.CLK(pclk),
    .D(_0252_),
    .RESET_B(presetn_ft1_18),
    .Q(\u_mon.bf_cnt [13]));
 sky130_fd_sc_hd__dfrtp_2 _2792_ (.CLK(pclk),
    .D(_0183_),
    .RESET_B(presetn_ft1_18),
    .Q(\u_mon.bf_cnt [14]));
 sky130_fd_sc_hd__dfrtp_2 _2793_ (.CLK(pclk),
    .D(_0179_),
    .RESET_B(presetn_ft1_18),
    .Q(\u_mon.bf_cnt [15]));
 sky130_fd_sc_hd__dfrtp_2 _2794_ (.CLK(pclk),
    .D(_0243_),
    .RESET_B(presetn_ft1_18),
    .Q(\u_mon.bf_cnt [16]));
 sky130_fd_sc_hd__dfrtp_2 _2795_ (.CLK(pclk),
    .D(_0247_),
    .RESET_B(presetn_ft1_18),
    .Q(\u_mon.bf_cnt [17]));
 sky130_fd_sc_hd__dfrtp_2 _2796_ (.CLK(pclk),
    .D(_0090_),
    .RESET_B(presetn_ft1_18),
    .Q(\u_mon.bf_cnt [18]));
 sky130_fd_sc_hd__dfrtp_2 _2797_ (.CLK(pclk),
    .D(_0251_),
    .RESET_B(presetn_ft1_18),
    .Q(\u_mon.idle_cnt [0]));
 sky130_fd_sc_hd__dfrtp_2 _2798_ (.CLK(pclk),
    .D(_0180_),
    .RESET_B(presetn_ft1_18),
    .Q(\u_mon.idle_cnt [1]));
 sky130_fd_sc_hd__dfrtp_2 _2799_ (.CLK(pclk),
    .D(_0253_),
    .RESET_B(presetn_ft1_18),
    .Q(\u_mon.idle_cnt [2]));
 sky130_fd_sc_hd__dfrtp_2 _2800_ (.CLK(pclk),
    .D(_0236_),
    .RESET_B(presetn_ft1_19),
    .Q(\u_mon.idle_cnt [3]));
 sky130_fd_sc_hd__dfrtp_2 _2801_ (.CLK(pclk),
    .D(_0170_),
    .RESET_B(presetn_ft1_19),
    .Q(\u_mon.idle_cnt [4]));
 sky130_fd_sc_hd__dfrtp_2 _2802_ (.CLK(pclk),
    .D(_0182_),
    .RESET_B(presetn_ft1_19),
    .Q(\u_mon.idle_cnt [5]));
 sky130_fd_sc_hd__dfrtp_2 _2803_ (.CLK(pclk),
    .D(_0248_),
    .RESET_B(presetn_ft1_19),
    .Q(\u_mon.idle_cnt [6]));
 sky130_fd_sc_hd__dfrtp_2 _2804_ (.CLK(pclk),
    .D(_0239_),
    .RESET_B(presetn_ft1_19),
    .Q(\u_mon.idle_cnt [7]));
 sky130_fd_sc_hd__dfrtp_2 _2805_ (.CLK(pclk),
    .D(_0238_),
    .RESET_B(presetn_ft1_19),
    .Q(\u_mon.idle_cnt [8]));
 sky130_fd_sc_hd__dfrtp_2 _2806_ (.CLK(pclk),
    .D(_0245_),
    .RESET_B(presetn_ft1_19),
    .Q(\u_mon.idle_cnt [9]));
 sky130_fd_sc_hd__dfrtp_2 _2807_ (.CLK(pclk),
    .D(_0171_),
    .RESET_B(presetn_ft1_19),
    .Q(\u_mon.idle_cnt [10]));
 sky130_fd_sc_hd__dfrtp_2 _2808_ (.CLK(pclk),
    .D(_0045_),
    .RESET_B(presetn_ft1_19),
    .Q(\u_mon.idle_cnt [11]));
 sky130_fd_sc_hd__dfstp_2 _2809_ (.CLK(pclk),
    .D(sda_f_ft1_1),
    .SET_B(presetn_ft1_20),
    .Q(\u_mon.sda_d ));
 sky130_fd_sc_hd__dfrtp_2 _2810_ (.CLK(pclk),
    .D(_0018_),
    .RESET_B(presetn_ft1_20),
    .Q(\u_regs.flags [0]));
 sky130_fd_sc_hd__dfrtp_2 _2811_ (.CLK(pclk),
    .D(_0019_),
    .RESET_B(presetn_ft1_20),
    .Q(\u_regs.flags [1]));
 sky130_fd_sc_hd__dfrtp_2 _2812_ (.CLK(pclk),
    .D(_0020_),
    .RESET_B(presetn_ft1_20),
    .Q(\u_regs.flags [2]));
 sky130_fd_sc_hd__dfrtp_2 _2813_ (.CLK(pclk),
    .D(_0021_),
    .RESET_B(presetn_ft1_20),
    .Q(\u_regs.flags [3]));
 sky130_fd_sc_hd__dfrtp_2 _2814_ (.CLK(pclk),
    .D(_0022_),
    .RESET_B(presetn_ft1_20),
    .Q(\u_regs.flags [4]));
 sky130_fd_sc_hd__dfrtp_2 _2815_ (.CLK(pclk),
    .D(_0023_),
    .RESET_B(presetn_ft1_20),
    .Q(\u_regs.flags [5]));
 sky130_fd_sc_hd__dfrtp_2 _2816_ (.CLK(pclk),
    .D(_0024_),
    .RESET_B(presetn_ft1_20),
    .Q(\u_regs.flags [6]));
 sky130_fd_sc_hd__dfrtp_2 _2817_ (.CLK(pclk),
    .D(_0025_),
    .RESET_B(presetn_ft1_20),
    .Q(\u_regs.flags [7]));
 sky130_fd_sc_hd__dfrtp_2 _2818_ (.CLK(pclk),
    .D(_0026_),
    .RESET_B(presetn_ft1_20),
    .Q(\u_regs.soft_rst ));
 sky130_fd_sc_hd__dfrtp_2 _2819_ (.CLK(pclk),
    .D(_0184_),
    .RESET_B(presetn_ft1_21),
    .Q(txd[0]));
 sky130_fd_sc_hd__dfrtp_2 _2820_ (.CLK(pclk),
    .D(_0185_),
    .RESET_B(presetn_ft1_21),
    .Q(txd[1]));
 sky130_fd_sc_hd__dfrtp_2 _2821_ (.CLK(pclk),
    .D(_0186_),
    .RESET_B(presetn_ft1_21),
    .Q(txd[2]));
 sky130_fd_sc_hd__dfrtp_2 _2822_ (.CLK(pclk),
    .D(_0187_),
    .RESET_B(presetn_ft1_21),
    .Q(txd[3]));
 sky130_fd_sc_hd__dfrtp_2 _2823_ (.CLK(pclk),
    .D(_0188_),
    .RESET_B(presetn_ft1_21),
    .Q(txd[4]));
 sky130_fd_sc_hd__dfrtp_2 _2824_ (.CLK(pclk),
    .D(_0189_),
    .RESET_B(presetn_ft1_21),
    .Q(txd[5]));
 sky130_fd_sc_hd__dfrtp_2 _2825_ (.CLK(pclk),
    .D(_0190_),
    .RESET_B(presetn_ft1_21),
    .Q(txd[6]));
 sky130_fd_sc_hd__dfrtp_2 _2826_ (.CLK(pclk),
    .D(_0178_),
    .RESET_B(presetn_ft1_21),
    .Q(txd[7]));
 sky130_fd_sc_hd__dfrtp_2 _2827_ (.CLK(pclk),
    .D(_0191_),
    .RESET_B(presetn_ft1_21),
    .Q(tout[0]));
 sky130_fd_sc_hd__dfrtp_2 _2828_ (.CLK(pclk),
    .D(_0192_),
    .RESET_B(presetn_ft1_21),
    .Q(tout[1]));
 sky130_fd_sc_hd__dfrtp_2 _2829_ (.CLK(pclk),
    .D(_0193_),
    .RESET_B(presetn_ft1_22),
    .Q(tout[2]));
 sky130_fd_sc_hd__dfrtp_2 _2830_ (.CLK(pclk),
    .D(_0194_),
    .RESET_B(presetn_ft1_22),
    .Q(tout[3]));
 sky130_fd_sc_hd__dfrtp_2 _2831_ (.CLK(pclk),
    .D(_0195_),
    .RESET_B(presetn_ft1_22),
    .Q(tout[4]));
 sky130_fd_sc_hd__dfrtp_2 _2832_ (.CLK(pclk),
    .D(_0196_),
    .RESET_B(presetn_ft1_22),
    .Q(tout[5]));
 sky130_fd_sc_hd__dfstp_2 _2833_ (.CLK(pclk),
    .D(_0197_),
    .SET_B(presetn_ft1_22),
    .Q(tout[6]));
 sky130_fd_sc_hd__dfrtp_2 _2834_ (.CLK(pclk),
    .D(_0198_),
    .RESET_B(presetn_ft1_22),
    .Q(tout[7]));
 sky130_fd_sc_hd__dfrtp_2 _2835_ (.CLK(pclk),
    .D(_0199_),
    .RESET_B(presetn_ft1_22),
    .Q(tout[8]));
 sky130_fd_sc_hd__dfstp_2 _2836_ (.CLK(pclk),
    .D(_0200_),
    .SET_B(presetn_ft1_22),
    .Q(tout[9]));
 sky130_fd_sc_hd__dfrtp_2 _2837_ (.CLK(pclk),
    .D(_0201_),
    .RESET_B(presetn_ft1_22),
    .Q(tout[10]));
 sky130_fd_sc_hd__dfrtp_2 _2838_ (.CLK(pclk),
    .D(_0202_),
    .RESET_B(presetn_ft1_22),
    .Q(tout[11]));
 sky130_fd_sc_hd__dfrtp_2 _2839_ (.CLK(pclk),
    .D(_0203_),
    .RESET_B(presetn_ft1_23),
    .Q(tout[12]));
 sky130_fd_sc_hd__dfrtp_2 _2840_ (.CLK(pclk),
    .D(_0204_),
    .RESET_B(presetn_ft1_23),
    .Q(tout[13]));
 sky130_fd_sc_hd__dfstp_2 _2841_ (.CLK(pclk),
    .D(_0205_),
    .SET_B(presetn_ft1_23),
    .Q(tout[14]));
 sky130_fd_sc_hd__dfrtp_2 _2842_ (.CLK(pclk),
    .D(_0206_),
    .RESET_B(presetn_ft1_23),
    .Q(tout[15]));
 sky130_fd_sc_hd__dfstp_2 _2843_ (.CLK(pclk),
    .D(_0207_),
    .SET_B(presetn_ft1_23),
    .Q(tout[16]));
 sky130_fd_sc_hd__dfstp_2 _2844_ (.CLK(pclk),
    .D(_0208_),
    .SET_B(presetn_ft1_23),
    .Q(tout[17]));
 sky130_fd_sc_hd__dfstp_2 _2845_ (.CLK(pclk),
    .D(_0209_),
    .SET_B(presetn_ft1_23),
    .Q(tout[18]));
 sky130_fd_sc_hd__dfstp_2 _2846_ (.CLK(pclk),
    .D(_0210_),
    .SET_B(presetn_ft1_23),
    .Q(tout[19]));
 sky130_fd_sc_hd__dfrtp_2 _2847_ (.CLK(pclk),
    .D(_0211_),
    .RESET_B(presetn_ft1_23),
    .Q(tout[20]));
 sky130_fd_sc_hd__dfrtp_2 _2848_ (.CLK(pclk),
    .D(_0212_),
    .RESET_B(presetn_ft1_24),
    .Q(tout[21]));
 sky130_fd_sc_hd__dfrtp_2 _2849_ (.CLK(pclk),
    .D(_0213_),
    .RESET_B(presetn_ft1_24),
    .Q(tout[22]));
 sky130_fd_sc_hd__dfrtp_2 _2850_ (.CLK(pclk),
    .D(_0177_),
    .RESET_B(presetn_ft1_24),
    .Q(tout[23]));
 sky130_fd_sc_hd__dfrtp_2 _2851_ (.CLK(pclk),
    .D(_0214_),
    .RESET_B(presetn_ft1_24),
    .Q(\u_regs.presc [0]));
 sky130_fd_sc_hd__dfrtp_2 _2852_ (.CLK(pclk),
    .D(_0215_),
    .RESET_B(presetn_ft1_24),
    .Q(\u_regs.presc [1]));
 sky130_fd_sc_hd__dfstp_2 _2853_ (.CLK(pclk),
    .D(_0216_),
    .SET_B(presetn_ft1_24),
    .Q(\u_regs.presc [2]));
 sky130_fd_sc_hd__dfstp_2 _2854_ (.CLK(pclk),
    .D(_0217_),
    .SET_B(presetn_ft1_24),
    .Q(\u_regs.presc [3]));
 sky130_fd_sc_hd__dfstp_2 _2855_ (.CLK(pclk),
    .D(_0218_),
    .SET_B(presetn_ft1_24),
    .Q(\u_regs.presc [4]));
 sky130_fd_sc_hd__dfstp_2 _2856_ (.CLK(pclk),
    .D(_0219_),
    .SET_B(presetn_ft1_24),
    .Q(\u_regs.presc [5]));
 sky130_fd_sc_hd__dfstp_2 _2857_ (.CLK(pclk),
    .D(_0220_),
    .SET_B(presetn_ft1_24),
    .Q(\u_regs.presc [6]));
 sky130_fd_sc_hd__dfrtp_2 _2858_ (.CLK(pclk),
    .D(_0221_),
    .RESET_B(presetn_ft1_25),
    .Q(\u_regs.presc [7]));
 sky130_fd_sc_hd__dfrtp_2 _2859_ (.CLK(pclk),
    .D(_0222_),
    .RESET_B(presetn_ft1_25),
    .Q(\u_regs.presc [8]));
 sky130_fd_sc_hd__dfrtp_2 _2860_ (.CLK(pclk),
    .D(_0223_),
    .RESET_B(presetn_ft1_25),
    .Q(\u_regs.presc [9]));
 sky130_fd_sc_hd__dfrtp_2 _2861_ (.CLK(pclk),
    .D(_0224_),
    .RESET_B(presetn_ft1_25),
    .Q(\u_regs.presc [10]));
 sky130_fd_sc_hd__dfrtp_2 _2862_ (.CLK(pclk),
    .D(_0225_),
    .RESET_B(presetn_ft1_25),
    .Q(\u_regs.presc [11]));
 sky130_fd_sc_hd__dfrtp_2 _2863_ (.CLK(pclk),
    .D(_0226_),
    .RESET_B(presetn_ft1_25),
    .Q(\u_regs.presc [12]));
 sky130_fd_sc_hd__dfrtp_2 _2864_ (.CLK(pclk),
    .D(_0227_),
    .RESET_B(presetn_ft1_25),
    .Q(\u_regs.presc [13]));
 sky130_fd_sc_hd__dfrtp_2 _2865_ (.CLK(pclk),
    .D(_0228_),
    .RESET_B(presetn_ft1_25),
    .Q(\u_regs.presc [14]));
 sky130_fd_sc_hd__dfrtp_2 _2866_ (.CLK(pclk),
    .D(_0176_),
    .RESET_B(presetn_ft1_25),
    .Q(\u_regs.presc [15]));
 sky130_fd_sc_hd__dfrtp_2 _2867_ (.CLK(pclk),
    .D(_0229_),
    .RESET_B(presetn_ft1_25),
    .Q(\u_regs.int_en [0]));
 sky130_fd_sc_hd__dfrtp_2 _2868_ (.CLK(pclk),
    .D(_0230_),
    .RESET_B(presetn_ft1_26),
    .Q(\u_regs.int_en [1]));
 sky130_fd_sc_hd__dfrtp_2 _2869_ (.CLK(pclk),
    .D(_0231_),
    .RESET_B(presetn_ft1_26),
    .Q(\u_regs.int_en [2]));
 sky130_fd_sc_hd__dfrtp_2 _2870_ (.CLK(pclk),
    .D(_0232_),
    .RESET_B(presetn_ft1_26),
    .Q(\u_regs.int_en [3]));
 sky130_fd_sc_hd__dfrtp_2 _2871_ (.CLK(pclk),
    .D(_0233_),
    .RESET_B(presetn_ft1_26),
    .Q(\u_regs.int_en [4]));
 sky130_fd_sc_hd__dfrtp_2 _2872_ (.CLK(pclk),
    .D(_0234_),
    .RESET_B(presetn_ft1_26),
    .Q(\u_regs.int_en [5]));
 sky130_fd_sc_hd__dfrtp_2 _2873_ (.CLK(pclk),
    .D(_0235_),
    .RESET_B(presetn_ft1_26),
    .Q(\u_regs.int_en [6]));
 sky130_fd_sc_hd__dfrtp_2 _2874_ (.CLK(pclk),
    .D(_0175_),
    .RESET_B(presetn_ft1_26),
    .Q(\u_regs.int_en [7]));
 sky130_fd_sc_hd__dfrtp_2 _2875_ (.CLK(pclk),
    .D(_0174_),
    .RESET_B(presetn_ft1_26),
    .Q(\u_regs.en ));
 sky130_fd_sc_hd__dfrtp_2 _2876_ (.CLK(pclk),
    .D(_0173_),
    .RESET_B(presetn_ft1_26),
    .Q(flt_en));
 sky130_fd_sc_hd__dfrtp_2 _2877_ (.CLK(pclk),
    .D(_0172_),
    .RESET_B(presetn_ft1_26),
    .Q(auto_rec));
 sky130_fd_sc_hd__buf_2 hold1 (.A(net3),
    .X(net1));
 sky130_fd_sc_hd__buf_2 hold2 (.A(presetn_ft2_0),
    .X(net2));
 sky130_fd_sc_hd__buf_2 hold3 (.A(presetn),
    .X(net3));
 sky130_fd_sc_hd__buf_4 presetn_ftbuf1_0 (.A(net2),
    .X(presetn_ft1_0));
 sky130_fd_sc_hd__buf_4 presetn_ftbuf1_1 (.A(net2),
    .X(presetn_ft1_1));
 sky130_fd_sc_hd__buf_4 presetn_ftbuf1_10 (.A(presetn_ft2_1),
    .X(presetn_ft1_10));
 sky130_fd_sc_hd__buf_4 presetn_ftbuf1_11 (.A(presetn_ft2_1),
    .X(presetn_ft1_11));
 sky130_fd_sc_hd__buf_4 presetn_ftbuf1_12 (.A(presetn_ft2_1),
    .X(presetn_ft1_12));
 sky130_fd_sc_hd__buf_4 presetn_ftbuf1_13 (.A(presetn_ft2_1),
    .X(presetn_ft1_13));
 sky130_fd_sc_hd__buf_4 presetn_ftbuf1_14 (.A(presetn_ft2_1),
    .X(presetn_ft1_14));
 sky130_fd_sc_hd__buf_4 presetn_ftbuf1_15 (.A(presetn_ft2_1),
    .X(presetn_ft1_15));
 sky130_fd_sc_hd__buf_4 presetn_ftbuf1_16 (.A(presetn_ft2_1),
    .X(presetn_ft1_16));
 sky130_fd_sc_hd__buf_4 presetn_ftbuf1_17 (.A(presetn_ft2_1),
    .X(presetn_ft1_17));
 sky130_fd_sc_hd__buf_4 presetn_ftbuf1_18 (.A(presetn_ft2_2),
    .X(presetn_ft1_18));
 sky130_fd_sc_hd__buf_4 presetn_ftbuf1_19 (.A(presetn_ft2_2),
    .X(presetn_ft1_19));
 sky130_fd_sc_hd__buf_4 presetn_ftbuf1_2 (.A(net2),
    .X(presetn_ft1_2));
 sky130_fd_sc_hd__buf_4 presetn_ftbuf1_20 (.A(presetn_ft2_2),
    .X(presetn_ft1_20));
 sky130_fd_sc_hd__buf_4 presetn_ftbuf1_21 (.A(presetn_ft2_2),
    .X(presetn_ft1_21));
 sky130_fd_sc_hd__buf_4 presetn_ftbuf1_22 (.A(presetn_ft2_2),
    .X(presetn_ft1_22));
 sky130_fd_sc_hd__buf_4 presetn_ftbuf1_23 (.A(presetn_ft2_2),
    .X(presetn_ft1_23));
 sky130_fd_sc_hd__buf_4 presetn_ftbuf1_24 (.A(presetn_ft2_2),
    .X(presetn_ft1_24));
 sky130_fd_sc_hd__buf_4 presetn_ftbuf1_25 (.A(presetn_ft2_2),
    .X(presetn_ft1_25));
 sky130_fd_sc_hd__buf_4 presetn_ftbuf1_26 (.A(presetn_ft2_2),
    .X(presetn_ft1_26));
 sky130_fd_sc_hd__buf_4 presetn_ftbuf1_3 (.A(net2),
    .X(presetn_ft1_3));
 sky130_fd_sc_hd__buf_4 presetn_ftbuf1_4 (.A(net2),
    .X(presetn_ft1_4));
 sky130_fd_sc_hd__buf_4 presetn_ftbuf1_5 (.A(net2),
    .X(presetn_ft1_5));
 sky130_fd_sc_hd__buf_4 presetn_ftbuf1_6 (.A(net2),
    .X(presetn_ft1_6));
 sky130_fd_sc_hd__buf_4 presetn_ftbuf1_7 (.A(net2),
    .X(presetn_ft1_7));
 sky130_fd_sc_hd__buf_4 presetn_ftbuf1_8 (.A(net2),
    .X(presetn_ft1_8));
 sky130_fd_sc_hd__buf_4 presetn_ftbuf1_9 (.A(presetn_ft2_1),
    .X(presetn_ft1_9));
 sky130_fd_sc_hd__buf_4 presetn_ftbuf2_0 (.A(net1),
    .X(presetn_ft2_0));
 sky130_fd_sc_hd__buf_4 presetn_ftbuf2_1 (.A(net1),
    .X(presetn_ft2_1));
 sky130_fd_sc_hd__buf_4 presetn_ftbuf2_2 (.A(net1),
    .X(presetn_ft2_2));
 sky130_fd_sc_hd__buf_4 sda_f_ftbuf1_0 (.A(sda_f),
    .X(sda_f_ft1_0));
 sky130_fd_sc_hd__buf_4 sda_f_ftbuf1_1 (.A(sda_f),
    .X(sda_f_ft1_1));
endmodule
