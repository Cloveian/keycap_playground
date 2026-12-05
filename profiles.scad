// Profiles -- Modules that generate keycaps and stems for various profile types (KAT, DSA, SA, etc).

use <keycaps.scad>
use <stems.scad>
use <utils.scad>

// CONSTANTS
KEY_UNIT = 19.05; // Standard spacing between keys

/* NOTES
    * These profile-specific modules allow you to override *most* values via arguments.  So if you want say, "DCS but with skinnier tops" you could override that via the top_difference argument.
    * The row numbering comes from historical values.  So don't assume "row 1" is the Fkeys or the spacebar.  In a lot of profiles it's all screwed up (e.g. DCS).
    * DSA Spec taken from https://pimpmykeyboard.com/template/images/DSAFamily.pdf
    * Neat little FYI:
        SA = Spherical All-rows
        SS = Spherical Sculptured
        DSA = DIN-compliant Spherical All-rows
        DSS = DIN-compliant Spherical Sculptured
        DCS = DIN-compliant Cylindrical Sculptured
    * Riskeycap profile is one I developed specifically for ease of 3D printing.  It's similar to DSA but has flat sides that make it easier to print on keycaps on their side (so the layer lines run like this: |||) and come off the printer nice and smooth with no sanding required (except maybe to get rid of first layer squish/elephant's foot on the top right and bottom right corners).
*/

// NOTE: Measured dish_depth in multiple DSA keycaps came out to ~.8
// NOTE: Spec says wall_thickness should be 1mm but the default here is 1.35 since this script will mostly be used in 3D printing.  Make sure to set it to 1mm if making an injection mold.
module DSA_keycap(row=1, length=18.41, width=18.41, height_extra=0, wall_thickness=1.35, dish_thickness=1, dish_fn=128, dish_corner_fn=64, dish_depth=.8, dish_invert=false, stem_clips=false, stem_walls_inset=0, stem_walls_tolerance=0.25, top_difference=6.08, key_rotation=[0,0,0], corner_radius=0.5, corner_radius_curve=2, legends=[""], legend_font_sizes=[6], legend_fonts=["Roboto"], legend_trans=[[0,0,0]], legend_trans2=[[0,0,0]], legend_rotation=[[0,0,0]], legend_rotation2=[[0,0,0]], legend_scale=[[0,0,0]], legend_underset=[[0,0,0]], legend_carved=false, homing_dot_length=0, homing_dot_width=0, homing_dot_x=0, homing_dot_y=0, homing_dot_z=0, polygon_layers=10, visualize_legends=false, uniform_wall_thickness=false, debug=false) {
    // NOTE: The 0-index values are ignored (there's no row 0 in DSA)
    row_height = dish_invert ? 6.3914+height_extra : 7.3914+height_extra; // One less if we're generating a spacebar
    // NOTE: 7.3914 is from the Signature Plastics DSA spec which has .291 inches
    if (row < 1) {
        warning("We only support rows 1 for DSA profile caps!");
    }
    if (row > 1) {
        warning("We only support row 1 for DSA profile caps!");
    }
//    width = 18.41; // 0.725 inches
    dish_type = "sphere";
    dish_z = 0.111; // NOTE: Width of the top dish (at widest) should be ~12.7mm
    top_y = 0;
    poly_keycap(
        height=row_height, length=length, width=width, wall_thickness=wall_thickness,
        top_difference=top_difference, dish_tilt=0, dish_z=dish_z, dish_fn=dish_fn,
        dish_corner_fn=dish_corner_fn,
        dish_invert=dish_invert, top_y=top_y, dish_depth=dish_depth, dish_type=dish_type,
        dish_thickness=dish_thickness, corner_radius=corner_radius,
        corner_radius_curve=corner_radius_curve,
        stem_clips=stem_clips, stem_walls_inset=stem_walls_inset,
        legends=legends, legend_font_sizes=legend_font_sizes, legend_fonts=legend_fonts,
        legend_trans=legend_trans, legend_trans2=legend_trans2, legend_scale=legend_scale,
        legend_rotation=legend_rotation, legend_rotation2=legend_rotation2,
        legend_underset=legend_underset, legend_carved=legend_carved,
        polygon_layers=polygon_layers, polygon_layer_rotation=0,
        polygon_edges=4, polygon_curve=4.5,
        key_rotation=key_rotation,
        homing_dot_length=homing_dot_length, homing_dot_width=homing_dot_width,
        homing_dot_x=homing_dot_x, homing_dot_y=homing_dot_y, homing_dot_z=homing_dot_z,
        uniform_wall_thickness=uniform_wall_thickness,
        visualize_legends=visualize_legends, debug=debug);
}

// DSA Stems are pretty simple (don't need anything special)
module DSA_stem(stem_type="box_cherry", key_height=7.3914, key_length=18.41, key_width=18.41, height_extra=0, dish_depth=1, dish_fn=128, dish_corner_fn=64, dish_thickness=1, dish_invert=false, depth=4, top_difference=6, wall_thickness=1.35, wall_extra=0.65, wall_inset=0, wall_tolerance=0.25, corner_radius=0.5, key_corner_radius=0.5, top_x=0, top_y=0, outside_tolerance_x=0.2, outside_tolerance_y=0.2, inside_tolerance=0.25, inset=0, top_thickness=0.6, side_support_thickness=0.8, side_supports=[0,0,0,0], flat_support=true, support_distance=0.2, locations=[[0,0,0]], key_rotation=[0,0,0], polygon_layers=10, polygon_layer_rotation=0, hollow=false, uniform_wall_thickness=false) {
    dish_type = "sphere";
    dish_z = 0.111; // NOTE: Width of the top dish (at widest) should be ~12.7mm
//    adjusted_dish_depth = dish_invert ? 0.5 : dish_depth; // Make it a smaller for inverted dishes
    corner_radius_curve = 2;
    if (stem_type == "box_cherry") {
        stem_box_cherry(
            key_height=key_height+height_extra,
            key_length=key_length,
            key_width=key_width,
            dish_depth=dish_depth,
            dish_thickness=dish_thickness,
            top_difference=top_difference,
            dish_type=dish_type,
            dish_fn=dish_fn,
            dish_corner_fn=dish_corner_fn,
            corner_radius=corner_radius,
            dish_z=dish_z,
            dish_invert=dish_invert,
            polygon_layers=polygon_layers,
            polygon_curve=4.5,
            depth=depth,
            dish_tilt=0,
            top_thickness=top_thickness,
            key_corner_radius=key_corner_radius,
            corner_radius_curve=corner_radius_curve,
            wall_thickness=wall_thickness,
            wall_extra=wall_extra,
            wall_inset=wall_inset,
            wall_tolerance=wall_tolerance,
            top_x=top_x,
            top_y=top_y,
            outside_tolerance_x=outside_tolerance_x,
            outside_tolerance_y=outside_tolerance_y,
            inside_tolerance=inside_tolerance,
            inset=inset,
            flat_support=flat_support,
            support_distance=support_distance,
            locations=locations,
            key_rotation=key_rotation,
            side_support_thickness=side_support_thickness,
            side_supports=side_supports,
            uniform_wall_thickness=uniform_wall_thickness);
    } else if (stem_type == "round_cherry") {
        stem_round_cherry(
            key_height=key_height+height_extra,
            key_length=key_length,
            key_width=key_width,
            dish_depth=dish_depth,
            dish_thickness=dish_thickness,
            top_difference=top_difference,
            dish_fn=dish_fn,
            dish_corner_fn=dish_corner_fn,
            dish_z=dish_z,
            polygon_layers=polygon_layers,
            polygon_curve=4.5,
            dish_invert=dish_invert,
            dish_type=dish_type,
            depth=depth, dish_tilt=0,
            top_thickness=top_thickness,
            key_corner_radius=key_corner_radius,
            corner_radius_curve=corner_radius_curve,
            wall_thickness=wall_thickness,
            wall_extra=wall_extra,
            wall_inset=wall_inset,
            wall_tolerance=wall_tolerance,
            top_x=top_x,
            top_y=top_y,
            outside_tolerance=outside_tolerance_x,
            inside_tolerance=inside_tolerance,
            inset=inset,
            flat_support=flat_support,
            support_distance=support_distance,
            locations=locations,
            key_rotation=key_rotation,
            side_support_thickness=side_support_thickness,
            side_supports=side_supports,
            uniform_wall_thickness=uniform_wall_thickness);
    } else if (stem_type == "alps") {
        stem_alps(
            key_height=key_height+height_extra,
            key_length=key_length,
            key_width=key_width,
            dish_depth=dish_depth,
            dish_thickness=dish_thickness,
            top_difference=top_difference,
            dish_invert=dish_invert,
            dish_fn=dish_fn,
            dish_corner_fn=dish_corner_fn,
            corner_radius=corner_radius,
            dish_z=dish_z,
            polygon_layers=polygon_layers,
            polygon_curve=4.5,
            dish_type=dish_type,
            key_corner_radius=key_corner_radius,
            corner_radius_curve=corner_radius_curve,
            depth=depth, dish_tilt=0,
            top_thickness=top_thickness,
            wall_thickness=wall_thickness,
            wall_extra=wall_extra,
            wall_inset=wall_inset,
            wall_tolerance=wall_tolerance,
            top_x=top_x,
            top_y=top_y,
            outside_tolerance_x=outside_tolerance_x,
            outside_tolerance_y=outside_tolerance_y,
            inside_tolerance=inside_tolerance,
            inset=inset,
            flat_support=flat_support,
            support_distance=support_distance,
            locations=locations,
            key_rotation=key_rotation,
            side_support_thickness=side_support_thickness,
            side_supports=side_supports,
            hollow=hollow,
            uniform_wall_thickness=uniform_wall_thickness);
    } else if (stem_type == "stem_top") {
        stem_top(
            key_height=key_height+height_extra,
            key_length=key_length,
            key_width=key_width,
            dish_depth=dish_depth,
            dish_thickness=dish_thickness,
            top_difference=top_difference,
            dish_type=dish_type,
            dish_fn=dish_fn,
            dish_corner_fn=dish_corner_fn,
            dish_invert=dish_invert,
            dish_z=dish_z,
            polygon_layers=polygon_layers,
            polygon_curve=4.5,
            corner_radius_curve=corner_radius_curve,
            dish_tilt=0,
            top_thickness=top_thickness,
            key_corner_radius=key_corner_radius,
            wall_thickness=wall_thickness,
            wall_extra=wall_extra,
            wall_inset=wall_inset,
            wall_tolerance=wall_tolerance,
            top_x=top_x,
            top_y=top_y,
            key_rotation=key_rotation,
            uniform_wall_thickness=uniform_wall_thickness);
    }
}

// NOTE: dish_thickness gets *added* to the default thickness of this profile which is approximately 1mm (depending on the keycap). This is to prevent a low dish_thickness value from making an unusable keycap
module DCS_keycap(row=2, length=18.15, width=18.15, height_extra=0, wall_thickness=1.35, dish_thickness=0.6, dish_fn=128, dish_corner_fn=64, dish_invert=false, stem_clips=false, stem_walls_inset=0, stem_walls_tolerance=0.25, top_difference=6, key_rotation=[0,0,0], corner_radius=0.5, corner_radius_curve=0, legends=[""], legend_font_sizes=[6], legend_fonts=["Roboto"], legend_trans=[[0,0,0]], legend_trans2=[[0,0,0]], legend_rotation=[[0,0,0]], legend_rotation2=[[0,0,0]], legend_scale=[[0,0,0]], polygon_layers=20, legend_underset=[[0,0,0]], legend_carved=false, homing_dot_length=0, homing_dot_width=0, homing_dot_x=0, homing_dot_y=0, homing_dot_z=0, visualize_legends=false, uniform_wall_thickness=false, debug=false) {
    // NOTE: The 0-index values are ignored (there's no row 0 in DCS)
    row_height = [
        0, 9.5, 7.39, 7.39, 9, 12.5
    ];
    dish_tilt = [
        0, -1, 3, 7, 16, -6
    ];
    dish_z = [ // Dish needs to cut into the top a unique amount depending on the height and angle
        0, -0.11, -0.38, -0.78, 0.6, -0.75
    ];
    dish_thicknesses = [
        0, 1.2, 1.6, 2, 3, 2
    ];
    adjusted_dish_thickness = dish_thicknesses[row] + dish_thickness;
    if (row < 1) {
        warning("We only support rows 1-5 for DCS profile caps!");
    }
    row = row < 6 ? row : 5; // We only support rows 0-4 (5 total rows)
    dish_type = "cylinder";
    dish_depth = 1;
    top_y = -1.75;
    poly_keycap(
        height=row_height[row]+height_extra, length=length, width=width,
        wall_thickness=wall_thickness,
        top_difference=top_difference, dish_tilt=dish_tilt[row], dish_z=dish_z[row],
        top_y=top_y, dish_depth=dish_depth, dish_type=dish_type,
        stem_clips=stem_clips, stem_walls_inset=stem_walls_inset,
        dish_thickness=adjusted_dish_thickness, dish_fn=dish_fn,
        dish_corner_fn=dish_corner_fn, dish_invert=dish_invert,
        legends=legends, legend_font_sizes=legend_font_sizes, legend_fonts=legend_fonts,
        legend_trans=legend_trans, legend_trans2=legend_trans2, legend_scale=legend_scale,
        legend_rotation=legend_rotation, legend_rotation2=legend_rotation2,
        legend_underset=legend_underset, legend_carved=legend_carved,
        corner_radius=corner_radius, corner_radius_curve=corner_radius_curve,
        polygon_layers=polygon_layers, polygon_layer_rotation=0, polygon_edges=4,
        homing_dot_length=homing_dot_length, homing_dot_width=homing_dot_width,
        homing_dot_x=homing_dot_x, homing_dot_y=homing_dot_y, homing_dot_z=homing_dot_z,
        uniform_wall_thickness=uniform_wall_thickness,
        key_rotation=key_rotation, debug=debug);
}

