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