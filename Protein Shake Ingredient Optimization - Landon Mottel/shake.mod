# Ingredient Set
# Defines the ingredients to be used in the smoothie

set Ingredients;

# Nutrition Parameters
# Nutrition facts and costs
# measured per 100 grams of each ingredient

param Protein {Ingredients} >= 0;  # Ensures that values are positive for all ingredients
param Fiber {Ingredients} >= 0;
param Sugar {Ingredients} >= 0;
param Cost {Ingredients} >= 0;

# Smothie Requirements
# Minimum nutrition and ingredient amounts for the smoothie
# Maximum weight and sugar constraints

param MinProtein >= 0;  # protein, sugar, weight and fiber must be positive
param MinFiber >= 0;
param MaxSugar >= 0;
param MaxWeight > 0;

param MinAmount {Ingredients} >= 0;

# Decision Variables
# Amount of each ingredient in grams, ensures non-negativity

var Amount {i in Ingredients} >= 0;

# Objective Function
# Minimize total ingredient cost

minimize TotalCost:
	sum {i in Ingredients}
		Cost[i] * Amount[i] / 100;  # divide by 100 since measurments are by 100 grams
		
# Protein Min

subject to ProteinReq:
	sum {i in Ingredients}  # sums all of the ingredients' protein and sees if it meets requirements
		Protein[i] * Amount[i] / 100 >= MinProtein;


# Fiber Min

subject to FiberReq:  # sums all of the ingredients' fiber and sees if it meets requirements
	sum {i in Ingredients}
		Fiber[i] * Amount[i] / 100 >= MinFiber;


# Sugar Max

subject to SugarLim:  # sums all of the ingredients' sugar and sees if it meets requirements
	sum {i in Ingredients}
		Sugar[i] * Amount[i] / 100 <= MaxSugar;
		
# Weight Limit

subject to WeightLim:  # sums all of the ingredients' weights and sees if it meets requirements
	sum {i in Ingredients} Amount[i] <= MaxWeight;
	

# Ingredient Minimums

subject to IngredientMin {i in Ingredients}:  # Ensures that we have more than minimum gram requirement 
	Amount[i] >= MinAmount[i];


