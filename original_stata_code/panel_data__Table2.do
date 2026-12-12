/*** Creates panel data sets for use in Table 2 and Figure 2 ***/
clear
set more off

* Need to edit datapath and outputpath below;
global datapath "Your data folder path name\"


clear
use "${datapath}visit_level"
collapse id_num, by(id_string)
 *dataset runs 62 days from April 15, 2016 to June 15, 2016
expand 62
bysort id_num: gen date = _n
replace date = date + 20558
gen weekend = 0
* first date in dataset is 20559 or Friday, April 15, 2016
replace weekend = 1 if date==20560 | date==20561 | date==20567 | date==20568 | date==20574 | date==20575 | date==20581 | date==20582 | date==20588 | date==20589 | date==20595 | date==20596 | date==20602 | date==20603 | date==20609 | date==20610 | date==20616 | date==20617 
preserve
keep if weekend==1
* have visits in dataset for 15 hours on weekends--7:00am to 9:59pm
expand 15
bysort id_num date: gen hour = _n
replace hour = hour + 6
sort id_num date hour
save  "${datapath}planning_study_full_panel", replace
restore
keep if weekend == 0
* have visits in dataset for 19 hours on weekdays--5:00am to 11:59pm
expand 19
bysort id_num date: gen hour = _n
replace hour = hour + 4
sort id_num date hour
append using "${datapath}planning_study_full_panel",
gen memorialday = date==20604
sort id_num date hour
save "${datapath}planning_study_full_panel", replace


clear
use "${datapath}visit_level"
keep id_num date hour
drop if date==. | hour==.
sort id_num date hour 
merge 1:1  id_num date hour using "${datapath}planning_study_full_panel",
generat visit = 0
*_merge == 3 whenever a id/date/hour has a visit--corresponds to the total number of visits by everyone 
replace visit = 1 if _merge==3
drop _merge
generat readable_date = date
format readable_date %tdDay_Mon_DD_CCYY
sort id_num date hour 
save  "${datapath}planning_study_full_panel", replace


clear
use "${datapath}person_level"
stack id_string mondaymay9th id_string tuesdaymay10th id_string wednesdaymay11th id_string thursdaymay12th id_string fridaymay13th id_string saturdaymay14th id_string sundaymay15th id_string mondaymay16th id_string tuesdaymay17th id_string wednesdaymay18th id_string thursdaymay19th id_string fridaymay20th id_string saturdaymay21st id_string sundaymay22nd, into(id_string rem_hour)
*date for Monday, May 9th is 20583--this is first day for which we asked them to recall workouts
label variable rem_hour "hour of recalled workout or 'No Workout', empty if left blank on survey" 
destring id_string, gen(id_num)
generate date = 20582 + _stack
drop _stack
generat time = .
replace time = 5 if rem_hour=="5:00 AM"
replace time = 6 if rem_hour=="6:00 AM"
replace time = 7 if rem_hour=="7:00 AM"
replace time = 8 if rem_hour=="8:00 AM"
replace time = 9 if rem_hour=="9:00 AM"
replace time = 10 if rem_hour=="10:00 AM"
replace time = 11 if rem_hour=="11:00 AM"
replace time = 12 if rem_hour=="Noon"
replace time = 13 if rem_hour=="1:00 PM"
replace time = 14 if rem_hour=="2:00 PM"
replace time = 15 if rem_hour=="3:00 PM"
replace time = 16 if rem_hour=="4:00 PM"
replace time = 17 if rem_hour=="5:00 PM"
replace time = 18 if rem_hour=="6:00 PM"
replace time = 19 if rem_hour=="7:00 PM"
replace time = 20 if rem_hour=="8:00 PM"
replace time = 21 if rem_hour=="9:00 PM"
replace time = 22 if rem_hour=="10:00 PM"
replace time = 23 if rem_hour=="11:00 PM"
generat rem_no_wrkt=0 if rem_hour~=""
replace rem_no_wrkt=1 if rem_hour=="No Workout"
label variable rem_no_wrkt "0 if recalled hour, 1 if 'No Workout', missing if left blank"
sort id_num date
save "${datapath}recalled_visits", replace

