// * Definition of the scene's room's north wall's drywall.

use godot::{
    builtin::{Color, Vector3},
    classes::{BoxMesh, IMeshInstance3D, MeshInstance3D, StandardMaterial3D},
    obj::{Base, Gd, NewGd, WithBaseField},
    prelude::{GodotClass, godot_api},
};

use crate::constants::room::{
    FLOOR_THICKNESS, ROOM_SIZE_X, ROOM_SIZE_Y, ROOM_SIZE_Z, WALL_COLOR_HTML, WALL_THICKNESS,
};

// ===== Constants =============================================================

// Position of the wall.
const WALL_POSITION: Vector3 = Vector3::new(
    0.0,
    0.5 * (ROOM_SIZE_Y + FLOOR_THICKNESS),
    -0.5 * (ROOM_SIZE_Z + WALL_THICKNESS),
);
// Rotation (in degrees) of the wall.
const WALL_ROTATION: Vector3 = Vector3::new(0.0, 0.0, 0.0);

// ===== Definitions ===========================================================

/// Field definition of [`NorthDrywall`].
#[derive(GodotClass)]
#[class(base = MeshInstance3D, tool)]
pub struct NorthDrywall {
    #[base]
    base: Base<MeshInstance3D>,
}

// ===== Implementations =======================================================

/// Godot interface implementation for [`NorthDrywall`].
#[godot_api]
impl IMeshInstance3D for NorthDrywall {
    /// Called when [`NorthDrywall`] is created.
    ///
    fn init(base: Base<MeshInstance3D>) -> Self {
        Self { base }
    }

    /// Called when [`NorthDrywall`] is ready in the scene.
    ///
    fn ready(&mut self) {
        // Create the wall's material.
        let mut material: Gd<StandardMaterial3D> = StandardMaterial3D::new_gd();
        let material_color: Color =
            Color::from_html(WALL_COLOR_HTML).expect("Failed to compute material color.");
        material.set_albedo(material_color);

        // Create the wall's mesh.
        let mut mesh: Gd<BoxMesh> = BoxMesh::new_gd();
        mesh.set_size(Vector3::new(ROOM_SIZE_X, ROOM_SIZE_Y, WALL_THICKNESS));
        mesh.set_material(Some(&material));
        self.base_mut().set_mesh(Some(&mesh));

        // Move the wall into place.
        self.base_mut().set_rotation_degrees(WALL_ROTATION);
        self.base_mut().set_position(WALL_POSITION);
    }
}
