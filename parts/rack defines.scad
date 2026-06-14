/*
Optional master defaults for rack modules and top-level assemblies.

Usage:
- Include this file from entry files (for example rack parts.scad).
- Module/function parameters still override these values when passed explicitly.
- If this file is not included, modules use their own built-in defaults.
*/

/*
// next 2 lines used only by my 'on save' script. can be ignored otherwise.
// AUTO-V
version = "v0.1-2026/06/14r16";
*/

/* [Posts and common spacing] */
cfg_rack_depth = 330.0;
cfg_rack_width = 350;

cfg_post_u_height = 6; // how many U high
cfg_post_doublewide = 1; // 1 = double wide, 0 = single
cfg_slide_side = 0; // 0=none, 1=left, 2=right, 3=both
cfg_cones = 1; // add post/joiner alignment cones
cfg_footer_include = 1; // include footer on posts
cfg_header_include = 1; // include header on posts

cfg_post_width = 15.875;
cfg_u_height = 44.5;
cfg_hole_offset_z = 12.7;
cfg_hole_spacing = 15.875;

cfg_post_slide_width = 3.5;
// this is the height of the side slides, figure is based on the side slides cutout
cfg_post_slide_cutout = 4.0;
// this is how much larger the cutout on the post is compared the the tray slides
cfg_post_slide_cutout_clearance = 1.5;
cfg_footer_height = 12.7;
cfg_header_height = 12.7;
cfg_post_cone_base_diameter = 10.0;
cfg_post_cone_top_diameter = 4.0;
cfg_post_cone_height = 2.0;
cfg_post_top_cone_clearance = 0.1;

cfg_hole_clearance = 0.3; // mm clearance around holes
cfg_hole_d = 6.0 + cfg_hole_clearance;
cfg_nut_thickness = 6.0 + cfg_hole_clearance;
cfg_nut_diameter_across_flats = 10.3; // + cfg_hole_clearance;


/* [Bases, tops, headers, footers] */
cfg_base_support_count = 3;
cfg_header_top_beam_thickness = 10.0;
cfg_footer_base_beam_thickness = 5.0;
cfg_base_join = 1;
cfg_top_join = 1;

/* [Front panel] */
cfg_front_panel_edge_radius = 2.0;
//also used by the side panel
cfg_front_panel_thickness = 3.0;
cfg_front_panel_undersizing = 0.1;
cfg_front_panel_hole_count = 2;
cfg_front_panel_height = 1.5;
cfg_front_panel_top_reinforce_mm = 5;
cfg_front_panel_bottom_reinforce_mm = 1;
cfg_base_panel = 1;
cfg_top_panel = 1;

/* [Trays] */
cfg_tray_thickness = 5.0;
cfg_tray_post_clearance = 2.0;
cfg_tray_side_thickness = 2.5;
cfg_tray_side_height = 1.25;
cfg_tray_back_panel = 0;
// adjust the extra length if you increase the post clearance
cfg_tray_slide_extra_length = 0.8;
cfg_tray_y = 0.99;
cfg_tray_slide_out = 150;
cfg_hole_clearance_tray = 0.0;
cfg_side_support_single = true; // if true, only add a single side support rail per-U, at the lowest position.
cfg_tray_u_size = undef;
cfg_tray_depth_scale = 1.0;
cfg_side_support = 1;
cfg_side_support_back = 40;
cfg_side_support_thickness = 2.0;
cfg_back_panel              = 0; //0 or 1 to add a rear wall to make a drawer. rear wall height controlled by back_panel_height (in U).
cfg_back_panel_thickness    = 2.0; //the rear wall thickness, if you have back_panel=1.
cfg_back_panel_height       = 1.0; //in U units, converted to mm internally
cfg_back_panel_chamfer      = 0.0; //mm front edge chamfer on the rear wall. primary purpose is for printing overhang angle reduction.
cfg_back_panel_chamfer_ang  = 45.0; //degrees for the rear wall chamfer angle. 45 degrees is a good starting point, but you can adjust as needed. this is only used if back_panel_chamfer > 0.
cfg_tray_side_slides = 3; // 0=none, 1=left, 2=right, 3=both
cfg_post_slide_clearance    = 0.4; //clearance for the fit of the tray side slides into the post cutouts. adjust as needed for fit; this is separate from the tray_post_clearance to allow for different clearances on the sides vs the back of the tray if needed.
cfg_panel_join_clearance    = 0.3; //clearance for the side parts of the tray to panel join.
cfg_panel_join_thickness    = 5.0; //thickness of the panel joiner.
cfg_panel_join_hole_dia     = 3.5; //diameter of the screw holes for the panel to tray join.
cfg_panel_join_hole_offset_z = 15.875; //offset of the first panel join hole from the bottom of the front panel, in mm.
cfg_panel_join_cs_dia       = 7.0; //countersink the panel join holes on the outer faces.
cfg_panel_join_length       = 15.0; //length of the panel join in the Y direction.
cfg_panel_join_offset_from_edge = 10.0; //distance from the front/back edge of the joiner length to the center of the panel join holes.

/* [Side panel] */
cfg_add_side_panel = 1;
