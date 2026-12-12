/*** Creates histograms in Figure 2 of fraction who visited by day of planning period by treatment status ***/
/*** Contains tests for differences in those histograms-- one regression based, the other Kruskal Wallis ***/

clear
set more off

global datapath "Your data folder path name\"
global outputpath "Your output folder path name\"


/*** histograms of fraction who visited by treatment status and planned visits by day of week ***/
clear
use "${datapath}panel_daily"
keep if plan_period==1
sort id_num date
by id_num: gen treatday_num = _n
by id_num: gen treatdays = _N
preserve
keep if control==0
gen nobs_treated = _N/treatdays
collapse (sum) visit planned_total (mean) readable_date nobs_treated, by(treatday_num)
gen visit_treat = visit/nobs_treated
drop visit
replace planned_total = planned_total /nobs_treated
sort treatday_num
save "${outputpath}Figure2_visits_by_treat_day", replace
restore
keep if control==1
gen nobs_control = _N/treatdays
collapse (sum) visit (mean) readable_date nobs_control, by(treatday_num)
gen visit_control = visit/nobs_control
drop visit
sort treatday_num
merge 1:1 treatday_num using "${outputpath}Figure2_visits_by_treat_day"
drop _merge
sort treatday_num
save "${outputpath}Figure2_visits_by_treat_day", replace
keep treatday_num readable_date visit_control visit_treat
export excel using "${outputpath}Figure2_visits_by_treat_day", firstrow(var) replace

erase "${outputpath}Figure2_visits_by_treat_day.dta"

/** Regression to get 95% CI's for histogram **/
clear
use "${datapath}panel_daily"
keep if plan_period==1
egen mindate = min(date)
gen daycount = date - mindate + 1
forvalues i = 1/13 {
	gen daycount`i' = daycount==`i'
	}
forvalues i = 1/13 {
	gen daycount_t`i' = daycount`i'*treated
	}
forvalues i = 1/13 {
	gen daycount_c`i' = daycount`i'*control
	}
regress visit daycount_c1-daycount_c13 daycount_t1-daycount_t13, noconstant cluster(id_num)
outreg2 daycount_c1-daycount_c13  daycount_t1-daycount_t13 using "${outputpath}Figure2_95_conf_intervals.xls", sideway stats(coef se ci_low ci_high) noparen noaster dec(4) replace




log using "${outputpath}Figure2_kruskal_wallis_test_of_equality_of_histograms", replace
/*** test for equality of fraction who made visits by day across treatement groups using Kruskal-Wallis test***/
*(https://stats.idre.ucla.edu/stata/whatstat/what-statistical-analysis-should-i-usestatistical-analyses-using-stata/).
clear
use "${datapath}panel_daily"
keep if plan_period==1
sort id_num date
by id_num: gen treatday_num = _n
bysort date: egen nobs_treated = sum(treated)
bysort date: egen nobs_control = sum(control)
collapse visit nobs_treated nobs_control, by(treatday_num treated)
kwallis visit, by(treated)

log close
