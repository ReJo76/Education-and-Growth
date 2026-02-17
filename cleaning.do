********************************************************************************
********************************************************************************
/*--------------------------------------------------------------------------
			Master.do
				|
				|______ Cleaning.do
			
			Steps for Data Cleaning:
			
				step  1  |  Import OSG From Excel File And Generate Mean and SD  
			    step  2  |  Import PISA2000 And Generate SD
				step  3  |  Import New TIMSS Exams and Generate The Index
				step  4  |  Merge New Created Indexes
				step  5  |  Import Number Of students For Old Exams
				
				step  6  |  Merge New Data To Number Of Students 
				step  7  |  Calculate Number Of Students And Mean For Intervals
				step  8  |  Merge Old Data To Make The Combined Datasets
				step  9  |  Merge Data For New Variables Added To The Model
				
			
	--------------------------------------------------------------------------*/
********************************************************************************
********************************************************************************


clear



********************************************************************************
                                ** step  1 **

********************************************************************************



//OSG 2007 grade4

use "recentexams\OSG074mathexcel" , clear


egen SDSOG074=sd(meanSOG074math)
egen meanSOG074=mean(meanSOG074math)
rename meanSOG074math scoreOSG074math
label var scoreOSG074math "mean of student scores for each OSG country 2007 grade 4"
label var SDSOG074math "standard deviation of student scores for each OSG country 2007 grade 4"
label var numstuSOG074math "number of students in OSG countries 2007 grade 4"
label var SDSOG074 "standard deviation of OSG countries in 2007 grade 4"
label var meanSOG074 "mean of OSG countries in 2007 grade 4"

save "cleanside\SOG074" , replace

//OSG 2007 grade8

use "recentexams\OSG078mathexcel" , clear


egen SDSOG078=sd(meanSOG078math)
egen meanSOG078=mean(meanSOG078math)
rename meanSOG078math scoreOSG078math
label var scoreOSG078math "mean of student scores for each OSG country 2007 grade 8"
label var SDSOG078math "standard deviation of student scores for each OSG country 2007 grade 8"
label var SDSOG078 "standard deviation of OSG countries in 2007 grade 8"
label var meanSOG078 "mean of OSG countries in 2007 grade 8"


save "cleanside\SOG078" , replace

//OSG 2011 grade4
use "recentexams\OSG114mathexcel" , clear

egen SDSOG114=sd(meanSOG114math)
egen meanSOG114=mean(meanSOG114math)
rename meanSOG114math scoreOSG114math
label var scoreOSG114math "mean of student scores for each OSG country 2011 grade 4"
label var SDSOG114math "standard deviation of student scores for each OSG country 2011 grade 4"
labe var numstuSOG114math "number of students OSG countries 2011 grade 4"
label var SDSOG114 "standard deviation of OSG countries in 2011 grade 4"
label var meanSOG114 "mean of OSG countries in 2011 grade 4"

save "cleanside\SOG114" , replace

//OSG 2011 grade8
use "recentexams\OSG118mathexcel" ,clear

egen SDSOG118=sd(meanSOG118math)
egen meanSOG118=mean(meanSOG118math)
rename meanSOG118math scoreOSG118math
label var scoreOSG118math "mean of student scores for each OSG country 2011 grade 8"
label var SDSOG118math "standard deviation of student scores for each OSG country 2011 grade 8"
labe var numstuSOG118math "number of students OSG countries 2011 grade 8"
label var SDSOG118 "standard deviation of OSG countries in 2011 grade 8"
label var meanSOG118 "mean of OSG countries in 2011 grade 8"


save "cleanside\SOG118" , replace

//OSG 2015 grade4
use "recentexams\OSG154mathexcel" , clear

egen SDSOG154=sd(meanSOG154math)
egen meanSOG154=mean(meanSOG154math)
rename meanSOG154math scoreOSG154math
label var scoreOSG154math "mean of student scores for each OSG country 2015 grade 4"
label var SDSOG154math "standard deviation of student scores for each OSG country 2015 grade 4"
labe var numstuSOG154math "number of students OSG countries 2015 grade 4"
label var SDSOG154 "standard deviation of OSG countries in 2015 grade 4"
label var meanSOG154 "mean of OSG countries in 2015 grade 4"

save "cleanside\SOG154" , replace


//OSG 2015 grade8
use "recentexams\OSG158mathexcel" , clear

