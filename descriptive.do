


	 /*--------------------------------------------------------------------------
			Master.do
				|
				|______ Descriptive.do
				
			Extracting Descriptive Stats
			
			Steps for DEscription:				
				step  1  |  Testing For Equality Of SD Of OECD Contries
			*   step  2  |  Graph For Stable SD  OSG Countries vs All Contries
				step  3  |  Graph For Stable Trens NAEP Scores Over Time
				
				step  4  |  Kdensity Graph For Normal Distribution Of PISA2000
				step  5  |  Kdensity Graph For Distribution of Growth For Contries
				step  6  |  Summerize Of All Variables
				step  7  |  Export All Summaries To Excel
				step  8  |  Graph For Test Score Old Over Real GDP Per Capita 1960
			    step  9  |  Graph For Conditional Growth Over Education
			
	--------------------------------------------------------------------------*/


clear 



********************************************************************************
		                    **     Step 1   	**
					
********************************************************************************


use "cleanside\I074" , clear
merge 1:1 code using "cleanside\I078" , nogen
merge 1:1 code using "cleanside\I114" , nogen
merge 1:1 code using "cleanside\I118" , nogen
merge 1:1 code using "cleanside\I154" , nogen
merge 1:1 code using "cleanside\I158" , nogen
merge 1:1 code using "cleanside\I194" , nogen
merge 1:1 code using "cleanside\I198" , nogen

***********************************************
***********************************************
//TEST SCORES DESCRIPTIONS

***********************************************
// Testing if the SD of SOG countries are equal
asdoc sdtest scoreOSG074math=scoreOSG114math , save(descriptive.doc) title(equality SDtests for grade4 for OSG countries 2007,2011)  replace
asdoc sdtest scoreOSG074math=scoreOSG154math , save(descriptive.doc) title(equality SDtests for grade4 for OSG countries 2007,2015)  rowappend
asdoc sdtest scoreOSG074math=scoreOSG194math , save(descriptive.doc) title(equality SDtests for grade4 for OSG countries 2007,2019)  rowappend
asdoc sdtest scoreOSG114math=scoreOSG154math , save(descriptive.doc) title(equality SDtests for grade4 for OSG countries 2011,2015)  rowappend
asdoc sdtest scoreOSG114math=scoreOSG194math , save(descriptive.doc) title(equality SDtests for grade4 for OSG countries 2011,2019)  rowappend
asdoc sdtest scoreOSG154math=scoreOSG194math , save(descriptive.doc) title(equality SDtests for grade4 for OSG countries 2015,2019)  rowappend


asdoc sdtest scoreOSG078math=scoreOSG118math , save(descriptive.doc) title(equality SDtests for grade8 for OSG countries 2007,2011)  rowappend
asdoc sdtest scoreOSG078math=scoreOSG158math , save(descriptive.doc) title(equality SDtests for grade8 for OSG countries 2007,2015)  rowappend
asdoc sdtest scoreOSG078math=scoreOSG198math , save(descriptive.doc) title(equality SDtests for grade8 for OSG countries 2007,2019)  rowappend
asdoc sdtest scoreOSG118math=scoreOSG158math , save(descriptive.doc) title(equality SDtests for grade8 for OSG countries 2011,2015)  rowappend
asdoc sdtest scoreOSG118math=scoreOSG198math , save(descriptive.doc) title(equality SDtests for grade8 for OSG countries 2011,2019)  rowappend
asdoc sdtest scoreOSG158math=scoreOSG198math , save(descriptive.doc) title(equality SDtests for grade8 for OSG countries 2015,2019)  rowappend


//Testing if the SD of countries are equal

