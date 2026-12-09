set FOOD;
set STAGE ordered;

# Percentage of each food in each stage
param rate {FOOD, STAGE} >= 0, <= 1;

param avail {FOOD} >= 0;
param daily_food > 0;
param min_days {STAGE} >= 0; #minimum day requirement for each stage

var Days {s in STAGE} integer >= min_days[s];

minimize Total_Days:
    sum {s in STAGE} Days[s];

# Use all the old food
subject to Use_Old:
    sum {s in STAGE}
        daily_food * rate["old",s] * Days[s]
    = avail["old"];

# Stay within the supply of new food
subject to New_Supply:
    sum {s in STAGE}
        daily_food * rate["new",s] * Days[s]
    <= avail["new"];

# Each stage's proportions must total 100%
check {s in STAGE}:
    sum {f in FOOD} rate[f,s] = 1;
    
    
    
    
    
    
    