// DCS stems are a pain in the ass so they need their own special fidding...
// TODO: Fix DCS it's all screwed up
module DCS_stem(row=2, stem_type="box_cherry", key_length=18.15, key_width=18.15, height_extra=0, depth=4, top_difference=6, wall_thickness=1.35, wall_extra=0.65, wall_inset=0, wall_tolerance=0.25, corner_radius=0.5, key_corner_radius=0.5, top_x=0, top_y=-1.75, outside_tolerance_x=0.2, outside_tolerance_y=0.2, inside_tolerance=0.25, inset=0, dish_thickness=0.6, dish_invert=false, dish_fn=32, dish_corner_fn=64, top_thickness=0.6, polygon_layers=10, side_support_thickness=0.8, side_supports=[0,0,0,0], flat_support=true, support_distance=0.2, locations=[[0,0,0]], key_rotation=[0,0,0], hollow=false, uniform_wall_thickness=false) {
    row_height = [
        0, 9.5, 7.39, 7.39, 9, 12.5
    ];
    dish_thicknesses = [
        0, 1.2, 1.6, 2, 4, 2
    ];
    dish_tilt = [
        0, -1, 3, 7, 16, -6
    ];
    dish_z = [ // Dish needs to cut into the top a unique amount depending on the height and angle
        0, -0.11, -0.38, -0.78, 0.6, -0.75
    ];
    if (row < 1) {
        warning("We only support rows 1-5 for DCS profile caps!");
    }
    dish_type = "cylinder";
    row = row < 6 ? row : 5; // We only support rows 0-4 (5 total rows)
    adjusted_dish_thickness = dish_thicknesses[row] + dish_thickness;
    dish_depth = 1;
    if (stem_type == "box_cherry") {
        stem_box_cherry(
            key_height=row_height[row]+height_extra,
            key_length=key_length,
            key_width=key_width,
            dish_depth=dish_depth,
            dish_thickness=adjusted_dish_thickness,
            top_difference=top_difference,
            dish_invert=dish_invert,
            polygon_layers=polygon_layers,
            dish_type=dish_type,
            dish_fn=dish_fn,
            dish_corner_fn=dish_corner_fn,
            corner_radius=corner_radius,
            depth=depth,
            dish_tilt=dish_tilt[row],
            dish_z=dish_z[row],
            top_thickness=top_thickness,
            key_corner_radius=key_corner_radius,
            wall_thickness=wall_thickness,
            wall_extra=wall_extra,
            wall_inset=wall_inset,
            wall_tolerance=wall_tolerance,
            top_x=top_x,
            top_y=top_y,
            outside_tolerance_x=outside_tolerance_x,
            outside_tolerance_y=outside_tolerance_y,
            inside_tolerance=inside_tolerance,
            inset=inset,
            flat_support=flat_support,
            support_distance=support_distance,
            locations=locations,
            key_rotation=key_rotation,
            side_support_thickness=side_support_thickness,
            side_supports=side_supports,
            uniform_wall_thickness=uniform_wall_thickness);
    } else if (stem_type == "round_cherry") {
        stem_round_cherry(
            key_height=row_height[row]+height_extra,
            key_length=key_length,
            key_width=key_width,
            dish_depth=dish_depth,
            dish_thickness=adjusted_dish_thickness,
            top_difference=top_difference,
            dish_invert=dish_invert,
            polygon_layers=polygon_layers,
            dish_type=dish_type,
            dish_fn=dish_fn,
            dish_corner_fn=dish_corner_fn,
            depth=depth,
            dish_tilt=dish_tilt[row],
            dish_z=dish_z[row],
            top_thickness=top_thickness,
            key_corner_radius=key_corner_radius,
            wall_thickness=wall_thickness,
            wall_extra=wall_extra,
            wall_inset=wall_inset,
            wall_tolerance=wall_tolerance,
            top_x=top_x,
            top_y=top_y,
            outside_tolerance=outside_tolerance_x,
            inside_tolerance=inside_tolerance,
            inset=inset,
            flat_support=flat_support,
            support_distance=support_distance,
            locations=locations,
            key_rotation=key_rotation,
            side_support_thickness=side_support_thickness,
            side_supports=side_supports,
            uniform_wall_thickness=uniform_wall_thickness);
    } else if (stem_type == "alps") {
        stem_alps(
            key_height=row_height[row]+height_extra,
            key_length=key_length,
            key_width=key_width,
            dish_depth=dish_depth,
            dish_thickness=adjusted_dish_thickness,
            top_difference=top_difference,
            dish_invert=dish_invert,
            polygon_layers=polygon_layers,
            dish_type=dish_type,
            dish_fn=dish_fn,
            dish_corner_fn=dish_corner_fn,
            corner_radius=corner_radius,
            depth=depth,
            dish_tilt=dish_tilt[row],
            dish_z=dish_z[row],
            top_thickness=top_thickness,
            key_corner_radius=key_corner_radius,
            wall_thickness=wall_thickness,
            wall_extra=wall_extra,
            wall_inset=wall_inset,
            wall_tolerance=wall_tolerance,
            top_x=top_x,
            top_y=top_y,
            outside_tolerance_x=outside_tolerance_x,
            outside_tolerance_y=outside_tolerance_y,
            inside_tolerance=inside_tolerance,
            inset=inset,
            flat_support=flat_support,
            support_distance=support_distance,
            locations=locations,
            key_rotation=key_rotation,
            side_support_thickness=side_support_thickness,
            side_supports=side_supports,
            hollow=hollow,
            uniform_wall_thickness=uniform_wall_thickness);
    } else if (stem_type == "stem_top") {
        stem_top(
            key_height=row_height[row]+height_extra,
            key_length=key_length,
            key_width=key_width,
            dish_depth=dish_depth,
            dish_thickness=adjusted_dish_thickness,
            top_difference=top_difference,
            dish_type=dish_type,
            dish_fn=dish_fn,
            dish_corner_fn=dish_corner_fn,
            dish_invert=dish_invert,
            polygon_layers=polygon_layers,
            dish_tilt=dish_tilt[row],
            dish_z=dish_z[row],
            top_thickness=top_thickness,
            key_corner_radius=key_corner_radius,
            wall_thickness=wall_thickness,
            wall_extra=wall_extra,
            wall_inset=wall_inset,
            wall_tolerance=wall_tolerance,
            top_x=top_x,
            top_y=top_y,
            key_rotation=key_rotation,
            uniform_wall_thickness=uniform_wall_thickness);
    }
}

module DSS_keycap(row=1, length=18.24, width=18.24, height_extra=0, wall_thickness=1.35, dish_thickness=1.8, dish_fn=128, dish_corner_fn=64, dish_invert=false, stem_clips=false, stem_walls_inset=0, stem_walls_tolerance=0.25, top_difference=5.54, key_rotation=[0,0,0], corner_radius=0.75, corner_radius_curve=1.5, legends=[""], legend_font_sizes=[6], legend_fonts=["Roboto"], legend_trans=[[0,0,0]], legend_trans2=[[0,0,0]], legend_rotation=[[0,0,0]], legend_rotation2=[[0,0,0]], legend_scale=[[0,0,0]], polygon_layers=20, legend_underset=[[0,0,0]], legend_carved=false, homing_dot_length=0, homing_dot_width=0, homing_dot_x=0, homing_dot_y=0, homing_dot_z=0, visualize_legends=false, uniform_wall_thickness=false, debug=false) {
    // NOTE: The 0-index values are ignored (there's no row 0 in DSS)
    row_height = [
        0, 10.4, 8.7, 8.5, 10.6
    ];
    adjusted_row_height = dish_invert ? row_height[row]+height_extra-1 : row_height[row]+height_extra; // One less if we're generating a spacebar (which is always row 3 with DSS)
    dish_tilt = [
        0, -1, 3, 8, 16
    ];
    dish_y = [ // Dish needs to cut into the top a unique amount depending on the height and angle
        0, 1.2, -2.5, -5.7, -11.4
    ];
    dish_z = [ // Dish needs to cut into the top a unique amount depending on the height and angle
        0, 0, 0, 0, -1.1
    ];
    dish_thicknesses = [
        0, 2.5, 2.5, 2.5, 3.5
    ];
    if (row < 1) {
        warning("We only support rows 1-4 for DSS profile caps!");
    }
    row = row < 5 ? row : 4; // We only support rows 1-4 (4 total rows)
    dish_type = "sphere";
    dish_depth = 1;
    top_y = 0;
    poly_keycap(
        height=adjusted_row_height, length=length, width=width,
        wall_thickness=wall_thickness,
        top_difference=top_difference, dish_tilt=dish_tilt[row],
        dish_z=dish_z[row], dish_y=dish_y[row],
        top_y=top_y, dish_depth=dish_depth, dish_type=dish_type,
        stem_clips=stem_clips, stem_walls_inset=stem_walls_inset,
        dish_thickness=dish_thicknesses[row], dish_fn=dish_fn, dish_corner_fn=dish_corner_fn,
        dish_invert=dish_invert,
        legends=legends, legend_font_sizes=legend_font_sizes, legend_fonts=legend_fonts,
        legend_trans=legend_trans, legend_trans2=legend_trans2, legend_scale=legend_scale,
        legend_rotation=legend_rotation, legend_rotation2=legend_rotation2,
        legend_underset=legend_underset, legend_carved=legend_carved,
        corner_radius=corner_radius, corner_radius_curve=corner_radius_curve,
        polygon_layers=polygon_layers, polygon_layer_rotation=0, polygon_edges=4,
        polygon_curve=4,
        homing_dot_length=homing_dot_length, homing_dot_width=homing_dot_width,
        homing_dot_x=homing_dot_x, homing_dot_y=homing_dot_y, homing_dot_z=homing_dot_z,
        uniform_wall_thickness=uniform_wall_thickness,
        key_rotation=key_rotation, debug=debug);
}

module DSS_stem(row=2, stem_type="box_cherry", key_length=18.24, key_width=18.24, height_extra=0, depth=4, top_difference=5.54, wall_thickness=1.35, wall_extra=0.65, wall_inset=0, wall_tolerance=0.25, dish_fn=128, dish_corner_fn=64, corner_radius=0.5, key_corner_radius=0.5, top_x=0, top_y=0, outside_tolerance_x=0.2, outside_tolerance_y=0.2, inside_tolerance=0.25, inset=0, dish_thickness=0.6, dish_invert=false, dish_fn=128, top_thickness=0.6, side_support_thickness=0.8, side_supports=[0,0,0,0], flat_support=true, support_distance=0.2, locations=[[0,0,0]], key_rotation=[0,0,0], polygon_layers=10, hollow=false, uniform_wall_thickness=false) {
    row_height = [
        0, 10.4, 8.7, 8.5, 10.6
    ];
    adjusted_row_height = dish_invert ? row_height[row]+height_extra-1 : row_height[row]+height_extra; // One less if we're generating a spacebar (which is always row 3 with DSS)
    dish_tilt = [
        0, -1, 3, 8, 16
    ];
    dish_y = [ // Dish needs to cut into the top a unique amount depending on the height and angle
        0, 1.2, -2.5, -5.7, -11.4
    ];
    dish_z = [ // Dish needs to cut into the top a unique amount depending on the height and angle
        0, 0, 0, 0, -1.1
    ];
    dish_thicknesses = [
        0, 2.5, 2.5, 2.5, 3.5
    ];
    if (row < 1) {
        warning("We only support rows 1-5 for DCS profile caps!");
    }
    row = row < 6 ? row : 5; // We only support rows 0-4 (5 total rows)
    dish_type = "sphere";
    dish_depth = 1;
    if (stem_type == "box_cherry") {
        stem_box_cherry(
            key_height=adjusted_row_height,
            key_length=key_length,
            key_width=key_width,
            dish_depth=dish_depth,
            dish_thickness=dish_thicknesses[row],
            top_difference=top_difference,
            dish_type=dish_type,
            dish_fn=dish_fn,
            dish_corner_fn=dish_corner_fn,
            corner_radius=corner_radius,
            dish_invert=dish_invert,
            polygon_layers=polygon_layers,
            polygon_curve=4,
            dish_z=dish_z[row],
            dish_y=dish_y[row],
            depth=depth,
            dish_tilt=dish_tilt[row],
            top_thickness=top_thickness,
            key_corner_radius=key_corner_radius,
            wall_thickness=wall_thickness,
            wall_extra=wall_extra,
            wall_inset=wall_inset,
            wall_tolerance=wall_tolerance,
            top_x=top_x,
            top_y=top_y,
            outside_tolerance_x=outside_tolerance_x,
            outside_tolerance_y=outside_tolerance_y,
            inside_tolerance=inside_tolerance,
            inset=inset,
            flat_support=flat_support,
            support_distance=support_distance,
            locations=locations,
            key_rotation=key_rotation,
            side_support_thickness=side_support_thickness,
            side_supports=side_supports,
            uniform_wall_thickness=uniform_wall_thickness);
    } else if (stem_type == "round_cherry") {
        stem_round_cherry(
            key_height=adjusted_row_height,
            key_length=key_length,
            key_width=key_width,
            dish_depth=dish_depth,
            dish_thickness=dish_thicknesses[row],
            top_difference=top_difference,
            dish_type=dish_type,
            dish_fn=dish_fn,
            dish_corner_fn=dish_corner_fn,
            dish_invert=dish_invert,
            polygon_layers=polygon_layers,
            polygon_curve=4,
            dish_z=dish_z[row],
            dish_y=dish_y[row],
            depth=depth,
            dish_tilt=dish_tilt[row],
            top_thickness=top_thickness,
            key_corner_radius=key_corner_radius,
            wall_thickness=wall_thickness,
            wall_extra=wall_extra,
            wall_inset=wall_inset,
            wall_tolerance=wall_tolerance,
            top_x=top_x,
            top_y=top_y,
            outside_tolerance=outside_tolerance_x,
            inside_tolerance=inside_tolerance,
            inset=inset,
            flat_support=flat_support,
            support_distance=support_distance,
            locations=locations,
            key_rotation=key_rotation,
            side_support_thickness=side_support_thickness,
            side_supports=side_supports,
            uniform_wall_thickness=uniform_wall_thickness);
    } else if (stem_type == "alps") {
        stem_alps(
            key_height=adjusted_row_height,
            key_length=key_length,
            key_width=key_width,
            dish_depth=dish_depth,
            dish_thickness=dish_thicknesses[row],
            top_difference=top_difference,
            dish_type=dish_type,
            dish_fn=dish_fn,
            dish_corner_fn=dish_corner_fn,
            dish_invert=dish_invert,
            dish_z=dish_z[row],
            dish_y=dish_y[row],
            polygon_layers=polygon_layers,
            polygon_curve=4,
            corner_radius=corner_radius,
            depth=depth,
            dish_tilt=dish_tilt[row],
            top_thickness=top_thickness,
            key_corner_radius=key_corner_radius,
            wall_thickness=wall_thickness,
            wall_extra=wall_extra,
            wall_inset=wall_inset,
            wall_tolerance=wall_tolerance,
            top_x=top_x,
            top_y=top_y,
            outside_tolerance_x=outside_tolerance_x,
            outside_tolerance_y=outside_tolerance_y,
            inside_tolerance=inside_tolerance,
            inset=inset,
            flat_support=flat_support,
            support_distance=support_distance,
            locations=locations,
            key_rotation=key_rotation,
            side_support_thickness=side_support_thickness,
            side_supports=side_supports,
            hollow=hollow,
            uniform_wall_thickness=uniform_wall_thickness);
    } else if (stem_type == "stem_top") {
        stem_top(
            key_height=adjusted_row_height,
            key_length=key_length,
            key_width=key_width,
            dish_depth=dish_depth,
            dish_thickness=dish_thicknesses[row],
            top_difference=top_difference,
            dish_type=dish_type,
            dish_fn=dish_fn,
            dish_corner_fn=dish_corner_fn,
            dish_invert=dish_invert,
            dish_z=dish_z[row],
            dish_y=dish_y[row],
            polygon_layers=polygon_layers,
            polygon_curve=4,
            dish_tilt=dish_tilt[row],
            top_thickness=top_thickness,
            key_corner_radius=key_corner_radius,
            wall_thickness=wall_thickness,
            wall_extra=wall_extra,
            wall_inset=wall_inset,
            wall_tolerance=wall_tolerance,
            top_x=top_x,
            top_y=top_y,
            key_rotation=key_rotation,
            uniform_wall_thickness=uniform_wall_thickness);
    }
}

