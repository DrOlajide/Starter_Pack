*LARGE FIRMS

clear

set more off


cd "C:\Users\tech\OneDrive\KAINOS old\DECKS & Presentations\Papers\Financial Development and the Credit Channel\Data"
use "C:\Users\tech\OneDrive\KAINOS old\DECKS & Presentations\Papers\Financial Development and the Credit Channel\Data\Large firms.dta"

egen companyid=group(company)

egen yearid=group(year)

xtset companyid yearid 

**********************************


*if number of instruments is greater than the number of groups (countries), then use the collapse option to improve the results as below. 
*TWO STEP SYSTEM GMM WITH COLLAPSE OPTION

xtabond2 ik sk ck mpr fdi, gmm(l.ik, collapse) iv(l2.sk l2.ck, equation(level)) nodiffsargan twostep robust orthogonal small
outreg2 using Table1.xls, stats(coef tstat) e(F Sargan Hansen AR1 AR2)replace
xtabond2 ik sk ck mpr fdi c.mpr##c.fdi, gmm(l.ik, collapse) iv(l2.sk l2.ck, equation(level)) nodiffsargan twostep robust orthogonal small
outreg2 using Table1.xls, stats(coef tstat) e(F Sargan Hansen AR1 AR2)append



*INSTRUMENTAL VARIABLE REGRESSION 2SLS
*first stage regression(you need only the F-statistics here)
reg ik l2.sk l2.ck l2.mpr l2.fdi l2.ik   
*Note that the instruments (l2.sk l2.ck l2.mpr l2.fdi l2.ik) in the first regression must be significant

ivregress 2sls ik sk ck mpr fdi (l2.ik = l2.sk l2.ck l2.mpr l2.fdi)
outreg2 using Table1.xls, stats(coef tstat) e(F Durbin Sargan Wald)replace
ivregress 2sls ik sk ck mpr fdi c.mpr##c.fdi (l2.ik = l2.sk l2.ck l2.mpr l2.fdi)
outreg2 using Table1.xls, stats(coef tstat) e(F Durbin Sargan Wald) append

*SMALL FIRMS

clear

set more off


cd "C:\Users\tech\OneDrive\KAINOS old\DECKS & Presentations\Papers\Financial Development and the Credit Channel\Data"
use "C:\Users\tech\OneDrive\KAINOS old\DECKS & Presentations\Papers\Financial Development and the Credit Channel\Data\Small firms.dta"

egen companyid=group(company)

egen yearid=group(year)

xtset companyid yearid 

**********************************


*if number of instruments is greater than the number of groups (countries), then use the collapse option to improve the results as below. 
*TWO STEP SYSTEM GMM WITH COLLAPSE OPTION

xtabond2 ik sk ck mpr fdi, gmm(l.ik, collapse) iv(l2.sk l2.ck, equation(level)) nodiffsargan twostep robust orthogonal small
outreg2 using Table1.xls, stats(coef tstat) e(F Sargan Hansen AR1 AR2)replace
xtabond2 ik sk ck mpr fdi c.mpr##c.fdi, gmm(l.ik, collapse) iv(l2.sk l2.ck, equation(level)) nodiffsargan twostep robust orthogonal small
outreg2 using Table1.xls, stats(coef tstat) e(F Sargan Hansen AR1 AR2)append




*INSTRUMENTAL VARIABLE REGRESSION 2SLS
*first stage regression(you need only the F-statistics here)
reg ik l2.sk l2.ck l2.mpr l2.fdi l2.ik   
*Note that the instruments (l2.sk l2.ck l2.mpr l2.fdi l2.ik) in the first regression must be significant

ivregress 2sls ik sk ck mpr fdi (l2.ik = l2.sk l2.ck l2.mpr l2.fdi)
outreg2 using Table1.xls, stats(coef tstat) e(F Durbin Sargan Wald)replace	
ivregress 2sls ik sk ck mpr fdi c.mpr##c.fdi (l2.ik = l2.sk l2.ck l2.mpr l2.fdi)
outreg2 using Table2.xls, stats (coef tstat) e(F Durbin Sargan Wald)replace


ivregress 2sls ik sk ck mpr fdi (l2.ik = l2.sk l2.ck l2.mpr l2.fdi)
outreg2 using Table1.xls, stats(coef tstat) e(F Durbin Sargan Wald)replace	
ivregress 2sls ik sk ck mpr fdi c.mpr##c.fdi (l2.ik = l2.sk l2.ck l2.mpr l2.fdi)
outreg2 using Table2.xls, stats (coef tstat) e(F Durbin Sargan Wald)replace
