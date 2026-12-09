#
# DOCUMENTATION: DIET PROBLEM (diet.mod file)
#
# Overview:
#   This model formalizes a generalized linear programming diet problem. 
#   The objective is to minimize the total cost of purchasing a combination of 
#   foods such that all daily nutritional requirements are met and personal preferences are met.
#
# Mathematical Components:
#   1. Sets:
#      - FOOD: The collection of decision variables (available food items).
#      - NUTR: The collection of constraints (nutrients).
#
#   2. Parameters:
#      - cost[j]: The unit price of food item j.
#      - f_min[j] / f_max[j]: Lower and upper bounds for food j.
#      - n_min[i] / n_max[i]: Minimum and maximum permissible intake for nutrient i.
#      - amt[i,j]: Quantity of nutrient i contained in one unit of food j.
#
#   3. Decision Variables:
#      - Buy[j]: Continuous variable representing units of food j to purchase.
#
#   4. Objective Function:
#      - Minimize Total_Cost: sum(cost[j] * Buy[j])
#
#   5. Constraints:
#      - Nutrient_Req[i]: n_min[i] <= sum(amt[i,j] * Buy[j]) <= n_max[i]
#
# Problem Has:
#   - 6 Variables (Food Items): Bread, Beef, Spinach, Milk, Apples, Eggs
#   - 4 Constraints (Nutrients): Protein, Carbs, Fat, Sodium
#
# Structure:
#   - cost: Price per serving for each food item.
#   - f_min / f_max: Minimum and maximum portion limits per food item.
#   - n_min / n_max: Daily minimum and maximum bounds for the 4 nutritional requirements.
#   - amt: Matrix mapping each nutrient's concentration per serving of food.
#


# MODEL FILE FOR DIET PROBLEM:
#
# --- SETS ---
set FOOD;          # Set of available food items (Variables)
set NUTR;          # Set of nutrients to track (Constraints)

# --- PARAMETERS ---
param cost {FOOD} >= 0;                # Cost per unit of each food
param f_min {FOOD} >= 0, default 0;    # Minimum allowable amount of each food
param f_max {j in FOOD} >= f_min[j];   # Maximum allowable amount of each food

param n_min {NUTR} >= 0;               # Minimum required amount of each nutrient
param n_max {i in NUTR} >= n_min[i];   # Maximum allowed amount of each nutrient

param amt {NUTR, FOOD} >= 0;           # Amount of nutrient per unit of food

# --- DECISION VARIABLES ---
var Buy {j in FOOD} >= f_min[j], <= f_max[j]; # Units of each food to purchase

# --- OBJECTIVE ---
# Total cost of the diet to be minimized
minimize Total_Cost:
    sum {j in FOOD} cost[j] * Buy[j];

# --- CONSTRAINTS ---
# Ensure nutrient intake falls within lower and upper bounds
subject to Nutrient_Req {i in NUTR}:
    n_min[i] <= sum {j in FOOD} amt[i,j] * Buy[j] <= n_max[i];