clear
use  "${datapath}planning_study_full_panel", 
merge m:1 id_num date using "${datapath}recalled_visits"
drop _merge
generat recalled = .
replace recalled = 0 if rem_hour=="No Workout"
replace recalled = 0 if hour~=time & time~=.
replace recalled = 1 if hour==time
label variable recalled "= 1 if recalled wrkt for that hr, 0 if rem going other hr or No Wrkt that day"
drop time
sort id_num date
save "${datapath}planning_study_full_panel", replace
erase "${datapath}recalled_visits.dta"




clear
use "${datapath}person_level"
stack id_string tuesdaymay31st id_string wednesdayjune1st id_string thursdayjune2nd id_string fridayjune3rd id_string saturdayjune4th id_string sundayjune5th id_string mondayjune6th id_string tuesdayjune7th id_string wednesdayjune8th id_string thursdayjune9th id_string fridayjune10th id_string saturdayjune11th id_string sundayjune12th, into(id_string plan_hour)
*date for Tuesday, May 31st is 20605--this is first day for which we asked then to plan workouts
label variable plan_hour "hour of planned workout or 'No Workout'; empty if left blank on survey"
destring id_string, gen(id_num)
generate date = 20604 + _stack
drop _stack
generat time = .
replace time = 5 if plan_hour=="5:00 AM"
replace time = 6 if plan_hour=="6:00 AM"
replace time = 7 if plan_hour=="7:00 AM"
replace time = 8 if plan_hour=="8:00 AM"
replace time = 9 if plan_hour=="9:00 AM"
replace time = 10 if plan_hour=="10:00 AM"
replace time = 11 if plan_hour=="11:00 AM"
replace time = 12 if plan_hour=="Noon"
replace time = 13 if plan_hour=="1:00 PM"
replace time = 14 if plan_hour=="2:00 PM"
replace time = 15 if plan_hour=="3:00 PM"
replace time = 16 if plan_hour=="4:00 PM"
replace time = 17 if plan_hour=="5:00 PM"
replace time = 18 if plan_hour=="6:00 PM"
replace time = 19 if plan_hour=="7:00 PM"
replace time = 20 if plan_hour=="8:00 PM"
replace time = 21 if plan_hour=="9:00 PM"
replace time = 22 if plan_hour=="10:00 PM"
replace time = 23 if plan_hour=="11:00 PM"
generat plan_no_wrkt=0 if plan_hour~=""
replace plan_no_wrkt=1 if plan_hour=="No Workout"
label variable plan_no_wrkt "0 if planned, 1 if 'No Workout', missing if left blank"
sort id_num date
save "${datapath}planned_visits", replace

clear
use  "${datapath}planning_study_full_panel", 
merge m:1 id_num date using "${datapath}planned_visits"
drop _merge
generat planned = .
replace planned = 0 if plan_hour=="No Workout"
replace planned = 0 if hour~=time & time~=.
replace planned = 1 if hour==time
label variable planned "= 1 if planned wrkt for that hr, 0 if planned for other hr or No Wrkt that day"
drop time
gen week = .
replace week=0.5 if date >= 20559 & date < 20561
replace week=1 if date >= 20562 & date <= 20568
replace week=2 if date >= 20569 & date <= 20575
replace week=3 if date >= 20576 & date <= 20582
replace week=4 if date >= 20583 & date <= 20589
replace week=5 if date >= 20590 & date <= 20596
replace week=6 if date >= 20597 & date <= 20603
replace week=7 if date >= 20604 & date <= 20610
replace week=8 if date >= 20611 & date <= 20617
replace week=8.5 if date >= 20618 & date <= 20624
label variable week "runs Monday through Sunday; 0.5 and 8.5 are each 3 days"
sort id_num date hour
bysort id_num: gen hourvar = _n
* Monday, May 9th to Sunday, May 22nd
gen recall_period = 0
replace recall_period = 1 if week==4 | week==5
* Tuesday, May 31st to Sunday, June 12th
gen plan_period = 0
replace plan_period = 1 if (week==7 | week==8) & memorialday==0
sort id_num date
save "${datapath}planning_study_full_panel", replace


