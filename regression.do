/*--------------------------------------------------------------------------
			Master.do
				|
				|______ Regression.do
				
			All regressions in one place
			
			regressions  divide two major categories: 1-OLS 2-IV 
			{  
			        OLS contain 3 tables and export excel code 
                    IV contain 2 tables for first stage and second stage and export excel code  
						 
			}
			
						 
			ols|	table1: regressions for old and new data for cognitive skills and growth of GDP oer capita add diff controls
			   |    table2,3: check sensitivity across sample of countries and different years in two dimension: | table2: all exam in primary, secondary , tesiary
			   |                                                                                                 | table3: only lower secondary
			   |	table4: check sensitivity across different data source																							 
			         
			   
			iv |    table5: first stage in 2sls regresion
			   |    table6: second stage in 2sls regression
			 
			   
			   
			   
			steps: step1: out-put excel for all regression in ols   
			       step2: out-put doc for all regression in ols
				   step3: out-put excel for all regression in iv
			       step4: out-put doc for all regression in iv
			   
----------------------------------------------------------------------------*/



/*-----------------------------------------------------------------------------
                                step1
------------------------------------------------------------------------------*/
clear



/*-----------------------------------------------------------------------------
                                 table 1 excel
------------------------------------------------------------------------------*/
use "clean\cleaned" , clear

reg ypcgr cogskil6003old ed60 ypc60 
outreg2 using "regols1",  dta  replace


reg growth7019 cogskil6019new ed60 y70 
outreg2 using "regols1",  dta  append

reg growth7019 cogskil6019new edavg y70
outreg2 using "regols1",  dta  append

xi:reg ypcgr cogskil6003old ed60 ypc60 i.reg 
outreg2 using "regols1",  dta  append

xi:reg growth7019 cogskil6019new ed60 y70 i.reg 
outreg2 using "regols1",  dta  append 

//reg ypcgr cogskil6003old ed60 ypc60 open exprop
//outreg2 using regols1.doc, append

reg ypcgr cogskil6003old ed60 ypc60 open exprop tfr_avg tropical 
outreg2 using "regols1",  dta  append

reg growth7019 cogskil6019new ed60 y70 ecofree0819 
outreg2 using "regols1",  dta  append


reg growth7019 cogskil6019new ed60 y70 ecofree0819 fert6019new tropical 
outreg2 using "regols1",  dta  append


xi:reg growth7019 cogskil6019new ed60 y70 i.reg ecofree0819 
outreg2 using "regols1",  dta  append


reg growth7019 cogskil6019new ed60 y70  IQ 
outreg2 using "regols1",  dta  append


reg growth7019 cogskil6019new ed60 y70 nutrition6013 IQ 
outreg2 using "regols1",  dta  append


reg growth7019 cogskil6019new ed60 y70 nutrition6013 IQ ecofree0819 fert6019new  
outreg2 using "regols1",  dta  append

     
 

////////////////////////////////////////////////////////////////////////////////

/*------------------------------------------------------------------------------
                               table2,3 excel
------------------------------------------------------------------------------*/
							   
cls
clear
use "clean\cleaned" , clear

drop if ypcgr==.

egen mm=median(y70)       //////////// gen median GDP per capita for year 1970

reg growth7019 cogskil6019new y70 ed60  
outreg2 using "regols2",  dta  replace

reg growth7019 cogskil6019new y70 ed60 if oecd==1 
outreg2 using "regols2",  dta  append

reg growth7019 cogskil6019new y70 ed60 if oecd==0 
outreg2 using "regols2",  dta  append

reg growth7019 cogskil6019new y70 ed60 if y70>=mm 
outreg2 using "regols2",  dta  append

reg growth7019 cogskil6019new y70 ed60 if y70<mm 
outreg2 using "regols2",  dta  append

reg growth7019 cogskil6019new y70 ed60 if reg~="ASIA" | code=="IND" 
outreg2 using "regols2",  dta  append

reg growth7095 cogskil6019new y70 ed60 
outreg2 using "regols2",  dta  append

