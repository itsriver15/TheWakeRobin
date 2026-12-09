interactionRange = 100;

npcName = "Stock M. Idge";

dialogueIndex = 0;
dialogueNumber = 0;
dialogueActive = false;
playerNearby = false;

eggGiven = false;

global.dialogueActive = false;

egg1 = new Item(
7,
"Keypad Egg",
"Egg for Keypad Puzzle",
false,
spr_egg_1);

global.hasTalked = false;

dialogue = [
	[
	"Hey you!",
	"Yeah, you.",
	"Listen pal, I know we just met, but I need a huge favah.",
	"Y'see, I'm a peculiar fella around here, and the vendors...",
	"Well, they ain't no fan 'o me.",
	"And I heard you's lookin' for an egg...",
	"See, I got an egg, but I ain't givin' it to ya for free, y'hear?",
	"So if you get me somethin' good to eat, I'll give it to ya."
	],
	[
	"What the heck is this!?",
	"This ain't what I wanted at all.",
	"Ugh... gotta be more specific.",
	"I want ALL the items.",
	"In a specific way.",
	"Look, here's a note. It's a secret recipe, so it's like a riddle or somethin'.",
	"If you can figure it out, then you get your egg AND an awesome recipe as a bonus.",
	"How's that?",
	"The note reads:",
	"My Special Recipe: First start with something sweet and golden",
	"Follow it with a slice of something savory",
	"Add a handful of something that pops",
	"Then slap something cold onto it to balance the heat",
	"End it with somethin' that goes on a stick",
	"Order MATTERS. Don't get Creative.",
	"- Stock M. Idge"
	]
];

incorrectDialogue = [
	[
	"I see that you recently read my note about how to prepare my food.",
	"Please read it again, because you clearly learned nothing from it.",
	"The note reads:",
	"My Special Recipe: First start with something sweet and golden",
	"Follow it with a slice of something savory",
	"Add a handful of something that pops",
	"Then slap something cold onto it to balance the heat",
	"End it with somethin' that goes on a stick",
	"Order MATTERS. Don't get Creative.",
	"- Stock M. Idge"
	]
]

correctDialogue = [
	[
	"Now that's what I'm talkin' about!",
	"Perfect execution. You're a great pal.",
	"Here's your egg. You can keep that note, I don't need it.",
	"You: Oh I don't want it, thanks.",
	"Oh alright.",
	"You watch as he consumes the paper alongside the food, plate and all."
	]
]