/* NOTES
So here's the deal with the KAT profile:  The *dishes* are accurately-placed but the curve that goes up the side of the keycap (front and back) isn't *quite* right because whoever modeled the KAT profile probably started with DSA and then extruded/moved things up/down and forwards/backwards a bit until they had what they wanted.  This makes generating these keycaps via an algorithm difficult.  Having said that the curve is quite close to the original and you'd have to look *very* closely to be able to tell the difference in real life.  As long as the dishes are in the right place that's what matters most.
*/
module KAT_keycap(row=1, length=18.2, width=18.2, height_extra=0, wall_thickness=1.658, dish_thickness=1.658, dish_fn=128, dish_corner_fn=64, dish_depth=0.75, dish_invert=false, stem_clips=false, stem_walls_inset=0, stem_walls_tolerance=0.25, top_difference=6.5, key_rotation=[0,0,0], corner_radius=0.35, corner_radius_curve=2.75, legends=[""], legend_font_sizes=[6], legend_fonts=["Roboto"], legend_trans=[[0,0,0]], legend_trans2=[[0,0,0]], legend_rotation=[[0,0,0]], legend_rotation2=[[0,0,0]], legend_scale=[[0,0,0]], legend_underset=[[0,0,0]], legend_carved=false, homing_dot_length=0, homing_dot_width=0, homing_dot_x=0, homing_dot_y=0, homing_dot_z=0, polygon_layers=10, visualize_legends=false, uniform_wall_thickness=false, debug=false) {
    // FYI: I know that the curve up the side of the keycap is a little off...  If anyone knows how to calculate the correct curve for KAT profile let me know and I'll fix it!
    if (row < 1) {
        warning("We only support rows 1-5 for KAT profile caps!");
    }
    if (row > 5) {
        warning("We only support rows 1-5 for KAT profile caps!");
    }
    // NOTE: KAT profile actually mandates 1.658mm wall thickness but I'm not going to force the user to use that
    // NOTE: The 0-index values are ignored (there's no row 0 in KAT)
    row_height = [
        0, 10.95, 9.15, 10.9, 11.9, 13.8
    ]; //  R1     R2    R3    R4    R5
    dish_tilt = [
        0, -5, -0.5, 4.5, 1.95, 7.5
    ];
    dish_y = [
        0, 4, 0.25, -3.75, -1.65, -6
    ];
    top_y = [
        0, 0.75, 0.75, 0.75, 0.65, 0
    ];
    dish_z = [
        0, -0.25, 0, -0.25, -0.25, -0.5
    ];
    // Official KAT keycaps have a cylindrical dish when inverted:
    dish_type = dish_invert ? "cylinder" : "sphere";
    poly_keycap(
        height=row_height[row]+height_extra, length=length, width=width,
        wall_thickness=wall_thickness,
        top_difference=top_difference, dish_tilt=dish_tilt[row],
        dish_y=dish_y[row], dish_z=dish_z[row], dish_fn=dish_fn,
        dish_corner_fn=dish_corner_fn,
        dish_invert=dish_invert, top_y=top_y[row], dish_depth=dish_depth, dish_type=dish_type,
        dish_thickness=dish_thickness, corner_radius=corner_radius,
        corner_radius_curve=corner_radius_curve,
        stem_clips=stem_clips, stem_walls_inset=stem_walls_inset,
        legends=legends, legend_font_sizes=legend_font_sizes, legend_fonts=legend_fonts,
        legend_trans=legend_trans, legend_trans2=legend_trans2, legend_scale=legend_scale,
        legend_rotation=legend_rotation, legend_rotation2=legend_rotation2,
        legend_underset=legend_underset, legend_carved=legend_carved,
        polygon_layers=polygon_layers, polygon_layer_rotation=0,
        polygon_edges=4, polygon_curve=7,
        key_rotation=key_rotation,
        homing_dot_length=homing_dot_length, homing_dot_width=homing_dot_width,
        homing_dot_x=homing_dot_x, homing_dot_y=homing_dot_y, homing_dot_z=homing_dot_z,
        uniform_wall_thickness=uniform_wall_thickness,
        visualize_legends=visualize_legends, debug=debug);
}

// NOTE: I double-checked and KAT profile stems really *do* go all the way to the floor!  They're not inset at all (which is different)!
module KAT_stem(row=1, stem_type="box_cherry", key_height=9.15, key_length=18.2, key_width=18.2, height_extra=0, dish_depth=0.75, dish_fn=128, dish_corner_fn=64, dish_thickness=1.658, dish_invert=false, depth=4, top_difference=6, wall_thickness=1.658, wall_extra=0.65, wall_inset=0, wall_tolerance=0.25, corner_radius=0.5, key_corner_radius=0.35, top_x=0, top_y=0, outside_tolerance_x=0.2, outside_tolerance_y=0.2, inside_tolerance=0.25, inset=0, top_thickness=0.6, side_support_thickness=0.8, side_supports=[0,0,0,0], polygon_layers=10, flat_support=true, support_distance=0.2, locations=[[0,0,0]], hollow=false, key_rotation=[0,0,0], uniform_wall_thickness=false) {
    if (inset > 0) {
        warning("FYI: Official KAT profile keycaps don't have an inset stem.  The stems go all the way to the floor (but you don't have to do that if you don't want).");
    }
    // NOTE: These much match KAT_keycap()
    row_height = [
        0, 10.95, 9.15, 10.9, 11.9, 13.8
    ]; //  R1     R2    R3    R4    R5
    dish_tilt = [
        0, -5, -0.5, 4.5, 1.95, 7.5
    ];
    kat_top_y = [
        0, 0.75, 0.75, 0.75, 0.65, 0
    ];
    dish_y = [
        0, 4, 0.25, -3.75, -1.65, -6
    ];
    dish_z = [
        0, -0.25, 0, -0.25, -0.25, -0.5
    ];
    // Official KAT keycaps have a cylindrical dish when inverted:
    dish_type = dish_invert ? "cylinder" : "sphere";
    if (stem_type == "box_cherry") {
        stem_box_cherry(
            key_height=row_height[row]+height_extra,
            key_length=key_length,
            key_width=key_width,
            dish_depth=dish_depth,
            dish_thickness=dish_thickness,
            top_difference=top_difference,
            dish_type=dish_type,
            dish_fn=dish_fn,
            dish_corner_fn=dish_corner_fn,
            dish_invert=dish_invert,
            polygon_layers=polygon_layers,
            polygon_curve=7,
            dish_y=dish_y[row],
            dish_z=dish_z[row],
            depth=depth,
            dish_tilt=dish_tilt[row],
            top_thickness=top_thickness,
            corner_radius=corner_radius,
            key_corner_radius=key_corner_radius,
            wall_thickness=wall_thickness,
            wall_extra=wall_extra,
            wall_inset=wall_inset,
            wall_tolerance=wall_tolerance,
            top_x=top_x,
            top_y=kat_top_y[row],
            outside_tolerance_x=outside_tolerance_x,
            outside_tolerance_y=outside_tolerance_y,
            inside_tolerance=inside_tolerance,
            inset=inset,
            flat_support=flat_support,
            support_distance=support_distance,
            locations=locations,
            key_rotation=key_rotation,
            side_support_thickness=side_support_thickness,
            side_supports=side_supports,
            uniform_wall_thickness=uniform_wall_thickness);
    } else if (stem_type == "round_cherry") {
        stem_round_cherry(
            key_height=row_height[row]+height_extra,
            key_length=key_length,
            key_width=key_width,
            dish_depth=dish_depth,
            dish_thickness=dish_thickness,
            top_difference=top_difference,
            dish_type=dish_type,
            dish_fn=dish_fn,
            dish_corner_fn=dish_corner_fn,
            dish_invert=dish_invert,
            polygon_layers=polygon_layers,
            polygon_curve=7,
            dish_y=dish_y[row],
            dish_z=dish_z[row],
            depth=depth,
            dish_tilt=dish_tilt[row],
            top_thickness=top_thickness,
            key_corner_radius=key_corner_radius,
            wall_thickness=wall_thickness,
            wall_extra=wall_extra,
            wall_inset=wall_inset,
            wall_tolerance=wall_tolerance,
            top_x=top_x,
            top_y=kat_top_y[row],
            outside_tolerance=outside_tolerance_x,
            inside_tolerance=inside_tolerance,
            inset=inset,
            flat_support=flat_support,
            support_distance=support_distance,
            locations=locations,
            key_rotation=key_rotation,
            side_support_thickness=side_support_thickness,
            side_supports=side_supports,
            uniform_wall_thickness=uniform_wall_thickness);
    } else if (stem_type == "alps") {
        stem_alps(
            key_height=row_height[row]+height_extra,
            key_length=key_length,
            key_width=key_width,
            dish_depth=dish_depth,
            dish_thickness=dish_thickness,
            top_difference=top_difference,
            dish_invert=dish_invert,
            dish_y=dish_y[row],
            dish_z=dish_z[row],
            polygon_layers=polygon_layers,
            polygon_curve=7,
            dish_type=dish_type,
            dish_fn=dish_fn,
            dish_corner_fn=dish_corner_fn,
            corner_radius=corner_radius,
            depth=depth,
            dish_tilt=dish_tilt[row],
            top_thickness=top_thickness,
            key_corner_radius=key_corner_radius,
            wall_thickness=wall_thickness,
            wall_extra=wall_extra,
            wall_inset=wall_inset,
            wall_tolerance=wall_tolerance,
            top_x=top_x,
            top_y=kat_top_y[row],
            outside_tolerance_x=outside_tolerance_x,
            outside_tolerance_y=outside_tolerance_y,
            inside_tolerance=inside_tolerance,
            inset=inset,
            flat_support=flat_support,
            support_distance=support_distance,
            locations=locations,
            key_rotation=key_rotation,
            side_support_thickness=side_support_thickness,
            side_supports=side_supports,
            hollow=hollow,
            uniform_wall_thickness=uniform_wall_thickness);
    } else if (stem_type == "stem_top") {
        stem_top(
            key_height=row_height[row]+height_extra,
            key_length=key_length,
            key_width=key_width,
            dish_depth=dish_depth,
            dish_thickness=dish_thickness,
            top_difference=top_difference,
            dish_type=dish_type,
            dish_fn=dish_fn,
            dish_corner_fn=dish_corner_fn,
            dish_invert=dish_invert,
            dish_y=dish_y[row],
            dish_z=dish_z[row],
            polygon_layers=polygon_layers,
            polygon_curve=7,
            dish_tilt=dish_tilt[row],
            top_thickness=top_thickness,
            key_corner_radius=key_corner_radius,
            wall_thickness=wall_thickness,
            wall_extra=wall_extra,
            wall_inset=wall_inset,
            wall_tolerance=wall_tolerance,
            top_x=top_x,
            top_y=kat_top_y[row],
            key_rotation=key_rotation,
            uniform_wall_thickness=uniform_wall_thickness);
    }
}

module KAM_keycap(row=1, length=18.3, width=18.3, height_extra=0, wall_thickness=1.65, dish_thickness=1, dish_fn=128, dish_corner_fn=64, dish_depth=1, dish_invert=false, stem_clips=false, stem_walls_inset=0, stem_walls_tolerance=0.25, top_difference=6.35, key_rotation=[0,0,0], corner_radius=0.5, corner_radius_curve=1.5, legends=[""], legend_font_sizes=[6], legend_fonts=["Roboto"], legend_trans=[[0,0,0]], legend_trans2=[[0,0,0]], legend_rotation=[[0,0,0]], legend_rotation2=[[0,0,0]], legend_scale=[[0,0,0]], legend_underset=[[0,0,0]], legend_carved=false, homing_dot_length=0, homing_dot_width=0, homing_dot_x=0, homing_dot_y=0, homing_dot_z=0, polygon_layers=10, visualize_legends=false, uniform_wall_thickness=false, debug=false) {
    row_height = dish_invert ? 8.05 : 9.05; // One less if we're generating a spacebar
    if (row < 1) {
        warning("We only support rows 1 for DSA profile caps!");
    }
    if (row > 1) {
        warning("We only support row 1 for DSA profile caps!");
    }
    dish_type = dish_invert ? "cylinder" : "sphere"; // KAM spacebars actually use cylindrical tops
    dish_z = 0;
    top_y = 0;
    poly_keycap(
        height=row_height+height_extra, length=length, width=width,
        wall_thickness=wall_thickness,
        top_difference=top_difference, dish_tilt=0, dish_z=dish_z, dish_fn=dish_fn,
        dish_corner_fn=dish_corner_fn,
        dish_invert=dish_invert, top_y=top_y, dish_depth=dish_depth, dish_type=dish_type,
        dish_thickness=dish_thickness, corner_radius=corner_radius,
        corner_radius_curve=corner_radius_curve,
        stem_clips=stem_clips, stem_walls_inset=stem_walls_inset,
        legends=legends, legend_font_sizes=legend_font_sizes, legend_fonts=legend_fonts,
        legend_trans=legend_trans, legend_trans2=legend_trans2, legend_scale=legend_scale,
        legend_rotation=legend_rotation, legend_rotation2=legend_rotation2,
        legend_underset=legend_underset, legend_carved=legend_carved,
        polygon_layers=polygon_layers, polygon_layer_rotation=0,
        polygon_edges=4, polygon_curve=4.5,
        homing_dot_length=homing_dot_length, homing_dot_width=homing_dot_width,
        homing_dot_x=homing_dot_x, homing_dot_y=homing_dot_y, homing_dot_z=homing_dot_z,
        key_rotation=key_rotation,
        uniform_wall_thickness=uniform_wall_thickness,
        visualize_legends=visualize_legends, debug=debug);
}

