import excel "C:\Users\student\Desktop\Stats assignment\Nasdaq, Inc._StockChart_02_06_2026.xlsx", sheet("Sheet1") firstrow
sum
des
tsset SerialNo
gen lgNYSEIndexValueDaily = log( NYSEIndexValueDaily)
gen lgNASDAQIndexValueDaily = log( NASDAQIndexValueDaily)
ac lgNYSEIndexValueDaily
graph export "C:\Users\student\Desktop\Stats assignment\ac_Graph_nyse.jpg", as(jpg) name("Graph") quality(90)
tsline lgNYSEIndexValueDaily
graph export "C:\Users\student\Desktop\Stats assignment\tsline_Graph_nyse.jpg", as(jpg) name("Graph") quality(90)
reg lgNYSEIndexValueDaily l.lgNYSEIndexValueDaily
dfuller lgNYSEIndexValueDaily
dfuller lgNYSEIndexValueDaily, lags(10)
pac lgNYSEIndexValueDaily
graph export "C:\Users\student\Desktop\Stats assignment\pac_Graph_nyse.jpg", as(jpg) name("Graph") quality(90)
ac d.lgNYSEIndexValueDaily
graph export "C:\Users\student\Desktop\Stats assignment\d.ac_Graph_nyse.jpg", as(jpg) name("Graph") quality(90)
tsline d.lgNYSEIndexValueDaily
graph export "C:\Users\student\Desktop\Stats assignment\d.tsline_Graph_nyse.jpg", as(jpg) name("Graph") quality(90)
reg d.lgNYSEIndexValueDaily d.l.lgNYSEIndexValueDaily
dfuller d.lgNYSEIndexValueDaily
dfuller d.lgNYSEIndexValueDaily, lags(10)
ac lgNASDAQIndexValueDaily
graph export "C:\Users\student\Desktop\Stats assignment\ac_Graph_nasdaq.jpg", as(jpg) name("Graph") quality(90)
tsline lgNASDAQIndexValueDaily
graph export "C:\Users\student\Desktop\Stats assignment\tsline_Graph_nasdaq.jpg", as(jpg) name("Graph") quality(90)
reg lgNASDAQIndexValueDaily l.lgNASDAQIndexValueDaily
dfuller lgNASDAQIndexValueDaily
dfuller lgNASDAQIndexValueDaily, lags(10)
pac lgNASDAQIndexValueDaily
graph export "C:\Users\student\Desktop\Stats assignment\pac_Graph_nasdaq.jpg", as(jpg) name("Graph") quality(90)
ac d.lgNASDAQIndexValueDaily
graph export "C:\Users\student\Desktop\Stats assignment\d.ac_Graph_nasdaq.jpg", as(jpg) name("Graph") quality(90)
tsline d.lgNASDAQIndexValueDaily
graph export "C:\Users\student\Desktop\Stats assignment\d.tsline_Graph_nasdaq.jpg", as(jpg) name("Graph") quality(90)
reg d.lgNASDAQIndexValueDaily d.l.lgNASDAQIndexValueDaily
dfuller d.lgNASDAQIndexValueDaily
dfuller d.lgNASDAQIndexValueDaily, lags(10)
tsline lgNYSEIndexValueDaily lgNASDAQIndexValueDaily
graph export "C:\Users\student\Desktop\Stats assignment\tsline_Graph_nasdaq_vs_nyse.jpg", as(jpg) name("Graph") quality(90)
reg lgNYSEIndexValueDaily lgNASDAQIndexValueDaily
predict resid, residuals
ac resid
graph export "C:\Users\student\Desktop\Stats assignment\ac_Graph_resid.jpg", as(jpg) name("Graph") quality(90)
tsline resid
graph export "C:\Users\student\Desktop\Stats assignment\tsline_Graph_resid.jpg", as(jpg) name("Graph") quality(90)
reg resid l.resid
dfuller resid
dfuller resid, lags(10)
findit egranger
egranger lgNYSEIndexValueDaily lgNASDAQIndexValueDaily, regress
egranger lgNYSEIndexValueDaily lgNASDAQIndexValueDaily, ecm regress
save "C:\Users\student\Desktop\Stats assignment\NYSE vs NASDAQ.dta"