reg growth9519 cogskil6019new y00  yearsch95 
outreg2 using "regols2",  dta  append

 //check if reverce causality exist !!
reg growth0019 cogskil6003new y00 yearsch2000  
outreg2 using "regols2" ,  dta  append

qui: reg ed60 cogskil6019new if cogskil6019new~=.
qui: predict h, res                                       
qui: sum h, det

reg growth7019 cogskil6019new y70 ed60 if h<-2.366164  | h> 2.029675 
outreg2 using "regols2",  dta  append

reg growth7019 cogskil6019new y70 ed60 if h>-2.366164 & h< 2.029675 
outreg2 using "regols2",  dta  append

qui: drop h




reg growth7019 cogskillow6019new y70 ed60  
outreg2 using "regols3",  dta  replace

reg growth7019 cogskillow6019new y70 ed60 if oecd==1 
outreg2 using "regols3",  dta  append

reg growth7019 cogskillow6019new y70 ed60 if oecd==0 
outreg2 using "regols3",  dta  append

reg growth7019 cogskillow6019new y70 ed60 if y70>mm 
outreg2 using "regols3",  dta  append

reg growth7019 cogskillow6019new y70 ed60 if y70<mm 
outreg2 using "regols3",  dta  append

reg growth7019 cogskillow6019new y70 ed60 if reg~="ASIA" | code=="IND" 
outreg2 using "regols3",  dta  append

reg growth7095 cogskillow6019new y70 ed60 
outreg2 using "regols3",  dta  append

reg growth9519 cogskillow6019new y00  yearsch95 
outreg2 using "regols3",  dta  append

// check if reverce causality exist !!
reg growth0019 cogskillow6003old y00 yearsch2000   
outreg2 using "regols3",  dta  append
 

qui: reg ed60 cogskil6019new if cogskil6019new~=.
qui: predict h, res                                   
qui: sum h, det

reg growth7019 cogskillow6019new y70 ed60 if h<-2.366164  | h> 2.029675 
outreg2 using "regols3",  dta  append

reg growth7019 cogskillow6019new y70 ed60 if h>-2.366164 & h< 2.029675 
outreg2 using "regols3",  dta  append

qui: drop h
                         
drop mm                 

 ///  drop variables  h and mm


////////////////////////////////////////////////////////////////////////////////

/*------------------------------------------------------------------------------
                                      table4 excel
------------------------------------------------------------------------------*/									  

cls
clear
use "clean\cleaned" , clear

drop if ypcgr==.


reg ypcgr cogskil6003old ypc60 ed60 
outreg2 using "regols4",  dta  replace

reg ypcgr cogskil6003old ypc60 yr_sch1960 
outreg2 using "regols4",  dta  append

reg ypcgr6000 cogskil6003old rgdpl1960 yr_sch1960 
outreg2 using "regols4",  dta  append



reg growth7019 cogskil6003new y70 ed60 
outreg2 using "regols4",  dta  append

reg growth7019 cogskillow6019new y70 ed60 
outreg2 using "regols4",  dta  append

reg growth7019 cogskillow6019new y70 yr_sch1960 
outreg2 using "regols4",  dta  append




/*-----------------------------------------------------------------------------
                                     step 2
-----------------------------------------------------------------------------*/

/*-----------------------------------------------------------------------------
                                 table 1 doc
------------------------------------------------------------------------------*/

clear
use "clean\cleaned" , clear


reg ypcgr cogskil6003old ed60 ypc60 
outreg2 using regols1.doc,keep(cogskil6003old) ctitle(6003O) replace

reg growth7019 cogskil6019new ed60 y70 
outreg2 using regols1.doc,keep(cogskil6019new) ctitle(7019N) append

reg growth7019 cogskil6019new edavg y70 
outreg2 using regols1.doc,keep(cogskil6019new) ctitle(7019N) append

xi:reg ypcgr cogskil6003old ed60 ypc60 i.reg 
outreg2 using regols1.doc,keep(cogskil6003old) ctitle(6003O) append

xi:reg growth7019 cogskil6019new ed60 y70 i.reg
outreg2 using regols1.doc,keep(cogskil6019new) ctitle(7019N) append

