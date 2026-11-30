
// Determine interaction direction
var dx = 0;
var dy = 0;

if (currentFacing == playerDirection.Right)
{
    dx = 40;
}
else if (currentFacing == playerDirection.Left)
{
    dx = -40;
}
else if (currentFacing == playerDirection.Up)
{
    dy = -40;
}
else if (currentFacing == playerDirection.Down)
{
    dy = 40;
}
// Invisible line sticks out from the player, detecting if obj_Interactable is in front of the player
var ItemCheck = collision_line(
    x, y,
    x + dx, y + dy,
    obj_Interactable,
    false,
    true
);
// If the line detects that it's no longer in front of nothing, run item interaction script
if (ItemCheck != noone)
{
    scr_ObjectInteraction(ItemCheck);
}
else
{
    // Same deal, just now checking for an NPC if an item isn't detected
    var CharCheck = collision_line(
        x, y,
        x + dx, y + dy,
        obj_CharInteractable,
        false,
        true
    );

    if (CharCheck != noone)
    {
        scr_CharacterInteraction(CharCheck);
    }
}
