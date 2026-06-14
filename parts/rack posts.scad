/*
// next 2 lines used only by my 'on save' script. can be ignored otherwise.
// AUTO-V
version = "v0.1-2026/06/14r04";
*/

function _cfg(v, d) = is_undef(v) ? d : v;


/*
// Use rail_1u_holes_segment() instead.
//
// post(slide_side, doublewide)
// Builds a single 1U post body with optional slide channel(s).
// slide_side: 0=none, 1=left, 2=right, 3=both. doublewide: 0=single, 1=double.
// post_width: width/depth of one post footprint. u_height: one rack unit height in mm.
// post_slide_width/post_slide_cutout: side-slide rail width and slot cutout size.
// hole_offset_z/hole_spacing: vertical hole/slot placement inside each U section.
// e.g. post(slide_side=1, doublewide=0);
*/
module post(
    slide_side = 0,
    doublewide = 0,
    post_width = _cfg(cfg_post_width, 15.875),
    u_height = _cfg(cfg_u_height, 44.5),
    post_slide_width = _cfg(cfg_post_slide_width, 3.5),
    post_slide_cutout = _cfg(cfg_post_slide_cutout, 4.0),
    hole_offset_z = _cfg(cfg_hole_offset_z, 12.7),
    hole_spacing = _cfg(cfg_hole_spacing, 15.875)
) {
    union() {
        cube([post_width, post_width, u_height]);
        if (doublewide == 1) {
            translate([post_width, 0, 0]) {
                cube([post_width, post_width, u_height]);
            }
        }
        if (doublewide == 0) {
            if ((slide_side == 1) || (slide_side == 3)) {
                post_slider_left(
                    post_width = post_width,
                    post_slide_width = post_slide_width,
                    post_slide_cutout = post_slide_cutout,
                    u_height = u_height,
                    hole_offset_z = hole_offset_z,
                    hole_spacing = hole_spacing
                );
            }
            if ((slide_side == 2) || (slide_side == 3)) {
                post_slider_right(
                    post_slide_width = post_slide_width,
                    post_width = post_width,
                    post_slide_cutout = post_slide_cutout,
                    u_height = u_height,
                    hole_offset_z = hole_offset_z,
                    hole_spacing = hole_spacing
                );
            }
        } else {
            if ((slide_side == 1) || (slide_side == 3)) {
                post_slider_left(
                    post_width = post_width,
                    post_slide_width = post_slide_width,
                    post_slide_cutout = post_slide_cutout,
                    u_height = u_height,
                    hole_offset_z = hole_offset_z,
                    hole_spacing = hole_spacing
                );
                translate([post_width, 0, 0]) {
                    post_slider_left(
                        post_width = post_width,
                        post_slide_width = post_slide_width,
                        post_slide_cutout = post_slide_cutout,
                        u_height = u_height,
                        hole_offset_z = hole_offset_z,
                        hole_spacing = hole_spacing
                    );
                }
            }
            if ((slide_side == 2) || (slide_side == 3)) {
                post_slider_right(
                    post_slide_width = post_slide_width,
                    post_width = post_width,
                    post_slide_cutout = post_slide_cutout,
                    u_height = u_height,
                    hole_offset_z = hole_offset_z,
                    hole_spacing = hole_spacing
                );
                translate([post_width, 0, 0]) {
                    post_slider_right(
                        post_slide_width = post_slide_width,
                        post_width = post_width,
                        post_slide_cutout = post_slide_cutout,
                        u_height = u_height,
                        hole_offset_z = hole_offset_z,
                        hole_spacing = hole_spacing
                    );
                }
            }
        }
    }
}


// post_slides()
// Internal helper — generates the slide rail geometry that attaches to a post side.
// Not called directly; used by post_slider_left() and post_slider_right().
module post_slides(
    post_slide_width = 3.5,
    post_width = 15.875,
    u_height = 44.5,
    hole_offset_z = 12.7,
    post_slide_cutout = 4.0,
    hole_spacing = 15.875
) {
    difference() {
        cube([post_slide_width, post_width, u_height]);
        translate([0, 0, (hole_offset_z / 2) - (post_slide_cutout / 2)]) {
            cube([post_slide_cutout, post_width, post_slide_cutout]);
        }
        translate([0, 0, (hole_offset_z / 2) - (post_slide_cutout / 2) + hole_spacing]) {
            cube([post_slide_cutout, post_width, post_slide_cutout]);
        }
        translate([0, 0, (hole_offset_z / 2) - (post_slide_cutout / 2) + hole_spacing * 2]) {
            cube([post_slide_cutout, post_width, post_slide_cutout]);
        }
    }
}