egen SDSOG158=sd(meanSOG158math)
egen meanSOG158=mean(meanSOG158math)
rename meanSOG158math scoreOSG158math
label var scoreOSG158math "mean of student scores for each OSG country 2015 grade 8"
label var SDSOG158math "standard deviation of student scores for each OSG country 2015 grade 8"
labe var numstuSOG158math "number of students OSG countries 2015 grade 8"
label var SDSOG158 "standard deviation of OSG countries in 2015 grade 8"
label var meanSOG158 "mean of OSG countries in 2015 grade 8"


save "cleanside\SOG158" , replace


//OSG 2019 grade4
use "recentexams\OSG194mathexcel" , clear

egen SDSOG194=sd(meanSOG194math)
egen meanSOG194=mean(meanSOG194math)
rename meanSOG194math scoreOSG194math
label var scoreOSG194math "mean of student scores for each OSG country 2019 grade 4"
label var SDSOG194math "standard deviation of student scores for each OSG country 2019 grade 4"
labe var numstuSOG194math "number of students OSG countries 2019 grade 4"
label var SDSOG194 "standard deviation of OSG countries in 2019 grade 4"
label var meanSOG194 "mean of OSG countries in 2019 grade 4"

save "cleanside\SOG194" , replace

//OSG 2019 grade8
use "recentexams\OSG198mathexcel" , clear

egen SDSOG198=sd(meanSOG198math)
egen meanSOG198=mean(meanSOG198math)
rename meanSOG198math scoreOSG198math
label var scoreOSG198math "mean of student scores for each OSG country 2019 grade 8"
label var SDSOG198math "standard deviation of student scores for each OSG country 2019 grade 8"
labe var numstuSOG198math "number of students OSG countries 2019 grade 8"
label var SDSOG198 "standard deviation of OSG countries in 2019 grade 8"
label var meanSOG198 "mean of OSG countries in 2019 grade 8"


save "cleanside\SOG198" , replace


********************************************************************************
                                ** step  2 **

********************************************************************************


//PISA2000 OSG
use "recentexams\PISA2000OSGexcel" , clear

egen SDPISA00=sd(PISA2000mean)
label var PISA2000mean "scores of OSG students in PISA 2000 in math"
label var PISA2000sd " standard deviation of OSG student scores in PISA 2000 in math"
label var SDPISA00 " standard deviation of OSG countries "

save "cleanside\SOGPISA2000" , replace



********************************************************************************
                                ** step  3 **

********************************************************************************



//starting code
//FOR 2007 grade 4

use "recentexams\TIMSS074mathexcel" ,clear

gen U074math=(meanNAEP074math-meanNAEP004math)*(SDmathusPISA00/SDNAEP004math)
keep if TIMSS074meanmath!=.

label var TIMSS074meanmath " scores of 2007 TIMSS exam grade 4 in math"
label var TIMSS074sdmath " standard deviation of 2007 score grade 4 in math"
label var TIMSS074numstumath " number of students in 2007 TIMSS math exam grade 4"
label var meanNAEP074math " mean of us NAEP 2007 math scores grade 4"
label var meanNAEP004math " mean of us NAEP 2000 math scores grade 4"
label var SDNAEP004math " standard deviation of 2000 NAEP math grade 4"
label var SDmathusPISA00 " standard deviation of us students in PISA 2000"
label var Ous " score of us students in PISA 2000 math"
label var U074math " result A1 formula in article"

merge 1:1 code using "cleanside\SOG074" , nogen
merge 1:1 code using "cleanside\SOGPISA2000" , nogen
fillmissing SDSOG074 meanSOG074 SDPISA00

gen X074=(TIMSS074meanmath-meanSOG074)*(SDPISA00/SDSOG074)
gen X074us=(529-meanSOG074)*(SDPISA00/SDSOG074)
gen I074=X074-X074us+Ous+U074math
label var X074 "result of A2 formula in article"
label var X074us "result of A2 formula for us in article"
label var I074 "result of A3 formula in article"

save "cleanside\I074" , replace


//FOR 2007 grade 8
use "recentexams\TIMSS078mathexcel" , clear


gen U078math=(meanNAEP078math-meanNAEP008math)*(SDmathusPISA00/SDNAEP008math)
keep if TIMSS078meanmath!=.
label var TIMSS078meanmath " scores of 2007 TIMSS exam grade 8 in math"
label var TIMSS078sdmath " standard deviation of 2007 score grade 8 in math"
label var TIMSS078numstumath " number of students in 2007 TIMSS math exam grade 8"
label var meanNAEP078math " mean of us NAEP 2007 math scores grade 8"
label var meanNAEP008math " mean of us NAEP 2000 math scores grade 8"
label var SDNAEP008math " standard deviation of 2000 NAEP math grade 8"
label var SDmathusPISA00 " standard deviation of us students in PISA 2000"
label var Ous " score of us students in PISA 2000 math"
label var U078math " result A1 formula in article"