// TODO: Figure out why underset mask (stem_top()) isn't at the correct height with KAM stems
// KAM stems are pretty simple (don't need anything special)
module KAM_stem(stem_type="box_cherry", key_height=9.05, key_length=18.3, key_width=18.3, height_extra=0, dish_depth=1, dish_thickness=1, dish_invert=false, dish_fn=128, dish_corner_fn=64, depth=4, top_difference=6.35, wall_thickness=1.65, wall_extra=0.65, wall_inset=0, wall_tolerance=0.25, corner_radius=0.5, key_corner_radius=0.5, corner_radius_curve=1.5, top_x=0, top_y=0, outside_tolerance_x=0.2, outside_tolerance_y=0.2, inside_tolerance=0.25, inset=0, top_thickness=0.6, side_support_thickness=0.8, side_supports=[0,0,0,0], polygon_layers=10, flat_support=true, support_distance=0.2, locations=[[0,0,0]], key_rotation=[0,0,0], hollow=false, uniform_wall_thickness=false) {
    row_height = dish_invert ? 8.05 : 9.05; // One less if we're generating a spacebar
    dish_type = dish_invert ? "cylinder" : "sphere"; // KAM spacebars actually use cylindrical tops
    dish_z = 0;
    if (stem_type == "box_cherry") {
        stem_box_cherry(
            key_height=row_height+height_extra,
            key_length=key_length,
            key_width=key_width,
            dish_depth=dish_depth,
            dish_thickness=dish_thickness,
            top_difference=top_difference,
            dish_type=dish_type,
            dish_fn=dish_fn,
            dish_corner_fn=dish_corner_fn,
            corner_radius=corner_radius,
            dish_invert=dish_invert,
            polygon_layers=polygon_layers,
            polygon_curve=4.5,
            depth=depth,
            dish_tilt=0,
            top_thickness=top_thickness,
            key_corner_radius=key_corner_radius,
            corner_radius_curve=corner_radius_curve,
            wall_thickness=wall_thickness,
            wall_extra=wall_extra,
            wall_inset=wall_inset,
            wall_tolerance=wall_tolerance,
            top_x=top_x,
            top_y=top_y,
            outside_tolerance_x=outside_tolerance_x,
            outside_tolerance_y=outside_tolerance_y,
            inside_tolerance=inside_tolerance,
            inset=inset,
            flat_support=flat_support,
            support_distance=support_distance,
            locations=locations,
            key_rotation=key_rotation,
            side_support_thickness=side_support_thickness,
            side_supports=side_supports,
            uniform_wall_thickness=uniform_wall_thickness);
    } else if (stem_type == "round_cherry") {
        stem_round_cherry(
            key_height=row_height+height_extra,
            key_length=key_length,
            key_width=key_width,
            dish_depth=dish_depth,
            dish_thickness=dish_thickness,
            top_difference=top_difference,
            dish_invert=dish_invert,
            polygon_layers=polygon_layers,
            polygon_curve=4.5,
            dish_type=dish_type,
            dish_fn=dish_fn,
            dish_corner_fn=dish_corner_fn,
            depth=depth,
            dish_tilt=0,
            top_thickness=top_thickness,
            key_corner_radius=key_corner_radius,
            corner_radius_curve=corner_radius_curve,
            wall_thickness=wall_thickness,
            wall_extra=wall_extra,
            wall_inset=wall_inset,
            wall_tolerance=wall_tolerance,
            top_x=top_x,
            top_y=top_y,
            outside_tolerance=outside_tolerance_x,
            inside_tolerance=inside_tolerance,
            inset=inset,
            flat_support=flat_support,
            support_distance=support_distance,
            locations=locations,
            key_rotation=key_rotation,
            side_support_thickness=side_support_thickness,
            side_supports=side_supports,
            uniform_wall_thickness=uniform_wall_thickness);
    } else if (stem_type == "alps") {
        stem_alps(
            key_height=row_height+height_extra,
            key_length=key_length,
            key_width=key_width,
            dish_depth=dish_depth,
            dish_thickness=dish_thickness,
            top_difference=top_difference,
            dish_invert=dish_invert,
            polygon_layers=polygon_layers,
            polygon_curve=4.5,
            dish_type=dish_type,
            dish_fn=dish_fn,
            dish_corner_fn=dish_corner_fn,
            corner_radius=corner_radius,
            corner_radius_curve=corner_radius_curve,
            depth=depth,
            dish_tilt=0,
            top_thickness=top_thickness,
            key_corner_radius=key_corner_radius,
            wall_thickness=wall_thickness,
            wall_extra=wall_extra,
            wall_inset=wall_inset,
            wall_tolerance=wall_tolerance,
            top_x=top_x,
            top_y=top_y,
            outside_tolerance_x=outside_tolerance_x,
            outside_tolerance_y=outside_tolerance_y,
            inside_tolerance=inside_tolerance,
            inset=inset,
            flat_support=flat_support,
            support_distance=support_distance,
            locations=locations,
            key_rotation=key_rotation,
            side_support_thickness=side_support_thickness,
            side_supports=side_supports,
            hollow=hollow,
            uniform_wall_thickness=uniform_wall_thickness);
    } else if (stem_type == "stem_top") {
        stem_top(
            key_height=row_height+height_extra,
            key_length=key_length,
            key_width=key_width,
            dish_depth=dish_depth,
            dish_thickness=dish_thickness,
            top_difference=top_difference,
            dish_invert=dish_invert,
            polygon_layers=polygon_layers,
            polygon_curve=4.5,
            dish_type=dish_type,
            dish_fn=dish_fn,
            dish_corner_fn=dish_corner_fn,
            corner_radius=corner_radius,
            corner_radius_curve=corner_radius_curve,
            dish_tilt=0,
            top_thickness=top_thickness,
            key_corner_radius=key_corner_radius,
            wall_thickness=wall_thickness,
            wall_extra=wall_extra,
            wall_inset=wall_inset,
            wall_tolerance=wall_tolerance,
            top_x=top_x,
            top_y=top_y,
            key_rotation=key_rotation,
            uniform_wall_thickness=uniform_wall_thickness);
    }
}

// Riskable's keycap profile specifically made for 3D printing, the Riskeycap!
/* NOTES about the Riskeycap:
    * It's a non-sculpted (aka "all the same height") profile with a 8.2mm height (similar to DSA).
    * To print on it's side use: KEY_ROTATION = [0,110.1,0];
    * 1.5mm spherical dish (because that's my favorite in terms of feel--like your finger is getting kissed with every keypress).
    * Sides are flat so that it can be easily printed on its side.  This ensures that stems end up strong and the top will feel smooth right off the printer (no sanding required).
    * Stem is not inset so it can be printed flat if needed.
*/
module riskeycap(row=1, length=18.25, width=18.25, height_extra=0, wall_thickness=1.8, dish_thickness=0.9, dish_fn=128, dish_corner_fn=64, dish_depth=1.5, dish_invert=false, stem_clips=false, stem_walls_inset=0, stem_walls_tolerance=0.25, top_difference=6, key_rotation=[0,0,0], corner_radius=0.5, corner_radius_curve=0.75, legends=[""], legend_font_sizes=[6], legend_fonts=["Roboto"], legend_trans=[[0,0,0]], legend_trans2=[[0,0,0]], legend_rotation=[[0,0,0]], legend_rotation2=[[0,0,0]], legend_scale=[[0,0,0]], legend_underset=[[0,0,0]], legend_carved=false, homing_dot_length=0, homing_dot_width=0, homing_dot_x=0, homing_dot_y=0, homing_dot_z=0, polygon_layers=10, visualize_legends=false, debug=false, uniform_wall_thickness=false) {
    // The height needs a smidge of adjustment based on the length of the keycap
    adjusted_height_extra = length < KEY_UNIT*1.25 ? height_extra : height_extra+0.35;
    adjusted_height = dish_invert ? 6.5+adjusted_height_extra : 8.2+adjusted_height_extra; // A bit less if we're generating a spacebar because the dish_depth is bigger than is typical
    adjusted_dish_depth = dish_invert ? 1 : dish_depth; // Make it a smaller for inverted dishes
    if (row < 1) {
        warning("We only support rows 1 for Riskeycap profile caps!");
    }
    if (row > 1) {
        warning("We only support row 1 for Riskeycap profile caps!");
    }
    dish_type = "sphere";
    dish_z = 0;
    top_y = 0;
//    echo(riskeycap_dish_depth=adjusted_dish_depth);
//    echo(riskeycap_height=adjusted_height);
    poly_keycap(
        height=adjusted_height, length=length, width=width, wall_thickness=wall_thickness,
        top_difference=top_difference, dish_tilt=0, dish_x=0, dish_z=dish_z,
        dish_fn=dish_fn, dish_corner_fn=dish_corner_fn, dish_invert=dish_invert,
        top_y=top_y, dish_depth=adjusted_dish_depth, dish_type=dish_type,
        dish_thickness=dish_thickness, corner_radius=corner_radius,
        corner_radius_curve=corner_radius_curve,
        stem_clips=stem_clips, stem_walls_inset=stem_walls_inset,
        legends=legends, legend_font_sizes=legend_font_sizes, legend_fonts=legend_fonts,
        legend_trans=legend_trans, legend_trans2=legend_trans2, legend_scale=legend_scale,
        legend_rotation=legend_rotation, legend_rotation2=legend_rotation2,
        legend_underset=legend_underset,
        polygon_layers=polygon_layers, polygon_layer_rotation=0,
        polygon_edges=4, polygon_curve=0,
        key_rotation=key_rotation, legend_carved=legend_carved,
        homing_dot_length=homing_dot_length, homing_dot_width=homing_dot_width,
        homing_dot_x=homing_dot_x, homing_dot_y=homing_dot_y, homing_dot_z=homing_dot_z,
        visualize_legends=visualize_legends,
        uniform_wall_thickness=uniform_wall_thickness,
        debug=debug);
}