// post_slider_left()
// Internal helper — attaches a slide rail to the left side of a post.
module post_slider_left(
    post_width = 15.875,
    post_slide_width = 3.5,
    post_slide_cutout = 4.0,
    u_height = 44.5,
    hole_offset_z = 12.7,
    hole_spacing = 15.875
) {
    translate([post_width, 0, 0]) {
        post_slides(
            post_slide_width = post_slide_width,
            post_width = post_width,
            u_height = u_height,
            hole_offset_z = hole_offset_z,
            post_slide_cutout = post_slide_cutout,
            hole_spacing = hole_spacing
        );
    }
}


// post_slider_right()
// Internal helper — attaches a slide rail to the right side of a post.
module post_slider_right(
    post_slide_width = 3.5,
    post_width = 15.875,
    post_slide_cutout = 4.0,
    u_height = 44.5,
    hole_offset_z = 12.7,
    hole_spacing = 15.875
) {
    translate([-post_slide_width, 0, 0]) {
        post_slides(
            post_slide_width = post_slide_width,
            post_width = post_width,
            u_height = u_height,
            hole_offset_z = hole_offset_z,
            post_slide_cutout = post_slide_cutout,
            hole_spacing = hole_spacing
        );
    }
}


// rail_1u_holes_segment(slide_side, doublewide)
// Internal helper — one 1U post segment with screw holes and nut traps subtracted.
// slide_side: 0=none, 1=left, 2=right, 3=both. doublewide: 0=single, 1=double.
module rail_1u_holes_segment(
    slide_side,
    doublewide = 0,
    post_width = 15.875,
    u_height = 44.5,
    post_slide_width = 3.5,
    post_slide_cutout = 4.0,
    hole_offset_z = 12.7,
    hole_spacing = 15.875,
    hole_d = 6.3,
    nut_thickness = 6.3,
    nut_diameter_across_flats = 10.3
) {
    difference() {
        post(
            slide_side = slide_side,
            doublewide = doublewide,
            post_width = post_width,
            u_height = u_height,
            post_slide_width = post_slide_width,
            post_slide_cutout = post_slide_cutout,
            hole_offset_z = hole_offset_z,
            hole_spacing = hole_spacing
        );
        holes(holes = 3, post_width = post_width, hole_offset_z = hole_offset_z, hole_spacing = hole_spacing, hole_d = hole_d);
        nut_holes(holes = 3, post_width = post_width, nut_thickness = nut_thickness, nut_diameter_across_flats = nut_diameter_across_flats, hole_offset_z = hole_offset_z, hole_spacing = hole_spacing);
        if (doublewide == 1) {
            translate([post_width, 0, 0]) {
                holes(holes = 3, post_width = post_width, hole_offset_z = hole_offset_z, hole_spacing = hole_spacing, hole_d = hole_d);
                nut_holes(holes = 3, post_width = post_width, nut_thickness = nut_thickness, nut_diameter_across_flats = nut_diameter_across_flats, hole_offset_z = hole_offset_z, hole_spacing = hole_spacing);
            }
        }
    }
}


// footer_body(doublewide)
// Internal helper — solid block at the bottom of the post for the footer attachment.
// doublewide: 0=single, 1=double.
module footer_body(
    doublewide = 0,
    post_width = 15.875,
    footer_height = 12.7
) {
    translate([0, 0, -footer_height]) {
        cube([post_width, post_width, footer_height]);
    }
    if (doublewide == 1) {
        translate([post_width, 0, -footer_height]) {
            cube([post_width, post_width, footer_height]);
        }
    }
}


// footer_hole_and_nut()
// Internal helper — subtracts the screw hole and nut trap from the footer body.
module footer_hole_and_nut(
    post_width = 15.875,
    hole_offset_z = 12.7,
    hole_d = 6.3,
    nut_thickness = 6.3,
    nut_diameter_across_flats = 10.3
) {
    nut_diameter_point = nut_diameter_across_flats / cos(30);

    translate([post_width / 2, post_width / 2, -(hole_offset_z / 2)]) {
        rotate([90, 0, 0]) {
            cylinder(d = hole_d, h = post_width, center = true, $fn = 32);
        }
    }
    translate([post_width / 2, post_width - nut_thickness / 2, -(hole_offset_z / 2)]) {
        rotate([90, 0, 0]) {
            cylinder(d = nut_diameter_point, h = nut_thickness, center = true, $fn = 6);
        }
    }
}


// header_body(post_height, doublewide)
// Internal helper — solid block at the top of the post for the header attachment.
// post_height: number of U units. doublewide: 0=single, 1=double.
module header_body(
    post_height,
    doublewide = 0,
    post_width = 15.875,
    u_height = 44.5,
    header_height = 12.7
) {
    translate([0, 0, u_height * post_height]) {
        cube([post_width, post_width, header_height]);
    }
    if (doublewide == 1) {
        translate([post_width, 0, u_height * post_height]) {
            cube([post_width, post_width, header_height]);
        }
    }
}


