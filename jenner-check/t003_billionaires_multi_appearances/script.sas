/* Adapted from SAS_01_Base_Programming/SAS_01_Base_Programming.sas
   (three14consulting/SAS) — the "Compile a dataset of Billionaires that
   appear more than once" section (BY-group FIRST./LAST. processing with
   RETAIN), unmodified in logic. The runner only sends SAS source text (see
   jenner-check/README.md), so the original FILENAME/INFILE-from-CSV read
   is swapped for an equivalent INFILE DATALINES block carrying a sample of
   the same billionaires.csv rows; the sample deliberately repeats
   "Bill Gates" across three list-years so the multi-appearance branch
   actually fires. */

data billionaires (drop = wealth_how_from_emerging wealth_was_founded
                          wealth_was_political);
length name $45.  company_name $59.
       company_relationship $46.  company_sector $52.
       company_type $22.  gender $14.
       location $20.  location_code $6.
       region $24.  wealth_type $24.
       wealth_how $18.  wealth_how_from_emerging $4.
       wealth_how_industry $31.  wealth_inherited $24.
       wealth_was_founded $4.  wealth_was_political $4.;
infile datalines
	delimiter = ','
	missover
	dsd;
informat location_gdp e14.;
input name $  rank
     year  company_founded
     company_name $  company_relationship $
     company_sector $  company_type $
     age  gender $  location $
     location_code $  location_gdp
     region $  wealth_type $
     wealth_bn  wealth_how $
     wealth_how_from_emerging $  wealth_how_industry $
     wealth_inherited $  wealth_was_founded $
     wealth_was_political $ ;