// Riskeycap stems are very straightforward (nothing special required; mostly defaults)
module riskeystem(stem_type="box_cherry", key_height=8.2, key_length=18.25, key_width=18.25, height_extra=0, dish_type="sphere", dish_depth=1.5, dish_thickness=0.9, dish_fn=128, dish_corner_fn=64, dish_x=0, dish_y=0, dish_z=0, dish_invert=false, depth=4, top_difference=6, wall_thickness=1.8, wall_extra=0.65, wall_inset=0, wall_tolerance=0.25, corner_radius=0.5, key_corner_radius=0.5, corner_radius_curve=0.75, top_x=0, top_y=0, outside_tolerance_x=0.2, outside_tolerance_y=0.2, inside_tolerance=0.25, inset=1, top_thickness=0.6, side_support_thickness=0.8, side_supports=[0,0,0,0], flat_support=true, support_distance=0.2, locations=[[0,0,0]], polygon_layers=10, polygon_layer_rotation=0, polygon_edges=4, polygon_curve=0, key_rotation=[0,0,0], hollow=false, uniform_wall_thickness=false) {
    // The height needs a smidge of adjustment based on the length of the keycap
    adjusted_height_extra = key_length < KEY_UNIT*1.25 ? height_extra : height_extra+0.35;
    adjusted_height = dish_invert ? 6.5+adjusted_height_extra : 8.2+adjusted_height_extra; // A bit less if we're generating a spacebar because the dish_depth is bigger than is typical
    adjusted_dish_depth = dish_invert ? 1 : dish_depth; // Make it a smaller for inverted dishes
    if (stem_type == "box_cherry") {
        stem_box_cherry(
            key_height=adjusted_height+height_extra,
            key_length=key_length,
            key_width=key_width,
            dish_depth=adjusted_dish_depth,
            dish_thickness=dish_thickness,
            top_difference=top_difference,
            dish_invert=dish_invert,
            dish_x=dish_x,
            dish_y=dish_y,
            dish_z=dish_z,
            polygon_layers=polygon_layers,
            polygon_layer_rotation=polygon_layer_rotation,
            polygon_edges=polygon_edges,
            polygon_curve=polygon_curve,
            dish_type=dish_type,
            dish_fn=dish_fn,
            dish_corner_fn=dish_corner_fn,
            corner_radius=corner_radius, // Of the stem itself
            key_corner_radius=key_corner_radius, // Of the keycap
            corner_radius_curve=corner_radius_curve,
            depth=depth,
            dish_tilt=0,
            top_thickness=top_thickness,
            wall_thickness=wall_thickness,
            wall_extra=wall_extra,
            wall_inset=wall_inset,
            wall_tolerance=wall_tolerance,
            top_x=top_x,
            top_y=top_y,
            outside_tolerance_x=outside_tolerance_x,
            outside_tolerance_y=outside_tolerance_y,
            inside_tolerance=inside_tolerance,
            inset=inset,
            flat_support=flat_support,
            support_distance=support_distance,
            locations=locations,
            key_rotation=key_rotation,
            side_support_thickness=side_support_thickness,
            side_supports=side_supports,
            uniform_wall_thickness=uniform_wall_thickness);
    } else if (stem_type == "round_cherry") {
        stem_round_cherry(
            key_height=adjusted_height+height_extra,
            key_length=key_length,
            key_width=key_width,
            dish_depth=adjusted_dish_depth,
            dish_thickness=dish_thickness,
            top_difference=top_difference,
            dish_invert=dish_invert,
            dish_x=dish_x,
            dish_y=dish_y,
            dish_z=dish_z,
            polygon_layers=polygon_layers,
            polygon_layer_rotation=polygon_layer_rotation,
            polygon_edges=polygon_edges,
            polygon_curve=polygon_curve,
            dish_type=dish_type,
            dish_fn=dish_fn,
            dish_corner_fn=dish_corner_fn,
            key_corner_radius=key_corner_radius, // Of the keycap
            corner_radius_curve=corner_radius_curve,
            depth=depth,
            dish_tilt=0,
            top_thickness=top_thickness,
            wall_thickness=wall_thickness,
            wall_extra=wall_extra,
            wall_inset=wall_inset,
            wall_tolerance=wall_tolerance,
            top_x=top_x,
            top_y=top_y,
            outside_tolerance=outside_tolerance_x,
            inside_tolerance=inside_tolerance,
            inset=inset,
            flat_support=flat_support,
            support_distance=support_distance,
            locations=locations,
            key_rotation=key_rotation,
            side_support_thickness=side_support_thickness,
            side_supports=side_supports,
            uniform_wall_thickness=uniform_wall_thickness);
    } else if (stem_type == "alps") {
        stem_alps(
            key_height=adjusted_height+height_extra,
            key_length=key_length,
            key_width=key_width,
            dish_depth=adjusted_dish_depth,
            dish_thickness=dish_thickness,
            top_difference=top_difference,
            dish_invert=dish_invert,
            dish_x=dish_x,
            dish_y=dish_y,
            dish_z=dish_z,
            polygon_layers=polygon_layers,
            polygon_layer_rotation=polygon_layer_rotation,
            polygon_edges=polygon_edges,
            polygon_curve=polygon_curve,
            dish_type=dish_type,
            dish_fn=dish_fn,
            dish_corner_fn=dish_corner_fn,
            corner_radius=corner_radius, // Of the stem
            key_corner_radius=key_corner_radius, // Of the keycap
            corner_radius_curve=corner_radius_curve, // Only applies to keycap
            depth=depth,
            dish_tilt=0,
            top_thickness=top_thickness,
            wall_thickness=wall_thickness,
            wall_extra=wall_extra,
            wall_inset=wall_inset,
            wall_tolerance=wall_tolerance,
            top_x=top_x,
            top_y=top_y,
            outside_tolerance_x=outside_tolerance_x,
            outside_tolerance_y=outside_tolerance_y,
            inside_tolerance=inside_tolerance,
            inset=inset,
            flat_support=flat_support,
            support_distance=support_distance,
            locations=locations,
            key_rotation=key_rotation,
            side_support_thickness=side_support_thickness,
            side_supports=side_supports,
            hollow=hollow,
            uniform_wall_thickness=uniform_wall_thickness);
    } else if (stem_type == "stem_top") {
        stem_top(
            key_height=adjusted_height+height_extra,
            key_length=key_length,
            key_width=key_width,
            dish_depth=adjusted_dish_depth,
            dish_thickness=dish_thickness,
            top_difference=top_difference,
            dish_type=dish_type,
            dish_fn=dish_fn,
            dish_corner_fn=dish_corner_fn,
            dish_invert=dish_invert,
            dish_x=dish_x,
            dish_y=dish_y,
            dish_z=dish_z,
            polygon_layers=polygon_layers,
            polygon_layer_rotation=polygon_layer_rotation,
            polygon_edges=polygon_edges,
            polygon_curve=polygon_curve,
            corner_radius=key_corner_radius, // Of the stem
            key_corner_radius=key_corner_radius, // Of the keycap
            corner_radius_curve=corner_radius_curve, // Only applies to keycap
            dish_tilt=0,
            top_thickness=top_thickness,
            wall_thickness=wall_thickness,
            wall_extra=wall_extra,
            wall_inset=wall_inset,
            wall_tolerance=wall_tolerance,
            top_x=top_x,
            top_y=top_y,
            key_rotation=key_rotation,
            uniform_wall_thickness=uniform_wall_thickness);
    }
}

// Similar to Riskeycap but with a "gem cut" (like Asscher) =)
module GEM_keycap(row=1, length=18.25, width=18.25, height_extra=0, wall_thickness=1.8, dish_thickness=0.9, dish_fn=128, dish_corner_fn=4, dish_depth=1.5, dish_invert=false, stem_clips=false, stem_walls_inset=0, stem_walls_tolerance=0.25, top_difference=5.5, key_rotation=[0,0,0], corner_radius=0.5, corner_radius_curve=6, legends=[""], legend_font_sizes=[6], legend_fonts=["Roboto"], legend_trans=[[0,0,0]], legend_trans2=[[0,0,0]], legend_rotation=[[0,0,0]], legend_rotation2=[[0,0,0]], legend_scale=[[0,0,0]], legend_underset=[[0,0,0]], legend_carved=false, homing_dot_length=0, homing_dot_width=0, homing_dot_x=0, homing_dot_y=0, homing_dot_z=0, polygon_layers=10, visualize_legends=false, debug=false, uniform_wall_thickness=false) {
    // The height needs a smidge of adjustment based on the length of the keycap
    adjusted_height_extra = length < KEY_UNIT*1.25 ? height_extra : height_extra+0.35;
    adjusted_height = dish_invert ? 6.5+adjusted_height_extra : 8.2+adjusted_height_extra; // A bit less if we're generating a spacebar because the dish_depth is bigger than is typical
    adjusted_dish_depth = dish_invert ? 1 : dish_depth; // Make it a smaller for inverted dishes
    if (row < 1) {
        warning("We only support rows 1 for GEM profile caps!");
    }
    if (row > 1) {
        warning("We only support row 1 for GEM profile caps!");
    }
    dish_type = "sphere";
    dish_z = 0;
    top_y = 0;
    adjusted_dish_corner_fn = 4; // We ignore the parameter
//    echo(gem_dish_depth=adjusted_dish_depth);
//    echo(gem_height=adjusted_height);
    poly_keycap(
        height=adjusted_height, length=length, width=width, wall_thickness=wall_thickness,
        top_difference=top_difference, dish_tilt=0, dish_x=0, dish_z=dish_z,
        dish_fn=dish_fn, dish_corner_fn=adjusted_dish_corner_fn, dish_invert=dish_invert,
        top_y=top_y, dish_depth=adjusted_dish_depth, dish_type=dish_type,
        dish_thickness=dish_thickness, corner_radius=corner_radius,
        corner_radius_curve=corner_radius_curve,
        stem_clips=stem_clips, stem_walls_inset=stem_walls_inset,
        legends=legends, legend_font_sizes=legend_font_sizes, legend_fonts=legend_fonts,
        legend_trans=legend_trans, legend_trans2=legend_trans2, legend_scale=legend_scale,
        legend_rotation=legend_rotation, legend_rotation2=legend_rotation2,
        legend_underset=legend_underset, legend_carved=legend_carved,
        polygon_layers=polygon_layers, polygon_layer_rotation=0,
        polygon_edges=4, polygon_curve=0,
        key_rotation=key_rotation,
        homing_dot_length=homing_dot_length, homing_dot_width=homing_dot_width,
        homing_dot_x=homing_dot_x, homing_dot_y=homing_dot_y, homing_dot_z=homing_dot_z,
        visualize_legends=visualize_legends,
        uniform_wall_thickness=uniform_wall_thickness,
        debug=debug);
}

// GEM stems are very straightforward (pretty much the same as riskeystem)
module GEM_stem(stem_type="box_cherry", key_height=8.2, key_length=18.25, key_width=18.25, height_extra=0, dish_type="sphere", dish_depth=1.5, dish_thickness=0.9, dish_fn=128, dish_corner_fn=4, dish_x=0, dish_y=0, dish_z=0, dish_invert=false, depth=4, top_difference=5.5, wall_thickness=1.8, wall_extra=0.65, wall_inset=0, wall_tolerance=0.25, corner_radius=0.5, key_corner_radius=0.5, corner_radius_curve=6, top_x=0, top_y=0, outside_tolerance_x=0.2, outside_tolerance_y=0.2, inside_tolerance=0.25, inset=1, top_thickness=0.6, side_support_thickness=0.8, side_supports=[0,0,0,0], flat_support=true, support_distance=0.2, locations=[[0,0,0]], polygon_layers=10, polygon_layer_rotation=0, polygon_edges=4, polygon_curve=0, key_rotation=[0,0,0], hollow=false, uniform_wall_thickness=false) {
    // The height needs a smidge of adjustment based on the length of the keycap
    adjusted_height_extra = key_length < KEY_UNIT*1.25 ? height_extra : height_extra+0.35;
    adjusted_height = dish_invert ? 6.5+adjusted_height_extra : 8.2+adjusted_height_extra; // A bit less if we're generating a spacebar because the dish_depth is bigger than is typical
    adjusted_dish_depth = dish_invert ? 1 : dish_depth; // Make it a smaller for inverted dishes
    adjusted_dish_type = "sphere"; // We ignore the parameter
    adjusted_dish_corner_fn = 4; // We ignore the parameter
    if (stem_type == "box_cherry") {
        stem_box_cherry(
            key_height=adjusted_height+height_extra,
            key_length=key_length,
            key_width=key_width,
            dish_depth=adjusted_dish_depth,
            dish_thickness=dish_thickness,
            top_difference=top_difference,
            dish_invert=dish_invert,
            dish_x=dish_x,
            dish_y=dish_y,
            dish_z=dish_z,
            polygon_layers=polygon_layers,
            polygon_layer_rotation=polygon_layer_rotation,
            polygon_edges=polygon_edges,
            polygon_curve=polygon_curve,
            dish_type=adjusted_dish_type,
            dish_fn=dish_fn,
            dish_corner_fn=adjusted_dish_corner_fn,
            corner_radius=corner_radius, // Of the stem itself
            key_corner_radius=key_corner_radius, // Of the keycap
            corner_radius_curve=corner_radius_curve,
            depth=depth,
            dish_tilt=0,
            top_thickness=top_thickness,
            wall_thickness=wall_thickness,
            wall_extra=wall_extra,
            wall_inset=wall_inset,
            wall_tolerance=wall_tolerance,
            top_x=top_x,
            top_y=top_y,
            outside_tolerance_x=outside_tolerance_x,
            outside_tolerance_y=outside_tolerance_y,
            inside_tolerance=inside_tolerance,
            inset=inset,
            flat_support=flat_support,
            support_distance=support_distance,
            locations=locations,
            key_rotation=key_rotation,
            side_support_thickness=side_support_thickness,
            side_supports=side_supports,
            uniform_wall_thickness=uniform_wall_thickness);
    } else if (stem_type == "round_cherry") {
        stem_round_cherry(
            key_height=adjusted_height+height_extra,
            key_length=key_length,
            key_width=key_width,
            dish_depth=adjusted_dish_depth,
            dish_thickness=dish_thickness,
            top_difference=top_difference,
            dish_invert=dish_invert,
            dish_x=dish_x,
            dish_y=dish_y,
            dish_z=dish_z,
            polygon_layers=polygon_layers,
            polygon_layer_rotation=polygon_layer_rotation,
            polygon_edges=polygon_edges,
            polygon_curve=polygon_curve,
            dish_type=dish_type,
            dish_fn=dish_fn,
            dish_corner_fn=adjusted_dish_corner_fn,
            key_corner_radius=key_corner_radius, // Of the keycap
            corner_radius_curve=corner_radius_curve,
            depth=depth,
            dish_tilt=0,
            top_thickness=top_thickness,
            wall_thickness=wall_thickness,
            wall_extra=wall_extra,
            wall_inset=wall_inset,
            wall_tolerance=wall_tolerance,
            top_x=top_x,
            top_y=top_y,
            outside_tolerance=outside_tolerance_x,
            inside_tolerance=inside_tolerance,
            inset=inset,
            flat_support=flat_support,
            support_distance=support_distance,
            locations=locations,
            key_rotation=key_rotation,
            side_support_thickness=side_support_thickness,
            side_supports=side_supports,
            uniform_wall_thickness=uniform_wall_thickness);
    } else if (stem_type == "alps") {
        stem_alps(
            key_height=adjusted_height+height_extra,
            key_length=key_length,
            key_width=key_width,
            dish_depth=adjusted_dish_depth,
            dish_thickness=dish_thickness,
            top_difference=top_difference,
            dish_invert=dish_invert,
            dish_x=dish_x,
            dish_y=dish_y,
            dish_z=dish_z,
            polygon_layers=polygon_layers,
            polygon_layer_rotation=polygon_layer_rotation,
            polygon_edges=polygon_edges,
            polygon_curve=polygon_curve,
            dish_type=adjusted_dish_type,
            dish_fn=dish_fn,
            dish_corner_fn=adjusted_dish_corner_fn,
            corner_radius=corner_radius, // Of the stem
            key_corner_radius=key_corner_radius, // Of the keycap
            corner_radius_curve=corner_radius_curve, // Only applies to keycap
            depth=depth,
            dish_tilt=0,
            top_thickness=top_thickness,
            wall_thickness=wall_thickness,
            wall_extra=wall_extra,
            wall_inset=wall_inset,
            wall_tolerance=wall_tolerance,
            top_x=top_x,
            top_y=top_y,
            outside_tolerance_x=outside_tolerance_x,
            outside_tolerance_y=outside_tolerance_y,
            inside_tolerance=inside_tolerance,
            inset=inset,
            flat_support=flat_support,
            support_distance=support_distance,
            locations=locations,
            key_rotation=key_rotation,
            side_support_thickness=side_support_thickness,
            side_supports=side_supports,
            hollow=hollow,
            uniform_wall_thickness=uniform_wall_thickness);
    } else if (stem_type == "stem_top") {
        stem_top(
            key_height=adjusted_height+height_extra,
            key_length=key_length,
            key_width=key_width,
            dish_depth=adjusted_dish_depth,
            dish_thickness=dish_thickness,
            top_difference=top_difference,
            dish_type=adjusted_dish_type,
            dish_fn=dish_fn,
            dish_corner_fn=adjusted_dish_corner_fn,
            dish_invert=dish_invert,
            dish_x=dish_x,
            dish_y=dish_y,
            dish_z=dish_z,
            polygon_layers=polygon_layers,
            polygon_layer_rotation=polygon_layer_rotation,
            polygon_edges=polygon_edges,
            polygon_curve=polygon_curve,
            corner_radius=key_corner_radius, // Of the stem
            key_corner_radius=key_corner_radius, // Of the keycap
            corner_radius_curve=corner_radius_curve, // Only applies to keycap
            dish_tilt=0,
            top_thickness=top_thickness,
            wall_thickness=wall_thickness,
            wall_extra=wall_extra,
            wall_inset=wall_inset,
            wall_tolerance=wall_tolerance,
            top_x=top_x,
            top_y=top_y,
            key_rotation=key_rotation,
            uniform_wall_thickness=uniform_wall_thickness);
    }
}

