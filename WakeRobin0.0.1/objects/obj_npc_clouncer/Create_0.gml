interactionRange = 104;

npcName = "Clouncer";


dialogue = [
	[
    "Sigh, welcome to the B.L.U.H carnival...",
	"Did you just say sigh?",
	"No",
	"So... can I go in?",
	"Nah, I don't feel like moving.",
	"What can I do to get you to move?",
	"Ugh, I don't want to deal with this today.",
	"Unless you somehow find my 5 lost rings on the pier, I ain't movin' punk.",
	"Did you just say ugh?",
	"..."
	]	
];

badDialogue = [
	[
	"Honk your nose for me.",
	"Do you wanna get punched?",
	"..."
	]
]

collectedRingDialogue = [
	[
	"I have all your rings. Let me through!",
	"Man, I didn't think you'd actually go do it... Sigh...",
	"Yeah, so let me in!",
	"Well, you haven't even lined them up right. I'm way too tired to do it myself.",
	"Especially because of people like you...",
	"You're the worst."
	]
]

completionDialogue = [
	[
	"There! I put 'em on there!",
	"...Oh boy.",
	"Look, kid. The B.L.U.H. Carnival is closed.",
	"They have me out here to DETER people like you.",
	"So you still can't go in.",
	"WHAT?!",
	"I know, it' sucks.",
	"Tell ya what.",
	"Here's an Egg for your troubles.",
	"...That's the whole reason I was going in there.",
	"Sigh... if you had just SAID that.",
	"You hear him grumble something as you walk away."
	]
]

dialogueIndex = 0;
dialogueNumber = 0;
dialogueActive = false;
playerNearby = false;

global.dialogueActive = false;

// Ring quest variables
if (!variable_global_exists("ringsVisible"))
{
    global.ringsVisible = false;
}

if (!variable_global_exists("ringsCollected"))
{
    global.ringsCollected = 0;
}

if (!variable_global_exists("ringQuestComplete"))
{
    global.ringQuestComplete = false;
}