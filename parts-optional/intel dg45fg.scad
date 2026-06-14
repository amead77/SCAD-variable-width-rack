/*
 mini-itx intel dg45fg retro board in rack mount tray.

*/


/*
// next 2 lines used only by my 'on save' script. can be ignored otherwise.
// AUTO-V
version = "v0.1-2026/06/14r00";
*/


include <../parts/blank variable tray.scad>;
include <flex_psu.scad>;
include <../parts/odd_parts.scad>;
//use <../../SCAD-lib/mainlib.scad>;

$fn = 64;

//spec out the holes for mini-itx board

itx_holes = [   
    [0, 0],
    [157.58, 0],
    [0, 154.94],
    [157.48, 132.08]
];

front_panel_thickness = _cfg(cfg_front_panel_thickness, 3.0); //0.1
tray_thickness = _cfg(cfg_tray_thickness, 4.0); //0.1
//this is the diameter for the heat insert, not the screw itself.
itx_heat_insert_diameter = 4.7; //6-32 UNC screw normally. But using metric here. M3.5x0.6 is equiv, but i have M3
itx_heat_insert_outer_diameter = itx_heat_insert_diameter + 4.0;
itx_screw_diameter = 3.0;
itx_screw_length = 6.5; //how far the heat insert and screws go down

//don't adjust. set for mini-itx, use 'actual_board_position_x/y' to position the board within the tray.
itx_board_origin_position_x = 170 - 163.83;
itx_board_origin_position_y = 170 - 165.1;
itx_board_origin_position_z = tray_thickness; 

itx_board_dimensions = [170, 170]; //square board, but this is the max dimensions. holes are within this.
itx_board_clearance = 6.5;
itx_board_thickness = 1.6;

actual_board_position_x = 40;
actual_board_position_y = 158;

//front panel cutout for the board, i commented out the line that creates this, as i decided to
//put the board in the other way around, so the back panel i/o is in the back.
board_front_panel_cutout_offset_x = actual_board_position_x + 25;
board_front_panel_cutout_offset_z = 12;
board_front_panel_cutout_x = 133;
board_front_panel_cutout_z = 35;
board_front_panel_cutout_y = front_panel_thickness + 0.2;

flex_itx_psu = true; //[true, false] set to true to use the flex psu design. Just creates a screw mount on the rear
flex_itx_position_x = 270;
flex_itx_position_y = 333;
flex_itx_position_z = tray_thickness+0.1; //add a tiny bit because i have no idea why the model sits that much higher
flex_itx_psu_rotated = true; //[true, false] set to true to rotate the flex psu 180 deg to have the power in the rear

//"tray", "panel", "split_panel_show", "split_panel_tray", "split_panel_panel"
itx_split = "split_panel_show"; //["tray", "panel", "split_panel_show", "split_panel_tray", "split_panel_panel"]
itx_split_join_thickness = 5.0; //0.1
itx_split_join_hole_dia = 3.5; //0.1
itx_split_join_cs_dia = 7.0; //0.1
itx_split_join_hole_offset_z = 15.875; //0.001
itx_split_panel_join_length = 25.0; //0.1
itx_split_panel_join_offset_from_edge = 7.0; //0.1
itx_side_support_single = true; //[true, false] 
//0 or 1 to add gussets between front panel and sides when panel is taller than sides
itx_side_support            = 1; 
//how far back the gussets extend (mm)
itx_side_support_back       = 140; 
//normally the same as tray_side_thickness, but can be different if you want thinner gussets
itx_side_support_thickness  = 2.0; //0.1
//thickness of the tray side walls in mm.
itx_tray_side_thickness     = 2.0; //0.1
//0 or 1 to add a rear wall to make a drawer. rear wall height controlled by back_panel_height (in U).
itx_back_panel              = 1; 
//the rear wall thickness, if you have back_panel=1.
itx_back_panel_thickness    = 6.0; //0.1
//in U units, converted to mm internally
itx_back_panel_height       = 0.19; //0.01
//mm front edge chamfer on the rear wall. primary purpose is for printing overhang angle reduction.
itx_back_panel_chamfer      = 10.0; //0.1
//degrees for the rear wall chamfer angle. 45 degrees is a good starting point, but you can adjust as needed. this is only used if back_panel_chamfer > 0.
itx_back_panel_chamfer_ang  = 30.0; //0.1



module board_front_panel_cutout() {
    translate([board_front_panel_cutout_offset_x, -0.1, board_front_panel_cutout_offset_z]) {
        cube([board_front_panel_cutout_x, board_front_panel_cutout_y, board_front_panel_cutout_z], center = false);
    }
}

module itx_screw_standoff() {
    difference() {
        cylinder(h = itx_board_clearance, d = itx_heat_insert_outer_diameter, center = true);
        cylinder(h = itx_board_clearance, d = itx_heat_insert_diameter, center = true);
    }
}