module XDA_keycap(row=1, length=18.41, width=18.41, height_extra=0, wall_thickness=1.5, dish_thickness=1.5, dish_fn=$preview ? 28 : 256, dish_corner_fn=$preview ? 16 : 64, dish_depth=1, dish_invert=false, stem_clips=false, stem_walls_inset=0, stem_walls_tolerance=0.25, top_difference=19.05/5, key_rotation=[0,0,0], corner_radius=0.3, corner_radius_curve=8, legends=[""], legend_font_sizes=[6], legend_fonts=["Roboto"], legend_trans=[[0,0,0]], legend_trans2=[[0,0,0]], legend_rotation=[[0,0,0]], legend_rotation2=[[0,0,0]], legend_scale=[[0,0,0]], legend_underset=[[0,0,0]], legend_carved=false, homing_dot_length=0, homing_dot_width=0, homing_dot_x=0, homing_dot_y=0, homing_dot_z=0, polygon_layers=10, visualize_legends=false, uniform_wall_thickness=true, debug=false) {
    // NOTE: The 0-index values are ignored (there's no row 0 in XDA)
    row_height = dish_invert ? 8.1+height_extra : 9.1+height_extra; // One less if we're generating a spacebar
    if (row < 1) {
        warning("We only support rows 1 for XDA profile caps!");
    }
    if (row > 1) {
        warning("We only support row 1 for XDA profile caps!");
    }
    dish_type = "sphere";
    dish_z = 0;
    top_y = 0;
    poly_keycap(
        height=row_height, length=length, width=width, wall_thickness=wall_thickness,
        top_difference=top_difference, dish_tilt=0, dish_x=0, dish_z=dish_z,
        dish_fn=dish_fn, dish_corner_fn=dish_corner_fn, dish_invert=dish_invert,
        top_y=top_y, dish_depth=dish_depth, dish_type=dish_type,
        dish_thickness=dish_thickness, corner_radius=corner_radius,
        corner_radius_curve=corner_radius_curve,
        stem_clips=stem_clips, stem_walls_inset=stem_walls_inset,
        legends=legends, legend_font_sizes=legend_font_sizes, legend_fonts=legend_fonts,
        legend_trans=legend_trans, legend_trans2=legend_trans2, legend_scale=legend_scale,
        legend_rotation=legend_rotation, legend_rotation2=legend_rotation2,
        legend_underset=legend_underset, legend_carved=legend_carved,
        polygon_layers=polygon_layers, polygon_layer_rotation=0,
        polygon_edges=4, polygon_curve=5,
        key_rotation=key_rotation,
        homing_dot_length=homing_dot_length, homing_dot_width=homing_dot_width,
        homing_dot_x=homing_dot_x, homing_dot_y=homing_dot_y, homing_dot_z=homing_dot_z,
        visualize_legends=visualize_legends,
        uniform_wall_thickness=uniform_wall_thickness,
        debug=debug);
}

module XDA_stem(stem_type="box_cherry", key_height=7.3914, key_length=18.41, key_width=18.41, height_extra=0, dish_depth=1, dish_fn=128, dish_corner_fn=64, dish_thickness=1.5, dish_invert=false, depth=4, top_difference=19.05/5, wall_thickness=1.5, wall_extra=0.65, wall_inset=0, wall_tolerance=0.25, corner_radius=0.3, key_corner_radius=0.3, top_x=0, top_y=0, outside_tolerance_x=0.2, outside_tolerance_y=0.2, inside_tolerance=0.25, inset=0, top_thickness=1, side_support_thickness=0, side_supports=[0,0,0,0], flat_support=false, support_distance=0.2, locations=[[0,0,0]], key_rotation=[0,0,0], polygon_layers=10, polygon_layer_rotation=0, hollow=false, uniform_wall_thickness=true) {
    row_height = dish_invert ? 8.1+height_extra : 9.1+height_extra; // One less if we're generating a spacebar
    dish_type = "sphere";
    dish_z = 0.111; // NOTE: Width of the top dish (at widest) should be ~12.7mm
    corner_radius_curve = 8;
    if (stem_type == "box_cherry") {
        stem_box_cherry(
            key_height=row_height,
            key_length=key_length,
            key_width=key_width,
            dish_depth=dish_depth,
            dish_thickness=dish_thickness,
            top_difference=top_difference,
            dish_type=dish_type,
            dish_fn=dish_fn,
            dish_corner_fn=dish_corner_fn,
            corner_radius=corner_radius,
            dish_z=dish_z,
            dish_invert=dish_invert,
            polygon_layers=polygon_layers,
            polygon_curve=5,
            depth=depth,
            dish_tilt=0,
            top_thickness=top_thickness,
            key_corner_radius=key_corner_radius,
            corner_radius_curve=corner_radius_curve,
            wall_thickness=wall_thickness,
            wall_extra=wall_extra,
            wall_inset=wall_inset,
            wall_tolerance=wall_tolerance,
            top_x=top_x,
            top_y=top_y,
            outside_tolerance_x=outside_tolerance_x,
            outside_tolerance_y=outside_tolerance_y,
            inside_tolerance=inside_tolerance,
            inset=inset,
            flat_support=flat_support,
            support_distance=support_distance,
            locations=locations,
            key_rotation=key_rotation,
            side_support_thickness=side_support_thickness,
            side_supports=side_supports,
            uniform_wall_thickness=uniform_wall_thickness);
    } else if (stem_type == "round_cherry") {
        stem_round_cherry(
            key_height=row_height,
            key_length=key_length,
            key_width=key_width,
            dish_depth=dish_depth,
            dish_thickness=dish_thickness,
            top_difference=top_difference,
            dish_fn=dish_fn,
            dish_corner_fn=dish_corner_fn,
            dish_z=dish_z,
            polygon_layers=polygon_layers,
            polygon_curve=5,
            dish_invert=dish_invert,
            dish_type=dish_type,
            depth=depth,
            dish_tilt=0,
            top_thickness=top_thickness,
            key_corner_radius=key_corner_radius,
            corner_radius_curve=corner_radius_curve,
            wall_thickness=wall_thickness,
            wall_extra=wall_extra,
            wall_inset=wall_inset,
            wall_tolerance=wall_tolerance,
            top_x=top_x,
            top_y=top_y,
            outside_tolerance=outside_tolerance_x,
            inside_tolerance=inside_tolerance,
            inset=inset,
            flat_support=flat_support,
            support_distance=support_distance,
            locations=locations,
            key_rotation=key_rotation,
            side_support_thickness=side_support_thickness,
            side_supports=side_supports,
            uniform_wall_thickness=uniform_wall_thickness);
    } else if (stem_type == "alps") {
        stem_alps(
            key_height=row_height,
            key_length=key_length,
            key_width=key_width,
            dish_depth=dish_depth,
            dish_thickness=dish_thickness,
            top_difference=top_difference,
            dish_invert=dish_invert,
            dish_fn=dish_fn,
            dish_corner_fn=dish_corner_fn,
            corner_radius=corner_radius,
            dish_z=dish_z,
            polygon_layers=polygon_layers,
            polygon_curve=5,
            dish_type=dish_type,
            key_corner_radius=key_corner_radius,
            corner_radius_curve=corner_radius_curve,
            depth=depth,
            dish_tilt=0,
            top_thickness=top_thickness,
            wall_thickness=wall_thickness,
            wall_extra=wall_extra,
            wall_inset=wall_inset,
            wall_tolerance=wall_tolerance,
            top_x=top_x,
            top_y=top_y,
            outside_tolerance_x=outside_tolerance_x,
            outside_tolerance_y=outside_tolerance_y,
            inside_tolerance=inside_tolerance,
            inset=inset,
            flat_support=flat_support,
            support_distance=support_distance,
            locations=locations,
            key_rotation=key_rotation,
            side_support_thickness=side_support_thickness,
            side_supports=side_supports,
            hollow=hollow,
            uniform_wall_thickness=uniform_wall_thickness);
    } else if (stem_type == "stem_top") {
        stem_top(
            key_height=key_height+height_extra,
            key_length=key_length,
            key_width=key_width,
            dish_depth=dish_depth,
            dish_thickness=dish_thickness,
            top_difference=top_difference,
            dish_type=dish_type,
            dish_fn=dish_fn,
            dish_corner_fn=dish_corner_fn,
            dish_invert=dish_invert,
            dish_z=dish_z,
            polygon_layers=polygon_layers,
            polygon_curve=5,
            corner_radius_curve=corner_radius_curve,
            dish_tilt=0,
            top_thickness=top_thickness,
            key_corner_radius=key_corner_radius,
            wall_thickness=wall_thickness,
            wall_extra=wall_extra,
            wall_inset=wall_inset,
            wall_tolerance=wall_tolerance,
            top_x=top_x,
            top_y=top_y,
            key_rotation=key_rotation,
            uniform_wall_thickness=uniform_wall_thickness);
    }
}


/* MBK -- The low profile, uniform, spherical-dish keycap profile made by FKcaps
   for Kailh Choc (PG1350 / "Choc v1") switches.

   NOTES about MBK:
    * It's a *uniform* profile: every row is the same shape (row is accepted only
      so MBK_keycap() can be called like every other profile in this file).
    * FOOTPRINT: the defaults here are 18.1x18.1mm -- square, on the normal
      19.05mm KEY_UNIT grid.  That's for Choc switches wired up at MX spacing,
      which is a perfectly common thing to do and what the CAD model this profile
      was measured from actually is.
      FKcaps' own MBK caps are *not* square: they're 17.5x16.5mm on Choc's own
      18x17mm grid (1.5u is 26.5x16.5, 2u is 35.5x16.5).  For those:
          MBK_keycap(length=17.5, width=16.5);
      and lay the set out with CHOC_KEY_UNIT_X/CHOC_KEY_UNIT_Y instead of KEY_UNIT.
    * NOTE: this profile only makes the *keycap*.  Real MBK caps mount on Kailh
      Choc switches, whose keycap mount is a pair of sockets rather than a post,
      and there's no Choc stem in this library -- MBK_stem() offers the MX-mount
      stem types only, and a Cherry stem needs ~5mm of height_extra to fit under
      a 3.84mm cap.  Bring your own stem geometry for Choc.

   HOW THE SHAPE IS BUILT
   MBK isn't shaped like the other profiles in here.  The real cap is a flat slab
   whose four top edges are chamfered steeply, with the four corners being that
   same side profile revolved 90 degrees about a fixed vertical axis -- so the
   corner is a surface of revolution, not a fillet that follows the chamfer.
   That's what corner_radius_lock=true does (see _poly_keycap() in keycaps.scad):
   instead of growing the corner radius with height it holds the corner arcs'
   *centers* still, which keeps the inner rectangle constant at
   length-corner_radius*2 and makes every layer offset(r=R) around it.  R then
   shrinks along whatever side profile you hand it.

   R(z) comes from MBK_side_profile(), which is an explicit [[z,r],...] polyline --
   polygon_curve isn't used at all.  poly_keycap()'s single parabola can't do
   "straight for a while, then bend", which is exactly what MBK's silhouette does.

   The numbers came off a real MBK CAD model rather than being guessed:
    * 3.84mm tall, ~1mm walls, ~1mm roof
    * inner rectangle 14.6x14.6 on an 18.1mm cap, i.e. corner_radius 1.75
    * sides run dead straight for 1.784mm, roll through a 1.75mm tangent arc, then
      chamfer in at 40 degrees.  The arc ends at z=2.90888 -- the reference CAD
      model puts its chamfer plane at 2.9089, which is a good independent check.
    * spherical scoop 1.36mm deep, which leaves the corners proud -- MBK's
      "high corners"
    * only ~1.5mm of headroom inside for the sockets; that's all the real cap has

   MBK_stem() defaults to inset=-1 so the stem hangs 1mm below the skirt.  A 3.84mm
   cap has only ~1.5mm of headroom inside, so an MX stem has to protrude to reach a
   usable depth; a negative STEM_INSET is what buys that room.

   height_extra makes the straight *skirt* taller and leaves everything above it
   (fillet, chamfer, dish) alone -- that's the only thing that makes sense here.
   Growing the chamfer instead would just run the corner radius negative and
   collapse the top into a cone.

   The dish rim is rounded by rolling a ball along it (rim_fillet, default 0.4mm):
   MBK_rim_path() solves for where the dish sphere cuts the outer surface, seats a
   ball tangent to both, and MBK_rim_fillet_cut() sweeps the wedge the ball can't
   reach into a polyhedron to subtract.  The radius tapers automatically where the
   rim turns a corner too tightly for the requested ball -- without that the swept
   tube folds through itself and CGAL dies with an assertion in applyUnion3D.
   NOTE: preview does NOT catch that failure; it only shows up on a full render.

   OTHER NOTES:
    * The reference model was a *homing* cap: it has a sharpened edge on two
      sides that the normal caps don't have.  The shape here is the normal,
      diagonally symmetric one.
*/
CHOC_KEY_UNIT_X = 18; // Choc switches are spaced 18mm apart horizontally...
CHOC_KEY_UNIT_Y = 17; // ...and 17mm vertically

/* Builds MBK's side profile: the [z,r] polyline that gets revolved around the
   corners (and swept along the flats) by _poly_keycap()'s corner_radius_lock.

    * straight up at r=corner_radius for skirt_height  <- the 90 degree walls
    * a fillet_radius arc rolling tangentially into...
    * a straight chamfer at chamfer_angle degrees off vertical, up to height

   The arc's center lands at r = corner_radius-fillet_radius, which for MBK's
   measured 1.75/1.75 is exactly 0 -- i.e. right on the revolve axis.
*/
function MBK_side_profile(corner_radius=1.75, skirt_height=1.784, fillet_radius=1.75, chamfer_angle=40, height=3.84, arc_segments=8) =
    let(
        cr = corner_radius - fillet_radius, // arc center (r)
        arc = [for (i=[0:arc_segments])
                 let(a = chamfer_angle*i/arc_segments)
                     [cr + fillet_radius*cos(a), skirt_height + fillet_radius*sin(a)]],
        tip = arc[arc_segments],
        tip_r = tip[0] - tan(chamfer_angle)*(height - tip[1])
    )
    concat([[0, corner_radius]], [for (a=arc) [a[1], a[0]]], [[height, tip_r]]);

