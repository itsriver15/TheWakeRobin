event_inherited();
event_inherited();

digit_one = "";
digit_two = "";
digit_three = "";
digit_four = "";
trackedDigit = 1;

real_digit_one = "9";
real_digit_two = "7";
real_digit_three = "4";
real_digit_four = "1";

function setAnswerDigit(_number) {
	switch (trackedDigit) {
		case 1: digit_one = _number; trackedDigit++; break;
		case 2: digit_two = _number; trackedDigit++; break;
		case 3: digit_three = _number; trackedDigit++; break;
		case 4: digit_four = _number; trackedDigit++; break;
		default: show_debug_message("incorrect index")
		resetCode();
		break;
	}
show_debug_message(
    "Instance " + string(id) +
    " | Digits: " + digit_one + digit_two + digit_three + digit_four +
    " | Next slot: " + string(trackedDigit)
);

if (trackedDigit == 5) {
    checkCode();
}
}




function checkCode() {
	if (digit_one == real_digit_one && digit_two == real_digit_two && digit_three == real_digit_three && digit_four == real_digit_four) {
		Correct();
		
	} else {
		Incorrect();
		trackedDigit = 1;
	}
}



function resetCode () {
		trackedDigit = 1;
		digit_one = "";
		digit_two = "";
		digit_three = "";
		digit_four = "";
}

//still need to make: a delete button, an enter button, and a screen that shows the code


//delete button removes the last digit in the code variable, and removes one from the tracker index

//enter button calls the function to check

//screen will need to display input numbers so far