// header_hole_and_nut(post_height)
// Internal helper — subtracts the screw hole and nut trap from the header body.
// post_height: number of U units the post is tall.
module header_hole_and_nut(
    post_height,
    post_width = 15.875,
    u_height = 44.5,
    hole_offset_z = 12.7,
    hole_d = 6.3,
    nut_thickness = 6.3,
    nut_diameter_across_flats = 10.3
) {
    nut_diameter_point = nut_diameter_across_flats / cos(30);

    translate([post_width / 2, post_width / 2, u_height * post_height + (hole_offset_z / 2)]) {
        rotate([90, 0, 0]) {
            cylinder(d = hole_d, h = post_width, center = true, $fn = 32);
        }
    }
    translate([post_width / 2, post_width - nut_thickness / 2, u_height * post_height + (hole_offset_z / 2)]) {
        rotate([90, 0, 0]) {
            cylinder(d = nut_diameter_point, h = nut_thickness, center = true, $fn = 6);
        }
    }
}


// base_joiner_hole_and_nut()
// Internal helper — subtracts the screw hole and nut trap from a joiner block.
module base_joiner_hole_and_nut(
    post_width = 15.875,
    hole_offset_z = 12.7,
    hole_d = 6.3,
    nut_thickness = 6.3,
    nut_diameter_across_flats = 10.3
) {
    nut_diameter_point = nut_diameter_across_flats / cos(30);

    translate([post_width / 2, post_width / 2, hole_offset_z / 2]) {
        rotate([90, 0, 0]) {
            cylinder(d = hole_d, h = post_width, center = true, $fn = 32);
        }
    }
    translate([post_width / 2, post_width - nut_thickness / 2, hole_offset_z / 2]) {
        rotate([90, 0, 0]) {
            cylinder(d = nut_diameter_point, h = nut_thickness, center = true, $fn = 6);
        }
    }
}


// base_joiner_block(doublewide)
// Internal helper — one joiner mounting block with hole and nut trap.
// doublewide: 0=single, 1=double.
module base_joiner_block(
    doublewide = 0,
    post_width = 15.875,
    footer_height = 12.7,
    hole_offset_z = 12.7,
    hole_d = 6.3,
    nut_thickness = 6.3,
    nut_diameter_across_flats = 10.3
) {
    translate([0, 0, -(footer_height * 2)]) {
        difference() {
            cube([post_width, post_width, footer_height]);
            base_joiner_hole_and_nut(
                post_width = post_width,
                hole_offset_z = hole_offset_z,
                hole_d = hole_d,
                nut_thickness = nut_thickness,
                nut_diameter_across_flats = nut_diameter_across_flats
            );
        }
    }
    if (doublewide == 1) {
        translate([post_width, 0, -(footer_height * 2)]) {
            difference() {
                cube([post_width, post_width, footer_height]);
                base_joiner_hole_and_nut(
                    post_width = post_width,
                    hole_offset_z = hole_offset_z,
                    hole_d = hole_d,
                    nut_thickness = nut_thickness,
                    nut_diameter_across_flats = nut_diameter_across_flats
                );
            }
        }
    }
}


