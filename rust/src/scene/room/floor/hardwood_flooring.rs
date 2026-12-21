// * Definition of the scene's floor's hardwood flooring.

use godot::{
    builtin::Vector3,
    classes::{BoxMesh, IMeshInstance3D, MeshInstance3D, Shader, ShaderMaterial},
    global::godot_error,
    meta::error::IoError,
    obj::{Base, Gd, NewGd, WithBaseField},
    prelude::{GodotClass, godot_api},
    tools::try_load,
};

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
        let shader_path: &str =
            "res://shaders/materials/scene/room/floor/HardwoodFlooring.gdshader";
        // Create a new material for the floor.
        let Ok(shader): Result<Gd<Shader>, IoError> = try_load::<Shader>(shader_path) else {
            godot_error!("Failed to load `{}`.", shader_path);
            return;
        };
        let mut material: Gd<ShaderMaterial> = ShaderMaterial::new_gd();
        material.set_shader(Some(&shader));

        // Create the floor's mesh.
        let mut mesh: Gd<BoxMesh> = BoxMesh::new_gd();
        mesh.set_size(Vector3::new(180.0, 1.5, 180.0));

        // Apply the material to the mesh.
        mesh.set_material(Some(&material));
        // Apply the mesh to `HardwoodFlooring`.
        self.base_mut().set_mesh(Some(&mesh));
    }
}