module itx_holes() {
    for (i = [0 : len(itx_holes) - 1]) {
        translate([itx_holes[i][0], itx_holes[i][1], itx_board_clearance/2]) {
            itx_screw_standoff();
            //cylinder(h = 10, d = itx_screw_diameter + itx_board_clearance, center = true);
        }
    }
}

module itx_screws() {
//    translate([itx_board_origin_position_x, itx_board_origin_position_y, 0]) {

        for (i = [0 : len(itx_holes) - 1]) {
            translate([itx_holes[i][0], itx_holes[i][1], 0])
                cylinder(h = itx_screw_length, d = itx_screw_diameter, center = true);
        }
//    }

}

module itx_board() {
    difference() {
        cube([itx_board_dimensions[0], itx_board_dimensions[1], itx_board_thickness], center = false);
        translate([itx_board_origin_position_x, itx_board_origin_position_y, itx_board_origin_position_z]) {
            //itx_holes();
            itx_screws();
        }
    }
    //add a small block onto the board to show where the back panel cutout is.
    translate([itx_board_dimensions[0] - 150, itx_board_dimensions[1]-10, itx_board_thickness]) {
        cube([130, 10, 25], center = false);
    }
}

module itx_standoff(incl_board = true) {
    if (incl_board) {
        translate([0, 0, itx_board_origin_position_z+itx_board_clearance]) {
            itx_board();
        }
    }

    translate([itx_board_origin_position_x, itx_board_origin_position_y, itx_board_origin_position_z]) {
        itx_holes();
    }
}