merge 1:1 code using "cleanside\SOG078" , nogen
merge 1:1 code using "cleanside\SOGPISA2000" , nogen
fillmissing SDSOG078 meanSOG078 SDPISA00

gen X078=(TIMSS078meanmath-meanSOG078)*(SDPISA00/SDSOG078)
gen X078us=(508-meanSOG078)*(SDPISA00/SDSOG078)
gen I078=X078-X078us+Ous+U078math
label var X078 "result of A2 formula in article"
label var X078us "result of A2 formula for us in article"
label var I078 "result of A3 formula in article"


save "cleanside\I078" , replace

//FOR 2011 grade 4

use "recentexams\TIMSS114mathexcel" , clear

gen U114math=(meanNAEP114math-meanNAEP004math)*(SDmathusPISA00/SDNAEP004math)
keep if TIMSS114meanmath!=.
rename D TIMSS114sdmath
drop K L
label var TIMSS114meanmath   " scores of 2011 TIMSS exam grade 4 in math"
label var TIMSS114sdmath     " standard deviation of 2011 score grade 4 in math"
label var TIMSS114numstumath " number of students in 2011 TIMSS math exam grade 4"
label var meanNAEP114math    " mean of us NAEP 2011 math scores grade 4"
label var meanNAEP004math    " mean of us NAEP 2000 math scores grade 4"
label var SDNAEP004math      " standard deviation of 2000 NAEP math grade 4"
label var SDmathusPISA00     " standard deviation of us students in PISA 2000"
label var Ous                " score of us students in PISA 2000 math"
label var U114math           " result A1 formula in article"

merge 1:1 code using "cleanside\SOG114" , nogen
merge 1:1 code using "cleanside\SOGPISA2000" , nogen
fillmissing SDSOG114 meanSOG114 SDPISA00

gen X114=(TIMSS114meanmath-meanSOG114)*(SDPISA00/SDSOG114)
gen X114us=(541-meanSOG114)*(SDPISA00/SDSOG114)
gen I114=X114-X114us+Ous+U114math
label var X114   "result of A2 formula in article"
label var X114us "result of A2 formula for us in article"
label var I114   "result of A3 formula in article"


save "cleanside\I114" , replace

//FOR 2011 grade 8

use "recentexams\TIMSS118mathexcel" , clear

gen U118math=(meanNAEP118math-meanNAEP008math)*(SDmathusPISA00/SDNAEP008math)
keep if TIMSS118meanmath!=.
label var TIMSS118meanmath " scores of 2011 TIMSS exam grade 8 in math"
label var TIMSS118sdmath  " standard deviation of 2011 score grade 8 in math"
label var TIMSS118numstumath " number of students in 2011 TIMSS math exam grade 8"
label var meanNAEP118math " mean of us NAEP 2011 math scores grade 8"
label var meanNAEP008math " mean of us NAEP 2000 math scores grade 8"
label var SDNAEP008math   " standard deviation of 2000 NAEP math grade 8"
label var SDmathusPISA00  " standard deviation of us students in PISA 2000"
label var Ous             " score of us students in PISA 2000 math"
label var U118math        " result A1 formula in article"

merge 1:1 code using "cleanside\SOG118" , nogen
merge 1:1 code using "cleanside\SOGPISA2000" , nogen
fillmissing SDSOG118 meanSOG118 SDPISA00

gen X118=(TIMSS118meanmath-meanSOG118)*(SDPISA00/SDSOG118)
gen X118us=(509-meanSOG118)*(SDPISA00/SDSOG118)
gen I118=X118-X118us+Ous+U118math
label var X118    "result of A2 formula in article"
label var X118us  "result of A2 formula for us in article"
label var I118    "result of A3 formula in article"

save "cleanside\I118" , replace

//FOR 2015 grade 4

use "recentexams\TIMSS154mathexcel" , replace

gen U154math=(meanNAEP154math-meanNAEP004math)*(SDmathusPISA00/SDNAEP004math)
keep if TIMSS154meanmath!=.
label var TIMSS154meanmath " scores of 2015 TIMSS exam grade 4 in math"
label var TIMSS154sdmath  " standard deviation of 2015 score grade 4 in math"
label var TIMSS154numstumath " number of students in 2015 TIMSS math exam grade 4"
label var meanNAEP154math " mean of us NAEP 2015 math scores grade 4"
label var meanNAEP004math " mean of us NAEP 2000 math scores grade 4"
label var SDNAEP004math   " standard deviation of 2000 NAEP math grade 4"
label var SDmathusPISA00  " standard deviation of us students in PISA 2000"
label var Ous             " score of us students in PISA 2000 math"
label var U154math        " result A1 formula in article"


