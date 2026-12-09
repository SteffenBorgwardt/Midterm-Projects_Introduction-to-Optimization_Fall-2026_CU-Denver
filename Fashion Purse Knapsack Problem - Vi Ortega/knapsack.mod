set OBJECTS;
set DEVICES;

param weight {OBJECTS} > 0;
param joy {OBJECTS} > 0;
param count {OBJECTS} > 0;
param cost {OBJECTS} > 0;

param max_weight > 0;
param max_count > 0;
param max_cost > 0;

var Bag {OBJECTS} binary;

maximize Total_Joy:
	sum {j in OBJECTS} joy[j] * Bag[j];

subject to Weight_Max:
	sum {j in OBJECTS} weight[j]* Bag[j] <= max_weight;

subject to Count_Max:
	sum {j in OBJECTS} count[j] * Bag[j] <= max_count;

subject to Cost_Max:
	sum {j in OBJECTS} cost[j] * Bag[j] <= max_cost;
	
subject to Device_Min:
	sum {i in DEVICES} Bag[i] >= 1;