/**bring back in useful variables from visit_level.dta **/
clear
use "${datapath}visit_level"
keep id_num id_string howmanydays howmuchdoes towhatextent doyouthink whattypeof 
duplicates drop id_num howmanydays howmuchdoes towhatextent doyouthink whattypeof, force
sort id_num
merge 1:m id_num using "${datapath}planning_study_full_panel"
drop _merge
sort id_num date hour
save "${datapath}planning_study_full_panel", replace

/**bring back in useful variables from person_level.dta **/
clear
use "${datapath}person_level"
keep id_num male university student grad wellness secondary age age_miss age_interact control
sort id_num
merge 1:m id_num using "${datapath}planning_study_full_panel"
drop _merge
sort id_num date hour
save "${datapath}planning_study_full_panel", replace

erase "${datapath}planned_visits.dta" 











/** Aggregate data--one observation per subject **/
clear
use "${datapath}planning_study_full_panel"
keep if plan_period==1
rename visit visits_during
rename planned planned_total
rename howmanydays outoftown
collapse (mean) control outoftown age male university student grad wellness secondary age_miss age_interact (sum) visits_during planned_total, by(id_num)
replace planned_total = . if control==1
sort id_num
save "${datapath}panel_aggregate", replace
clear
use "${datapath}planning_study_full_panel"
keep if recall_period==1
rename visit visits_pre
collapse (mean) control (sum) visits_pre recalled, by(id_num)
replace recalled = . if control==0
sort id_num
merge 1:1 id_num using "${datapath}panel_aggregate"
drop _merge
gen treated = control==0
sort id_num
save "${datapath}panel_aggregate", replace



/** Daily visits by person-- panel data-- days * subjects = number of observations **/
clear
use "${datapath}planning_study_full_panel"
rename planned planned_now
collapse (mean) control readable_date plan_period recall_period week id_num  university student grad wellness secondary age_miss age_interact (sum) visit planned_now recalled, by(id_string date)
replace planned_now = . if control==1
replace planned_now = . if plan_period==0
replace recalled = . if control==0
replace recalled = . if recall_period==0
sort id_num date
xtset id_num date
generat repeat2_3 = ((L14.visit==1) + (L21.visit==1))/2 if week==7
replace repeat2_3 = ((L21.visit==1) + (L28.visit==1))/2 if week==8
gen date_minus_two = date - 2
gen daynumber = mod(date_minus_two,7)
replace daynumber = 7 if daynumber==0
label variable daynumber "1 on Monday... 7 on Sunday"
drop date_minus_two
sort id_num date
save "${datapath}panel_daily", replace
clear 
use "${datapath}panel_aggregate"
drop visits_during recalled
sort id_num
merge 1:m id_num using "${datapath}panel_daily"
drop _merge
sort id_num date
save "${datapath}panel_daily", replace




 
/***** hourly visits by person-- panel data-- hours*subjects = number of observations ******/

clear 
use "${datapath}planning_study_full_panel"
rename planned planned_now
sort id_num hourvar
xtset id_num hourvar
* week has 2*15 + 5*19 = 125 hours--Memorial Day is included
generat repeat2_3 = ((L250.visit==1) + (L375.visit==1))/2 if week==7
replace repeat2_3 = ((L375.visit==1) + (L500.visit==1))/2 if week==8
sort id_num hourvar
save "${datapath}panel_hourly", replace
clear
use "${datapath}panel_aggregate"
keep id_num visits_pre outoftown age male planned_total
sort id_num
merge 1:m id_num using "${datapath}panel_hourly"
drop _merge
sort id_num hourvar
save "${datapath}panel_hourly", replace





erase "${datapath}planning_study_full_panel.dta"