asdoc sdtest TIMSS078meanmath=TIMSS118meanmath ,  save(descriptive.doc) title(equality SDtests for grade8 for all countries 2007,2011) rowappend
asdoc sdtest TIMSS078meanmath=TIMSS158meanmath ,  save(descriptive.doc) title(equality SDtests for grade8 for all countries 2007,2015) rowappend
asdoc sdtest TIMSS078meanmath=TIMSS198meanmath ,  save(descriptive.doc) title(equality SDtests for grade8 for all countries 2007,2019) rowappend
asdoc sdtest TIMSS118meanmath=TIMSS158meanmath ,  save(descriptive.doc) title(equality SDtests for grade8 for all countries 2011,2015) rowappend
asdoc sdtest TIMSS118meanmath=TIMSS198meanmath ,  save(descriptive.doc) title(equality SDtests for grade8 for all countries 2011,2019) rowappend
asdoc sdtest TIMSS158meanmath=TIMSS198meanmath ,  save(descriptive.doc) title(equality SDtests for grade8 for all countries 2015,2019) rowappend

asdoc sdtest TIMSS074meanmath=TIMSS114meanmath ,  save(descriptive.doc) title(equality SDtests for grade4 for all countries 2007,2011) rowappend
asdoc sdtest TIMSS074meanmath=TIMSS154meanmath ,  save(descriptive.doc) title(equality SDtests for grade4 for all countries 2007,2015) rowappend
asdoc sdtest TIMSS074meanmath=TIMSS194meanmath ,  save(descriptive.doc) title(equality SDtests for grade4 for all countries 2007,2019) rowappend
asdoc sdtest TIMSS114meanmath=TIMSS154meanmath ,  save(descriptive.doc) title(equality SDtests for grade4 for all countries 2011,2015) rowappend
asdoc sdtest TIMSS114meanmath=TIMSS194meanmath ,  save(descriptive.doc) title(equality SDtests for grade4 for all countries 2011,2019) rowappend
asdoc sdtest TIMSS154meanmath=TIMSS194meanmath ,  save(descriptive.doc) title(equality SDtests for grade4 for all countries 2015,2019) rowappend






putexcel set "result" ,sheet("Notes") replace
putexcel A1= "This Sheet Contains Summary Notes" , font(bold,12,black)
putexcel A2= "This project Contains Data From The main Article And Added Data" , font(bold,12,black)
putexcel A3= "The Added Data Have been transformed To The Index Of Article" , font(bold,12,black)
putexcel A4= "The Data Of COmmunist Countris And Small Countries Have Been Omitted" , font(bold,12,black)
putexcel A5= "The Data For Growth Updated To The New Version Of Source" , font(bold,12,black)
putexcel A6= "The Results Are Indicated In Standard Deviation Of PISA 2000 Exam " , font(bold,12,black)
putexcel A7= "The Procedure Contains OLS estimation And Insttrumental Variable Estimations" , font(bold,12,black)
putexcel A8= "New Things Added To Article Are: new data,new instrumental variables and controls in OLS" , font(bold,12,black)





********************************************************************************
		                    **     Step 2   	**
					
********************************************************************************


****************************************
// TREND OF OSG SD OVER TIME
use "recentexams\SDOSGtrendexcel" , clear
destring sdOSGgrade4 sdOSGgrade8 sdgrade4 sdgrade8, replace force
label var sdOSGgrade4 "SD trend of OSG countries grade 4 "
label var sdOSGgrade8 " SD trend of OSG countries grade 8"
label var sdgrade4 "SD trend of countries grade 4"
label var sdgrade8 "SD trend of countries grade 8"

putexcel set "result", modify sheet("descriptive")
twoway (line sdOSGgrade4 year) (line sdOSGgrade8 year) (line sdgrade4 year) (line sdgrade8 year), ytitle(Standard deviation between countries) ytitle(, color(red)) yscale(range(0 120)) xtitle(year) xtitle(, color(dkgreen)) title(Trend of standard deviation for OSG and nonOSG countries, size(medsmall) color(green)) legend(nocolfirst stack) name(OSGtrend,replace)
graph export "Trend in OSG scores.png" , replace
putexcel (B75) = image(Trend in OSG scores) 



********************************************************************************
		                    **     Step 3   	**
					
********************************************************************************


*******************************************
//TREND OF NAEP OVER TIME

use "recentexams\TrendNAEP" ,replace


