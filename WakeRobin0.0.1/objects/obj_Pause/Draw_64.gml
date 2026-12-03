if (pause)
{
		var _center_x = view_xport[0] + view_wport[0] / 2;
		var _center_y = view_yport[0] + view_hport[0] / 2;
		draw_set_font(fnt_breathefire);
		draw_text(_center_x, _center_y, "Game Paused, Press P to Resume");
		draw_text(_center_x, _center_y + 50, "Press Escape to Exit");
		
}