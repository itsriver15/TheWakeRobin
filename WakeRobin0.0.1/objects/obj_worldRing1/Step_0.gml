// Rings remain hidden and uncollectible until Clouncer starts the quest
if (global.ringsVisible)
{
    visible = true;
    CanPickup = true;
	mask_index = -1
}
else
{
	
    visible = false;
    CanPickup = false;
}