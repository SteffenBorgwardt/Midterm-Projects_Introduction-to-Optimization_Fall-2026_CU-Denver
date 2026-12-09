# AMPL linear program by Christopher Harrison

# Problem summary:
# Finding the latest possible departure time given two routes and
# traffic where arrival is before the train departs.

# The LP assumes I drive at 60 mph outside traffic.
# Additionally, for both routes, I adjusted constants to reflect time spent.
# Note that this results in time_outside_traffic always having a constant of 1.

param shorter_traffic > 0;
		# How many times longer it takes to travel the same
		# distance with traffic on the shorter route.
param longer_traffic > 0;
		# How many times longer it takes to travel the same
		# distance with traffic on the longer route.

param traffic_start >= 0;
		# The number of minutes before the train departs that traffic starts.

param shorter_route >= traffic_start;
		# The length of the shorter route in miles.
		# Required to be at least traffic_start to make the constraints make sense.
param longer_route >= shorter_route;
		# The length of the longer route in miles.
		# Required to be longer than the shorter route.

param shorter_wait >= 0;
		# The amount of time that must be spent waiting if the shorter route is taken.

# Time variables.
# Note that all three must be at least 0 since
# negative time doesn't make sense for this problem.
var wait_time >= 0;
		# Time spent waiting at the station for the train to depart.
var time_outside_traffic >= 0;
		# Time spent driving without traffic.
var time_in_traffic >= 0;
		# Time spent driving in traffic.

var route binary;
		# Selecter variable for route taken.
			# Route = 0 defines the shorter route.
			# Route = 1 defines the longer route.

# All constraints were rewritten to be in standard form.

minimize Total_Time: wait_time + time_outside_traffic + time_in_traffic;

			# Objective: minimize the amount of time spent waiting, in traffic, and outside
			# traffic, allowing the determination of the latest viable departure time.
			
subject to Shorter_Route: time_outside_traffic + time_in_traffic/shorter_traffic +
		shorter_route * route >= shorter_route;
			
			# Constraint: Distance in traffic plus distance outside of
			# traffic must be at least shorter_route miles,
			# if the shorter route is taken (route = 0).
			
			# The shorter route takes three times as long
			# for the same distance while in traffic.
			# Adds shorter_route times the selector variable to make this constraint 
			# always true when taking the longer route (route = 1).
			
subject to Longer_Route: time_outside_traffic + time_in_traffic/longer_traffic -
		longer_route * route >= 0;
			
			# Constraint: Distance in traffic plus distance outside of
			# traffic must be at least longer_route miles,
			# if the longer route is taken (route = 1).
			
			# The longer route takes one and a half times as long
			# for the same distance while in traffic.
			# Subtracts longer_route times the selector variable to make this constraint 
			# always true when taking the shorter route (route = 0).
			
subject to Traffic_Start: wait_time + time_in_traffic >= traffic_start;
			
			# Constraint: The total time spent waiting and in traffic is
			# at least traffic_start minutes.
			
			# This constraint only makes sense if shorter_route >= traffic_start.
			
subject to Minimum_Arrival: wait_time + shorter_wait * route >= shorter_wait
			
			# Constraint: Time spent waiting must be at least
			# shorter_wait minutes if the shorter route is taken.
			
			# I must walk from my parking spot to the station with the shorter route,
			# forcing a minimum of shorter_wait minutes of wait time when route = 0.
			