putexcel set "result", modify sheet("descriptive") 
twoway (line NAEPgrade4math year) (line NAEPgrade8math year), ytitle(scores of US students in NAEP) ytitle(, color(green)) yscale(range(200 320)) xtitle(year) xtitle(, color(green)) title(Trend of NAEP scores over time gor grade 4 and 8, color(red)) legend(on) name(NAEPtren, replace)
graph export "NAEPTrend.png" ,replace
putexcel (O75) = image(NAEPTrend) 



********************************************************************************
		                    **     Step 4   	**
					
********************************************************************************


********************************************
//KDENSITY FOR NORMAL DISTRIBUTION OF PISA2000


use "cleanside\I074" , clear
merge 1:1 code using "cleanside\I078" , nogen
merge 1:1 code using "cleanside\I114" , nogen
merge 1:1 code using "cleanside\I118" , nogen
merge 1:1 code using "cleanside\I154" , nogen
merge 1:1 code using "cleanside\I158" , nogen
merge 1:1 code using "cleanside\I194" , nogen
merge 1:1 code using "cleanside\I198" , nogen
merge 1:1 code using "cleanside\finallabelednew", nogen

putexcel set "result", modify sheet("descriptive") 
kdensity PISA2000mean if oecd ==1,  ytitle(Density) ytitle(, color(emerald)) xtitle(, color(purple)) title(Normal distribution of PISA2000 math, color(red)) name(kdPISA, replace) yscale(range(0 .04))
graph export "Normal distribution of PISA2000 math.png" , replace
putexcel (AA75) = image(Normal distribution of PISA2000 math) 

asdoc swilk PISA2000mean , title(swilk test for Normality of PISA2000)
asdoc sfrancia PISA2000mean , title(sfrancia test for Normality of PISA2000)




********************************************************************************
		                    **     Step 5   	**
					
********************************************************************************


//KDENSITY OF GROWTH FOR PARTICIPATED COUNTRIES AND ALL COUNTRIES

use "growth\growth7019" , clear 
rename growth7019 growthallcountries7019
label var growthallcountries7019 "Growth rate for all countrie 1970-2019 based on PWT10"
merge 1:1 code  using  "clean\cleaned" , nogen
gen como=0 if code=="DEU" | code=="MAC" | code=="POL" | code=="VNM" | code=="HUN" | code=="BGR" | code=="COD" | code=="" | code=="AGO" | code=="KHM" | code=="ALB"
replace como=1 if como==.
drop if como==0
sdtest growth7019=growthallcountries7019

putexcel set "result", modify sheet("descriptive") 
kdensity growth7019 ,addplot(kdensity growthallcountries7019) title(Comparing Growth Dist for Participated And All Countries , color(red)) name(kdgrowth,replace) xtitle(,color(green))
graph export "Comparing Growth Dist for Participated And All Countries.png",replace
putexcel (AN75) = image(Comparing Growth Dist for Participated And All Countries.png) 




********************************************************************************
		                    **     Step 6   	**
					
********************************************************************************


//comparing mean and SD of test score before and after ommiting Peru

use "clean\cleaned" , replace

asdoc sum cogskil6003old cogskil6003new ,fullname save(descriptive.doc) title(Cmparing The Effect Of Omitting Peru) replace

//SUM FOR TEST SCORE

asdoc sum cogskil6003old outcogskil6003old cogskillow6003old cogskil9503old cogskillow9503old cogskil6095old cogskilmath6003old cogskilsci6003 cogskilread6003 cogskil0719new cogskil6019new cogskil6003new cogskil9519new cogskillow6019new cogskillow0719new cogskillow9519new tmems1, fullname save(descriptive.doc) title(Description Of Test Scores)


*****************************************************
//DESCRIPTION FOR ALL VARIABLES
asdoc describe  , format save(descriptive) title(All Variables Description) append



*****************************************************
//DESCRIPTION FOR EDUCATION
asdoc sum ed60 ed80 edavg yr_sch1960 yr_sch1980 yearsch95 yearsch2000 , save(descriptive) title(Description of Education) append


*****************************************************
//DESCRIPTION FOR OPENNESS

asdoc tabstat open ,fullname stat(count sum mean min p25 p50 p75 max) save(descriptive) excel title(Describing variable Open) append


