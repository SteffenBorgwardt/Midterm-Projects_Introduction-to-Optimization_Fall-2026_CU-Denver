/*
WEEKLY MEAL PLANNING

PROBLEM DESCRIPTION

As a student, I need to decide how to arrange my meals during
a typical week. Eating at home costs less, but preparing food
and cleaning up require time and effort. Eating outside is more
convenient and gives me higher satisfaction, but costs more.
The school cafeteria provides another option with a different
combination of cost, satisfaction, time, and effort.

I attend classes from Monday through Thursday and always eat
lunch at the school cafeteria on those four days. These lunches
are already determined. The remaining decisions concern the
other six weekday meals and the four weekend meals.

How should I allocate these remaining meals among eating at
home, eating outside, and eating at the school cafeteria to
maximize total weekly satisfaction, given my budget, available
time, available effort, and limit on outside meals?


MODEL TYPE

Because I can only eat a whole number of meals, every decision
variable is restricted to nonnegative integers. The objective
and all constraints are linear, so the model is an integer
linear program (ILP).

Dropping the integrality requirement gives the LP relaxation
(see the last section "LP RELAXATION").
*/


/*
ASSUMPTIONS AND SCOPE

1. Planning period and fixed meals.
   The model covers lunch and dinner over one week: 10 weekday
   meals and 4 weekend meals, ignoring breakfast. Monday 
   through Thursday lunches are fixed cafeteria meals because
   I attend classes on those days. Therefore, 6 weekday meals
   and 4 weekend meals remain to be planned.

2. Meal choices and availability.
   Each remaining meal is assigned to exactly one mode:
   Home, Outside, or School. 
   Outside excludes the cafeteria. Additional cafeteria meals 
   may be selected during either period, including weekends. 
   Each mode has fixed per-meal satisfaction, cost, time, and
   effort coefficients that are the same in both periods.

3. Resource accounting.
   All resource limits and total satisfaction include the
   fixed lunches. Time and effort limits are period totals,
   not daily limits, and may differ between weekdays and
   weekends. Unused time or effort cannot be transferred
   between the two periods.
*/


/*
INPUT: SETS

PERIODS contains the two planning periods:
Weekday and Weekend.

MODES contains the three meal choices:
Home, Outside, and School.
*/

set PERIODS;
set MODES;


/*
INPUT: PER-MEAL PARAMETERS

satisfaction[m]:
My estimated satisfaction from one meal of mode m,
measured in personal satisfaction points.

cost[m]:
The cost of one meal of mode m, measured in dollars.

meal_time[m]:
The time required for one meal of mode m, measured in minutes.

effort[m]:
The personal effort required for one meal of mode m,
measured in effort points. This represents the effort of
obtaining a meal, not calories or nutritional energy.

These coefficients are personal estimates.
*/

param satisfaction {MODES} >= 0;
param cost {MODES} >= 0;
param meal_time {MODES} >= 0;
param effort {MODES} >= 0;


/*
INPUT: MEAL REQUIREMENTS AND FIXED LUNCHES

required_meals[p]:
The total number of meals required in period p, including
the fixed cafeteria lunches.

fixed_school_meals[p]:
The number of cafeteria meals already determined in period p.

The base data specify:
Weekday: 10 required meals, including 4 fixed lunches.
Weekend:  4 required meals, with no fixed lunches.

Therefore, the decision variables must cover:
10 - 4 = 6 remaining weekday meals.
 4 - 0 = 4 remaining weekend meals.
*/

param required_meals {PERIODS} integer >= 0;
param fixed_school_meals {PERIODS} integer >= 0;


/*
INPUT: RESOURCE LIMITS

budget:
The maximum spending on all modeled meals over the entire
week, including the fixed lunches, measured in dollars.

available_time[p]:
The total minutes available for meals in period p,
including time used by the fixed lunches.

available_effort[p]:
The total effort points available for meals in period p,
including effort used by the fixed lunches.

max_outside_meals:
The maximum number of outside meals allowed over the week.
*/

param budget >= 0;
param available_time {PERIODS} >= 0;
param available_effort {PERIODS} >= 0;
param max_outside_meals integer >= 0;


