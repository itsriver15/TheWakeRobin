interactionRange = 100;

npcName = "";

dialogueIndex = 0;
dialogueNumber = 0;
dialogueActive = false;
playerNearby = false;

hasTalked = false;
currentDialogue = dialogue;

global.dialogueActive = false;


dialogue = [
    [
        "You approach the boat.",
        "This is your only way off the pier, but you feel a sense of dread as you stand next to it.",
        "Ssso you're looking for a ride, hm?",
        "You startle as the head of the boat turns to speak to you.",
        "Ssso you are.",
        "My name isss Charon",
        "I am the lovely sssailor who takesss people to and from thisss pier.",
        "But all who cross the Ssstyx must pay a toll.",
        "Around the pier, there are three people in possesssion of an egg.",
        "I need these eggsss to quell my hunger.",
        "But I cannot leave the sssea.",
        "Retrieve the eggsss, and I will take you off the pier."
    ]
];

incorrectDialogue = [
    [
        "You come to me without the eggsss I asked for.",
        "Unlesss you wish to be the fuel yourssself...",
        "I sssuggessst you get them before coming back again."
    ]
];

completeDialogue = [
    [
        "Ssso you've done it.",
        "Perfect, give them to me.",
        "You watch as Charon devours the eggs whole. It's fascinating, really.",
        "Sssatisifying. Alright then, your toll isss paid.",
        "Climb upon my back, sssmall one.",
        "I will take you acrosss the sssea."
    ]
];