merge 1:1 code using "cleanside\SOG154" , nogen
merge 1:1 code using "cleanside\SOGPISA2000" , nogen
fillmissing SDSOG154 meanSOG154 SDPISA00

gen X154=(TIMSS154meanmath-meanSOG154)*(SDPISA00/SDSOG154)
gen X154us=(539-meanSOG154)*(SDPISA00/SDSOG154)
gen I154=X154-X154us+Ous+U154math
label var X154   "result of A2 formula in article"
label var X154us "result of A2 formula for us in article"
label var I154   "result of A3 formula in article"

save "cleanside\I154" , replace

//FOR 2015 grade 8

use "recentexams\TIMSS158mathexcel" , clear 

gen U158math=(meanNAEP158math-meanNAEP008math)*(SDmathusPISA00/SDNAEP008math)
keep if TIMSS158meanmath!=.
drop K L M N O P Q
label var TIMSS158meanmath " scores of 2015 TIMSS exam grade 8 in math"
label var TIMSS158sdmath   " standard deviation of 2015 score grade 8 in math"
label var TIMSS158numstumath " number of students in 2015 TIMSS math exam grade 8"
label var meanNAEP158math " mean of us NAEP 2015 math scores grade 8"
label var meanNAEP008math " mean of us NAEP 2000 math scores grade 8"
label var SDNAEP008math   " standard deviation of 2000 NAEP math grade 8"
label var SDmathusPISA00  " standard deviation of us students in PISA 2000"
label var Ous             " score of us students in PISA 2000 math"
label var U158math        " result A1 formula in article"

merge 1:1 code using "cleanside\SOG158" , nogen
merge 1:1 code using "cleanside\SOGPISA2000" , nogen
fillmissing SDSOG158 meanSOG158 SDPISA00

gen X158=(TIMSS158meanmath-meanSOG158)*(SDPISA00/SDSOG158)
gen X158us=(518-meanSOG158)*(SDPISA00/SDSOG158)
gen I158=X158-X158us+Ous+U158math
label var X158     "result of A2 formula in article"
label var X158us   "result of A2 formula for us in article"
label var I158     "result of A3 formula in article"

save "cleanside\I158" , replace

//FOR 2019 grade 4

use "recentexams\TIMSS194mathexcel" , clear

gen U194math=(meanNAEP194math-meanNAEP004math)*(SDmathusPISA00/SDNAEP004math)
keep if TIMSS194meanmath!=.
drop K L M N O P Q R S T U V
label var TIMSS194meanmath   " scores of 2019 TIMSS exam grade 4 in math"
label var TIMSS194sdmath     " standard deviation of 2019 score grade 4 in math"
label var TIMSS194numstumath " number of students in 2019 TIMSS math exam grade 4"
label var meanNAEP194math    " mean of us NAEP 2019 math scores grade 4"
label var meanNAEP004math    " mean of us NAEP 2000 math scores grade 4"
label var SDNAEP004math      " standard deviation of 2000 NAEP math grade 4"
label var SDmathusPISA00     " standard deviation of us students in PISA 2000"
label var Ous                " score of us students in PISA 2000 math"
label var U194math           " result A1 formula in article"


merge 1:1 code using "cleanside\SOG194" , nogen
merge 1:1 code using "cleanside\SOGPISA2000" , nogen
fillmissing SDSOG194 meanSOG194 SDPISA00

gen X194=(TIMSS194meanmath-meanSOG194)*(SDPISA00/SDSOG194)
gen X194us=(535-meanSOG194)*(SDPISA00/SDSOG194)
gen I194=X194-X194us+Ous+U194math
label var X194    "result of A2 formula in article"
label var X194us  "result of A2 formula for us in article"
label var I194    "result of A3 formula in article"
save "cleanside\I194" , replace


//FOR 2019 grade 8
use "recentexams\TIMSS198mathexcel" , replace

gen U198math=(meanNAEP198math-meanNAEP008math)*(SDmathusPISA00/SDNAEP008math)
keep if TIMSS198meanmath!=.
drop K L M N O
label var TIMSS198meanmath   " scores of 2019 TIMSS exam grade 8 in math"
label var TIMSS198sdmath     " standard deviation of 2019 score grade 8 in math"
label var TIMSS198numstumath " number of students in 2019 TIMSS math exam grade 8"
label var meanNAEP198math    " mean of us NAEP 2019 math scores grade 8"
label var meanNAEP008math    " mean of us NAEP 2000 math scores grade 8"
label var SDNAEP008math      " standard deviation of 2000 NAEP math grade 8"
label var SDmathusPISA00     " standard deviation of us students in PISA 2000"
label var Ous                " score of us students in PISA 2000 math"
label var U198math           " result A1 formula in article"