render() {
    
    //translate([400, 0, 0]) {
    //    chamfered_cube(edge_selection = [4]);
    //}
    
    union() {
        if (itx_split == "split_panel_show" || itx_split == "split_panel_tray" || itx_split == "tray") {
            if (flex_itx_psu) {
                color("green") {

                    translate([flex_itx_position_x, flex_itx_position_y, flex_itx_position_z]) {
                        if (flex_itx_psu_rotated) {
                            rotate([0, 0, 180]) {
                                flex_itx_mount();
                            }
                        } else {
                            flex_itx_mount();
                        }
                    }
                }
            }

            color("lightgray") {
                translate([actual_board_position_x, actual_board_position_y, 0]) {
                    itx_standoff(incl_board = false);
                }
            }
        }
        difference() {
            blank_variable_tray(
                mode                    = itx_split, //"tray", "panel", "split_panel_show", "split_panel_tray", "split_panel_panel"
                panel_u_size            = 2, // front panel height in U
                front_panel_top_reinforce_mm     = 8, //a reinforcing lip at the top of the panel
                front_panel_bottom_reinforce_mm  = 0, //same but bottom. these are on the back of the panel
                tray_u_size             = 0.5, // side/base height in U. if undef, defaults to panel_u_size. if 0.6 is used, you can get 2 slides per side, 0.5 would only make the sides high enough for 1 slide
                tray_depth_scale        = 1, // 0 to 1, fraction of rack_width. 1 = full rack_width depth (330mm), 0.5 = rack_width/2 depth (165mm), etc.
                holes                   = 2, // mounting holes PER SIDE (2, 3, 4, or 6). I need to revisit this, as '2' would put 4 holes in each side of a 2U panel, but you might only want 2 each side (top/bottom)
                import_file             = "", //used for importing an SVG or STL/3MF onto the front panel face, see variable_front_panel_face_import() parameters below.
                import_type             = "none", //"svg", "stl", or "none"
                import_width            = 0, //if 0, defaults to 50% of the front panel inner width. used for imported SVGs and STLs/3MFs.
                import_height           = 0, //if 0, defaults to 50% of the front panel inner height. used for imported SVGs and STLs/3MFs.
                import_depth            = 0.8, //how far the imported design is embossed (positive) or engraved (negative). if 0, defaults to 0.8mm for SVGs, and 50% of the target width for STLs/3MFs.
                import_offset_x         = 0, //X offset for imported design from exact center of front panel. positive values move right, negative values move left.
                import_offset_z         = 0, //Z offset for imported design from exact center of front panel. positive values move up, negative values move down.
                import_mode             = "emboss", // "emboss" (raised from front face) or "engrave" (cut into front face)
                panel_text              = "Intel DG45FG - Core2duo E7400", //optional text to add to the front panel
                panel_text_font         = "Liberation Mono:style=Bold", //font for the panel text, using the format "FontName:style=Style". you can use any font installed on your system, and specify the style if needed. check the OpenSCAD documentation for details on font naming and styles.
                panel_text_size         = 8, //font size for the panel text
                panel_text_depth        = 0.01, //depth for engraving the panel text. ignored if panel_text is empty.
                panel_text_offset_x     = 0, //X offset for panel text from exact center. positive values move right, negative values move left.
                panel_text_offset_z     = 0, //Z offset for panel text from exact center. positive values move up, negative values move down.
                panel_text_mode         = "engrave", // "emboss" or "engrave" for the panel text

                side_support            = 1, //0 or 1 to add gussets between front panel and sides when panel is taller than sides
                side_support_back       = 140, //how far back the gussets extend (mm)
                side_support_thickness  = 2.0, //normally the same as tray_side_thickness, but can be different if you want thinner gussets
                side_support_single = itx_side_support_single, //if true, only creates a single gusset on each side at the lowest position
                tray_side_thickness     = itx_tray_side_thickness, //thickness of the tray side walls in mm.
                front_panel_thickness   = front_panel_thickness, //consider your screw lengths. 3mm is usually fine for m6x16 screws.
                back_panel              = itx_back_panel, //0 or 1 to add a rear wall to make a drawer. rear wall height controlled by back_panel_height (in U).
                back_panel_thickness    = itx_back_panel_thickness, //the rear wall thickness, if you have back_panel=1.
                back_panel_height       = itx_back_panel_height, //in U units, converted to mm internally
                back_panel_chamfer      = itx_back_panel_chamfer, //mm front edge chamfer on the rear wall. primary purpose is for printing overhang angle reduction.
                back_panel_chamfer_ang  = itx_back_panel_chamfer_ang, //degrees for the rear wall chamfer angle. 45 degrees is a good starting point, but you can adjust as needed. this is only used if back_panel_chamfer > 0.
                tray_thickness          = tray_thickness, //thickness of the tray base in mm.
                rack_width              = _cfg(cfg_rack_width, 350), //this is the external width of the rack, if single-width, using this and post_width is what determines the panel and tray widths and depths.
                rack_depth              = _cfg(cfg_rack_depth, 330), //this can be different than the width
                post_width              = _cfg(cfg_post_width, 15.875), //a normal single-width rack. If using double-width and/or sliders, this will be wider, but calculated automatically based on this.
                hole_d                  = 6.4, //holes sized for m6 screws, but slightly oversized for clearance.
                u_height                = _cfg(cfg_u_height, 44.5), //standard U height in mm.
                hole_offset_z           = _cfg(cfg_hole_offset_z, 12.7), //initial hole offset from the bottom panel/rack post in mm.
                hole_spacing            = _cfg(cfg_hole_spacing, 15.875), //spacing between holes in mm, standard U spacing.
                front_panel_undersizing = _cfg(cfg_front_panel_undersizing, 0.1), //mm the front panel is undersized by on each edge to ensure it doesn't interfere with other panels
                front_panel_edge_radius = _cfg(cfg_front_panel_edge_radius, 2.0), //mm radius for front panel edges. set to 0 for sharp edges.
                tray_post_clearance     = _cfg(cfg_tray_post_clearance, 0.5), //0.5mm clearance, this makes 1mm total tray clearance. adjust as needed. modifying this might require tweaking the post_slide_cutout and hole_clearance to ensure the holes still clear properly.
                tray_side_slides        = 1,   //0 or 1 to add side slides that go into the posts. these are designed to fit into the post 
                                                //cutouts defined by post_slide_cutout/width, so adjust those dimensions if you change the slide design.

                panel_join_clearance    = 0.3, //clearance for the side parts of the tray to panel join.
                panel_join_thickness    = itx_split_join_thickness, //thickness of the panel joiner.
                panel_join_hole_dia     = itx_split_join_hole_dia, //diameter of the screw holes for the panel to tray join.
                panel_join_cs_dia       = itx_split_join_cs_dia, //countersink the panel join holes on the outer faces.
                panel_join_hole_offset_z = itx_split_join_hole_offset_z, //offset of the first panel join hole from the bottom of the front panel, in mm.
                panel_join_length       = itx_split_panel_join_length, //length of the panel join in the Y direction.
                panel_join_offset_from_edge = itx_split_panel_join_offset_from_edge //distance from the front/back edge of the joiner length to the center of the panel join holes.
            );
            //color("green") {
            //    board_front_panel_cutout();
            //}
            
            //difference out the screw holes, as the back panel overruns them
            color("green") {
                if (flex_itx_psu) {
                    translate([flex_itx_position_x, flex_itx_position_y, flex_itx_position_z]) {
                        if (flex_itx_psu_rotated) {
                            rotate([0, 0, 180]) {
                                flex_back_panel_screws();
                            }
                        }
                        
                    }
                }
            }

            //
            //front panel cutouts
            //

            //power switch, 16mm dia, 16mm long
            translate([50, 0, 60]) {
                rotate([90, 0, 0]) {
                    panel_mount_power_switch_round();
                }
            }

            //hdd activity led, 5mm dia, 8mm long
            translate([50, 0, 30]) {
                rotate([90, 0, 0]) {
                    panel_mount_led_round();
                }
            }


        } //difference

    }
}