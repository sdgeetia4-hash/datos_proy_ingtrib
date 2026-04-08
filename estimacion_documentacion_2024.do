
cd "D:\nicolas.fernandez\Mis documentos\OneDrive\OneDrive - SII\proyecciones 2024"

use estimacion2024.dta, clear

tsset fecha


gen renta_gmp=renta-renta_singmp
twoway (line renta_gmp fecha)
correlate pcu renta_gmp tc x pib

g renta_sinfut= renta - fut - r_capitales

g mensual_ppm_sinfut= pagomensual + ppm -fut - r_capitales

g pagomensual_sinfut= pagomensual  -fut - r_capitales

twoway (line pagomensual_sinfut pagomensual fecha)


gen d_2016=0
replace d_2016=1 if fecha==2016

gen d_2018=0
replace d_2018=1 if fecha==2018

gen d_2019=0
replace d_2019=1 if fecha==2019

gen d_2021=0
replace d_2021=1 if fecha==2021

gen d_2020=0
replace d_2020=1 if fecha==2020

gen d_2022=0
replace d_2022=1 if fecha==2022

gen d_2023=0
replace d_2023=1 if fecha==2023

g iva_pib= iva/(pib*1000)
g iva_cp= iva/(cp*1000)
g iva_dd=iva/(cp*1000)

/*
datos ipom septiembre 2024


*/
/*
fecha	dda	       ct	    cp	  fbc	   x	m        pib
2023	278188	213488	170918	64699.9	79362	71610.5 281870

pcu	poil
3.84805	77.6733

*/

replace cp=170918*(1+0.039+0.017) if fecha==2024
replace cp=(170918*(1+0.039+0.017))*(1+0.043+0.019) if fecha==2025

replace x=79362*(1+0.039+0.061) if fecha==2024
replace x=(79362*(1+0.039+0.061))*(1+0.043+0.032) if fecha==2025


replace ct=213488*(1+0.039+0.02) if fecha==2024
replace ct=(213488*(1+0.039+0.02))*(1+0.043+0.017) if fecha==2025


replace pib=281870*(1+0.039+0.025) if fecha==2024
replace pib=(281870*(1+0.039+0.025))*(1+0.043+0.02) if fecha==2025

replace m=71610.5*(1+0.039+0.029) if fecha==2024
replace m=(71610.5*(1+0.039+0.029))*(1+0.043+0.045) if fecha==2025

replace fbc=64699.9*(1+0.039-0.008) if fecha==2024
replace fbc=(64699.9*(1+0.039-0.008))*(1+0.043+0.051) if fecha==2025

replace pcu=4.15 if fecha==2024
replace pcu=4.25 if fecha==2025

replace poil=80 if fecha==2024
replace poil=76 if fecha==2025

replace tc=916 if fecha==2024
replace tc=876 if fecha==2025

replace dda=278188*(1+0.039+0.013) if fecha==2024
replace dda=(278188*(1+0.039+0.013))*(1+0.043+0.025) if fecha==2025

g pib_01= pib[_n-1]

g pib_crec=pib/pib_01-1
replace pib_crec = 0.1522 if fecha==2010

g crec_ppm=ppm/ppm[_n-1]-1

g ajuste_tasappm= pib_crec - crec_ppm // indica qsi es que hay que subir o bajar la tasa de ppm 

g subirppm=0
replace subirppm=1 if pib_crec> crec_ppm 

gen d_pcu=0
replace d_pcu=1 if fecha>=2016 & fecha<=2019
g pcu_2016_2019=d_pcu*pcu

format %10.0g renta anual pagomensual ppm iva total renta_singmp anual_singmp impuestos sistemasdepago pagomennsual_singmp r_capitales fut resto ppm_singmp renta_gmp renta_sinfut mensual_ppm
/*
label var fecha "año"
label var  renta "imptos. a la renta"
label var iva "IVA"
label var pib "PIB"
label var  m "Import."
label var  t "Tasa IVA"
label var  tc "Tipo de cambio"
label var  pcu "Precio cobre"
label var cp "Consumo Privado"
label var cf "consumo total"
label var  tr "tasa 1a categoria"
label var  lrenta "ln imptos. a la renta"
label var  liva "ln IVA"
label var  lpib "ln PIB"
label var lm "ln import."
label var lt "ln tasa IVA"
label var  ltc "ln tipo de cambio"
label var  lpcu "ln precio cobre"
label var  lcp "ln consumo privado"
label var dec_anual "Declaración Anual"
*/


/*Estimación del agregado de impuestos a la renta*/


*prais renta pib pcu L.tr d_2022 L.anual L.pagomensual, vce(r)