// base_joiner_core(doublewide, bottom, supports, beam_thickness)
// Internal helper — builds the full joiner body (blocks + beam + alignment cones).
// doublewide: 0=single, 1=double. bottom: 1=base joiner, 0=top joiner.
// supports: minimum 2 (front + rear); >2 adds equally-spaced intermediate support blocks.
module base_joiner_core(
    doublewide = 0,
    bottom = 1,
    supports = 2,
    beam_thickness = _cfg(cfg_footer_base_beam_thickness, 5.0),
    post_width = _cfg(cfg_post_width, 15.875),
    rack_width = _cfg(cfg_rack_width, 350),
    rack_depth = _cfg(cfg_rack_depth, 330),
    footer_height = _cfg(cfg_footer_height, 12.7),
    hole_offset_z = _cfg(cfg_hole_offset_z, 12.7),
    hole_d = _cfg(cfg_hole_d, 6.3),
    nut_thickness = _cfg(cfg_nut_thickness, 6.3),
    nut_diameter_across_flats = _cfg(cfg_nut_diameter_across_flats, 10.3),
    post_cone_base_diameter = _cfg(cfg_post_cone_base_diameter, 10.0),
    post_cone_top_diameter = _cfg(cfg_post_cone_top_diameter, 4.0),
    post_cone_height = _cfg(cfg_post_cone_height, 2.0),
    post_top_cone_clearance = _cfg(cfg_post_top_cone_clearance, 0.1)
) {
    _beam_thickness = beam_thickness;
    union() {
        base_joiner_block(
            doublewide = doublewide,
            post_width = post_width,
            footer_height = footer_height,
            hole_offset_z = hole_offset_z,
            hole_d = hole_d,
            nut_thickness = nut_thickness,
            nut_diameter_across_flats = nut_diameter_across_flats
        );
        translate([0, rack_depth - post_width, 0]) {
            if (doublewide == 1) {
                translate([post_width * 2, post_width, 0]) {
                    rotate([0, 0, 180]) {
                        base_joiner_block(
                            doublewide = doublewide,
                            post_width = post_width,
                            footer_height = footer_height,
                            hole_offset_z = hole_offset_z,
                            hole_d = hole_d,
                            nut_thickness = nut_thickness,
                            nut_diameter_across_flats = nut_diameter_across_flats
                        );
                    }
                }
            } else {
                translate([post_width, post_width, 0]) {
                    rotate([0, 0, 180]) {
                        base_joiner_block(
                            doublewide = doublewide,
                            post_width = post_width,
                            footer_height = footer_height,
                            hole_offset_z = hole_offset_z,
                            hole_d = hole_d,
                            nut_thickness = nut_thickness,
                            nut_diameter_across_flats = nut_diameter_across_flats
                        );
                    }
                }
            }
        }
        if (doublewide == 1) {
            translate([0, 0, 0]) {
                base_joiner_block(
                    doublewide = doublewide,
                    post_width = post_width,
                    footer_height = footer_height,
                    hole_offset_z = hole_offset_z,
                    hole_d = hole_d,
                    nut_thickness = nut_thickness,
                    nut_diameter_across_flats = nut_diameter_across_flats
                );
            }
        } else {
            base_joiner_block(
                doublewide = doublewide,
                post_width = post_width,
                footer_height = footer_height,
                hole_offset_z = hole_offset_z,
                hole_d = hole_d,
                nut_thickness = nut_thickness,
                nut_diameter_across_flats = nut_diameter_across_flats
            );
        }

        if (supports > 2) {
            for (i = [1:supports - 2]) {
                translate([0, i * (rack_depth - post_width) / (supports - 1), 0]) {
                    base_joiner_block(
                        doublewide = doublewide,
                        post_width = post_width,
                        footer_height = footer_height,
                        hole_offset_z = hole_offset_z,
                        hole_d = hole_d,
                        nut_thickness = nut_thickness,
                        nut_diameter_across_flats = nut_diameter_across_flats
                    );
                }
            }
        }

        translate([0, 0, -((footer_height * 2) + _beam_thickness)]) {
            if (doublewide == 0) {
                cube([post_width, rack_depth, _beam_thickness]);
            }
            if (doublewide == 1) {
                cube([post_width * 2, rack_depth, _beam_thickness]);
            }
        }

        if (bottom == 1) {
            translate([post_width / 2, post_width / 2, -footer_height]) {
                cylinder(h = post_cone_height, r1 = (post_cone_base_diameter / 2) - post_top_cone_clearance, r2 = (post_cone_top_diameter / 2) - post_top_cone_clearance, center = false, $fn = 32);
            }
            if (doublewide == 1) {
                translate([post_width + post_width / 2, post_width / 2, -footer_height]) {
                    cylinder(h = post_cone_height, r1 = (post_cone_base_diameter / 2) - post_top_cone_clearance, r2 = (post_cone_top_diameter / 2) - post_top_cone_clearance, center = false, $fn = 32);
                }
            }

            translate([post_width / 2, rack_depth - post_width / 2, -footer_height]) {
                cylinder(h = post_cone_height, r1 = (post_cone_base_diameter / 2) - post_top_cone_clearance, r2 = (post_cone_top_diameter / 2) - post_top_cone_clearance, center = false, $fn = 32);
            }
            if (doublewide == 1) {
                translate([post_width + post_width / 2, rack_depth - post_width / 2, -footer_height]) {
                    cylinder(h = post_cone_height, r1 = (post_cone_base_diameter / 2) - post_top_cone_clearance, r2 = (post_cone_top_diameter / 2) - post_top_cone_clearance, center = false, $fn = 32);
                }
            }

            if (supports > 2) {
                for (i = [1:supports - 2]) {
                    translate([post_width / 2, i * (rack_depth - post_width) / (supports - 1) + post_width / 2, -footer_height]) {
                        cylinder(h = post_cone_height, r1 = (post_cone_base_diameter / 2) - post_top_cone_clearance, r2 = (post_cone_top_diameter / 2) - post_top_cone_clearance, center = false, $fn = 32);
                    }
                    if (doublewide == 1) {
                        translate([post_width + post_width / 2, i * (rack_depth - post_width) / (supports - 1) + post_width / 2, -footer_height]) {
                            cylinder(h = post_cone_height, r1 = (post_cone_base_diameter / 2) - post_top_cone_clearance, r2 = (post_cone_top_diameter / 2) - post_top_cone_clearance, center = false, $fn = 32);
                        }
                    }
                }
            }
        }
    }
}