merge 1:1 code using "cleanside\SOG198" , nogen
merge 1:1 code using "cleanside\SOGPISA2000" , nogen
fillmissing SDSOG198 meanSOG198 SDPISA00

gen X198=(TIMSS198meanmath-meanSOG198)*(SDPISA00/SDSOG198)
gen X198us=(515-meanSOG198)*(SDPISA00/SDSOG198)
gen I198=X198-X198us+Ous+U198math
label var X198 "result of A2 formula in article"
label var X198us "result of A2 formula for us in article"
label var I198 "result of A3 formula in article"


save "cleanside\I198" , replace



********************************************************************************
                                ** step  4 **

********************************************************************************

//getting the mean of new data
//importing and cleaning for 2007-2019

use "cleanside\I074" , clear
merge 1:1 code using "cleanside\I078" , nogen
merge 1:1 code using "cleanside\I114" , nogen
merge 1:1 code using "cleanside\I118" , nogen
merge 1:1 code using "cleanside\I154" , nogen
merge 1:1 code using "cleanside\I158" , nogen
merge 1:1 code using "cleanside\I194" , nogen
merge 1:1 code using "cleanside\I198" , nogen


keep code country TIMSS074numstumath TIMSS078numstumath TIMSS114numstumath TIMSS118numstumath TIMSS154numstumath TIMSS158numstumath TIMSS194numstumath TIMSS198numstumath I074 I078 I114 I118 I154 I158 I194 I198


replace TIMSS074numstumath=0 if TIMSS074numstumath==.
replace TIMSS078numstumath=0 if TIMSS078numstumath==.
replace TIMSS114numstumath=0 if TIMSS114numstumath==.
replace TIMSS118numstumath=0 if TIMSS118numstumath==.
replace TIMSS154numstumath=0 if TIMSS154numstumath==.
replace TIMSS158numstumath=0 if TIMSS158numstumath==.
replace TIMSS194numstumath=0 if TIMSS194numstumath==.
replace TIMSS198numstumath=0 if TIMSS198numstumath==.
replace I074=0 if I074==.
replace I078=0 if I078==.
replace I114=0 if I114==.
replace I118=0 if I118==.
replace I154=0 if I154==.
replace I158=0 if I158==.
replace I194=0 if I194==.
replace I198=0 if I198==.


save "cleanside\data 2007-2019 cleaned" , replace

//cimporting and cleaning for all the interval of 1960-2019



********************************************************************************
                                ** step  5 **

********************************************************************************

use "formerdatanum\datakhordghabliexcel" , clear 

label var cogskil6003old     "old Average of test scores of countries 1960-2003 with peru"
label var FIMS4numstumath    " number of students participated in FIMS1964 grade 4"
label var FIMSFSnumstumath   " number of students participated in FIMS1964 grade FS"
label var FISSFSnumstusci    " number of students participated in FISS1970 grade FS"
label var FISS4numstusci     " number of students participated in FISS1970 grade 4"
label var FISS8numstusci     " number of students participated in FISS1970 grade 8"
label var SIMS8numstumath    " number of students participated in SIMS1980 grade 8"
label var SIMSFSnumstumath   " number of students participated in SIMS1980 grade FS"
label var SISS4numstusci     " number of students participated in SISS1983 grade 4"
label var SISS8numstusci     " number of students participated in SISS1983 grade 8"
label var SISSFSnumstusci    " number of students participated in SISS1983 grade FS"
label var SIRS4numsturead    " number of students participated in SIRS1990 grade 4"
label var SIRS8numsturead    " number of students participated in SIRS1990 grade 8"
label var TIMSS958numstumath " number of students participated in TIMSS1995 math grade 8"
label var TIMSS95FSnumstumath " number of students participated in TIMSS1995 math grade FS"
label var TIMSS954numstumath " number of students participated in TIMSS1995 math grade 4"

label var TIMSS95FSnumstusci " number of students participated in TIMSS1995 science grade FS"
label var TIMSS954numstusci  " number of students participated in TIMSS1995 science grade 4"
label var TIMSS958numstusci  " number of students participated in TIMSS1995 science grade 8"
label var TIMSS998numstumath " number of students participated in TIMSS1999 math grade 8"
label var TIMSS998numstusci  " number of students participated in TIMSS1999 science grade 8"
label var PISA208numstumath  " number of students participated in PISA2000 math grade 8"
label var PISA208numstusci   " number of students participated in PISA2000 science grade 8"

