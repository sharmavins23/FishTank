// * Definition of the scene's camera.

use godot::{
    classes::{Camera3D, ICamera3D},
    obj::{Base, WithBaseField},
    prelude::{GodotClass, Vector3, godot_api},
};

// ===== Definitions ===========================================================

/// Field definition of [`Camera`].
#[derive(GodotClass)]
#[class(base = Camera3D, tool)]
pub struct Camera {
    #[base]
    base: Base<Camera3D>,
}

// ===== Implementations =======================================================

/// Godot interface implementation for [`Camera`].
#[godot_api]
impl ICamera3D for Camera {
    /// Called when [`Camera`] is created.
    fn init(base: Base<Camera3D>) -> Self {
        Self { base }
    }

    /// Called when [`Camera`] is ready in the scene.
    ///
    fn ready(&mut self) {
        // Position the camera backwards.
        self.base_mut()
            .set_position(Vector3::new(-5.0 * 12.0, 5.0 * 12.0, f32::EPSILON));
        // Face the camera towards the origin.
        self.base_mut().look_at(Vector3::ZERO);
    }
}
