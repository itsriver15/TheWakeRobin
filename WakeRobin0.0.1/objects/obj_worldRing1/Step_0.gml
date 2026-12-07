// Rings remain hidden and uncollectible until Clouncer starts the quest
if (global.ringsVisible)
{
    visible = true;
    CanPickup = true;
}
else
{
    visible = false;
    CanPickup = false;
}