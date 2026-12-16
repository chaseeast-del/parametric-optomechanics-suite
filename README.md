# Parametric 3D-Printed Optomechanics Suite

Custom parametric **OpenSCAD** (`.scad`) models and ready-to-slice **STL** files for optical breadboard components—designed for standard **metric (M6, 25 mm spacing)** and **imperial (1/4"-20, 1-inch spacing)** optical tables and printed in **gray PLA** using **UltiMaker Cura**.

## Repository Structure

```text
├── SCAD/
│   ├── kinematic_mirror_mount.scad   # 2-axis kinematic mirror mount (cone, V-groove, flat seats)
│   ├── optical_post.scad             # Parametric optical post (12.7 mm / 1/2" dia., threaded ends)
│   ├── parametric_lens_holder.scad   # Parametric lens/filter holder with setscrew lock
│   └── README.md
└── STL/
    ├── kinematic_mirror_mount_assembly.stl
    ├── kinematic_mirror_mount_fixed_plate.stl
    ├── kinematic_mirror_mount_adjustable_plate.stl
    ├── optical_post_lg.stl
    ├── optical_post_med.stl
    └── optical_post_sm.stl
```

## Components

1. **Kinematic Mirror Mount (`SCAD/kinematic_mirror_mount.scad`)**
   * **Purpose:** Fine two-axis angular alignment for 25.4 mm (1") mirrors or beamsplitters.
   * **Design:** Fixed base plate + adjustable mirror plate with **kinematic contact seats (cone, V-groove, and flat)** for repeatable registration, adjustment screw guide holes, and tension spring/band hooks.

2. **Optical Post (`SCAD/optical_post.scad`)**
   * **Purpose:** Vertical mounting for optical components at configurable heights (`sm`, `med`, `lg` STLs included).
   * **Design:** 12.7 mm (1/2") default diameter, threaded mounting holes at both ends, cross-drilled leverage pin hole for tightening, and optional knurled grip.

3. **Parametric Lens Holder (`SCAD/parametric_lens_holder.scad`)**
   * **Purpose:** Mounts spherical lenses, filters, or windows (25.4 mm / 1" default, 4 mm edge thickness) with a clear optical aperture, post-matching stem, and top setscrew locking hole.

## Usage
1. Open any `.scad` file in **OpenSCAD** to adjust parameters (such as `lens_diameter` or `post_height`).
2. Render (`F6`) and export as `.stl`, or use the pre-exported files in `STL/`.
3. Slice in **UltiMaker Cura** (tested in **gray PLA** for rigid, low-cost laboratory prototyping).
