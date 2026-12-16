# Parametric 3D-Printed Optomechanics Suite
This suite contains parametric OpenSCAD (`.scad`) models for custom 3D-printed optical breadboard components. They are designed for standard optomechanical setups, using either metric (M6, 25mm spacing) or imperial (1/4"-20, 1-inch spacing) hardware.

## Components in the Suite

1. **[optical_post.scad](file:///G:/3D-Printing/SCAD/optical_post.scad)**: 
   * **Purpose**: Vertically mounts optical components.
   * **Features**: Adjustable post height, core threaded mounting holes at both ends, a cross-drilled leverage pin hole (for tightening), and an optional knurled surface for grip.
   * **Defaults**: 12.7 mm (1/2") diameter, 50 mm height.

2. **[kinematic_mirror_mount.scad](file:///G:/3D-Printing/SCAD/kinematic_mirror_mount.scad)**:
   * **Purpose**: Provides fine two-axis angular alignment for mirrors or beamsplitters.
   * **Features**: Consists of a **Fixed Plate** (mounts to the post) and an **Adjustable Plate** (holds the mirror). Includes kinematic contact seats (cone, v-groove, and flat) for stable registration, adjustment screw guide holes, and mounting hooks for tension springs/rubber bands.
   * **Defaults**: Designed for standard 25.4 mm (1") optics.

3. **[parametric_lens_holder.scad](file:///G:/3D-Printing/SCAD/parametric_lens_holder.scad)**:
   * **Purpose**: Holds spherical lenses, filters, or windows.
   * **Features**: Parametric lens diameter and thickness, clear optical aperture, bottom mounting stem matching post holders, and a top setscrew locking hole.
   * **Defaults**: Designed for a 25.4 mm (1") lens with a 4 mm edge thickness.

---

## Getting Started in the IDE

1. **Open the Workspace**: Open the workspace by double-clicking the [3D-Printing.code-workspace](file:///G:/3D-Printing/3D-Printing.code-workspace) file or choosing **File > Open Workspace from File...** and selecting it.
2. **Review/Edit**: Open any of the `.scad` files in the editor. You can tweak the parameters (e.g. `lens_diameter`, `post_height`) to fit your optics.
3. **Export STL**: Load the files into **OpenSCAD**, render them (`F6`), and export them as `.stl` files to slice in **UltiMaker Cura**.