label var PIRLS014numsturead " number of students participated in PIRLS2001 reading grade 4"
label var TIMSS034numstumath " number of students participated in TIMSS2003 math grade 4"
label var TIMSS038numstumath " number of students participated in TIMSS2003 math grade 8"
label var TIMSS034numstusci  " number of students participated in TIMSS2003 science grade 4"
label var TIMSS038numstusci  " number of students participated in TIMSS2003 science grade 8"
label var PISA038numsturead  " number of students participated in PISA2003 reading grade 8"
label var PISA038numstumath  " number of students participated in PISA2003 math grade 8"
label var PISA038numstusci   " number of students participated in PISA2003 science grade 8"


destring cogskil6003old TIMSS038numstusci TIMSS038numstumath , replace force
drop if cogskil6003old==.



********************************************************************************
                                ** step  6 **

********************************************************************************


merge 1:1 code using "cleanside\data 2007-2019 cleaned" , nogen


replace cogskil6003old=0 if cogskil6003old==.
replace FIMS4numstumath=0 if FIMS4numstumath==.
replace FIMSFSnumstumath=0 if FIMSFSnumstumath==.
replace FISS4numstusci=0 if FISS4numstusci==.
replace FISS8numstusci=0 if FISS8numstusci==.
replace FISSFSnumstusci=0 if FISSFSnumstusci==.
replace SIMS8numstumath=0 if SIMS8numstumath==.
replace SIMSFSnumstumath=0 if SIMSFSnumstumath==.
replace SISS8numstusci=0 if SISS8numstusci==.
replace SISSFSnumstusci=0 if SISSFSnumstusci==.
replace SIRS4numsturead=0 if SIRS4numsturead==.
replace SIRS8numsturead=0 if SIRS8numsturead==.
replace TIMSS954numstumath=0 if TIMSS954numstumath==.
replace TIMSS958numstumath=0 if TIMSS958numstumath==.
replace TIMSS954numstusci=0 if TIMSS954numstusci==.
replace TIMSS958numstusci=0 if TIMSS958numstusci==.
replace TIMSS95FSnumstumath=0 if TIMSS95FSnumstumath==.
replace TIMSS95FSnumstusci=0 if TIMSS95FSnumstusci==.
replace TIMSS998numstumath=0 if TIMSS998numstumath==.
replace TIMSS998numstusci=0 if TIMSS998numstusci==.
replace PISA208numstumath=0 if PISA208numstumath==.
replace PISA208numstusci=0 if PISA208numstusci==.
replace PIRLS014numsturead=0 if PIRLS014numsturead==.
replace TIMSS034numstumath=0 if TIMSS034numstumath==.
replace TIMSS038numstumath=0 if TIMSS038numstumath==.
replace TIMSS034numstusci=0 if TIMSS034numstusci==.
replace TIMSS038numstusci=0 if TIMSS038numstusci==.
replace PISA038numsturead=0 if PISA038numsturead==.
replace PISA038numstumath=0 if PISA038numstumath==.
replace PISA038numstusci=0 if PISA038numstusci==.
replace TIMSS074numstumath=0 if TIMSS074numstumath==.
replace I074=0 if I074==.
replace TIMSS078numstumath=0 if TIMSS078numstumath==.
replace I078=0 if I078==.
replace TIMSS114numstumath=0 if TIMSS114numstumath==.
replace I114=0 if I114==.
replace TIMSS118numstumath=0 if TIMSS118numstumath==.
replace I118=0 if I118==.
replace TIMSS154numstumath=0 if TIMSS154numstumath==.
replace I154=0 if I154==.
replace TIMSS158numstumath=0 if TIMSS158numstumath==.
replace I158=0 if I158==.
replace TIMSS194numstumath=0 if TIMSS194numstumath==.
replace I194=0 if I194==.
replace TIMSS198numstumath=0 if TIMSS198numstumath==.
replace I198=0 if I198==.
replace SISS4numstusci=0 if SISS4numstusci==.



********************************************************************************
                                ** step  7 **

********************************************************************************



//calculating aggeregate test scores 2007-2019

gen plus0719=(TIMSS074numstumath*I074)+(TIMSS078numstumath*I078)+(TIMSS114numstumath*I114)+(TIMSS118numstumath*I118)+(TIMSS154numstumath*I154)+       (TIMSS158numstumath*I158)+(TIMSS194numstumath*I194)+(TIMSS198numstumath*I198)
label var plus0719 "aggregate of scores 2007-2019 across time"



//calculating number of students

