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
version = "v0.1-2026/06/14r00";
*/

/* [Posts and common spacing] */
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

cfg_rack_depth = 330.0;
cfg_rack_width = 350;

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
cfg_tray_slide_extra_length = 0.6;
cfg_tray_y = 0.99;
cfg_tray_slide_out = 150;
cfg_hole_clearance_tray = 0.0;

/* [Side panel] */
cfg_add_side_panel = 1;
