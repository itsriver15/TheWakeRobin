

//If the puzzle is not solved and your collection of food equals the amount to solve the puzzle
if(!puzzle_solved && array_length(player_sequence) == array_length(solution)){
	//If players collection of food is in the same order as the solution array
	if(array_equals(player_sequence, solution)){
		//Shows you completed the puzzle and turns rthe puzzle to solved
		show_debug_message("You have completed puzzle 1!");
		puzzle_solved = true;
		global.puzzle3complete = true;
	} else {
		//If the puzzle is not solved and your order of food does NOT match the solution
		show_debug_message("Thats not My order, DO IT AGAIN!");
		//Players collection of food is now empty to try again
		player_sequence = [];
		//Makes every child of obj_food have their AlreadyInteracted variable set to false.  So you can interact with the food again!
		with(obj_food){
			AlreadyInteracted = false;
		
		}
	}
	
	
}