gen numstu0719=TIMSS074numstumath+TIMSS078numstumath+TIMSS114numstumath+TIMSS118numstumath+TIMSS154numstumath+TIMSS158numstumath+TIMSS194numstumath +TIMSS198numstumath
label var numstu0719 "number of students participating in any exam 2007-2019"

gen numstu6003=PISA038numstusci +PISA038numstumath+ PISA038numsturead +TIMSS038numstusci +TIMSS034numstusci +TIMSS038numstumath +TIMSS034numstumath +PIRLS014numsturead+ PISA208numstusci+ PISA208numstumath +TIMSS998numstusci +TIMSS998numstumath +TIMSS95FSnumstusci+ TIMSS95FSnumstumath +TIMSS958numstusci+ TIMSS954numstusci +TIMSS958numstumath +TIMSS954numstumath +SIRS8numsturead+ SIRS4numsturead +SISSFSnumstusci +SISS8numstusci +SISS4numstusci +SIMSFSnumstumath +SIMS8numstumath +FISSFSnumstusci+ FISS8numstusci+ FISS4numstusci +FIMSFSnumstumath +FIMS4numstumath 
label var numstu6003 " number of students participating in any exam 1960-2003"


gen numstulow6095=FISS8numstusci+SIMS8numstumath+SISS8numstusci+SIRS8numsturead
label var numstulow6095 "number of students in lower secondary 1960-before1995"

gen numstulow6003=numstulow6095+TIMSS958numstumath+TIMSS958numstusci+TIMSS998numstumath+TIMSS998numstusci+PISA208numstumath+PISA208numstusci+TIMSS038numstumath+TIMSS038numstusci+PISA038numsturead+PISA038numstumath+PISA038numstusci
label var numstulow6003 "number of students in lower secondary school 1960-2003"

gen numstulow9503=numstulow6003-numstulow6095
label var numstulow9503 "number of students in lower secondary school 1995-2003"



gen numstulow0719=TIMSS078numstumath+TIMSS118numstumath+TIMSS158numstumath+TIMSS198numstumath
label var numstulow0719 "number of students in lower secondary school 2007-2019"

gen numstulow9519=numstulow0719+numstulow9503
label var numstulow9519 "number of students in lower secondary school 1995-2019"

gen numstulow6019=numstulow0719+numstulow6003
label var numstulow6019 "number of students in lower secondary school 1960-2019"


gen numstu6019=numstu6003+numstu0719
label var numstu6019 " number of students participated in hole period 1960-2019"


gen numstu9503=PISA038numstusci +PISA038numstumath+ PISA038numsturead +TIMSS038numstusci +TIMSS034numstusci +TIMSS038numstumath +TIMSS034numstumath +PIRLS014numsturead+ PISA208numstusci+ PISA208numstumath +TIMSS998numstusci +TIMSS998numstumath +TIMSS95FSnumstusci+ TIMSS95FSnumstumath +TIMSS958numstusci+ TIMSS954numstusci +TIMSS958numstumath +TIMSS954numstumath
label var numstu9503 " number of students participated in hole period 1995-2003"


gen numstu9519=numstu0719+PISA038numstusci+PISA038numstumath+PISA038numsturead+TIMSS038numstusci+TIMSS034numstusci+TIMSS038numstumath+TIMSS034numstumath+PIRLS014numsturead+PISA208numstusci+PISA208numstumath+TIMSS998numstusci+TIMSS998numstumath+TIMSS95FSnumstusci+TIMSS95FSnumstumath+TIMSS958numstusci+TIMSS954numstusci+TIMSS958numstumath+TIMSS954numstumath
label var numstu9519 " number of students participating in any exam 1995-2019"

gen numstu6084=SISSFSnumstusci +SISS8numstusci +SISS4numstusci +SIMSFSnumstumath +SIMS8numstumath +FISSFSnumstusci+ FISS8numstusci+ FISS4numstusci +FIMSFSnumstumath +FIMS4numstumath 
label var numstu6084 " number of students participating in any exam 1960-1984"


//calculating the aggregate
gen plus6003=100*numstu6003*cogskil6003old
label var plus6003 " aggeregate of scores across time 1960-2003"

gen plus6019=plus0719+plus6003
label var plus6019 "aggeregate of scores across hole period 1960-2019"



//calculating mean of test scores in three period 1960-2003,1960-2019,2007-2019


gen cogskil0719new=(plus0719/numstu0719)/100
label var cogskil0719new " mean of test scores across time 2007-2019 devided by 100"

gen cogskil6019new=(plus6019/numstu6019)/100 
label var cogskil6019new " mean of test scores across hole period 1960-2019 devided by 100"