/* ---- Rolling-ball fillet for the dish rim (MBK step 6) --------------------

   The rim is where the dish sphere cuts the outer surface.  Neither surface is
   rotationally symmetric about the other's axis, so this is a genuine 3D fillet
   and can't be folded into the side profile the way the skirt fillet was.

   The construction is a literal rolling ball:
     1. walk the fixed inner rectangle, giving an anchor q and an outward normal n
     2. at each station, bisect down the outer surface (which is q + R(z)*n) until
        it crosses the dish sphere -- that's the rim point p
     3. put the ball where it touches both surfaces: c = p + r*(n1+n2)/(1+n1.n2),
        with n1/n2 the two inward normals
     4. subtract (neighbourhood of p) - (swept ball).  The neighbourhood radius is
        |c-p|, which is exactly r/sin(half angle): big enough to reach both tangent
        points, and it stops at the ball's center so it can never punch through to
        the far side and gouge the solid.
*/

// The dish sphere _poly_keycap() actually subtracts, as [radius, center_z].
// NOTE: Must track the "sphere" branch of _poly_keycap() in keycaps.scad.
function MBK_dish_sphere(length, width, top_difference, dish_depth, height, dish_z=0) =
    let(
        adjusted = (length > width ? length : width) - top_difference,
        rad = dish_depth > 0 ? (pow(adjusted,2) + 4*pow(dish_depth,2)) / (8*dish_depth) : 0
    )
    [rad*2, rad*2 + height - dish_depth + dish_z];

// Linear interpolation of a [[z,r],...] profile
function _profile_seg(profile, z, i=0) =
    i >= len(profile)-2 ? len(profile)-2
                        : (z <= profile[i+1][0] ? i : _profile_seg(profile, z, i+1));
function profile_r_at(profile, z) =
    let(i = _profile_seg(profile, z),
        z0 = profile[i][0], z1 = profile[i+1][0],
        t = (z1 > z0) ? (z-z0)/(z1-z0) : 0)
    profile[i][1] + t*(profile[i+1][1] - profile[i][1]);
// dr/dz of the segment containing z (the chamfer slope, for the surface normal)
function profile_slope_at(profile, z) =
    let(i = _profile_seg(profile, z),
        dz = profile[i+1][0]-profile[i][0])
    dz > 0 ? (profile[i+1][1]-profile[i][1])/dz : 0;

// Outer surface point for anchor q, outward normal n, at height z
function _rim_pt(q, n, z, profile) =
    let(R = profile_r_at(profile, z)) [q[0]+R*n[0], q[1]+R*n[1], z];
// >0 outside the dish ball (material), <0 inside it (cut away)
function _rim_g(q, n, z, profile, Rs, zc) =
    let(p = _rim_pt(q, n, z, profile))
    p[0]*p[0] + p[1]*p[1] + pow(p[2]-zc,2) - Rs*Rs;
function _rim_solve(q, n, lo, hi, profile, Rs, zc, iter=28) =
    iter == 0 ? (lo+hi)/2
              : let(m=(lo+hi)/2)
                _rim_g(q,n,m,profile,Rs,zc) > 0 ? _rim_solve(q,n,m,hi,profile,Rs,zc,iter-1)
                                                : _rim_solve(q,n,lo,m,profile,Rs,zc,iter-1);

/* Anchors: [q, n] pairs walking the inner rectangle (half-extents a,b) once round */
function MBK_rim_anchors(a, b, flat_segments=10, corner_segments=10) =
    let(
        fx = [for (i=[0:flat_segments]) -b + 2*b*i/flat_segments],
        fy = [for (i=[0:flat_segments]) -a + 2*a*i/flat_segments],
        arc = function(cx, cy, a0) [for (i=[1:corner_segments-1])
                let(t = a0 + 90*i/corner_segments) [[cx,cy],[cos(t),sin(t)]]]
    )
    concat(
        // NOTE: all four sides must walk the same way round (counter-clockwise) or the
        // swept tube self-intersects and CGAL quietly resolves it into nothing
        [for (y=fx) [[ a, y],[ 1, 0]]], arc( a, b,  0),   // +X face: -b -> +b
        [for (x=fy) [[-x, b],[ 0, 1]]], arc(-a, b, 90),   // +Y face: +a -> -a
        [for (y=fx) [[-a,-y],[-1, 0]]], arc(-a,-b,180),   // -X face: +b -> -b
        [for (x=fy) [[ x,-b],[ 0,-1]]], arc( a,-b,270)    // -Y face: -a -> +a
    );

// Inward-pointing normal of the outer (swept profile) surface at a rim point
function _rim_n1(n, z, profile) =
    let(m = profile_slope_at(profile, z), k = sqrt(1+m*m))
    [-n[0]/k, -n[1]/k, m/k];
// Inward-pointing normal of the dish: material is *outside* the ball, so away from its center
function _rim_n2(p, zc) =
    let(v = [p[0], p[1], p[2]-zc], L = norm(v)) v/L;
// Where the ball sits when it touches both surfaces
function _rim_center(p, n1, n2, r) =
    let(d = n1*n2) p + r*(n1+n2)/(1+d);

/* How much room the rolling ball has where the rim turns a corner.  The swept fillet
   self-intersects once ball_r exceeds this, and CGAL reports that as a bare
   "assertion violation" in applyUnion3D rather than anything about fillets -- so it's
   worth checking up front. */
function _rect_dist(p, a, b) = norm([max(0, abs(p[0])-a), max(0, abs(p[1])-b)]);
function rim_min_clearance(path, length, width, corner_radius) =
    let(a = length/2-corner_radius, b = width/2-corner_radius)
    min([for (P = path) _rect_dist(P[1], a, b)]);

/* Returns [[rim_point, ball_center, n1, n2], ...] once around the cap. */
function MBK_rim_path(length, width, corner_radius, profile, dish_sphere, ball_r,
                      flat_segments=14, corner_segments=10) =
    let(
        Rs = dish_sphere[0], zc = dish_sphere[1],
        height = profile[len(profile)-1][0],
        a = length/2 - corner_radius, b = width/2 - corner_radius,
        anchors = MBK_rim_anchors(a, b, flat_segments, corner_segments),
        lo = profile[1][0] // top of the straight skirt; the rim is always above this
    )
    [for (A = anchors)
        let(q = A[0], n = A[1],
            z = _rim_solve(q, n, lo, height, profile, Rs, zc),
            p = _rim_pt(q, n, z, profile),
            n1 = _rim_n1(n, z, profile),
            n2 = _rim_n2(p, zc),
            // First pass at the requested radius, then taper it where the rim turns a
            // corner tightly.  Rounding a rounded rectangle's corner with a ball bigger
            // than the corner itself folds the swept tube through itself, which CGAL
            // reports as a bare assertion in applyUnion3D.  On the flats nothing turns,
            // so the clearance is large and the radius is left alone.
            c0 = _rim_center(p, n1, n2, ball_r),
            room = _rect_dist(c0, a, b),
            r = min(ball_r, max(0.02, room*0.8)),
            c = _rim_center(p, n1, n2, r))
        [p, c, n1, n2, r]];

/* One cross-section of the wedge the ball can't reach, in the plane normal to the rim:
   the apex (nudged outward by eps so the cut definitely breaks the surface), then the
   ball's arc from one tangent point to the other.  Bounding it by the tangent points is
   what keeps the cut from eating sideways into the solid. */
function _rim_section(P, arc_samples, eps, overshoot=0.06) =
    let(p = P[0], c = P[1], n1 = P[2], n2 = P[3], ball_r = P[4], u = (c-p)/norm(c-p))
    concat(
        [p - eps*u],
        // Sweep the arc a little PAST both tangent points.  Exact tangency makes CGAL's
        // Nef kernel throw an assertion ("applyUnion3D ... itl != it->second.end()"), and
        // overshooting only pokes into air (rim cut) or into existing material (interior
        // fillet), so the resulting fillet surface is unchanged either way.
        [for (k=[0:arc_samples])
            let(t = (k/arc_samples)*(1+2*overshoot) - overshoot,
                d = (1-t)*(-n1) + t*(-n2))
            c + ball_r*d/norm(d)]
    );

/* Sweep those sections into a closed triangular-ish tube and hand it back as a single
   polyhedron -- no minkowski, no hull-of-spheres, one clean solid to difference() out. */
module MBK_rim_fillet_cut(path, arc_samples=6, eps=0.08, overshoot=0.06) {
    n = len(path);
    sections = [for (P = path) _rim_section(P, arc_samples, eps, overshoot)];
    m = arc_samples + 2;
    pts = [for (i=[0:n-1]) for (s=[0:m-1]) sections[i][s]];
    faces = [for (i=[0:n-1]) for (s=[0:m-1])
                let(j=(i+1)%n, t=(s+1)%m,
                    a=i*m+s, b=i*m+t, c2=j*m+t, d=j*m+s)
                each [[a,b,c2],[a,c2,d]]];
    polyhedron(points=pts, faces=faces, convexity=8);
}

// top_difference implied by a profile (how much narrower the top is than the bottom)
function profile_top_difference(profile, corner_radius) =
    (corner_radius - profile[len(profile)-1][1])*2;

module MBK_keycap(row=1, length=18.1, width=18.1, height_extra=0, wall_thickness=1, dish_thickness=1, dish_fn=$preview ? 28 : 256, dish_corner_fn=$preview ? 16 : 64, dish_depth=1.36, dish_invert=false, stem_clips=false, stem_walls_inset=0, stem_walls_tolerance=0.25, key_rotation=[0,0,0], corner_radius=1.75, skirt_height=1.784, fillet_radius=1.75, chamfer_angle=40, arc_segments=8, rim_fillet=0.4, interior_fillet=0.3, wall_taper=0, rim_flat_segments=14, rim_corner_segments=10, rim_arc_samples=6, legends=[""], legend_font_sizes=[4], legend_fonts=["Roboto"], legend_trans=[[0,0,0]], legend_trans2=[[0,0,0]], legend_rotation=[[0,0,0]], legend_rotation2=[[0,0,0]], legend_scale=[[0,0,0]], legend_underset=[[0,0,0]], legend_carved=false, homing_dot_length=0, homing_dot_width=0, homing_dot_x=0, homing_dot_y=0, homing_dot_z=0, polygon_layers=10, visualize_legends=false, uniform_wall_thickness=true, debug=false) {
    // MBK is a uniform profile so every row is identical
    row_height = dish_invert ? 3.24+height_extra : 3.84+height_extra; // Shorter if we're generating a spacebar
    if (row != 1) {
        warning("MBK is a uniform profile so there's only row 1!");
    }
    dish_type = "sphere";
    dish_z = 0;
    top_y = 0;
    // The side profile *is* the shape now -- polygon_curve isn't involved at all
    side_profile = MBK_side_profile(corner_radius=corner_radius,
        skirt_height=skirt_height+height_extra, fillet_radius=fillet_radius,
        chamfer_angle=chamfer_angle, height=row_height, arc_segments=arc_segments);
    top_difference = profile_top_difference(side_profile, corner_radius);
    ds = MBK_dish_sphere(length, width, top_difference, dish_depth, row_height, dish_z);
    // The interior is the same profile offset inward by wall_thickness -- and because
    // MBK_side_profile() puts the fillet's center at corner_radius-fillet_radius, taking
    // wall_thickness off *both* radii is exactly that offset (the center doesn't move).
    inner_profile = taper_profile(MBK_side_profile(corner_radius=corner_radius-wall_thickness,
        skirt_height=skirt_height+height_extra, fillet_radius=fillet_radius-wall_thickness,
        chamfer_angle=chamfer_angle, height=row_height, arc_segments=arc_segments), wall_taper);
    // Roof underside: concentric with the dish, dish_thickness further out from its center
    inner_ds = [ds[0]+dish_thickness, ds[1]];
    outer_path = MBK_rim_path(length, width, corner_radius, side_profile, ds,
        rim_fillet, rim_flat_segments, rim_corner_segments);
    inner_path = MBK_rim_path(length, width, corner_radius, inner_profile, inner_ds,
        interior_fillet, rim_flat_segments, rim_corner_segments);
    outer_clear = rim_min_clearance(outer_path, length, width, corner_radius);
    inner_clear = rim_min_clearance(inner_path, length, width, corner_radius);
    if (rim_fillet > 0 && !dish_invert && outer_clear < rim_fillet*0.6) {
        warning(str("rim_fillet (", rim_fillet, ") is large for this keycap -- it gets tapered ",
            "toward the corners (min room there: ", outer_clear, "mm)."));
    }
    /* A strong wall_taper pulls the cavity inside the rectangle the corners are swept
       around, so R goes negative at the rim and the rolling ball has nowhere to sit --
       the clearance collapses to 0 and the union throws in CGAL.  A drafted wall already
       meets the roof at an open angle, so there is little left to round: skip it. */
    interior_fillet_ok = interior_fillet > 0 && !dish_invert && uniform_wall_thickness
                         && inner_clear > 0.05;
    if (interior_fillet > 0 && !dish_invert && uniform_wall_thickness && inner_clear <= 0.05) {
        warning(str("interior_fillet skipped: the cavity has no room for it at wall_taper=",
            wall_taper, " (corner clearance ", inner_clear, "mm).  A drafted wall doesn't ",
            "need it."));
    } else if (interior_fillet_ok && inner_clear < interior_fillet*0.6) {
        warning(str("interior_fillet (", interior_fillet, ") is large for the cavity -- it gets ",
            "tapered toward the corners (min room there: ", inner_clear, "mm)."));
    }
    union() {
    difference() {
    poly_keycap(
        dish_sphere=ds,
        profile_interior=uniform_wall_thickness ? inner_profile : [],
        interior_dish_sphere=inner_ds,
        height=row_height, length=length, width=width, wall_thickness=wall_thickness,
        profile=side_profile,
        top_difference=top_difference, dish_tilt=0, dish_x=0, dish_z=dish_z,
        dish_fn=dish_fn, dish_corner_fn=dish_corner_fn, dish_invert=dish_invert,
        top_y=top_y, dish_depth=dish_depth, dish_type=dish_type,
        dish_thickness=dish_thickness, corner_radius=corner_radius,
        corner_radius_curve=0,
        stem_clips=stem_clips, stem_walls_inset=stem_walls_inset,
        legends=legends, legend_font_sizes=legend_font_sizes, legend_fonts=legend_fonts,
        legend_trans=legend_trans, legend_trans2=legend_trans2, legend_scale=legend_scale,
        legend_rotation=legend_rotation, legend_rotation2=legend_rotation2,
        legend_underset=legend_underset, legend_carved=legend_carved,
        polygon_layers=polygon_layers, polygon_layer_rotation=0,
        corner_radius_lock=true,
        polygon_edges=4, polygon_curve=0,
        key_rotation=key_rotation,
        homing_dot_length=homing_dot_length, homing_dot_width=homing_dot_width,
        homing_dot_x=homing_dot_x, homing_dot_y=homing_dot_y, homing_dot_z=homing_dot_z,
        visualize_legends=visualize_legends,
        uniform_wall_thickness=uniform_wall_thickness,
        debug=debug);
        if (rim_fillet > 0 && !dish_invert) {
            rotate(key_rotation)
                MBK_rim_fillet_cut(
                    outer_path, rim_arc_samples);
        }
    }
    // Same rolling ball, run around the *cavity's* edge instead.  What the ball can't
    // reach in there is void that ought to be solid, so this one gets unioned back on:
    // that's the fillet where the underside of the dish meets the inside of the wall.
    if (interior_fillet_ok) {
        rotate(key_rotation) MBK_rim_fillet_cut(inner_path, rim_arc_samples);
    }
    }
}