/*
Create a horizontal joiner that links front and rear posts together using the
footer/header attachment blocks. This can generate either the lower/base joiner
or the upper/top joiner, and can optionally add extra support positions for
intermediate posts in wider multi-post builds.
Calling with just base_joiner(); will produce a default single-width bottom
joiner sized for a standard rack.
-----
module base_joiner(
    doublewide = 0,                         // 0 = single-width post mount, 1 = double-width post mount.
    bottom = 1,                             // 1 = bottom/base joiner, 0 = top/header joiner.
    supports = 2,                           // Number of support positions along the joiner, minimum 2.
    beam_thickness = 5.0,                   // Thickness of the long beam that ties the support blocks together.
    post_width = 15.875,                    // Width of one post footprint.
    rack_width = 330,                       // Front-to-rear span used for the main joiner body layout.
    rack_depth = 330,                       // Front-to-rear span used by the mirrored top joiner cone cut positions.
    footer_height = 12.7,                   // Height of the footer-side mounting blocks.
    header_height = 12.7,                   // Height of the header-side mounting blocks or cone sockets.
    hole_offset_z = 12.7,                   // Vertical position of the joiner mounting hole centre.
    hole_d = 6.3,                           // Diameter of the joiner mounting screw holes.
    nut_thickness = 6.3,                    // Depth of the nut traps for the mounting fasteners.
    nut_diameter_across_flats = 10.3,       // Across-flats size of the hex nut trap.
    post_cone_base_diameter = 10.0,         // Diameter at the base of the alignment cone/socket.
    post_cone_top_diameter = 4.0,           // Diameter at the tip of the alignment cone/socket.
    post_cone_height = 2.0,                 // Height/depth of the alignment cone/socket.
    post_top_cone_clearance = 0.1           // Clearance applied so cones fit into sockets.
) {

*/
module base_joiner(
    doublewide = _cfg(cfg_post_doublewide, 0),                         // 0 = single-width post mount, 1 = double-width post mount.
    bottom = 1,                             // 1 = bottom/base joiner, 0 = top/header joiner.
    supports = _cfg(cfg_base_support_count, 3), // Number of support positions along the joiner, minimum 2.
    beam_thickness = _cfg(cfg_footer_base_beam_thickness, 5.0), // Thickness of the long beam that ties the support blocks together.
    post_width = _cfg(cfg_post_width, 15.875), // Width of one post footprint.
    rack_width = _cfg(cfg_rack_width, 350), // Front-to-rear span used for the main joiner body layout.
    rack_depth = _cfg(cfg_rack_depth, 330), // Front-to-rear span used by the mirrored top joiner cone cut positions.
    footer_height = _cfg(cfg_footer_height, 12.7), // Height of the footer-side mounting blocks.
    header_height = _cfg(cfg_header_height, 12.7), // Height of the header-side mounting blocks or cone sockets.
    hole_offset_z = _cfg(cfg_hole_offset_z, 12.7), // Vertical position of the joiner mounting hole centre.
    hole_d = _cfg(cfg_hole_d, 6.3),         // Diameter of the joiner mounting screw holes.
    nut_thickness = _cfg(cfg_nut_thickness, 6.3), // Depth of the nut traps for the mounting fasteners.
    nut_diameter_across_flats = _cfg(cfg_nut_diameter_across_flats, 10.3), // Across-flats size of the hex nut trap.
    post_cone_base_diameter = _cfg(cfg_post_cone_base_diameter, 10.0), // Diameter at the base of the alignment cone/socket.
    post_cone_top_diameter = _cfg(cfg_post_cone_top_diameter, 4.0), // Diameter at the tip of the alignment cone/socket.
    post_cone_height = _cfg(cfg_post_cone_height, 2.0), // Height/depth of the alignment cone/socket.
    post_top_cone_clearance = _cfg(cfg_post_top_cone_clearance, 0.1) // Clearance applied so cones fit into sockets.
) {
    if (bottom == 1) {
        base_joiner_core(
            doublewide = doublewide,
            bottom = bottom,
            supports = supports,
            beam_thickness = beam_thickness,
            post_width = post_width,
            rack_width = rack_width,
            rack_depth = rack_depth,
            footer_height = footer_height,
            hole_offset_z = hole_offset_z,
            hole_d = hole_d,
            nut_thickness = nut_thickness,
            nut_diameter_across_flats = nut_diameter_across_flats,
            post_cone_base_diameter = post_cone_base_diameter,
            post_cone_top_diameter = post_cone_top_diameter,
            post_cone_height = post_cone_height,
            post_top_cone_clearance = post_top_cone_clearance
        );
    } else {
        difference() {
            mirror([0, 0, 1]) {
                base_joiner_core(
                    doublewide = doublewide,
                    bottom = bottom,
                    supports = supports,
                    beam_thickness = beam_thickness,
                    post_width = post_width,
                    rack_width = rack_width,
                    rack_depth = rack_depth,
                    footer_height = footer_height,
                    hole_offset_z = hole_offset_z,
                    hole_d = hole_d,
                    nut_thickness = nut_thickness,
                    nut_diameter_across_flats = nut_diameter_across_flats,
                    post_cone_base_diameter = post_cone_base_diameter,
                    post_cone_top_diameter = post_cone_top_diameter,
                    post_cone_height = post_cone_height,
                    post_top_cone_clearance = post_top_cone_clearance
                );
            }

            translate([post_width / 2, post_width / 2, header_height]) {
                cylinder(h = post_cone_height - post_top_cone_clearance, r1 = (post_cone_base_diameter / 2), r2 = (post_cone_top_diameter / 2), center = false, $fn = 32);
            }
            if (doublewide == 1) {
                translate([post_width + post_width / 2, post_width / 2, header_height]) {
                    cylinder(h = post_cone_height - post_top_cone_clearance, r1 = (post_cone_base_diameter / 2), r2 = (post_cone_top_diameter / 2), center = false, $fn = 32);
                }
            }

            translate([post_width / 2, rack_depth - post_width / 2, header_height]) {
                cylinder(h = post_cone_height - post_top_cone_clearance, r1 = (post_cone_base_diameter / 2), r2 = (post_cone_top_diameter / 2), center = false, $fn = 32);
            }
            if (doublewide == 1) {
                translate([post_width + post_width / 2, rack_depth - post_width / 2, header_height]) {
                    cylinder(h = post_cone_height - post_top_cone_clearance, r1 = (post_cone_base_diameter / 2), r2 = (post_cone_top_diameter / 2), center = false, $fn = 32);
                }
            }

            if (supports > 2) {
                for (i = [1:supports - 2]) {
                    translate([post_width / 2, i * (rack_depth - post_width) / (supports - 1) + post_width / 2, header_height]) {
                        cylinder(h = post_cone_height - post_top_cone_clearance, r1 = (post_cone_base_diameter / 2), r2 = (post_cone_top_diameter / 2), center = false, $fn = 32);
                    }
                    if (doublewide == 1) {
                        translate([post_width + post_width / 2, i * (rack_depth - post_width) / (supports - 1) + post_width / 2, header_height]) {
                            cylinder(h = post_cone_height - post_top_cone_clearance, r1 = (post_cone_base_diameter / 2), r2 = (post_cone_top_diameter / 2), center = false, $fn = 32);
                        }
                    }
                }
            }
        }
    }
}


