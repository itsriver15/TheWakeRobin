if (global.Quest1Complete && global.Quest2Complete && global.Quest3Complete && global.Quest4Complete) {
	global.AllQuestsComplete = true;
}

if (global.AllQuestsComplete && !global.FinalQuestAnnounced){
	show_message("All quests have been completed");
	global.FinalQuestAnnounced = true;
}