* Descriptive Statistics Table - compare treatment and control groups;
clear
set more off
#delimit ;

* Need to edit datapath and outputpath below;
global datapath "Your data folder path name\";
global outputpath "Your output folder path name\";

/****************************************************************************************************************/
/* Descriptive Statistics Table *********************************************************************************/
/****************************************************************************************************************/

use "${datapath}person_level", clear;

file open temp using "${outputpath}Table1.txt", write text replace;
file write temp _newline "Table 1. Summary Statistics";
file write temp _newline _col(40) "Control" _col(60) "Treatment" _col(80) "Difference" _col(100) "P-value that";
file write temp _newline _col(40) "Mean" _col(60) "Mean" _col(100) "Difference=0";

* list of variables to compare;
local background_chars "male age university student secondary visits_pre2 days_away schedule_notatall schedule_somewhat schedule_verymuch think_plan_not_eff think_plan_maybe_eff think_plan_is_eff think_plan_inapplic";
				
foreach X of local background_chars {;
    quietly summarize `X'; 
    local mean=round(r(mean),0.01);
    local sd=round(r(sd),0.01);
    count if `X'==1;
    local one_count=r(N);
    count if `X'==0;
    local zero_count=r(N);
    local zero_one_count=`one_count'+`zero_count';
    count if `X'~=.;
    local total_count=r(N);
  
    quietly summarize `X' if control==1;
    local control_mean=round(r(mean),0.01);
    local control_sd=round(r(sd),0.01);
	quietly summarize `X' if treated==1;
    local treatment_mean=round(r(mean),0.01);
    local treatment_sd=round(r(sd),0.01);
    xi: regress `X' treated, robust;
	local difference=round(_b[treated],0.01);
	test treated=0;
	local pvalue=round(r(p),0.01);
	file write temp _newline "`X'" _col(40) (`control_mean') _col(60) (`treatment_mean') _col(80) (`difference') _col(100) (`pvalue');	
	if `total_count'~=`zero_one_count' {; /* a non (0/1) variable */
		file write temp _newline _col(40) "[" (`control_sd') "]"  _col(60) "[" (`treatment_sd') "]";
		};	
	};
	
	
   summarize;
   quietly count if control==1;
   local total_control=r(N);
   quietly count if treated==1;
   local total_treatment=r(N);
   file write temp _newline _col(40) (`total_control') _col(60) (`total_treatment'); 

 file close temp;