/*
Create a complete rack post made from stacked 1U sections, with screw holes,
rear nut traps, optional side slide rails, optional footer/header attachment
blocks, and optional alignment cones for stacking or joiner location.
Calling with just rail_1u_holes(slide_side = 0); will produce a default 3U
single-width post with footer, header, and alignment cones enabled.
-----
module rail_1u_holes(
    slide_side,                             // 0 = none, 1 = left, 2 = right, 3 = both side rails.
    doublewide = 0,                         // 0 = single-width post, 1 = double-width post.
    post_height = 3,                        // Post height in U units.
    v_post_cones = 1,                       // 1 = add top cones and bottom sockets, 0 = no cones.
    include_footer = 1,                     // 1 = include the lower footer block.
    include_header = 1,                     // 1 = include the upper header block.
    post_width = 15.875,                    // Width/depth of one post section.
    u_height = 44.5,                        // Height of one U section in mm.
    hole_d = 6.3,                           // Diameter of the post mounting holes.
    hole_offset_z = 12.7,                   // Height from the bottom of a 1U segment to the first hole centre.
    hole_spacing = 15.875,                  // Vertical spacing between hole centres within a 1U segment.
    nut_thickness = 6.3,                    // Depth of the rear nut traps.
    nut_diameter_across_flats = 10.3,       // Across-flats size of the hex nut trap.
    post_slide_width = 3.0,                 // Width of the side slide rail.
    post_slide_cutout = 3.2,                // Size of the slide cutouts in each 1U section.
    footer_height = 12.7,                   // Height of the optional footer block.
    header_height = 12.7,                   // Height of the optional header block.
    post_cone_base_diameter = 10.0,         // Diameter at the base of the alignment cone/socket.
    post_cone_top_diameter = 4.0,           // Diameter at the tip of the alignment cone/socket.
    post_cone_height = 2.0,                 // Height/depth of the alignment cone/socket.
    post_top_cone_clearance = 0.1           // Clearance applied so cones fit into sockets.
) {

*/
module rail_1u_holes(
    slide_side,                             // 0 = none, 1 = left, 2 = right, 3 = both side rails.
    doublewide = _cfg(cfg_post_doublewide, 0),                         // 0 = single-width post, 1 = double-width post.
    post_height = _cfg(cfg_post_u_height, 6), // Post height in U units.
    v_post_cones = _cfg(cfg_cones, 1),      // 1 = add top cones and bottom sockets, 0 = no cones.
    include_footer = _cfg(cfg_footer_include, 1), // 1 = include the lower footer block.
    include_header = _cfg(cfg_header_include, 1), // 1 = include the upper header block.
    post_width = _cfg(cfg_post_width, 15.875), // Width/depth of one post section.
    u_height = _cfg(cfg_u_height, 44.5),    // Height of one U section in mm.
    hole_d = _cfg(cfg_hole_d, 6.3),         // Diameter of the post mounting holes.
    hole_offset_z = _cfg(cfg_hole_offset_z, 12.7), // Height from the bottom of a 1U segment to the first hole centre.
    hole_spacing = _cfg(cfg_hole_spacing, 15.875), // Vertical spacing between hole centres within a 1U segment.
    nut_thickness = _cfg(cfg_nut_thickness, 6.3), // Depth of the rear nut traps.
    nut_diameter_across_flats = _cfg(cfg_nut_diameter_across_flats, 10.3), // Across-flats size of the hex nut trap.
    post_slide_width = _cfg(cfg_post_slide_width, 3.5), // Width of the side slide rail.
    post_slide_cutout = _cfg(cfg_post_slide_cutout, 4.0), // Size of the slide cutouts in each 1U section.
    post_slide_cutout_clearance = _cfg(cfg_post_slide_cutout_clearance, 1.5), // Clearance applied to the slide cutouts.
    footer_height = _cfg(cfg_footer_height, 12.7), // Height of the optional footer block.
    header_height = _cfg(cfg_header_height, 12.7), // Height of the optional header block.
    post_cone_base_diameter = _cfg(cfg_post_cone_base_diameter, 10.0), // Diameter at the base of the alignment cone/socket.
    post_cone_top_diameter = _cfg(cfg_post_cone_top_diameter, 4.0), // Diameter at the tip of the alignment cone/socket.
    post_cone_height = _cfg(cfg_post_cone_height, 2.0), // Height/depth of the alignment cone/socket.
    post_top_cone_clearance = _cfg(cfg_post_top_cone_clearance, 0.1) // Clearance applied so cones fit into sockets.
) {
    difference() {
        union() {
            for (z = [0:post_height - 1]) {
                translate([0, 0, z * u_height]) {
                    rail_1u_holes_segment(
                        slide_side = slide_side,
                        doublewide = doublewide,
                        post_width = post_width,
                        u_height = u_height,
                        post_slide_width = post_slide_width,
                        post_slide_cutout = post_slide_cutout + post_slide_cutout_clearance,
                        hole_offset_z = hole_offset_z,
                        hole_spacing = hole_spacing,
                        hole_d = hole_d,
                        nut_thickness = nut_thickness,
                        nut_diameter_across_flats = nut_diameter_across_flats
                    );
                }
            }
            if (include_footer == 1) {
                footer_body(doublewide = doublewide, post_width = post_width, footer_height = footer_height);
            }
            if (include_header == 1) {
                header_body(post_height = post_height, doublewide = doublewide, post_width = post_width, u_height = u_height, header_height = header_height);
            }
            if (v_post_cones == 1) {
                if (include_header == 1) {
                    translate([post_width / 2, post_width / 2, u_height * post_height + header_height]) {
                        cylinder(h = post_cone_height, r1 = (post_cone_base_diameter / 2) - post_top_cone_clearance, r2 = (post_cone_top_diameter / 2) - post_top_cone_clearance, center = false, $fn = 32);
                    }
                    if (doublewide == 1) {
                        translate([post_width + post_width / 2, post_width / 2, u_height * post_height + header_height]) {
                            cylinder(h = post_cone_height, r1 = (post_cone_base_diameter / 2) - post_top_cone_clearance, r2 = (post_cone_top_diameter / 2) - post_top_cone_clearance, center = false, $fn = 32);
                        }
                    }
                } else {
                    translate([post_width / 2, post_width / 2, u_height * post_height]) {
                        cylinder(h = post_cone_height, r1 = (post_cone_base_diameter / 2) - post_top_cone_clearance, r2 = (post_cone_top_diameter / 2) - post_top_cone_clearance, center = false, $fn = 32);
                    }
                    if (doublewide == 1) {
                        translate([post_width + post_width / 2, post_width / 2, u_height * post_height]) {
                            cylinder(h = post_cone_height, r1 = (post_cone_base_diameter / 2) - post_top_cone_clearance, r2 = (post_cone_top_diameter / 2) - post_top_cone_clearance, center = false, $fn = 32);
                        }
                    }
                }
            }
        }

        if (include_header == 1) {
            header_hole_and_nut(
                post_height = post_height,
                post_width = post_width,
                u_height = u_height,
                hole_offset_z = hole_offset_z,
                hole_d = hole_d,
                nut_thickness = nut_thickness,
                nut_diameter_across_flats = nut_diameter_across_flats
            );
            if (doublewide == 1) {
                translate([post_width, 0, 0]) {
                    header_hole_and_nut(
                        post_height = post_height,
                        post_width = post_width,
                        u_height = u_height,
                        hole_offset_z = hole_offset_z,
                        hole_d = hole_d,
                        nut_thickness = nut_thickness,
                        nut_diameter_across_flats = nut_diameter_across_flats
                    );
                }
            }
        }

        if (include_footer == 1) {
            footer_hole_and_nut(
                post_width = post_width,
                hole_offset_z = hole_offset_z,
                hole_d = hole_d,
                nut_thickness = nut_thickness,
                nut_diameter_across_flats = nut_diameter_across_flats
            );
            if (doublewide == 1) {
                translate([post_width, 0, 0]) {
                    footer_hole_and_nut(
                        post_width = post_width,
                        hole_offset_z = hole_offset_z,
                        hole_d = hole_d,
                        nut_thickness = nut_thickness,
                        nut_diameter_across_flats = nut_diameter_across_flats
                    );
                }
            }
        }

        if (v_post_cones == 1) {
            if (include_footer == 1) {
                translate([post_width / 2, post_width / 2, -footer_height]) {
                    cylinder(h = post_cone_height - post_top_cone_clearance, r1 = (post_cone_base_diameter / 2), r2 = (post_cone_top_diameter / 2), center = false, $fn = 32);
                }
                if (doublewide == 1) {
                    translate([post_width + post_width / 2, post_width / 2, -footer_height]) {
                        cylinder(h = post_cone_height - post_top_cone_clearance, r1 = (post_cone_base_diameter / 2), r2 = (post_cone_top_diameter / 2), center = false, $fn = 32);
                    }
                }
            } else {
                translate([post_width / 2, post_width / 2, 0]) {
                    cylinder(h = post_cone_height - post_top_cone_clearance, r1 = (post_cone_base_diameter / 2), r2 = (post_cone_top_diameter / 2), center = false, $fn = 32);
                }
                if (doublewide == 1) {
                    translate([post_width + post_width / 2, post_width / 2, 0]) {
                        cylinder(h = post_cone_height - post_top_cone_clearance, r1 = (post_cone_base_diameter / 2), r2 = (post_cone_top_diameter / 2), center = false, $fn = 32);
                    }
                }
            }
        }
    }
}


