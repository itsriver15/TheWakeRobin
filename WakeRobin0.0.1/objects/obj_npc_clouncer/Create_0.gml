interactionRange = 64;

npcName = "Clouncer";
npcTalkSprite = spr_npc_test;

dialogue = [
    "Honk!",
	"Entrants gotta pass the test to enter.",
	"How do you take the test? Honk!",
	"Come back when you collect my rings."
];

dialogueIndex = 0;
dialogueActive = false;
playerNearby = false;

global.dialogueActive = false;

var ringCheck = false;
