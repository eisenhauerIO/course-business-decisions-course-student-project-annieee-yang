/*** Generates Table 2 ***/

clear
set more off

* Need to edit datapath and outputpath below;
global datapath "Your data folder path name\"
global outputpath "Your output folder path name\"

local controls "male university student grad wellness secondary age_miss i.age_interact"


/* person level regressions */
clear
use "${datapath}panel_aggregate"
regress visits_during planned_total `controls' if control==0, robust
summ visits_during if e(sample)==1
local depmean=r(mean)
outreg2 planned_total  using "${outputpath}Table2a", replace dec(2) adjr2 nocons ctitle(person) addstat("Mean of dep var", `depmean') adec(2) 
*(OLS--dep var is number of gym days in 13 day planning period)

regress visits_during visits_pre  `controls' if control==0, robust
summ visits_during if e(sample)==1
local depmean=r(mean)
outreg2 visits_pre  using "${outputpath}Table2a.xls", append dec(2) adjr2 nocons ctitle(person) addstat("Mean of dep var", `depmean') adec(2) 

regress visits_during planned_total visits_pre `controls' if control==0, robust
summ visits_during if e(sample)==1
local depmean=r(mean)
outreg2 planned_total visits_pre using "${outputpath}Table2a.xls", append dec(2) adjr2 nocons ctitle(person) addstat("Mean of dep var", `depmean') adec(2)





/* person day panel regressions */
clear
use "${datapath}panel_daily"
*(LPM--dependent variable is 1 if subject went to gym that day, else 0)
*repeat2_3 equals number of days went to gym on that same weekday in 2 week pre period divided by 2 so 0, 0.5 or 1

regress visit planned_now `controls' if control==0 & plan_period==1, cluster(id_num) 
summ visit if e(sample)==1
local depmean=r(mean)
outreg2 planned_now using "${outputpath}Table2b.xls", replace dec(2) adjr2 nocons ctitle(daily) addstat("Mean of dep var", `depmean') adec(2) 

regress visit planned_now repeat2_3  `controls' if control==0 & plan_period==1, cluster(id_num) 
summ visit if e(sample)==1
local depmean=r(mean)
outreg2 planned_now repeat2_3 using "${outputpath}Table2b.xls", append dec(2) adjr2 nocons ctitle(daily) addstat("Mean of dep var", `depmean') adec(2) 




/* person hour panel regressions */
clear
use "${datapath}panel_hourly"
*(LPM--dep var is 1 if subject visited gym in that day and hour, else 0)
*repeat2_3 equals number of days went to gym on that same weekday in same hour in 2 week pre period divided by 2 so 0, 0.5 or 1

regress visit planned_now `controls' if control==0 & plan_period==1, cluster(id_num) 
summ visit if e(sample)==1
local depmean=r(mean)
outreg2 planned_now using "${outputpath}Table2b.xls", append dec(2) adjr2 nocons ctitle(hourly) addstat("Mean of dep var", `depmean') adec(2) 

regress visit planned_now repeat2_3 `controls' if control==0 & plan_period==1, cluster(id_num) 
summ visit if e(sample)==1
local depmean=r(mean)
outreg2 planned_now repeat2_3 using "${outputpath}Table2b.xls", append dec(2) adjr2 nocons ctitle(hourly) addstat("Mean of dep var", `depmean') adec(2)