//reg ypcgr cogskil6003old ed60 ypc60 open exprop
//outreg2 using regols1.doc, append

reg ypcgr cogskil6003old ed60 ypc60 open exprop tfr_avg tropical  
outreg2 using regols1.doc,keep(cogskil6003old) ctitle(6003O) append

reg growth7019 cogskil6019new ed60 y70 ecofree0819 , robust
outreg2 using regols1.doc,keep(cogskil6019new) ctitle(7019N) append


reg growth7019 cogskil6019new ed60 y70 ecofree0819 fert6019new tropical 
outreg2 using regols1.doc,keep(cogskil6019new) ctitle(7019N) append


xi:reg growth7019 cogskil6019new ed60 y70 i.reg ecofree0819 
outreg2 using regols1.doc,keep(cogskil6019new) ctitle(7019N) append


reg growth7019 cogskil6019new ed60 y70  IQ 
outreg2 using regols1.doc,keep(cogskil6019new) ctitle(7019N) append


reg growth7019 cogskil6019new ed60 y70 nutrition6013 IQ 
outreg2 using regols1.doc,keep(cogskil6019new) ctitle(7019N) append


reg growth7019 cogskil6019new ed60 y70 nutrition6013 IQ ecofree0819 fert6019new 
outreg2 using regols1.doc,keep(cogskil6019new) ctitle(7019N) append

 

////////////////////////////////////////////////////////////////////////////////


/*------------------------------------------------------------------------------
                               table2,3 doc
------------------------------------------------------------------------------*/

use "clean\cleaned" , clear


drop if ypcgr==.

 // gen median GDP per capita for year 1970
egen mm=median(y70)                             

reg growth7019 cogskillow6019new y70 ed60 
outreg2 using regols2.doc,keep(cogskil6019new) ctitle(7019N) replace

reg growth7019 cogskil6019new y70 ed60 if oecd==1 
outreg2 using regols2.doc,keep(cogskil6019new) ctitle(7019N) append

reg growth7019 cogskil6019new y70 ed60 if oecd==0 
outreg2 using regols2.doc,keep(cogskil6019new) ctitle(7019N) append

reg growth7019 cogskil6019new y70 ed60 if y70>=mm 
outreg2 using regols2.doc,keep(cogskil6019new) ctitle(7019N) append

reg growth7019 cogskil6019new y70 ed60 if y70<mm 
outreg2 using regols2.doc,keep(cogskil6019new) ctitle(7019n) append

reg growth7019 cogskil6019new y70 ed60 if reg~="ASIA" | code=="IND"
outreg2 using regols2.doc,keep(cogskil6019new) ctitle(7019N) append

reg growth7095 cogskil6019new y70 ed60 
outreg2 using regols2.doc,keep(cogskil6019new) ctitle(7095N) append
 
reg growth9519 cogskil6019new y00  yearsch95 
outreg2 using regols2.doc,keep(cogskil6019new) ctitle(9519N) append

// check if reverce causality exist !!
reg growth0019 cogskil6003new y00 yearsch2000  
outreg2 using regols2.doc,keep(cogskil6003new) ctitle(0019N)  append

qui: reg ed60 cogskil6019new if cogskil6019new~=.
qui: predict h, res                                      
qui: sum h, det

reg growth7019 cogskil6019new y70 ed60 if h<-2.366164  | h> 2.029675  
outreg2 using regols2.doc,keep(cogskil6019new) ctitle(7019N) append

reg growth7019 cogskil6019new y70 ed60 if h>-2.366164 & h< 2.029675 
outreg2 using regols2.doc,keep(cogskil6019new) ctitle(7019N) append

qui: drop h





reg growth7019 cogskillow6019new y70 ed60  
outreg2 using regols3.doc,keep(cogskillow6019new) ctitle(7019N) replace

reg growth7019 cogskillow6019new y70 ed60 if oecd==1 
outreg2 using regols3.doc,keep(cogskillow6019new) ctitle(7019N) append