// holes(holes)
// Internal helper — subtracts M6 screw holes through a post face. holes: 2 or 3 per 1U segment.
module holes(
    holes = 2,
    post_width = 15.875,
    hole_offset_z = 12.7,
    hole_spacing = 15.875,
    hole_d = 6.3
) {
    translate([post_width / 2, post_width / 2, hole_offset_z / 2]) {
        rotate([90, 0, 0]) {
            cylinder(d = hole_d, h = post_width, center = true, $fn = 32);
        }
    }

    if (holes == 3) {
        translate([post_width / 2, post_width / 2, (hole_offset_z / 2) + hole_spacing]) {
            rotate([90, 0, 0]) {
                cylinder(d = hole_d, h = post_width, center = true, $fn = 32);
            }
        }
    }

    translate([post_width / 2, post_width / 2, (hole_offset_z / 2) + (hole_spacing * 2)]) {
        rotate([90, 0, 0]) {
            cylinder(d = hole_d, h = post_width, center = true, $fn = 32);
        }
    }
}


// nut_holes(holes)
// Internal helper — subtracts M6 hex nut traps from the rear of a post face. holes: 2 or 3.
module nut_holes(
    holes = 2,
    post_width = 15.875,
    nut_thickness = 6.3,
    nut_diameter_across_flats = 10.3,
    hole_offset_z = 12.7,
    hole_spacing = 15.875
) {
    
    nut_diameter_point = nut_diameter_across_flats / cos(30);
    
    translate([post_width / 2, post_width - (nut_thickness / 2), hole_offset_z / 2]) {
        rotate([90, 0, 0]) {
            cylinder(d = nut_diameter_point, h = nut_thickness, center = true, $fn = 6);
        }
    }

    if (holes == 3) {
        translate([post_width / 2, post_width - (nut_thickness / 2), (hole_offset_z / 2) + hole_spacing]) {
            rotate([90, 0, 0]) {
                cylinder(d = nut_diameter_point, h = nut_thickness, center = true, $fn = 6);
            }
        }
    }

    translate([post_width / 2, post_width - (nut_thickness / 2), (hole_offset_z / 2) + (hole_spacing * 2)]) {
        rotate([90, 0, 0]) {
            cylinder(d = nut_diameter_point, h = nut_thickness, center = true, $fn = 6);
        }
    }
}