module MBK_stem(stem_type="box_cherry", key_height=3.84, key_length=18.1, key_width=18.1, height_extra=0, dish_depth=1.36, dish_fn=128, dish_corner_fn=64, dish_thickness=1, dish_invert=false, depth=1.4, skirt_height=1.784, fillet_radius=1.75, chamfer_angle=40, arc_segments=8, wall_thickness=1, wall_extra=0.65, wall_inset=0, wall_tolerance=0.25, corner_radius=0.5, key_corner_radius=1.75, top_x=0, top_y=0, outside_tolerance_x=0.2, outside_tolerance_y=0.2, inside_tolerance=0.15, inset=-1, top_thickness=0.6, side_support_thickness=0, side_supports=[0,0,0,0], stem_taper=0, flat_support=false, support_distance=0.2, locations=[[0,0,0]], key_rotation=[0,0,0], polygon_layers=10, polygon_layer_rotation=0, hollow=false, uniform_wall_thickness=true, debug=false) {
    row_height = dish_invert ? 3.24+height_extra : 3.84+height_extra;
    dish_type = "sphere";
    dish_z = 0;
    corner_radius_curve = 0;
    // Must match MBK_keycap() exactly or the stem's undershelf won't line up
    side_profile = MBK_side_profile(corner_radius=key_corner_radius,
        skirt_height=skirt_height+height_extra, fillet_radius=fillet_radius,
        chamfer_angle=chamfer_angle, height=row_height, arc_segments=arc_segments);
    top_difference = profile_top_difference(side_profile, key_corner_radius);
    /* An MX stem wants ~4mm of depth but an MBK cap is only 3.84mm tall.  A *negative*
       inset buys that room without touching the outside of the cap -- 1mm of protrusion
       below the skirt is 1mm of extra depth.  Reducing DISH_THICKNESS is the other lever,
       since that's what sets how low the keycap's roof hangs.
       Without enough room stem_topper_height (key_height-depth-inset) goes negative,
       squarish_rpoly() builds downward and the whole stem comes out upside down. */
    headroom = row_height - dish_depth - dish_thickness - inset;
    stem_depth = min(depth, max(0.4, headroom));
    needed_inset = row_height - dish_depth - dish_thickness - depth;
    if (stem_depth < depth-0.0001) { // epsilon: don't warn when it fits exactly
        warning(str("stem depth (STEM_HEIGHT=", depth, "mm) doesn't fit under a ", row_height,
            "mm MBK cap at inset=", inset, " -- clamped to ", stem_depth,
            "mm so it doesn't render inverted.  Set STEM_INSET to ", needed_inset,
            " or lower (the stem then hangs that far below the skirt), reduce DISH_THICKNESS, ",
            "or give the cap more height_extra (KEY_HEIGHT_EXTRA)."));
    }
    if (debug) {
        /* The '+' is cut through the whole stem (see below), so on the stem alone the
           cavity is stem_depth deep.  But MBK_stem() is unioned with MBK_keycap(), and the
           keycap's roof underside sits at row_height-dish_depth-dish_thickness -- the stem
           cannot subtract from it.  So in the assembled part the cavity stops at whichever
           comes first.  DISH_THICKNESS is the lever that moves the roof. */
        roof_z = row_height - dish_depth - dish_thickness;
        ceiling = min(inset + stem_depth, roof_z);
        cherry = stem_type == "box_cherry" || stem_type == "round_cherry";
        note(str("MBK stem [", stem_type, "]: cap ", row_height, "mm tall, dish surface z=",
            row_height-dish_depth, ", keycap roof underside z=", roof_z));
        note(str("MBK stem: bottom z=", inset, "  post top z=", inset+stem_depth,
            "  (post ", stem_depth, "mm tall",
            stem_depth < depth-0.0001 ? str(", clamped from ", depth) : "", ")"));
        if (cherry) {
            note(str("MBK stem: '+' cavity z=", inset, " to ", ceiling,
                "  ==>  DEPTH, BOTTOM OF STEM TO TOP OF '+' = ", ceiling-inset, "mm",
                ceiling < inset+stem_depth-0.0001
                    ? " (limited by the keycap roof, not the post -- lower DISH_THICKNESS to go deeper)"
                    : ""));
        }
        note(str("MBK stem: sticks out ", max(0,-inset), "mm below the skirt"));
    }
    /* The cross has to be cut through the WHOLE assembly, not just the post.
       stem_box_cherry()'s undershelf leaves a solid plate across the entire cap (so
       legends have something to print on) at key_height-wall_thickness-wall_extra-dish_depth.
       On a tall cap that sits well above the stem, but on a 3.84mm MBK it lands *inside*
       the post -- and since cherry_cross() is only differenced against the post, the plate
       fills the cavity straight back in.  Cutting it here makes the cavity actually
       stem_depth deep, which is what a negative inset is buying. */
    difference() {
        union() {
        if (stem_type == "box_cherry") {
            stem_box_cherry(
            stem_taper=stem_taper,
                key_height=row_height,
                key_length=key_length,
                key_width=key_width,
                dish_depth=dish_depth,
                dish_thickness=dish_thickness,
                top_difference=top_difference,
                dish_type=dish_type,
                dish_fn=dish_fn,
                dish_corner_fn=dish_corner_fn,
                corner_radius=corner_radius,
                dish_z=dish_z,
                dish_invert=dish_invert,
                polygon_layers=polygon_layers,
                polygon_curve=0,
                corner_radius_lock=true,
                profile=side_profile,
                depth=stem_depth,
                dish_tilt=0,
                top_thickness=top_thickness,
                key_corner_radius=key_corner_radius,
                corner_radius_curve=corner_radius_curve,
                wall_thickness=wall_thickness,
                wall_extra=wall_extra,
                wall_inset=wall_inset,
                wall_tolerance=wall_tolerance,
                top_x=top_x,
                top_y=top_y,
                outside_tolerance_x=outside_tolerance_x,
                outside_tolerance_y=outside_tolerance_y,
                inside_tolerance=inside_tolerance,
                inset=inset,
                flat_support=flat_support,
                support_distance=support_distance,
                locations=locations,
                key_rotation=key_rotation,
                side_support_thickness=side_support_thickness,
                side_supports=side_supports,
                uniform_wall_thickness=uniform_wall_thickness);
        } else if (stem_type == "round_cherry") {
            stem_round_cherry(
                key_height=row_height,
                key_length=key_length,
                key_width=key_width,
                dish_depth=dish_depth,
                dish_thickness=dish_thickness,
                top_difference=top_difference,
                dish_fn=dish_fn,
                dish_corner_fn=dish_corner_fn,
                dish_z=dish_z,
                polygon_layers=polygon_layers,
                polygon_curve=0,
                corner_radius_lock=true,
                profile=side_profile,
                dish_invert=dish_invert,
                dish_type=dish_type,
                depth=stem_depth, dish_tilt=0,
                top_thickness=top_thickness,
                key_corner_radius=key_corner_radius,
                corner_radius_curve=corner_radius_curve,
                wall_thickness=wall_thickness,
                wall_extra=wall_extra,
                wall_inset=wall_inset,
                wall_tolerance=wall_tolerance,
                top_x=top_x,
                top_y=top_y,
                outside_tolerance=outside_tolerance_x,
                inside_tolerance=inside_tolerance,
                inset=inset,
                flat_support=flat_support,
                support_distance=support_distance,
                locations=locations,
                key_rotation=key_rotation,
                side_support_thickness=side_support_thickness,
                side_supports=side_supports,
                uniform_wall_thickness=uniform_wall_thickness);
        } else if (stem_type == "alps") {
            stem_alps(
                key_height=row_height,
                key_length=key_length,
                key_width=key_width,
                dish_depth=dish_depth,
                dish_thickness=dish_thickness,
                top_difference=top_difference,
                dish_invert=dish_invert,
                dish_fn=dish_fn,
                dish_corner_fn=dish_corner_fn,
                corner_radius=corner_radius,
                dish_z=dish_z,
                polygon_layers=polygon_layers,
                polygon_curve=0,
                corner_radius_lock=true,
                profile=side_profile,
                dish_type=dish_type,
                key_corner_radius=key_corner_radius,
                corner_radius_curve=corner_radius_curve,
                depth=stem_depth, dish_tilt=0,
                top_thickness=top_thickness,
                wall_thickness=wall_thickness,
                wall_extra=wall_extra,
                wall_inset=wall_inset,
                wall_tolerance=wall_tolerance,
                top_x=top_x,
                top_y=top_y,
                outside_tolerance_x=outside_tolerance_x,
                outside_tolerance_y=outside_tolerance_y,
                inside_tolerance=inside_tolerance,
                inset=inset,
                flat_support=flat_support,
                support_distance=support_distance,
                locations=locations,
                key_rotation=key_rotation,
                side_support_thickness=side_support_thickness,
                side_supports=side_supports,
                hollow=hollow,
                uniform_wall_thickness=uniform_wall_thickness);
        } else if (stem_type == "stem_top") {
            stem_top(
                key_height=row_height,
                key_length=key_length,
                key_width=key_width,
                dish_depth=dish_depth,
                dish_thickness=dish_thickness,
                top_difference=top_difference,
                dish_type=dish_type,
                dish_fn=dish_fn,
                dish_corner_fn=dish_corner_fn,
                dish_invert=dish_invert,
                dish_z=dish_z,
                polygon_layers=polygon_layers,
                polygon_curve=0,
                corner_radius_lock=true,
                profile=side_profile,
                corner_radius_curve=corner_radius_curve,
                dish_tilt=0,
                top_thickness=top_thickness,
                key_corner_radius=key_corner_radius,
                wall_thickness=wall_thickness,
                wall_extra=wall_extra,
                wall_inset=wall_inset,
                wall_tolerance=wall_tolerance,
                top_x=top_x,
                top_y=top_y,
                key_rotation=key_rotation,
                uniform_wall_thickness=uniform_wall_thickness);

        }
    }
    if (stem_type == "box_cherry" || stem_type == "round_cherry") {
        for (loc = locations) translate(loc) translate([0,0,inset])
            cherry_cross(depth=stem_depth, tolerance=inside_tolerance, flare_base=true);
    }
    }
}

// Uncomment to test MBK (defaults are 18.1mm square on the 19.05mm KEY_UNIT grid):
//translate([0,0,0])
//    MBK_keycap(row=1);
//translate([KEY_UNIT,0,0])
//    MBK_keycap(row=1, dish_invert=true);
// FKcaps' own footprint, on Choc's 18x17mm grid:
//translate([KEY_UNIT*2,0,0])
//    MBK_keycap(row=1, length=17.5, width=16.5);

// Uncomment to test DCS:
//translate([0,9,0])
//    DCS_keycap(row=5);
//translate([0,9+KEY_UNIT,0])
//    DCS_keycap(row=1);
//translate([0,9+KEY_UNIT*2,0])
//    DCS_keycap(row=2);
//translate([0,9+KEY_UNIT*3,0])
//    DCS_keycap(row=3);
//translate([0,9+KEY_UNIT*4,0])
//    DCS_keycap(row=4);
//translate([0,9+KEY_UNIT*5,0])
//    DCS_keycap(row=4, dish_invert=true);

// Uncomment to test DSA
//translate([0,9,0])
//    DSA_keycap(row=1, dish_invert=true);
//translate([0,9+KEY_UNIT,0])
//    DSA_keycap(row=1);
//
//// Used this to verify the width of the dish:
//%translate([0,9+KEY_UNIT,7.3914/2]) cube([12.7,12.7,7.3914], center=true);

// Uncomment to test KAT
//translate([0,9,0])
//    KAT_keycap(row=1, dish_invert=true);
//translate([0,9+KEY_UNIT,0])
//    KAT_keycap(row=1);
//translate([0,9+KEY_UNIT*2,0])
//    KAT_keycap(row=2);
//translate([0,9+KEY_UNIT*3,0])
//    KAT_keycap(row=3);
//translate([0,9+KEY_UNIT*4,0])
//    KAT_keycap(row=4);
//translate([0,9+KEY_UNIT*5.45+0.2,0])
//    KAT_keycap(row=5);

// Uncomment to test KAM:
//translate([0,9,0])
//    KAM_keycap(row=5, length=19.05*6.25, dish_invert=true);
//translate([0,9+KEY_UNIT,0])
//    KAM_keycap(row=1);
//translate([0,9+KEY_UNIT*2,0])
//    KAM_keycap(row=2);
//translate([0,9+KEY_UNIT*3,0])
//    KAM_keycap(row=3);
//translate([0,9+KEY_UNIT*4,0])
//    KAM_keycap(row=4);
//translate([0,9+KEY_UNIT*5,0])
//    KAM_keycap(row=4);
