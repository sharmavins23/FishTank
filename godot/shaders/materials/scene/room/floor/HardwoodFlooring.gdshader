// * Shader for a hardwood floor texture.

// Configure this shader for a 3D material (mesh).
shader_type spatial;

#include "res://shaders/utils/HashWithoutSine.gdshaderinc"

// ===== Constants =============================================================

// ----- Plank Coloration ------------------------------------------------------

// Base color of a wooden plank.
const vec3 PLANK_COLOR_BASE = vec3(0.059, 0.027, 0.012);
// Maximum random color difference for a wooden plank.
const float PLANK_COLOR_VARIANCE = 0.4;

// ----- Plank Physical Dimensions ---------------------------------------------

// Length of a single plank of flooring.
const float PLANK_DIMENSION_LENGTH = 48.0;
// Width of a single plank of flooring.
const float PLANK_DIMENSION_WIDTH = 4.0;

// ===== Mutable Global States =================================================

// (Interpolated) positions of each pixel.
varying vec3 worldPosition;

// ===== Driver Code ===========================================================

/**
 * @brief Responsible for computing colorations for each pixel of the mesh.
 */
void fragment() {
    // Determine what tile we're in.
    float column = floor(worldPosition.x / PLANK_DIMENSION_WIDTH);
    float columnStagger = hash1I1O(column) * PLANK_DIMENSION_LENGTH;
    float row = floor((worldPosition.z + columnStagger) / PLANK_DIMENSION_LENGTH);

    // Compute a tint based on the tile's position.
    float tint = hash2I1O(vec2(column, row));
    float tintVariance = mix(1.0 - PLANK_COLOR_VARIANCE, 1.0 + PLANK_COLOR_VARIANCE, tint);
    ALBEDO = PLANK_COLOR_BASE * tintVariance;
}

/**
 * @brief Responsible for transforming input geometry to output positioning.
 */
void vertex() {
    // Cache the vertex positions for use in the fragment shader.
    worldPosition = (MODEL_MATRIX * vec4(VERTEX, 1.0)).xyz;
}