gen cogskil6003new= (plus6003/numstu6003)/100
label var cogskil6003new " mean of test scores across time 1960-2003 devided by 100 after ommiting peru"

save "cleanside\basic data" , replace



********************************************************************************
                                ** step  8 **

********************************************************************************


//merging two old and new datas
use "growth\oldandnewgrowth" , clear

merge 1:1 code using "cleanside\basic data" , nogen


gen plus6084=numstu6084*cogskil6084old*100
label var plus6084 "aggregate of scores 1960-1984 across time"
gen plus8419=plus6003-plus6084+plus0719
label var plus8419 "aggregate of scores 1984-2019 across time"

gen numstu8419=numstu6003-numstu6084+numstu0719
label var numstu8419 " number of students participated in hole period 1984-2019"

gen cogskil8419new=(plus8419/numstu84)/100
label var cogskil8419new " mean of test scores across time 1984-2019 devided by 100"


gen plus9503=numstu9503*cogskil9503old*100
label var plus9503 "aggregate of scores 1995-2003 across time"

gen plus9519=plus0719+plus9503
label var plus9519 "aggregate of scores 1995-2019 across time"

gen cogskil9519new=(plus9519/numstu9519)/100
label var cogskil9519new " mean of test scores across time 1995-2019 devided by 100"

   
gen pluslow0719=I078*TIMSS078numstumath +I118*TIMSS118numstumath +I158*TIMSS158numstumath +I198*TIMSS198numstumath
label var pluslow0719 "aggregate of lower scores 2007-2019"

gen pluslow6003=numstulow6003*cogskillow6003old*100
label var pluslow6003 "aggregate of lower scores 1960-2003"

gen pluslow6019=pluslow0719+pluslow6003
label var pluslow6003 "aggregate of lower scores 1960-2019"


gen pluslow9503=numstulow9503*cogskillow9503old*100
label var pluslow9503 "aggregate of lower scores 1995-2003"

gen pluslow9519=pluslow0719+pluslow9503
label var pluslow9519 "aggregate of lower scores 1995-2019"

gen cogskillow6019new=(pluslow6019/numstulow6019)/100
label var cogskillow6019new "new Avereage test score lower secondary 1960-2019"


gen cogskillow0719new=(pluslow0719/numstulow0719)/100
label var cogskillow0719new "new Avereage test score lower secondary 2007-2019"

gen cogskillow9519new=(pluslow9519/numstulow9519)/100
label var cogskillow9519new "new Avereage test score lower secondary 1995-2019"


keep code country ypcgr cogskil6003old ed60 ypc60 reg edavg open exprop tfr_avg tropical lnypc60 oecd m ypcgr6080 ypcgr8000 ypc80 ed80 ypc00 centexa privenr85 cath1900 cath70 wtop_g decorgcen98 outcogskil6003old cogskillow6003old cogskil9503old cogskillow9503old cogskil6095old cogskilmath6003old cogskilsci6003 cogskilread6003 tmems1 yr_sch1960 yr_sch1980 rgdpl1960 rgdpl1985 ypcgr6000 ypcgr6007 ypcgr6009 ypcgr8507 growth0019 growth7019 cogskil0719new cogskil6019new cogskil6003new y00 y19 y70 y95 cogskil9519new cogskillow6019new cogskillow0719new cogskillow9519new growth7095 growth9519


replace cogskil6003old=. if cogskil6003old==0


save "cleanside\finallabelednew",replace



********************************************************************************
                                ** step  9 **

********************************************************************************




use "cleanside\finallabelednew", clear
merge 1:1 code using "IQ\IQexcel" , nogen
merge 1:1 code using "economic freedom\economicfreedomindex" , nogen
merge 1:1 code using "expen per stu\avg_exp_primary.dta" , nogen
merge 1:1 code using "expen per stu\avg_exp_secondary.dta" , nogen
merge 1:1 code using "expen per stu\avg_exp_tersiary.dta" , nogen
gen exp = (exp_primary*0.5) + (exp_scondary*0.25)+(exp_tersiary*0.25)
label var exp "Average expenditure for schooling 2000-2018"
merge 1:1 code using "nutrition\nutrition.dta" , nogen
merge 1:1 code using "fertility\fertilityfinal" ,nogen
drop if ypcgr==.
merge 1:1 code using "schooling\schoolingexcel" , nogen
merge 1:1 code using "ejbar\ejbar" , nogen
label var ejbar "Average Years Of Compulsary Education 1998-2019"

drop ypc00
label var tmems1 "Testscore With Changing For Latin America"
save "clean\cleaned" ,replace
















