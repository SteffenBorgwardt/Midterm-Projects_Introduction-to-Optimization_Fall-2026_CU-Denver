
# MATH 3301 - Midterm 2
# Weekly Grocery Shopping Optimization
#
# Name: Yizhen Chen
# Detailed Documentation
# 1. PROBLEM BACKGROUND
#
# Every week, I walk to the grocery store to buy
# fruits and vegetables. Since I do not have a
# car, I need to consider how much I can carry
# home. I also have a limited weekly budget and
# limited refrigerator storage space.
#
# The goal of this optimization problem is to
# determine how many pounds of each food to
# purchase in order to maximize the total
# nutritional value while satisfying these
# practical limitations.
#
# 2. EXTENSION FROM HW5
#
# In my original HW5 problem, I used two
# decision variables representing the total
# pounds of fruits and vegetables.
# The model included three main constraints:
# weekly budget, carrying capacity, and
# vegetable storage.
#
# For Midterm 2, I expanded the model to four
# specific food items: apples, bananas,
# carrots, and spinach.
#
# I also added two new constraints:
# minimum fruit consumption and spinach
# freshness.
#
# The extended model therefore contains
# four decision variables and five main
# constraints.
#
# 3. DECISION VARIABLES
#
# x["Apples"]  = pounds of apples purchased
# x["Bananas"] = pounds of bananas purchased
# x["Carrots"] = pounds of carrots purchased
# x["Spinach"] = pounds of spinach purchased
#
# All decision variables are nonnegative.
# Fractional quantities are allowed because
# the food quantities are measured in pounds.
#
# 4. OBJECTIVE FUNCTION
#
# The objective is to maximize the total
# nutritional score of the purchased foods.
#
# Maximize Z = 2x1 + 3x2 + 3x3 + 5x4
#
# Each coefficient represents the assumed
# nutritional score per pound of food.
#
# 5. MAIN CONSTRAINTS
#
# Constraint 1: Weekly Budget
# Total spending cannot exceed $30.
# 4x1 + 2x2 + 3x3 + 5x4 <= 30
#
# Constraint 2: Carrying Capacity
# Total grocery weight cannot exceed 8 pounds.
# x1 + x2 + x3 + x4 <= 8
#
# Constraint 3: Vegetable Storage
# The total weight of carrots and spinach
# cannot exceed 4 pounds.
# x3 + x4 <= 4
#
# Constraint 4: Minimum Fruit Consumption
# At least 2 pounds of fruit must be purchased.
# x1 + x2 >= 2
#
# Constraint 5: Spinach Freshness
# At most 2 pounds of spinach can be purchased
# each week to avoid food waste.
# x4 <= 2
#
# 6. MODEL ASSUMPTIONS
#
# Food prices and nutritional scores are
# hypothetical values used for this
# classroom optimization problem.
#
# Prices and nutritional scores are assumed
# to be constant per pound.
#
# The model assumes that all purchased food
# can be divided into fractional pounds.
#
# The model is linear because both the
# objective function and all constraints
# are linear expressions.
#
# 7. SOLUTION METHOD
#
# The model is implemented in AMPL and solved
# using the HiGHS linear programming solver.
#
# The model file defines the optimization
# problem, the data file provides numerical
# values, and the run file executes the model
# and displays the results.
#
# 8. OPTIMAL SOLUTION
#
# One optimal solution is:
#
# Apples  = 0 pounds
# Bananas = 6 pounds
# Carrots = 0 pounds
# Spinach = 2 pounds
#
# Maximum nutritional score = 28
# Total spending = $22
# Total carrying weight = 8 pounds
# Total vegetable weight = 2 pounds
#
# This solution satisfies all five main
# constraints and the nonnegativity
# requirements.
#
# The model has multiple optimal solutions. For example,
# purchasing 4 pounds of bananas, 2 pounds of carrots,
# and 2 pounds of spinach also achieves a nutritional
# score of 28 while satisfying all constraints.

# END OF DOCUMENTATION



# AMPL MODEL
# -----------------------------------------
# Set of food items
set FOODS;

# Parameters
param price {FOODS} >= 0;
param nutrition {FOODS} >= 0;

param budget >= 0;
param carry_limit >= 0;
param vegetable_limit >= 0;
param min_fruit >= 0;
param spinach_limit >= 0;

# Decision variables:
# x[i] = pounds of food i purchased per week
var x {FOODS} >= 0;

# Objective function:
# Maximize total nutritional value
maximize TotalNutrition:
    sum {i in FOODS} nutrition[i] * x[i];

# Constraint 1: Weekly budget
# Total spending cannot exceed $30
subject to Budget:
    sum {i in FOODS} price[i] * x[i]
    <= budget;

# Constraint 2: Carrying capacity
# Total weight cannot exceed 8 pounds
subject to Carrying:
    sum {i in FOODS} x[i]
    <= carry_limit;

# Constraint 3: Vegetable storage
# Carrots and spinach cannot exceed 4 pounds
subject to VegetableStorage:
    x["Carrots"] + x["Spinach"]
    <= vegetable_limit;

# Constraint 4: Minimum fruit consumption
# At least 2 pounds of fruit are required
subject to MinimumFruit:
    x["Apples"] + x["Bananas"]
    >= min_fruit;

# Constraint 5: Spinach freshness
# At most 2 pounds of spinach can be purchased
subject to SpinachFreshness:
    x["Spinach"] <= spinach_limit;