reg growth7019 cogskillow6019new y70 ed60 if oecd==0 
outreg2 using regols3.doc,keep(cogskillow6019new) ctitle(7019N) append

reg growth7019 cogskillow6019new y70 ed60 if y70>mm 
outreg2 using regols3.doc,keep(cogskillow6019new) ctitle(7019N) append

reg growth7019 cogskillow6019new y70 ed60 if y70<mm 
outreg2 using regols3.doc,keep(cogskillow6019new) ctitle(7019N) append

reg growth7019 cogskillow6019new y70 ed60 if reg~="ASIA" | code=="IND" 
outreg2 using regols3.doc,keep(cogskillow6019new) ctitle(7019N) append

reg growth7095 cogskillow6019new y70 ed60 
outreg2 using regols3.doc,keep(cogskillow6019new) ctitle(7095N) append
 
reg growth9519 cogskillow6019new y00  yearsch95 
outreg2 using regols3.doc,keep(cogskillow6019new) ctitle(9519N)append

//reverce causality
reg growth0019 cogskillow6003old y00 yearsch2000 
outreg2 using regols3.doc,keep(cogskillow6003old) ctitle(0019N) append

qui: reg ed60 cogskillow6019new if cogskil6019new~=.
qui: predict h, res
qui: sum h, det

reg growth7019 cogskillow6019new y70 ed60 if h<-2.366164  | h> 2.029675 , robust
outreg2 using regols3.doc,keep(cogskillow6019new) ctitle(7019N) append

reg growth7019 cogskillow6019new y70 ed60 if h>-2.366164 & h< 2.029675 , robust
outreg2 using regols3.doc,keep(cogskillow6019new) ctitle(7019N) append

qui: drop h
                                             
drop mm
  ///  drop variables  h and mm
////////////////////////////////////////////////////////////////////////////////

/*------------------------------------------------------------------------------
                                      table4 doc
------------------------------------------------------------------------------*/

use "clean\cleaned" , clear


drop if ypcgr==.


reg ypcgr cogskil6003old ypc60 ed60 
outreg2 using regols4.doc,keep(cogskillow6003old) ctitle(6003O) replace

reg ypcgr cogskil6003old ypc60 yr_sch1960 
outreg2 using regols4.doc,keep(cogskillow6003old) ctitle(6003O) append

reg ypcgr6000 cogskil6003old rgdpl1960 yr_sch1960 
outreg2 using regols4.doc,keep(cogskillow6003old) ctitle(6003O) append



reg growth7019 cogskil6003new y70 ed60 
outreg2 using regols4.doc,keep(cogskil6003new) ctitle(7019N) append

reg growth7019 cogskillow6019new y70 ed60 
outreg2 using regols4.doc,keep(cogskil6019new) ctitle(7019N) append

reg growth7019 cogskillow6019new y70 yr_sch1960 
outreg2 using regols4.doc,keep(cogskil6019new) ctitle(7019N) append


////////////////////////////////////////////////////////////////////////////////
/*------------------------------------------------------------------------------
                              step3 
------------------------------------------------------------------------------*/
/*------------------------------------------------------------------------------ 
                           table5 first stage excel
						   table6 second stage excel 
-------------------------------------------------------------------------------*/
cls
clear
use "clean\cleaned" , clear



ivregress2 2sls ypcgr  ypc60  (cogskil6003old=ed60), first
est restore first
outreg2 using "reg4",  dta  replace
est restore second
outreg2 using "reg5",  dta  replace


ivregress2 2sls growth7019  y70  (cogskil6019new=ed60), first
est restore first
outreg2 using "reg4",  dta  append
est restore second
outreg2 using "reg5",  dta  append


ivregress2 2sls growth7019  y70 ed60 ( cogskil6019new =centexa), first
est restore first
outreg2 using "reg4",  dta  append
est restore second
outreg2 using "reg5",  dta  append





ivregress2 2sls ypcgr ypc60 ( cogskil6003old =centexa ed60), first
est restore first
outreg2 using "reg4",  dta  append
est restore second
outreg2 using "reg5",  dta  append