*****************************************************
//DESCRIPTION FOR PROPERTY RIGHT
asdoc sum exprop , fullname save(descriptive) title(Describing variable property right)append



*****************************************************
//DESCRIPTION FOR EXTERNAL EXIT EXAM
asdoc sum centexa , fullname save(descriptive) title(Describing variable external exit exam)append


 
*****************************************************
//DESCRIPTION FOR CENTRAL DECISION MAKING
asdoc sum decorgcen98 , fullname save(descriptive) title(Describing variable Central Decision Making) append




*****************************************************
//DESCRIPTION FOR NUTRITION
asdoc sum nutrition0013 nutrition6013 nutrition6003 , fullname save(descriptive) title(Describing variable Nutrition) append



*****************************************************
//DESCRIPTION FOR EXPENDITURE PER STUDENT  
asdoc sum exp exp_primary  exp_scondary exp_tersiary , fullname save(descriptive) title(Describing variable Expenditure per student) append



****************************************************
//DESCRIPTION FOR FERTILITY RATE

asdoc sum tfr_avg fert6019new fert0319new fert9519new fert6003new , fullname save(descriptive) title(Describing variable Fertility rate) append


****************************************************
//DESCRIPTION FOR TROPICAL

asdoc sum tropical , fullname save(descriptive) title(Describing variable Fertility rate) append


****************************************************
//DESCRIPTION FOR PRIVATE SHARE OF SCHOOLS 
asdoc sum privenr85 , fullname save(descriptive) title(Describing variable Private Schools Share) append


****************************************************
//DESCRIPTION FOR CATHOLIC SHARE OF PEOPLE
asdoc sum cath1900 cath70 , fullname save(descriptive)  title(Describing variable Share Of Catholic People) append


****************************************************
//DESCRIPTION FOR GROWTH AND REAL GDP PER CAPITA
asdoc sum ypcgr ypcgr6080 ypcgr8000 ypcgr6000 ypcgr6007 ypcgr6009 ypcgr8507 growth7019 growth0019 growth9519 growth7095 ypc60 lnypc60 ypc80 y70 y00 y19 y95, fullname save(descriptive)  title(Describing variable Latin America Scores) append


//DESCRIPTION FOR COMPULSARY YEARS OF EDUCATION and economic freedom and IQ

asdoc sum ejbar ecofree0819 IQ, fullname save(descriptive)  title(Describing variable Average Compulsary Education ) append




//PUTTING ALL THE VARIABLE IN EXCEL
//tabstat2excel cogskil6003old outcogskil6003old cogskillow6003old cogskil9503old cogskillow9503old cogskil6095old cogskilmath6003old cogskilsci6003 cogskilread6003 cogskil0719new cogskil6019new cogskil6003new cogskil9519new cogskillow6019new cogskillow0719new cogskillow9519new tmems1 ypcgr ypcgr6080 ypcgr8000 ypcgr6000 ypcgr6007 ypcgr6009 ypcgr8507 growth7019 growth0019 growth9519 growth7095 ypc60 lnypc60 ypc80 y00 y95 y70 y19 ed60 edavg ed80 yr_sch1960 yr_sch1980 yearsch95 yearsch2000  open exprop tfr_avg tropical oecd centexa privenr85 cath1900 cath70 decorgcen98 IQ ecofree0819 exp_primary exp_scondary exp_tersiary exp nutrition0013 nutrition6013 nutrition6003 fert6019new fert0319new fert9519new fert6003new ejbar, filename("label")


********************************************************************************
		                    **     Step 7   	**
					
********************************************************************************