format location_gdp comma20.;
datalines;
"Bill Gates","1","1996","1975","Microsoft","founder"," Software","new","40","male","United States","USA","8100000000000.0","North America","founder non-finance","18.5","New Sectors","True","Technology-Computer","not inherited","True","True"
"Bill Gates","1","2001","1975","Microsoft","founder"," Software","new","45","male","United States","USA","10600000000000.0","North America","founder non-finance","58.7","New Sectors","True","Technology-Computer","not inherited","True","True"
"Bill Gates","1","2014","1975","Microsoft","founder"," Software","new","58","male","United States","USA","0.0","North America","founder non-finance","76.0","New Sectors","True","Technology-Computer","not inherited","True","True"
"Hans and Gad Rausing","10","1996","1951","Tetra Pak","relation","food packaging","new","0","male","Sweden","SWE","288000000000.0","Europe","inherited","9.0","Traded Sectors","True","Consumer","father","True","True"
"Stefan Persson","12","2014","1947"," H&M","relation"," fashion"," new","66","male","Sweden","SWE","0.0","Europe","inherited","34.4","Traded Sectors","True","Consumer","father","True","True"
"Ingvar Kamprad","17","2001","1943","IKEA","founder","furniture","new","74","male","Sweden","SWE","240000000000.0","Europe","founder non-finance","13.0","Non-Traded Sectors","True","Retail, Restaurant","not inherited","True","True"
"Kirsten Rausing","31","2001","1951","Tetra Pak","relation","food packaging","new","0","female","Sweden","SWE","240000000000.0","Europe","inherited","9.0","Traded Sectors","True","Consumer","3rd generation","True","True"
"Hans Rausing","40","2001","1951","Tetra Pak","relation","food packaging","new","74","male","Sweden","SWE","240000000000.0","Europe","inherited","7.7","Traded Sectors","True","Consumer","father","True","True"
"Stefan Persson","64","2001","1947"," H&M","relation"," fashion"," new","53","male","Sweden","SWE","240000000000.0","Europe","inherited","5.3","Traded Sectors","True","Consumer","father","True","True"
"Hans Rausing","92","2014","1944","Tetra Pak","relation","food packaging","new","87","male","Sweden","SWE","0.0","Europe","inherited","12.0","Traded Sectors","True","Consumer","father","True","True"
"Antonia Johnson","153","2014","1873","Axel Johnson Group","relation","trade investment","new","70","female","Sweden","SWE","0.0","Europe","inherited","8.5","Financial","True","Diversified financial","4th generation","True","True"
"Sakip Sabanci","116","2001","1926","Sabanci Holdings","relation","textiles","new","68","male","Turkey","TUR","196000000000.0","Middle East/North Africa","inherited","3.5","Traded Sectors","True","Consumer","father","True","True"
"Huang Shi-hui","226","1996","1903","Chinfon Group","relation","automobiles","new","0","male","Taiwan","Taiwan","0.0","East Asia","inherited","1.8","Traded Sectors","True","Consumer","3rd generation","True","True"
"Kutayba Alghanim","1356","2014","1932","Alghanim Industries","relation","diversified investments","new","68","male","Kuwait","KWT","0.0","Middle East/North Africa","inherited","1.3","Financial","True","Diversified financial","father","True","True"
"Nicolas Hayek","116","2001","1986","Swatch Group","founder","watches","merger","72","male","Switzerland","CHE","279000000000.0","Europe","founder non-finance","3.5","Traded Sectors","True","Consumer","not inherited","True","True"
"Farris Wilks","1154","2014","2002","Frac Tech","founder","natural gas","new","62","male","United States","USA","0.0","North America","privatized and resources","1.5","Resource Related","True","Energy","not inherited","True","True"
"Michael Ashcroft","1210","2014","1972","Michael A. Ashcroft Associates","founder","investments","new","68","male","United Kingdom","GBR","0.0","Europe","founder non-finance","1.4","0","True","Other","not inherited","True","True"
"Leibbrand family","326","1996","0","","","","","0","","Germany","DEU","2500000000000.0","Europe","","1.2","Non-Traded Sectors","True","Retail, Restaurant","not inherited","True","True"
"James Sorenson","290","1996","1977","Sorenson Companies","founder","real estate","new","74","male","United States","USA","8100000000000.0","North America","self-made finance","1.4","Financial","True","Real Estate","not inherited","True","True"
"Lawrence Flinn Jr","292","2001","1975","UVSG","investor ","media","aquired","0","male","United States","USA","10600000000000.0","North America","executive","1.7","Non-Traded Sectors","True","Media","not inherited","True","True"
"Verspieren family","189","1996","1880","Verspieren","","insurance","new","0","","France","FRA","1610000000000.0","Europe","inherited","2.0","Traded Sectors","True","Non-consumer industrial","5th generation or longer","True","True"
"Americo Amorim","267","2014","1870","Corticeira Amorim","relation","cork","new","79","male","Portugal","PRT","0.0","Europe","inherited","5.3","Resource Related","True","Energy","3rd generation","True","True"
"Lui Che Woo","28","2014","1955","K. Wah Group","founder/chairman","construction, hotels, gaming","new","84","male","Hong Kong","HKG","0.0","East Asia","self-made finance","22.0","Financial","True","Real Estate","not inherited","True","True"
"Charlene de Carvalho-Heineken","113","2014","1864","Heineken International","relation","beer","new","59","female","Netherlands","NLD","0.0","Europe","inherited","10.4","Traded Sectors","True","Consumer","father","True","True"
"Fred DeLuca","551","2014","1965","Subway","founder","restaurant","new","66","male","United States","USA","0.0","North America","founder non-finance","3.0","Non-Traded Sectors","True","Retail, Restaurant","not inherited","True","True"
"Sid Bass","213","1996","1919","Sid Richardson Gasoline Co","relation","oil","new","53","male","United States","USA","8100000000000.0","North America","inherited","1.9","Resource Related","True","Energy","father","True","True"
"Paul Allen","13","1996","1975","Microsoft","founder","technology","new","43","male","United States","USA","8100000000000.0","North America","founder non-finance","7.5","New Sectors","True","Technology-Computer","not inherited","True","True"
"Whitney MacMillan","305","2014","1865","Cargill","relation","food processing/commodities","new","85","male","United States","USA","0.0","North America","inherited","4.8","Financial","True","Money Management","3rd generation","True","True"
"Gwendolyn Sontheim Meyer","305","2014","1865","Cargill","relation","food processing/commodities","new","52","female","United States","USA","0.0","North America","inherited","4.8","Financial","True","Money Management","3rd generation","True","True"
"Suat Gunsel","1372","2014","1988","Near East University","founder","education","new","61","male","Cyprus","CYP","0.0","Europe","self-made finance","1.2","Financial","True","Real Estate","not inherited","True","True"
"Ted Turner","796","2014","1970","CNN","founder","media","aquired","75","male","United States","USA","0.0","North America","founder non-finance","2.2","Non-Traded Sectors","True","Media","not inherited","True","True"
;
run;

/* Compile a dataset of Billionaires that appear more than once */
proc sort data = billionaires;
   by name year;
run;
data multiple_appearances (keep = name appearances
                                  year_entered most_recent_year
                                  wealth_entered most_recent_wealth
                                  wealth_chg);
    format wealth_entered most_recent_wealth wealth_chg 4.1;
    set billionaires;
    retain year_entered wealth_entered;
    by name;
    if first.name then do;
	    appearances = 0;
	    year_entered = year;
	    wealth_entered = wealth_bn;
    end;
    appearances + 1;
    if last.name and appearances > 1 then do ;
        most_recent_year = year;
        most_recent_wealth = wealth_bn;
        wealth_chg = most_recent_wealth - wealth_entered;
        output;
    end;
proc sort;
    by name;
run;

Title 'Billionaires With More Than One List Appearance';
proc print data = multiple_appearances;
run;