ivregress2 2sls growth7019 y70 (cogskil6019new=centexa ed60), first
est restore first
outreg2 using "reg4",  dta  append
est restore second
outreg2 using "reg5",  dta  append





ivregress2 2sls growth7019 y70 (cogskil6019new=privenr85 ed60), first
est restore first
outreg2 using "reg4",  dta  append
est restore second
outreg2 using "reg5",  dta  append



ivregress2 2sls growth7019 y70 exp (cogskil6019new=privenr85 ed60), first
est restore first
outreg2 using "reg4",  dta  append
est restore second
outreg2 using "reg5",  dta  append



ivregress2 2sls ypcgr (tmems1 = cath1900 ed60) cath70 ypc60  if cogskil6003old~=., first
est restore first
outreg2 using "reg4",  dta  append
est restore second
outreg2 using "reg5",  dta  append



ivregress2 2sls growth7019 (cogskil6019new = cath1900 ed60) cath70 y70 , first
est restore first
outreg2 using "reg4",  dta  append
est restore second
outreg2 using "reg5",  dta  append



ivregress2 2sls growth7019 y70 (cogskil6019new=decorgcen98 ed60), first
est restore first
outreg2 using "reg4",  dta  append
est restore second
outreg2 using "reg5",  dta  append


ivreg2 growth7019 y70  (cogskil6019new=ejbar ed60 ), first
est restore first
outreg2 using "reg4", dta append
est restore second
outreg2 using "reg5",  dta  append


ivreg2 growth0019 y00 (cogskil9519new=ejbar yearsch2000) , first
est restore first
outreg2 using "reg4", dta append
est restore second
outreg2 using "reg5",  dta  append

/*------------------------------------------------------------------------------
all dta files append and then export to excel 
tables are show resepectively in excel "result" 
------------------------------------------------------------------------------*/
use regols1_dta , clear
append using regols2_dta
append using regols3_dta 
append using regols4_dta 
append using reg5_dta 
append using reg4_dta 

export excel using "result.xlsx" , sheet("regression", replace) cell("A4")

////////////////////////////////////////////////////////////////////////////////

/*------------------------------------------------------------------------------
                              step4
------------------------------------------------------------------------------*/
/*------------------------------------------------------------------------------ 
                           table5 first stage doc
						   table6 second stage doc
-------------------------------------------------------------------------------*/


/*------------------------------------------------------------------------------

      tests|   1) Sanderson-Windmeijer multivariate F test of excluded instruments for check if instruments weak or not
	       |        H0: instruments are week
		   |   2) Sargan statistic: overidentification tests
		   |        H0: instruments are credible
           |   3) Wu-Hausman F test: 
           |        H0: Regressor is exogenous


------------------------------------------------------------------------------*/
cls
clear
use "clean\cleaned" , clear


ivreg2 ypcgr  ypc60  (cogskil6003old=ed60), first
ivendog
ivregress2 2sls ypcgr  ypc60  (cogskil6003old=ed60), first
est restore first
outreg2 using reg2iv.doc, cttop(first) ctitle(6003o) keep(ed60 ) replace 
est restore second
estat firststage , forcenonrobust
local fstat `r(mineig)'

estat endogenous
local xdurbin `r(durbin)'
local p_durbin `r(p_durbin)'


outreg2 using reg1iv.doc, cttop(second) ctitle(growth-old) addstat(IV F-stat, `fstat' ,durbin-wu-hausman ,`xdurbin', Durbin pval, `p_durbin' ) keep (cogskil6003old) replace


ivregress2 2sls growth7019  y70  (cogskil6019new=ed60), first
est restore first
outreg2 using reg2iv.doc, cttop(first) ctitle(6019n) keep(ed60) append
est restore second
estat firststage , forcenonrobust
local fstat `r(mineig)'

estat endogenous
local xdurbin `r(durbin)'
local p_durbin `r(p_durbin)'



outreg2 using reg1iv.doc, cttop(second) ctitle(growth-new) addstat(IV F-stat, `fstat' ,durbin-wu-hausman ,`xdurbin', Durbin pval, `p_durbin' ) keep(cogskil6019new) append