prais renta pib  L.tr d_2022 , vce(r)
predictnl f_renta= xb(), ci(f_renta_l f_renta_h)
format %15.0f f_renta f_renta_l f_renta_h
twoway (connected renta fecha , msize(vsmall)) (line f_renta fecha,  lcolor(black) lwidth(medium) lpattern(vshortdash)) (line f_renta_l fecha,  lcolor(black) lwidth(medium) lpattern(dot)) (line f_renta_h fecha,  lcolor(black) lwidth(medium) lpattern(dot)) if fecha>=(2005), title (Proyección de la recaudación de impuestos a la renta)  ylabel(#4) ytitle(Millones de pesos) xtitle(Año)
list fecha renta f_renta f_renta_l f_renta_h if fecha>=(2007),  sep (0) 
*line renta f_renta fecha if fecha>=2000
*replace renta=f_renta if fecha==2012
drop  f_renta f_renta_l f_renta_h

prais renta_singmp pib  L.tr d_2022 , vce(r)
predictnl f_renta= xb(), ci(f_renta_l f_renta_h)
format %15.0f f_renta f_renta_l f_renta_h
twoway (connected renta_singmp fecha , msize(vsmall)) (line f_renta fecha,  lcolor(black) lwidth(medium) lpattern(vshortdash)) (line f_renta_l fecha,  lcolor(black) lwidth(medium) lpattern(dot)) (line f_renta_h fecha,  lcolor(black) lwidth(medium) lpattern(dot)) if fecha>=(2005), title (Proyección de la recaudación de impuestos a la renta)  ylabel(#4) ytitle(Millones de pesos) xtitle(Año)
list fecha renta_singmp f_renta f_renta_l f_renta_h if fecha>=(2007),  sep (0) 
*line renta f_renta fecha if fecha>=2000
*replace renta=f_renta if fecha==2012
drop  f_renta f_renta_l f_renta_h


//ppm


prais ppm L.pib_crec pib d_2019 d_2020 if fecha<2023  , vce(r)
predictnl f_ppm= xb(), ci(f_ppm_l f_ppm_h)
format %15.0f f_ppm f_ppm_l f_ppm_h
twoway (connected ppm fecha , msize(vsmall)) (line f_ppm fecha,  lcolor(black) lwidth(medium) lpattern(vshortdash)) (line f_ppm_l fecha,  lcolor(black) lwidth(medium) lpattern(dot)) (line f_ppm_h fecha,  lcolor(black) lwidth(medium) lpattern(dot)) if fecha>=(2005), title (Proyección de la recaudación de ppm)  ylabel(#4) ytitle(Millones de pesos) xtitle(Año)
list fecha ppm f_ppm f_ppm_l f_ppm_h if fecha>=(2007),  sep (0) 
*line renta f_renta fecha if fecha>=2000
*replace renta=f_renta if fecha==2012
drop  f_ppm f_ppm_l f_ppm_h


prais ppm L.pib_crec pib d_2019 L.pcu  , vce(r)
predictnl f_ppm= xb(), ci(f_ppm_l f_ppm_h)
format %15.0f f_ppm f_ppm_l f_ppm_h
twoway (connected ppm fecha , msize(vsmall)) (line f_ppm fecha,  lcolor(black) lwidth(medium) lpattern(vshortdash)) (line f_ppm_l fecha,  lcolor(black) lwidth(medium) lpattern(dot)) (line f_ppm_h fecha,  lcolor(black) lwidth(medium) lpattern(dot)) if fecha>=(2005), title (Proyección de la recaudación de ppm)  ylabel(#4) ytitle(Millones de pesos) xtitle(Año)
list fecha ppm f_ppm f_ppm_l f_ppm_h if fecha>=(2007),  sep (0) 
*line renta f_renta fecha if fecha>=2000
*replace renta=f_renta if fecha==2012
drop  f_ppm f_ppm_l f_ppm_h


//pagomensual_sinfut
correlate pagomensual_sinfut dda x pib m fbc L.subirppm L.or_positiva poil pcu tr


prais pagomensual_sinfut  pib d_2018 L.pcu if fecha<2023  , vce(r)
predictnl f_ppm= xb(), ci(f_ppm_l f_ppm_h)
format %15.0f f_ppm f_ppm_l f_ppm_h
twoway (connected pagomensual_sinfut fecha , msize(vsmall)) (line f_ppm fecha,  lcolor(black) lwidth(medium) lpattern(vshortdash)) (line f_ppm_l fecha,  lcolor(black) lwidth(medium) lpattern(dot)) (line f_ppm_h fecha,  lcolor(black) lwidth(medium) lpattern(dot)) if fecha>=(2005), title (Proyección de la recaudación depago menusal)  ylabel(#4) ytitle(Millones de pesos) xtitle(Año)
list fecha pagomensual_sinfut f_ppm f_ppm_l f_ppm_h if fecha>=(2007),  sep (0) 
*line renta f_renta fecha if fecha>=2000
*replace renta=f_renta if fecha==2012
drop  f_ppm f_ppm_l f_ppm_h
/*
prais pagomensual_sinfut  dda d_2018  if fecha<2023  , vce(r)
predictnl f_ppm= xb(), ci(f_ppm_l f_ppm_h)
format %15.0f f_ppm f_ppm_l f_ppm_h
twoway (connected pagomensual_sinfut fecha , msize(vsmall)) (line f_ppm fecha,  lcolor(black) lwidth(medium) lpattern(vshortdash)) (line f_ppm_l fecha,  lcolor(black) lwidth(medium) lpattern(dot)) (line f_ppm_h fecha,  lcolor(black) lwidth(medium) lpattern(dot)) if fecha>=(2005), title (Proyección de la recaudación de ppm)  ylabel(#4) ytitle(Millones de pesos) xtitle(Año)
list fecha pagomensual_sinfut f_ppm f_ppm_l f_ppm_h if fecha>=(2007),  sep (0) 
*line renta f_renta fecha if fecha>=2000
*replace renta=f_renta if fecha==2012
drop  f_ppm f_ppm_l f_ppm_h
*/

//ANUAL
correlate anual ppm L.ppm dda L.pib_crec L.pib m  subirppm or_positiva poil pcu tr
replace or_positiva = 1 in 16

prais anual L.pib_crec d_2020 pcu if fecha<2022   , vce(r)
predictnl f_ppm= xb(), ci(f_ppm_l f_ppm_h)
format %15.0f f_ppm f_ppm_l f_ppm_h
twoway (connected anual fecha , msize(vsmall)) (line f_ppm fecha,  lcolor(black) lwidth(medium) lpattern(vshortdash)) (line f_ppm_l fecha,  lcolor(black) lwidth(medium) lpattern(dot)) (line f_ppm_h fecha,  lcolor(black) lwidth(medium) lpattern(dot)) if fecha>=(2005), title (Proyección de la recaudación de ppm)  ylabel(#4) ytitle(Millones de pesos) xtitle(Año)
list fecha anual f_ppm f_ppm_l f_ppm_h if fecha>=(2007),  sep (0) 
drop  f_ppm f_ppm_l f_ppm_h




















































************************************************************************************************
************************************************************************************************
************************************************************************************************
// agrupe mesual y ppm y le reste lo del fut y la r de capitales 
correlate ppm dda x pib m fbc L.subirppm L.or_positiva poil pcu tr

//el modelo de colb da: pib x m y despues ct, y despues tc

twoway (connected anual fecha , msize(vsmall)) (line mensual_ppm_sinfut fecha,  lcolor(black) lwidth(medium) lpattern(vshortdash))   if fecha>=(2005), title (Proyección de la recaudación de impuestos a la renta)  ylabel(#4) ytitle(Millones de pesos) xtitle(Año)

twoway (connected anual fecha)
*1.

prais mensual_ppm_sinfut L.pib_crec pib d_2020 d_2018 if fecha<2023    , vce(r) //se puede sacar la dummy 2018
predictnl f_ppm= xb(), ci(f_ppm_l f_ppm_h)
format %15.0f f_ppm f_ppm_l f_ppm_h
twoway (connected mensual_ppm_sinfut fecha , msize(vsmall)) (line f_ppm fecha,  lcolor(black) lwidth(medium) lpattern(vshortdash)) (line f_ppm_l fecha,  lcolor(black) lwidth(medium) lpattern(dot)) (line f_ppm_h fecha,  lcolor(black) lwidth(medium) lpattern(dot)) if fecha>=(2005), title (Proyección de la recaudación de ppm)  ylabel(#4) ytitle(Millones de pesos) xtitle(Año)
list fecha mensual_ppm_sinfut f_ppm f_ppm_l f_ppm_h if fecha>=(2007),  sep (0) 
drop  f_ppm f_ppm_l f_ppm_h


*2.
prais mensual_ppm_sinfut L.pib_crec pib  d_2018  L.pcu   , vce(r)
predictnl f_ppm= xb(), ci(f_ppm_l f_ppm_h)
format %15.0f f_ppm f_ppm_l f_ppm_h
twoway (connected mensual_ppm_sinfut fecha , msize(vsmall)) (line f_ppm fecha,  lcolor(black) lwidth(medium) lpattern(vshortdash)) (line f_ppm_l fecha,  lcolor(black) lwidth(medium) lpattern(dot)) (line f_ppm_h fecha,  lcolor(black) lwidth(medium) lpattern(dot)) if fecha>=(2005), title (Proyección de la recaudación de ppm)  ylabel(#4) ytitle(Millones de pesos) xtitle(Año)
list fecha mensual_ppm_sinfut f_ppm f_ppm_l f_ppm_h if fecha>=(2007),  sep (0) 
drop  f_ppm f_ppm_l f_ppm_h



replace pagomensual_sinfut=8221443 if fecha==2024
replace pagomensual_sinfut=8831399 if fecha==2025

replace ppm=15879715 if fecha==2024
replace ppm=17166510 if fecha==2025
 
replace mensual_ppm_sinfut=23942294 if fecha==2024
replace mensual_ppm_sinfut=25553648 if fecha==2025





/*
prais anual L.pib L2.pib L.ppm L2.ppm  if fecha<2022 ,  vce(r)
predictnl f_ppm= xb(), ci(f_ppm_l f_ppm_h)
format %15.0f f_ppm f_ppm_l f_ppm_h
twoway (connected anual fecha , msize(vsmall)) (line f_ppm fecha,  lcolor(black) lwidth(medium) lpattern(vshortdash)) (line f_ppm_l fecha,  lcolor(black) lwidth(medium) lpattern(dot)) (line f_ppm_h fecha,  lcolor(black) lwidth(medium) lpattern(dot)) if fecha>=(2005), title (Proyección de la recaudación de ppm)  ylabel(#4) ytitle(Millones de pesos) xtitle(Año)
list fecha anual f_ppm f_ppm_l f_ppm_h if fecha>=(2007),  sep (0) 
drop  f_ppm f_ppm_l f_ppm_h


prais anual  L.ppm L.pib_crec  L2.pib pcu    if fecha<2022  , vce(r)
predictnl f_ppm= xb(), ci(f_ppm_l f_ppm_h)
format %15.0f f_ppm f_ppm_l f_ppm_h
twoway (connected anual fecha , msize(vsmall)) (line f_ppm fecha,  lcolor(black) lwidth(medium) lpattern(vshortdash)) (line f_ppm_l fecha,  lcolor(black) lwidth(medium) lpattern(dot)) (line f_ppm_h fecha,  lcolor(black) lwidth(medium) lpattern(dot)) if fecha>=(2005), title (Proyección de la recaudación de ppm)  ylabel(#4) ytitle(Millones de pesos) xtitle(Año)
list fecha anual f_ppm f_ppm_l f_ppm_h if fecha>=(2007),  sep (0) 
drop  f_ppm f_ppm_l f_ppm_h


arima anual L.pib_crec if fecha<2022, arima(1,0,0)
predict resto2, xb
list fecha anual  resto2
drop resto2


*/













/*Estimación de pagos del año*/

prais lrenta_anno lpib lpcu ltr d_2007_2008, vce(r) nolog /*Este ajusta muy bien*/
*outreg2 using renta.doc, append
predictnl f_ra= xb(), ci(f_ra_l f_ra_h)
format %15.0f f_ra f_ra_l f_ra_h
replace f_ra=exp(f_ra)
replace f_ra_l=exp(f_ra_l) 
replace f_ra_h=exp(f_ra_h)

label var f_ra "Proy. Renta en el Año"
twoway (connected renta_anno fecha , msize(vsmall)) (line f_ra fecha, lcolor(black) lwidth(medium) lpattern(vshortdash)) (line f_ra_l fecha,  lcolor(black) lwidth(medium) lpattern(dot)) (line f_ra_h fecha,  lcolor(black) lwidth(medium) lpattern(dot))   if fecha>=2000, title (Proyección de los Pagos del Año de Renta) ylabel(#4) ytitle(Millones de pesos) xtitle(Año)
*graph save Graph renta_anno.gph, replace
list fecha renta_anno f_ra if fecha>=2005
drop f_ra f_ra_l f_ra_h



//ppm sin gmp
correlate ppm_singmp dda x pib m fbc L.subirppm L.or_positiva poil 
correlate ppm dda x pib m fbc L.subirppm L.or_positiva poil 


prais ppm_singmp dda  L.subirppm d_2020 L.fbc, vce(r)
*prais lrenta lpib L.lppm L.dec_anual d_2007 lpcu_2005_2012 , r nolog
*prais lrenta lpib ltr lpcu d_2007_2012

predictnl f_ppm= xb(), ci(f_ppm_l f_ppm_h)
format %15.0f f_ppm f_ppm_l f_ppm_h
twoway (connected ppm_singmp fecha , msize(vsmall)) (line f_ppm fecha,  lcolor(black) lwidth(medium) lpattern(vshortdash)) (line f_ppm_l fecha,  lcolor(black) lwidth(medium) lpattern(dot)) (line f_ppm_h fecha,  lcolor(black) lwidth(medium) lpattern(dot)) if fecha>=(2005), title (Proyección de la recaudación de ppm)  ylabel(#4) ytitle(Millones de pesos) xtitle(Año)
list fecha ppm_singmp f_ppm f_ppm_l f_ppm_h if fecha>=(2007),  sep (0) 
*line renta f_renta fecha if fecha>=2000
*replace renta=f_renta if fecha==2012
drop  f_ppm f_ppm_l f_ppm_h

//pago mensual

correlate pagomensual dda x pib m fbc tc pcu poil 
correlate resto dda x pib m fbc tc pcu poil

twoway (line pagomensual fecha) (line resto fecha)

prais resto pib  d_2018 fbc , vce(r)
*prais lrenta lpib L.lppm L.dec_anual d_2007 lpcu_2005_2012 , r nolog
*prais lrenta lpib ltr lpcu d_2007_2012

predictnl f_ppm= xb(), ci(f_ppm_l f_ppm_h)
format %15.0f f_ppm f_ppm_l f_ppm_h
twoway (connected resto fecha , msize(vsmall)) (line f_ppm fecha,  lcolor(black) lwidth(medium) lpattern(vshortdash)) (line f_ppm_l fecha,  lcolor(black) lwidth(medium) lpattern(dot)) (line f_ppm_h fecha,  lcolor(black) lwidth(medium) lpattern(dot)) if fecha>=(2005), title (Proyección de la recaudación de ppm)  ylabel(#4) ytitle(Millones de pesos) xtitle(Año)
list fecha resto f_ppm f_ppm_l f_ppm_h if fecha>=(2007),  sep (0) 
*line renta f_renta fecha if fecha>=2000
*replace renta=f_renta if fecha==2012
drop  f_ppm f_ppm_l f_ppm_h


arima resto pib_crec , arima(1,0,0)
predict resto2, xb
list fecha resto  resto2
drop resto2




arima ppm_singmp  pib L.tr L.subirppm d_2022, arima(1,0,0)
predict iva2, xb
list ppm_singmp  iva2
drop iva2



// renta agregada GMP
correlate pcu renta_gmp tc x pib


prais renta_gmp   pcu  d_2016 , vce(r)
predictnl f_renta= xb(), ci(f_renta_l f_renta_h)
format %15.0f f_renta f_renta_l f_renta_h
twoway (connected renta_gmp fecha , msize(vsmall)) (line f_renta fecha,  lcolor(black) lwidth(medium) lpattern(vshortdash)) (line f_renta_l fecha,  lcolor(black) lwidth(medium) lpattern(dot)) (line f_renta_h fecha,  lcolor(black) lwidth(medium) lpattern(dot)) if fecha>=(2005), title (Proyección de la recaudación de impuestos a la renta)  ylabel(#4) ytitle(Millones de pesos) xtitle(Año)
list fecha renta_gmp f_renta f_renta_l f_renta_h if fecha>=(2007),  sep (0) 
*line renta f_renta fecha if fecha>=2000
*replace renta=f_renta if fecha==2012
drop  f_renta f_renta_l f_renta_h





/*Estimaciones de IVA*/

/*Prais*/

prais iva cp L.cp m  d_2021 d_2022 , vce(r)
*prais iva cp L.cp m  d_2021 d_2022 if fecha<2023, vce(r)
/*outreg using estimaciones_iva.doc, replace*/
predictnl f_iva= xb(), ci(f_iva_l f_iva_h)
format %15.0f f_iva f_iva_l f_iva_h
twoway (connected iva fecha , msize(vsmall)) (line f_iva fecha,  lcolor(black) lwidth(medium) lpattern(vshortdash)) (line f_iva_l fecha,  lcolor(black) lwidth(medium) lpattern(dot)) (line f_iva_h fecha,  lcolor(black) lwidth(medium) lpattern(dot)) if fecha>=(2010), title (Proyección de la recaudación de IVA)  ylabel(#4) ytitle(Millones de pesos) xtitle(Año)
list fecha iva f_iva f_iva_l f_iva_h if fecha>=(2005)
drop  f_iva f_iva_l f_iva_h



prais iva cp m  d_2021 if fecha<2023 , vce(r)
*prais iva cp m  d_2021 if fecha<2023 , vce(r)
predictnl f_iva= xb(), ci(f_iva_l f_iva_h)
format %15.0f f_iva f_iva_l f_iva_h
twoway (connected iva fecha , msize(vsmall)) (line f_iva fecha,  lcolor(black) lwidth(medium) lpattern(vshortdash)) (line f_iva_l fecha,  lcolor(black) lwidth(medium) lpattern(dot)) (line f_iva_h fecha,  lcolor(black) lwidth(medium) lpattern(dot)) if fecha>=(2010), title (Proyección de la recaudación de IVA)  ylabel(#4) ytitle(Millones de pesos) xtitle(Año)
list fecha iva f_iva f_iva_l f_iva_h if fecha>=(2005)
drop  f_iva f_iva_l f_iva_h

/*

prais iva cp m  d_2021 d_2022 , vce(r)
predictnl f_iva= xb(), ci(f_iva_l f_iva_h)
format %15.0f f_iva f_iva_l f_iva_h
twoway (connected iva fecha , msize(vsmall)) (line f_iva fecha,  lcolor(black) lwidth(medium) lpattern(vshortdash)) (line f_iva_l fecha,  lcolor(black) lwidth(medium) lpattern(dot)) (line f_iva_h fecha,  lcolor(black) lwidth(medium) lpattern(dot)) if fecha>=(2010), title (Proyección de la recaudación de IVA)  ylabel(#4) ytitle(Millones de pesos) xtitle(Año)
list fecha iva f_iva f_iva_l f_iva_h if fecha>=(2005)
drop  f_iva f_iva_l f_iva_h




prais iva_cp cp m d_2021 d_2022 , vce(r)

predictnl f_iva= xb(), ci(f_iva_l f_iva_h)
format %15.0f f_iva f_iva_l f_iva_h
twoway (connected iva fecha , msize(vsmall)) (line f_iva fecha,  lcolor(black) lwidth(medium) lpattern(vshortdash)) (line f_iva_l fecha,  lcolor(black) lwidth(medium) lpattern(dot)) (line f_iva_h fecha,  lcolor(black) lwidth(medium) lpattern(dot)) if fecha>=(2015), title (Proyección de la recaudación de IVA)  ylabel(#4) ytitle(Millones de pesos) xtitle(Año)
list fecha iva f_iva f_iva_l f_iva_h if fecha>=(2005)

*replace iva=f_iva if fecha==2012

drop  f_iva f_iva_l f_iva_h
*/



//arimas

*arima iva, arima(1,0,0)
arima iva cp m d_2021, arima(1,0,0)
predict iva2, xb
list iva iva2
drop iva2



arima iva_pib m d_2021, arima(1,0,0)
predict iva2, xb
list iva_pib iva2
drop iva2

arima iva_cp  m d_2021, arima(1,1,0)
predict iva2, xb
list iva_cp iva2
drop iva2

/*
predict f_iva1, xb
label var f_iva1 "Prais"
twoway (scatter  iva fecha) (line f_iva1 fecha,  lcolor(black) lwidth(medium) lpattern(vshortdash)) if fecha>=2005, title (Proyección de la recaudación de IVA)  ylabel(#4) ytitle(Millones de pesos) xtitle(Año)
list fecha iva f_iva1 if fecha>=2005
drop f_iva1
*/

/*Estimaciones de Renta*/


/*EStimaciones de renta por partes*/



/*Estimación de declaración anual*/

prais dec_anual L.pib_inf L2.pib_inf L.ppm_inf L2.ppm_inf L2.dec_anual d_2007, r nolog
*outreg2 using renta.doc, replace

predict f_dec, xb
predict f_dec_e, stdp
label var f_dec "Proy. Decl. Anual"
gen f_dec_l= f_dec-1.96*f_dec_e
gen f_dec_h= f_dec+1.96*f_dec_e
format %15.0f f_dec f_dec_l f_dec_h
twoway (connected  dec_anual fecha , msize(vsmall))   (line f_dec fecha, lcolor(black) lwidth(medium) lpattern(vshortdash)) (line f_dec_l fecha,  lcolor(black) lwidth(medium) lpattern(dot)) (line f_dec_h fecha,  lcolor(black) lwidth(medium) lpattern(dot))  if fecha>=2005, title (Proyección de la Declaración Anual de Renta) ylabel(#4) ytitle(Millones de pesos) xtitle(Año)
*graph save Graph dec_anual.gph, replace
*list fecha dec_anual f_dec f_dec_l f_dec_h  if fecha>=2005
*drop f_dec f_dec_l f_dec_h f_dec_e


/*Estimación de pagos del año*/

prais lrenta_anno lpib lpcu ltr d_2007_2008, vce(r) nolog /*Este ajusta muy bien*/
*outreg2 using renta.doc, append
predictnl f_ra= xb(), ci(f_ra_l f_ra_h)
format %15.0f f_ra f_ra_l f_ra_h
replace f_ra=exp(f_ra)
replace f_ra_l=exp(f_ra_l) 
replace f_ra_h=exp(f_ra_h)

label var f_ra "Proy. Renta en el Año"
twoway (connected renta_anno fecha , msize(vsmall)) (line f_ra fecha, lcolor(black) lwidth(medium) lpattern(vshortdash)) (line f_ra_l fecha,  lcolor(black) lwidth(medium) lpattern(dot)) (line f_ra_h fecha,  lcolor(black) lwidth(medium) lpattern(dot))   if fecha>=2000, title (Proyección de los Pagos del Año de Renta) ylabel(#4) ytitle(Millones de pesos) xtitle(Año)
*graph save Graph renta_anno.gph, replace
list fecha renta_anno f_ra if fecha>=2005
drop f_ra f_ra_l f_ra_h


gen f_renta=f_ra+f_dec
gen f_renta_l=f_ra_l+f_dec_l
gen f_renta_h=f_ra_h+f_dec_h
label var f_renta "Proy. Renta"

list fecha renta f_renta f_renta_l f_renta_h if fecha>=2007

twoway (connected renta fecha , msize(vsmall)) (line f_renta fecha, lcolor(black) lwidth(medium) lpattern(vshortdash)) (line f_renta_l fecha,  lcolor(black) lwidth(medium) lpattern(dot)) (line f_renta_h fecha,  lcolor(black) lwidth(medium) lpattern(dot))   if fecha>=2007, title (Proyección de los Ingresos Tributarios Renta) ylabel(#4) ytitle(Millones de pesos) xtitle(Año)

*graph save Graph renta.gph, replace

replace renta=f_renta if fecha==2012

drop  f_dec f_dec_e f_dec_l f_dec_h f_ra f_ra_l f_ra_h f_renta f_renta_l f_renta_h

/*Estimación del agregado de impuestos a la renta*/


prais lrenta lpib L.lppm L.dec_anual d_2007 lpcu_2005_2012 , r nolog
*prais lrenta lpib ltr lpcu d_2007_2012

predictnl f_renta= xb(), ci(f_renta_l f_renta_h)
replace f_renta=exp(f_renta)
replace f_renta_l=exp(f_renta_l)
replace f_renta_h=exp(f_renta_h)

format %15.0f f_renta f_renta_l f_renta_h
twoway (connected renta fecha , msize(vsmall)) (line f_renta fecha,  lcolor(black) lwidth(medium) lpattern(vshortdash)) (line f_renta_l fecha,  lcolor(black) lwidth(medium) lpattern(dot)) (line f_renta_h fecha,  lcolor(black) lwidth(medium) lpattern(dot)) if fecha>=(2005), title (Proyección de la recaudación de impuestos a la renta)  ylabel(#4) ytitle(Millones de pesos) xtitle(Año)
list fecha renta f_renta f_renta_l f_renta_h if fecha>=(2007),  sep (0) 
*line renta f_renta fecha if fecha>=2000
*replace renta=f_renta if fecha==2012
drop  f_renta f_renta_l f_renta_h



/*Tabaco*/

arima tabaco tendencia, arima(1,0,1) nolog


predict f_tabaco, y
predict f_te, mse
gen f_tabaco_l=f_tabaco - 1.96*sqrt(f_te)
gen f_tabaco_h=f_tabaco + 1.96*sqrt(f_te)

drop  f_te
list fecha tabaco f_tabaco f_tabaco_l f_tabaco_h if fecha>=tq(2011q1)
twoway (connected tabaco fecha  if fecha>=2005, msize(vsmall)) (connected f_tabaco fecha if fecha>=2005, lcolor(black) lwidth(medium) lpattern(vshortdash)) (line f_tabaco_l fecha if fecha>=2005,  lcolor(black) lwidth(medium) lpattern(dot)) (line f_tabaco_h fecha,  lcolor(black) lwidth(medium) lpattern(dot))   if fecha>=2005, title (Tabaco) ylabel(#4) ytitle(Millones de Pesos) xtitle(Año)
graph save Graph tabaco.gph, replace
drop  f_tabaco f_tabaco_l f_tabaco_h

/*Combustibles*/

prais lcomb lpib, r

predictnl f_comb= xb(), ci(f_comb_l f_comb_h)
replace f_comb=exp(f_comb)
replace f_comb_l=exp(f_comb_l)
replace f_comb_h=exp(f_comb_h)

format %15.0f f_comb f_comb_l f_comb_h
twoway (connected comb fecha , msize(vsmall)) (connected f_comb fecha,  lcolor(black) lwidth(medium) lpattern(vshortdash)) (line f_comb_l fecha,  lcolor(black) lwidth(medium) lpattern(dot)) (line f_comb_h fecha,  lcolor(black) lwidth(medium) lpattern(dot)) if fecha>=(2005), title (Combustibles)  ylabel(#4) ytitle(Millones de pesos) xtitle(Año)
graph save Graph combustible.gph, replace
list fecha comb f_comb f_comb_l f_comb_h if fecha>=(2007),  sep (0) 
drop  f_comb f_comb_l f_comb_h


/*Actos Jurídicos*/

prais lact_jur lpib d_2009 d_2010_2012, r nolog


predictnl f_act_jur= xb(), ci(f_act_jur_l f_act_jur_h)
replace f_act_jur=exp(f_act_jur)
replace f_act_jur_l=exp(f_act_jur_l)
replace f_act_jur_h=exp(f_act_jur_h)

format %15.0f f_act_jur f_act_jur_l f_act_jur_h
twoway (connected act_jur fecha , msize(vsmall)) (connected f_act_jur fecha,  lcolor(black) lwidth(medium) lpattern(vshortdash)) (line f_act_jur_l fecha,  lcolor(black) lwidth(medium) lpattern(dot)) (line f_act_jur_h fecha,  lcolor(black) lwidth(medium) lpattern(dot)) if fecha>=(2005), title (Actos Jurídicos)  ylabel(#4) ytitle(Millones de pesos) xtitle(Año)
graph save Graph act_jur.gph, replace
list fecha act_jur f_act_jur f_act_jur_l f_act_jur_h if fecha>=(2007),  sep (0) 
drop  f_act_jur f_act_jur_l f_act_jur_h



/*Comercio Exterior*/

prais lcom_ext lm lm_2000_2012 lpib d_2000_2012 d_2009 d_2010_2012, r nolog

predictnl f_com_ext= xb(), ci(f_com_ext_l f_com_ext_h)
replace f_com_ext=exp(f_com_ext)
replace f_com_ext_l=exp(f_com_ext_l)
replace f_com_ext_h=exp(f_com_ext_h)

format %15.0f f_com_ext f_com_ext_l f_com_ext_h
twoway (connected com_ext fecha , msize(vsmall)) (connected f_com_ext fecha,  lcolor(black) lwidth(medium) lpattern(vshortdash)) (line f_com_ext_l fecha,  lcolor(black) lwidth(medium) lpattern(dot)) (line f_com_ext_h fecha,  lcolor(black) lwidth(medium) lpattern(dot)) if fecha>=(2005), title (Comercio Exterior)  ylabel(#4) ytitle(Millones de pesos) xtitle(Año)
graph save Graph com_ext.gph, replace
list fecha com_ext f_com_ext f_com_ext_l f_com_ext_h if fecha>=(2007),  sep (0) 
drop  f_com_ext f_com_ext_l f_com_ext_h




/*Otros*/



prais otros L(1).total L(1).iva L(1).renta L(0).pib, r nolog

predict f_otros, xb
predict f_otros_e, stdp
label var f_otros "Proy. otrosl. Anual"
gen f_otros_l= f_otros-1.96*f_otros_e
gen f_otros_h= f_otros+1.96*f_otros_e
format %15.0f f_otros f_otros_l f_otros_h
list fecha otros f_otros f_otros_l f_otros_h if fecha>=2007
twoway (connected  otros fecha , msize(vsmall))   (line f_otros fecha, lcolor(black) lwidth(medium) lpattern(vshortdash)) (line f_otros_l fecha,  lcolor(black) lwidth(medium) lpattern(dot)) (line f_otros_h fecha,  lcolor(black) lwidth(medium) lpattern(dot))  if fecha>=2000, title (Otros) ylabel(#4) ytitle(Millones de pesos) xtitle(Año)
drop  f_otros f_otros_e f_otros_l f_otros_h



tssmooth ma ma_otros = otros, window(3)
list fecha otros ma_otros if fecha>=2007
twoway (connected otros fecha , msize(vsmall)) (connected ma_otros fecha,  lcolor(black) lwidth(medium) lpattern(vshortdash)) if fecha>=(2005), title (Otros)  ylabel(#4) ytitle(Millones de pesos) xtitle(Año)
graph save Graph otros.gph, replace
drop ma_otros

graph combine tabaco.gph combustible.gph act_jur.gph com_ext.gph otros.gph, title(Proyección de Recaudación Tributaria Otros)

/*TOTAL*/
replace renta=8657595 if fecha==2012
replace iva= 10402866 if fecha==2012
replace lrenta_2007_2012=ln(renta)*d_2007_2012
replace liva_2007_2012=ln(iva)*d_2007_2012
replace liva=ln(iva)
replace lrenta=ln(renta)


*prais total iva renta  d_iva_2007_2012 d_renta_2007_2012 tabaco combustible act_jur , r nolog
*prais total iva renta  tabaco combustible act_jur , r nolog
*prais ltotal liva lrenta  ltabaco lcombustible lact_jur lrenta_2007_2012 liva_2007_2012, r nolog


prais ltotal lrenta liva lrenta_2007_2012 liva_2007_2012, r nolog


predictnl f_total= xb(), ci(f_total_l f_total_h)
replace f_total=exp(f_total)
replace f_total_l=exp(f_total_l)
replace f_total_h=exp(f_total_h)

twoway (connected total fecha , msize(vsmall)) (line f_total fecha, lcolor(black) lwidth(medium) lpattern(vshortdash)) (line f_total_l fecha,  lcolor(black) lwidth(medium) lpattern(dot)) (line f_total_h fecha,  lcolor(black) lwidth(medium) lpattern(dot))   if fecha>=2007, title (Proyección de los Ingresos Tributarios Totales) ylabel(#4) ytitle(Millones de pesos) xtitle(Año)
line total f_total f_total_l f_total_h fecha if fecha>=2007
format %15.0f  f_total f_total_l f_total_h

list fecha total f_total f_total_l f_total_h  if fecha>=2010

replace renta=. if fecha==2012
replace iva=. if fecha==2012
replace lrenta_2007_2012=. if fecha==2012
replace liva_2007_2012=. if fecha==2012
replace liva=. if fecha==2012
replace lrenta=. if fecha==2012


drop  f_total f_total_l f_total_h




/*

gen liva=ln(iva)
gen lrenta=ln(renta)

gen lpib_2005_2012=lpib*d_2005_2012
gen d_crisis_asiatica=0
replace d_crisis_asiatica=1 if fecha>=1998 & fecha<=1999
gen d_crisis_subprime=0
replace d_crisis_subprime=1 if fecha>=2008 & fecha<=2010
gen d_2000_2012=0
replace d_2000_2012=1 if fecha>=2000
gen lpib_2000_2012=lpib*d_2000_2012
gen lpcu_2000_2012=lpcu*d_2000_2012
gen d_2002_2012=0
replace d_2002_2012=1 if fecha>=2002
gen lpib_2002_2012=lpib*d_2002_2012
gen lpcu_2002_2012=lpcu*d_2002_2012

hprescott  pib, stub(pib_hp)
drop pib_hp_pib_1
gen lciclo=ln( pib_hp_pib_sm_1/pib)

gen lpib_01= lpib[_n-1]
gen lpcu_01=lpcu[_n-1]
gen ltr_01=ltr[_n-1]
gen trend= fecha-1980

gen pib_inf=pib_2*(1+ infl)
gen lpib_inf=ln( pib_2*(1+ infl))

gen renta_anno= ppm+ dec_pago_mensual
gen lrenta_Anno=ln( renta_anno)

gen crec_pib_inf = pib_inf/ pib_inf-1
gen ppm_inf=ppm*(1+inf)
gen ratio_ppm_pib_tasa=( ppm_inf/ pib_inf)/(tr/100)

*/