/*
VARIABLES

Meals[p,m] is the number of remaining meals assigned to
meal mode m during period p.

There are six decision variables:

x1 = Meals["Weekday","Home"]
     Remaining weekday meals eaten at home.

x2 = Meals["Weekday","Outside"]
     Remaining weekday meals eaten outside.

x3 = Meals["Weekday","School"]
     Additional weekday cafeteria meals, beyond fixed lunches.

x4 = Meals["Weekend","Home"]
     Weekend meals eaten at home.

x5 = Meals["Weekend","Outside"]
     Weekend meals eaten outside.

x6 = Meals["Weekend","School"]
     Additional weekend cafeteria meals.

In particular, x3 = 0 does not mean that I eat no weekday
cafeteria meals. It means that I eat no additional cafeteria
meals beyond the four fixed lunches.

Each variable counts whole meals, so it must be a nonnegative
integer.
*/

var Meals {p in PERIODS, m in MODES} >= 0, integer;


/*
DOMAIN CONSTRAINTS

Meal counts cannot be negative and must be whole numbers:

x1, x2, x3, x4, x5, x6 >= 0  and integer,
i.e., x1, ..., x6 are in Z>=0.

Both requirements are implemented in the variable declaration
above: ">= 0" gives the lower bound, and the keyword "integer"
gives the integrality requirement.
*/


/*
MATHEMATICAL NOTATION

The following abbreviations are used in the formulas below:

s_H, s_O, s_S:
Satisfaction per Home, Outside, and School meal.

c_H, c_O, c_S:
Cost per Home, Outside, and School meal.

t_H, t_O, t_S:
Time per Home, Outside, and School meal.

e_H, e_O, e_S:
Effort per Home, Outside, and School meal.

F_W, F_E:
Fixed weekday and weekend cafeteria meals.

N_W, N_E:
Total required weekday and weekend meals.

T_W, T_E:
Available weekday and weekend time.

E_W, E_E:
Available weekday and weekend effort.

B:
Weekly budget.

K:
Maximum weekly outside meals.
*/


/*
OBJECTIVE: MAXIMIZE TOTAL WEEKLY SATISFACTION

Each meal contributes the satisfaction associated with its
meal mode. The objective adds satisfaction from the remaining
meal decisions and the fixed cafeteria lunches.

Formula:

max Z = s_H*(x1 + x4)
      + s_O*(x2 + x5)
      + s_S*(x3 + x6 + F_W + F_E).

Including fixed lunches makes Z represent the entire week's
satisfaction.
*/

maximize Total_Happiness:
    sum {p in PERIODS, m in MODES}
        satisfaction[m] * Meals[p,m]
    + sum {p in PERIODS}
        satisfaction["School"] * fixed_school_meals[p];


/*
MAIN CONSTRAINT 1: WEEKLY BUDGET

Total spending on all remaining meals and fixed cafeteria
lunches cannot exceed the weekly budget.

Formula:

c_H*(x1 + x4) + c_O*(x2 + x5)
+ c_S*(x3 + x6 + F_W + F_E) <= B.
*/

subject to Weekly_Budget:
    sum {p in PERIODS, m in MODES}
        cost[m] * Meals[p,m]
    + sum {p in PERIODS}
        cost["School"] * fixed_school_meals[p]
    <= budget;


/*
MAIN CONSTRAINT 2: WEEKDAY TIME

The time required for all remaining weekday meals, plus the
time used by the fixed lunches, cannot exceed the total time
available over the five weekdays.

Formula:

t_H*x1 + t_O*x2 + t_S*(x3 + F_W) <= T_W.
*/

subject to Weekday_Time:
    sum {m in MODES}
        meal_time[m] * Meals["Weekday",m]
    + meal_time["School"] * fixed_school_meals["Weekday"]
    <= available_time["Weekday"];


/*
MAIN CONSTRAINT 3: WEEKEND TIME

The time required for all weekend meals cannot exceed the
total time available over the two weekend days.

Formula:

t_H*x4 + t_O*x5 + t_S*(x6 + F_E) <= T_E.
*/

subject to Weekend_Time:
    sum {m in MODES}
        meal_time[m] * Meals["Weekend",m]
    + meal_time["School"] * fixed_school_meals["Weekend"]
    <= available_time["Weekend"];