ivregress2 2sls growth7019  y70 ed60 ( cogskil6019new =centexa), first
est restore first
outreg2 using reg2iv.doc, cttop(first) ctitle(6019n) keep(centexa) append
est restore second
estat firststage , forcenonrobust
local fstat `r(mineig)'

estat endogenous
local xdurbin `r(durbin)'
local p_durbin `r(p_durbin)'


outreg2 using reg1iv.doc, cttop(second) ctitle(growth-new) addstat(IV F-stat, `fstat' ,durbin-wu-hausman ,`xdurbin', Durbin pval, `p_durbin' ) keep(cogskil6019new) append




ivregress2 2sls ypcgr ypc60 ( cogskil6003old =centexa ed60), first
est restore first
outreg2 using reg2iv.doc, cttop(first) ctitle(6003o) keep(centexa ed60) append
est restore second
estat firststage , forcenonrobust
local fstat `r(mineig)'

estat endogenous
local xdurbin `r(durbin)'
local p_durbin `r(p_durbin)'

estat overid
local sargan `r(sargan)'
local p_sargan `r(p_sargan)'


outreg2 using reg1iv.doc, cttop(second) ctitle(growth-old) addstat(IV F-stat, `fstat' ,durbin-wu-hausman ,`xdurbin', Durbin pval, `p_durbin' , sargant-test ,`sargan' , p-value ,`p_sargan') keep(cogskil6003old) append






ivregress2 2sls growth7019 y70 (cogskil6019new=centexa ed60), first
est restore first
outreg2 using reg2iv.doc, cttop(first) ctitle(6019n) keep(centexa ed60) append
est restore second
estat firststage , forcenonrobust
local fstat `r(mineig)'
//local pfstat `r(p_mineig)'
estat endogenous
local xdurbin `r(durbin)'
local p_durbin `r(p_durbin)'

estat overid
local sargan `r(sargan)'
local p_sargan `r(p_sargan)'


outreg2 using reg1iv.doc, cttop(second) ctitle(growth-new) addstat(IV F-stat, `fstat' ,durbin-wu-hausman ,`xdurbin', Durbin pval, `p_durbin' , sargant-test ,`sargan' , p-value ,`p_sargan') keep(cogskil6019new) append




ivregress2 2sls growth7019 y70 (cogskil6019new=privenr85 ed60), first
est restore first
outreg2 using reg2iv.doc, cttop(first) ctitle(6019n) keep(privenr85 ed60) append
est restore second
estat firststage , forcenonrobust
local fstat `r(mineig)'

estat endogenous
local xdurbin `r(durbin)'
local p_durbin `r(p_durbin)'

estat overid
local sargan `r(sargan)'
local p_sargan `r(p_sargan)'


outreg2 using reg1iv.doc, cttop(second) ctitle(growth-new) addstat(IV F-stat, `fstat' ,durbin-wu-hausman ,`xdurbin', Durbin pval, `p_durbin' , sargant-test ,`sargan' , p-value ,`p_sargan') keep(cogskil6019new) append


ivregress2 2sls growth7019 y70 exp (cogskil6019new=privenr85 ed60), first
est restore first
outreg2 using reg2iv.doc, cttop(first) ctitle(6019n) keep(privenr85 ed60) append
est restore second
estat firststage , forcenonrobust
local fstat `r(mineig)'

estat endogenous
local xdurbin `r(durbin)'
local p_durbin `r(p_durbin)'

estat overid
local sargan `r(sargan)'
local p_sargan `r(p_sargan)'


outreg2 using reg1iv.doc, cttop(second) ctitle(growth-new) addstat(IV F-stat, `fstat' ,durbin-wu-hausman ,`xdurbin', Durbin pval, `p_durbin' , sargant-test ,`sargan' , p-value ,`p_sargan') keep(cogskil6019new) append