// Exporting All Summaries To Excel
tabstat cogskil6003old outcogskil6003old cogskillow6003old cogskil9503old cogskillow9503old cogskil6095old cogskilmath6003old cogskilsci6003 cogskilread6003 cogskil0719new cogskil6019new cogskil6003new cogskil9519new cogskillow6019new cogskillow0719new cogskillow9519new tmems1 ypcgr ypcgr6080 ypcgr8000 ypcgr6000 ypcgr6007 ypcgr6009 ypcgr8507 growth7019 growth0019 growth9519 growth7095 ypc60 lnypc60 ypc80 y00 y95 y70 y19 ed60 edavg ed80 yr_sch1960 yr_sch1980 yearsch95 yearsch2000  open exprop tfr_avg tropical oecd centexa privenr85 cath1900 cath70 decorgcen98 IQ ecofree0819 exp_primary exp_scondary exp_tersiary exp nutrition0013 nutrition6013 nutrition6003 fert6019new fert0319new fert9519new fert6003new ejbar, stat(mean sd min p25 median p75 max) save
return list
matrix list r(StatTotal)
putexcel set "result", modify sheet("descriptive") 
putexcel A3 = matrix(r(StatTotal)'), names colwise



//graph twoway (scatter ed80 ypc60  ,  msymbol(x)) (lfit ed80  ypc60 ), name(g3,replace)
//graph twoway (scatter ypc80 ed60 ,  msymbol(x)) (lfit ypc80  ed60 ), title(" gdp 80 over year of schoolingc60",color(green)) ytitle(GDP per capita 1980) xtitle(school attainment in 1960) name(g1,replace)



********************************************************************************
		                    **     Step 8   	**
					
********************************************************************************


//Graph For Test Score Old Over Real GDP Per Capita 1960

putexcel set "result", modify sheet("descriptive") 
twoway (scatter cogskil6003old ypc60) (lfit cogskil6003old  ypc60 ), ytitle(Average Test Score 1960-2003) ytitle(, color(green)) xtitle(Real GDP Per Capita 1960) xtitle(, color(orange)) title(Test Score 1960-2003 vs Real Gdp Per Capita 1960, size(small) color(red)) legend(stack size(small)) name(testGDP,replace)
graph export "Test Score 1960-2003 vs Real Gdp Per Capita 1960.png",replace
putexcel (CB75) = image(Test Score 1960-2003 vs Real Gdp Per Capita 1960) 


********************************************************************************
		                    **     Step 9   	**
					
********************************************************************************

//Graph For Conditional Growth Over Education

preserve
collapse ypcgr growth7019 ypc60 ed60 cogskil6003old cogskil6019new if ~missing(cogskil6019new), by(reg)
replace cogskil6019new = cogskil6019new*100
replace cogskil6003old = cogskil6003old*100
reg ypcgr cogskil6003old ypc60

putexcel set "result", modify sheet("descriptive") 
avplot cogskil6003old, mlabel(reg) msymbol(none) mlabpos(0) xtitle(Conditional test score) ytitle(Conditional growth)  xscale(r(-75,75)) xlabel(-50(50)50) title(Growth Rate vs Test Score 1960-2003 Conditional On Real GDP Per Capita  1960 ,size(small) color(green)) name(oldcondi,replace)
graph export "Growth Rate vs Test Score 1960-2003 Conditional On Real GDP Per Capita  1960.png",replace
putexcel (BA75) = image(Growth Rate vs Test Score 1960-2003 Conditional On Real GDP Per Capita  1960) 



reg growth7019 cogskil6019new ypc60

putexcel set "result", modify sheet("descriptive") 
avplot cogskil6019new, mlabel(reg) msymbol(none) mlabpos(0) xtitle(Conditional test score) yscale(r(-2,2)) ytitle(Conditional growth)  xscale(r(-75,75)) xlabel(-50(50)50)title(Growth Rate 1970-2019 vs Test Score 1960-2019 Conditional On Real GDP Per Capita 1960 ,size(small) color(green)) name(newcondi,replace)
graph export "Growth Rate 1970-2019 vs Test Score 1960-2019 Conditional On Real GDP Per Capita 1960.png",replace
putexcel (BN75) = image(Growth Rate 1970-2019 vs Test Score 1960-2019 Conditional On Real GDP Per Capita 1960) 



restore


putexcel set "result" , modify sheet("descriptive")
putexcel A1="This Sheet Contains All The Summary Statistics And Figures And Tests" , font(bold,14,black)
putexcel A2= "Table1: Summaries Of All Variables" , font(noilatic,12,black)
putexcel A73= "Figures Are shown in this section" , font(noilatic,12,black)