/*
MAIN CONSTRAINT 4: WEEKDAY EFFORT

The effort required for all remaining weekday meals and fixed
lunches cannot exceed the effort available after classes and
other weekday activities.

Formula:

e_H*x1 + e_O*x2 + e_S*(x3 + F_W) <= E_W.
*/

subject to Weekday_Effort:
    sum {m in MODES}
        effort[m] * Meals["Weekday",m]
    + effort["School"] * fixed_school_meals["Weekday"]
    <= available_effort["Weekday"];


/*
MAIN CONSTRAINT 5: WEEKEND EFFORT

The effort required for all weekend meals cannot exceed the
total effort available over the two weekend days.

Formula:

e_H*x4 + e_O*x5 + e_S*(x6 + F_E) <= E_E.
*/

subject to Weekend_Effort:
    sum {m in MODES}
        effort[m] * Meals["Weekend",m]
    + effort["School"] * fixed_school_meals["Weekend"]
    <= available_effort["Weekend"];


/*
MAIN CONSTRAINT 6: REMAINING WEEKDAY MEALS

The remaining weekday meals assigned to the three modes must
equal the required weekday meals minus the fixed lunches.

Formula:

x1 + x2 + x3 = N_W - F_W,

which is

x1 + x2 + x3 = 10 - 4 = 6

based on my assumption.
*/

subject to Weekday_Meals:
    sum {m in MODES} Meals["Weekday",m]
    = required_meals["Weekday"]
      - fixed_school_meals["Weekday"];


/*
MAIN CONSTRAINT 7: REMAINING WEEKEND MEALS

The weekend meals assigned to the three modes must equal
the required weekend meals minus any fixed cafeteria meals.

Formula:

x4 + x5 + x6 = N_E - F_E,

which is

x4 + x5 + x6 = 4 - 0 = 4

based on my assumption.
*/

subject to Weekend_Meals:
    sum {m in MODES} Meals["Weekend",m]
    = required_meals["Weekend"]
      - fixed_school_meals["Weekend"];


/*
MAIN CONSTRAINT 8: WEEKLY OUTSIDE-MEAL LIMIT

The total number of outside meals across both periods cannot
exceed my preferred weekly limit. Cafeteria meals are a
separate category and do not count toward this limit.

Formula:

x2 + x5 <= K.

where K = 3 based on my assumption.
*/

subject to Outside_Meal_Limit:
    sum {p in PERIODS} Meals[p,"Outside"]
    <= max_outside_meals;


/*
COMPLETE INTEGER LINEAR PROGRAM FOR THE BASE-CASE DATA

The parameterized AMPL statements above, together with the
values in mealplan.dat, correspond to the following complete
numerical integer linear program:

max Z = 15*(x1 + x4) + 20*(x2 + x5) + 8*(x3 + x6) + 32

subject to

    5*(x1 + x4) + 20*(x2 + x5)
    + 12*(x3 + x6) + 48 <= 150       [Weekly budget]

    50*x1 + 60*x2 + 30*x3 + 120
        <= 400                       [Weekday time]

    50*x4 + 60*x5 + 30*x6
        <= 220                       [Weekend time]

    4*x1 + x2 + x3 + 4
        <= 25                        [Weekday effort]

    4*x4 + x5 + x6
        <= 16                        [Weekend effort]

    x1 + x2 + x3 = 6                 [Weekday meals]

    x4 + x5 + x6 = 4                 [Weekend meals]

    x2 + x5 <= 3                     [Outside-meal limit]

    x1, x2, x3, x4, x5, x6 >= 0,
    x1, ..., x6 integer              [Domain constraints]

*/


/*
LP RELAXATION

If the keyword "integer" is removed, the model becomes the LP 
relaxation: the same objective and constraints, but with 
continuous variables.

The LP relaxation has a larger feasible region, so its optimal
value is an upper bound on the optimal value of the integer
model. Its optimal solution, however, may split meals into
fractions, which is not an executable plan for one particular
week.

Rounding a fractional LP solution is not a reliable fix in
this application. Rounding down may leave the meal-count
equalities (MAIN CONSTRAINTS 6 and 7) unsatisfied, and rounding
up may exceed the time, effort, or budget limits. Even when a
rounded plan is feasible, it is not necessarily optimal. This
is why the model declares the variables as integers instead of
rounding an LP solution afterwards.
*/