ivregress2 2sls ypcgr (tmems1 = cath1900 ed60) cath70 ypc60  if cogskil6003old~=., first
est restore first
outreg2 using reg2iv.doc, cttop(first) ctitle(6003o) keep(cath1900 cath70 ed60) append
est restore second
estat firststage , forcenonrobust
local fstat `r(mineig)'

estat endogenous
local xdurbin `r(durbin)'
local p_durbin `r(p_durbin)'

estat overid
local sargan `r(sargan)'
local p_sargan `r(p_sargan)'


outreg2 using reg1iv.doc, cttop(second) ctitle(growth-old) addstat(IV F-stat, `fstat' ,durbin-wu-hausman ,`xdurbin', Durbin pval, `p_durbin' , sargant-test ,`sargan' , p-value ,`p_sargan')  keep(tmems1 cath70 ) append


ivregress2 2sls growth7019 (cogskil6019new = cath1900 ed60) cath70 y70 , first
est restore first
outreg2 using reg2iv.doc, cttop(first) ctitle(6019n) keep(cath1900 cath70 ed60) append
est restore second
estat firststage , forcenonrobust
local fstat `r(mineig)'

estat endogenous
local xdurbin `r(durbin)'
local p_durbin `r(p_durbin)'

estat overid
local sargan `r(sargan)'
local p_sargan `r(p_sargan)'


outreg2 using reg1iv.doc, cttop(second) ctitle(growth-new) addstat(IV F-stat, `fstat' ,durbin-wu-hausman ,`xdurbin', Durbin pval, `p_durbin' , sargant-test ,`sargan' , p-value ,`p_sargan') keep(cogskil6019new cath70 )  append



ivregress2 2sls growth7019 y70 (cogskil6019new=decorgcen98 ed60), first
est restore first
outreg2 using reg2iv.doc, cttop(first) ctitle(6019n) keep(decorgcen98 ed60) append
est restore second
estat firststage , forcenonrobust
local fstat `r(mineig)'

estat endogenous
local xdurbin `r(durbin)'
local p_durbin `r(p_durbin)'

estat overid
local sargan `r(sargan)'
local p_sargan `r(p_sargan)'


outreg2 using reg1iv.doc, cttop(second) ctitle(growth-new) addstat(IV F-stat, `fstat' ,durbin-wu-hausman ,`xdurbin', Durbin pval, `p_durbin' , sargant-test ,`sargan' , p-value ,`p_sargan') keep(cogskil6019new) append



ivreg2 growth7019 y70  (cogskil6019new=ejbar ed60 ), first
est restore first
outreg2 using reg2iv.doc, cttop(first) ctitle(6019n) keep(ejbar ed60) append
est restore second
estat firststage , forcenonrobust
local fstat `r(mineig)'

estat endogenous
local xdurbin `r(durbin)'
local p_durbin `r(p_durbin)'

estat overid
local sargan `r(sargan)'
local p_sargan `r(p_sargan)'


outreg2 using reg1iv.doc, cttop(second) ctitle(growth-new) addstat(IV F-stat, `fstat' ,durbin-wu-hausman ,`xdurbin', Durbin pval, `p_durbin' , sargant-test ,`sargan' , p-value ,`p_sargan') keep(cogskil6019new) append


ivreg2 growth0019 y00 (cogskil9519new=ejbar yearsch2000) , first
est restore first
outreg2 using reg2iv.doc, cttop(first) ctitle(9519n) keep(ejbar yearsch2000) append
est restore second
estat firststage , forcenonrobust
local fstat `r(mineig)'

estat endogenous
local xdurbin `r(durbin)'
local p_durbin `r(p_durbin)'

estat overid
local sargan `r(sargan)'
local p_sargan `r(p_sargan)'


outreg2 using reg1iv.doc, cttop(second) ctitle(growth-new-0019) addstat(IV F-stat, `fstat' ,durbin-wu-hausman ,`xdurbin', Durbin pval, `p_durbin' , sargant-test ,`sargan' , p-value ,`p_sargan') keep(cogskil9519new) append 



putexcel set "result" ,modify sheet("regression" )
putexcel A1= "This Sheet Contains All Of The Regressions For OLS and IV" ,font(bold,14,black)
putexcel A3= "Table 1 : OLS regression for controlling effective variables" , font(noilatic,14,black)
