// * Definition of the scene's room's floor's hardwood flooring.

use godot::{
    builtin::Vector3,
    classes::{BoxMesh, IMeshInstance3D, MeshInstance3D, Shader, ShaderMaterial},
    global::godot_error,
    meta::error::IoError,
    obj::{Base, Gd, NewGd, WithBaseField},
    prelude::{GodotClass, godot_api},
    tools::try_load,
};

use crate::constants::room::{FLOOR_THICKNESS, ROOM_SIZE_X, ROOM_SIZE_Z};

// ===== Constants =============================================================

// Size of the floor.
const FLOOR_SIZE: Vector3 = Vector3::new(ROOM_SIZE_X, FLOOR_THICKNESS, ROOM_SIZE_Z);
// Path (reference) to the material shader.
const SHADER_PATH: &str = "res://shaders/materials/scene/room/floor/HardwoodFlooring.gdshader";

// ===== Definitions ===========================================================

/// Field definition of [`HardwoodFlooring`].
#[derive(GodotClass)]
#[class(base = MeshInstance3D, tool)]
pub struct HardwoodFlooring {
    #[base]
    base: Base<MeshInstance3D>,
}

// ===== Implementations =======================================================

/// Godot interface implementation for [`HardwoodFlooring`].
#[godot_api]
impl IMeshInstance3D for HardwoodFlooring {
    /// Called when [`HardwoodFlooring`] is created.
    ///
    fn init(base: Base<MeshInstance3D>) -> Self {
        Self { base }
    }

    /// Called when [`HardwoodFlooring`] is ready in the scene.
    ///
    fn ready(&mut self) {
        // Create a new material for the floor.
        let Ok(shader): Result<Gd<Shader>, IoError> = try_load::<Shader>(SHADER_PATH) else {
            godot_error!("Failed to load `{}`.", SHADER_PATH);
            return;
        };
        let mut material: Gd<ShaderMaterial> = ShaderMaterial::new_gd();
        material.set_shader(Some(&shader));

        // Create the floor's mesh.
        let mut mesh: Gd<BoxMesh> = BoxMesh::new_gd();
        mesh.set_size(FLOOR_SIZE);
        mesh.set_material(Some(&material));
        self.base_mut().set_mesh(Some(&mesh));
    }
}
