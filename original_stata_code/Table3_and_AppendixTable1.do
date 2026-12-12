/********** Generates Table 3 and Appendix Table 1 **********/ 

set more off

* Need to edit datapath and outputpath below;
global datapath "Your data folder path name\"
global outputpath "Your output folder path name\"


local controls "visits_pre male university student grad wellness secondary age_miss i.age_interact"


clear
use  "${datapath}person_level"

	
	
	
/********** Table 3 Effect of Planning on Total Gym Visits **********/ 

regress visits_during treated, robust
summ visits_during if e(sample)==1 & control==1 
local cdepmean=r(mean)
outreg2 treated using "${outputpath}Table3.xls", replace dec(2) adjr2 nocons addstat("Mean of dep var", `cdepmean') adec(2) ctitle(no controls)

regress visits_during treated `controls', robust
summ visits_during if e(sample)==1 & control==1 
local cdepmean=r(mean)
outreg2 treated using "${outputpath}Table3.xls", append dec(2) adjr2 nocons addstat("Mean of dep var", `cdepmean') adec(2) ctitle(controls)





/********** Appendix Table 1 Heterogeneity in Effect of Planning on Total Gym Visits**********/ 

*54% have 0, 1 or 2 visits in 2 week pre period
gen above_med_pre = 0
replace above_med_pre = 1 if visits_pre2 >=3
label variable above_med_pre "1 if visits in 2 week pre period >=3, else 0"
gen above_treated = above_med_pre*treated
*To what extent does the following statement apply to you? I don't go th the gym as much as I would like because 
*I don't set aside time for it in my schedule; then my schedule fills up and I no longer have time to go to the gym.
gen disorganized = 0
replace disorganized = 1 if dont_set_aside=="Somewhat" | dont_set_aside=="Very much"
label variable disorganized "1 if dont_set_aside==Somewhat or Very much, else 0"
gen disorg_treated = disorganized*treated	
*Do you think you would go to the gym more often if you planned one or two weeks ahead about what days/times you would go to the gym?
gen plan_help = 0
replace plan_help = 1 if doyouthink=="Maybe" | doyouthink=="Yes"
label variable plan_help "1 if doyouthink==Maybe or Yes, else 0"
gen plan_help_treated = plan_help*treated
*Think out of town four days plus
gen four_plus = days_away>=4
gen four_plus_treated =  four_plus*treated
*Do you use an online calendar?
gen cal_online_treated = cal_online*treated


regress visits_during treated `controls', robust
summ visits_during if e(sample)==1 & control==1 
local cdepmean=r(mean)
outreg2 treated  using "${outputpath}Appendix_Table1.xls", replace dec(2) adjr2 nocons addstat("Mean of dep var", `cdepmean') adec(2)

regress visits_during treated above_treated above_med_pre  `controls', robust
summ visits_during if e(sample)==1 & control==1
local cdepmean=r(mean)
outreg2 treated above_treated above_med_pre using "${outputpath}Appendix_Table1.xls", append dec(2) adjr2 nocons addstat("Mean of dep var", `cdepmean') adec(2)

regress visits_during treated  disorg_treated disorganized `controls', robust
summ visits_during if e(sample)==1 & control==1
local cdepmean=r(mean)
outreg2 treated disorg_treated disorganized  using "${outputpath}Appendix_Table1.xls", append dec(2) adjr2 nocons addstat("Mean of dep var", `cdepmean') adec(2) 

regress visits_during  plan_help_treated treated plan_help `controls', robust
summ visits_during if e(sample)==1 & control==1
local cdepmean=r(mean)
outreg2 treated plan_help_treated plan_help  using "${outputpath}Appendix_Table1.xls", append dec(2) adjr2 nocons addstat("Mean of dep var", `cdepmean') adec(2)
		
regress visits_during four_plus_treated treated four_plus `controls', robust
summ visits_during if e(sample)==1 & control==1
local cdepmean=r(mean)
outreg2 treated four_plus_treated four_plus  using "${outputpath}Appendix_Table1.xls", append dec(2) adjr2 nocons addstat("Mean of dep var", `cdepmean') adec(2)

regress visits_during treated cal_online_treated cal_online `controls', robust
summ visits_during if e(sample)==1 & control==1
local cdepmean=r(mean)
outreg2 treated cal_online_treated cal_online using "${outputpath}Appendix_Table1.xls", append dec(2) adjr2 nocons addstat("Mean of dep var", `cdepmean') adec(2)

