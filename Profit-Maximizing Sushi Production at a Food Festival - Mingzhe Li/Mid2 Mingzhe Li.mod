# Profit-Maximizing Sushi Production at a Food Festival
# Section: MATH 3301 001
# Name: Mingzhe Li
#
# Background and production decision:
# In early October, I helped prepare and sell sushi at a food festival in
# Denver. We offered shrimp, tuna, imitation crab, vegan and chicken sushi.
# The decision is how many boxes of each type to produce and sell to maximize
# total profit with limited ingredients. All five types share rice and
# vegetables, while each non-vegan type also uses its own filling.
#
# Units and assumptions:
# - All ingredient amounts are in grams.
# - Rice is cooked rice; vegetables are a fixed-proportion prepared mix.
# - Recipes are fixed, and every box produced is sold at its stated price.
# - Variable cost includes consumed ingredients, seaweed, sauce and packaging.
# - Profit means revenue minus variable cost, before fixed event costs.
#   Unused ingredients retain their value; costs reflect actual consumption.
#
# Variables :
# x1 = Make["shrimp"]:  shrimp sushi 
# x2 = Make["tuna"]:    tuna sushi 
# x3 = Make["crab"]:    imitation crab sushi 
# x4 = Make["vegan"]:   vegan sushi 
# x5 = Make["chicken"]: chicken sushi 
#
# Main constraints:
# For each ingredient, grams used per box times boxes produced, summed over
# all products, cannot exceed the available grams. Rice and vegetables limit
# all five products together. The other four constraints limit the supplies
# of shrimp, tuna, imitation crab and chicken used in their respective types.
# Thus, the model has six main inventory constraints.
#
# Objective:
# Maximize total profit in dollars. Profit per box is price[p] - cost[p],
# giving coefficients 7, 8, 6, 6.5 and 6 for x1 through x5, respectively.
#
# Domain constraints:
# All five variables are nonnegative real numbers in this LP. Actual sales
# require whole boxes, so this is a continuous relaxation. For these data,
# an optimal LP solution has whole numbers of boxes. With fractional results,
# rounding each quantity down preserves these inventory upper bounds because
# every recipe coefficient is nonnegative.
#
# Complete numerical LP for the accompanying sushi.dat:
# Maximize Z = 7*x1 + 8*x2 + 6*x3 + 6.5*x4 + 6*x5
# subject to:
# 180*x1 + 160*x2 + 200*x3 + 180*x4 + 220*x5 <= 33800  (rice)
#  40*x1 +  30*x2 +  50*x3 + 100*x4 +  40*x5 <=  8300  (vegetables)
#  60*x1 <= 3000                                      (shrimp)
#  70*x2 <= 2800                                      (tuna)
#  60*x3 <= 1800                                      (imitation crab)
#  80*x5 <= 4800                                      (chicken)
#  x1, x2, x3, x4, x5 >= 0, continuous.
#

set PROD;  # Five sushi products, indexed by p
set ING;   # Six ingredients with limited inventories, indexed by i

param price {PROD} >= 0;        # Selling price, dollars per box
param cost {PROD} >= 0;         # Variable cost, dollars per box
param recipe {ING, PROD} >= 0;  # Grams of each ingredient per box
param stock {ING} >= 0;         # Available inventory, grams

var Make {PROD} >= 0;           # Nonnegative boxes for each product

# (Dollars per box) * (boxes) gives each product's profit contribution.
maximize Total_Profit:
    sum {p in PROD} (price[p] - cost[p]) * Make[p];

# One inequality per ingredient: (grams per box) * (boxes) = totals grams used.
subject to Inventory {i in ING}:
    sum {p in PROD} recipe[i,p] * Make[p] <= stock[i];
    
    
#Code:
#reset;
#model "Mid2 Mingzhe Li.mod";
#data "Mid2 Mingzhe Li.dat";
#option solver gurobi;
#solve;
#display Make, Total_Profit;    
    
    

