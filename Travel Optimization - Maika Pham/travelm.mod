# Travel Trip Optimization Model
set ACTIVITIES;
set DAYS;

param enjoyment {ACTIVITIES} >= 0;
param duration {ACTIVITIES} >= 0;
param available_hours {DAYS} >= 0;
param allowed {ACTIVITIES, DAYS} binary;

var x {ACTIVITIES, DAYS} binary;

maximize Total_Enjoyment:
    sum {i in ACTIVITIES, d in DAYS}
        enjoyment[i] * x[i,d];

# Constraint family 1: daily time limits
subject to Daily_Time_Limit {d in DAYS}:
    sum {i in ACTIVITIES}
        duration[i] * x[i,d] <= available_hours[d];

# Constraint family 2: each activity selected at most once
subject to Select_At_Most_Once {i in ACTIVITIES}:
    sum {d in DAYS} x[i,d] <= 1;

# Constraint family 3: activity can only occur on an allowed day
subject to Allowed_Days {i in ACTIVITIES, d in DAYS}:
    x[i,d] <= allowed[i,d];

# Constraint family 4: select at least one activity on each sightseeing day
subject to At_Least_One_Activity_Per_Day {d in DAYS}:
    sum {i in ACTIVITIES} x[i,d] >= 1;
