options obs=100; /* cap input rows for the captured run */
/* mock stand-in for pmlr.develop: the course data set is not in the bundle */
%let PMLRfolder=.;
libname pmlr ".";
data pmlr.develop;
   array x{45} ACCTAGE DDA DDABAL DEP DEPAMT CASHBK CHECKS DIRDEP NSF NSFAMT PHONE TELLER SAV SAVBAL ATM ATMAMT POS POSAMT CD CDBAL IRA IRABAL LOC LOCBAL INV INVBAL ILS ILSBAL MM MMBAL MMCRED MTG MTGBAL CC CCBAL CCPURC SDB INCOME HMOWN LORES HMVAL AGE CRSCORE MOVED INAREA;
   length branch $3 res $1;
   do i=1 to 60;
      do j=1 to 45; x{j}=mod(i*7+j*13,11)+(j=1)*mod(i,5); end;
      DDA=mod(i,2); SAV=mod(i,3)=0; CD=mod(i,7)=0;
      DDABAL=mod(i*37,500); DEP=mod(i,6); DEPAMT=mod(i*53,900); CASHBK=mod(i,3); CHECKS=mod(i*5,9);
      if mod(i,10)=0 then SAVBAL=.;
      branch=cats("B",mod(i,4)+1);
      res=substr("URS",mod(i,3)+1,1);
      ins=(mod(i*i+i,5)<2);
      output;
   end;
   drop i j;
run;

/* mock stand-ins for work.train and pmlr.new */
data work.train; set pmlr.develop(firstobs=1 obs=45); run;
data pmlr.new; set pmlr.develop(firstobs=46 obs=60); run;
