// * Shader for a hardwood floor texture.
// Heavily inspired by:
//  - https://www.shadertoy.com/view/XsG3Dc
//  - https://external-content.duckduckgo.com/iu/?u=https%3A%2F%2Fbigbrohardwood.com%2Fwp-content%2Fuploads%2F2025%2F03%2Fhall-brazillian-cherry-wood-floor.jpg&f=1&nofb=1&ipt=ca43ab364ca11d7545a35bdc36841a002f763e7deb41b0f03b098e321797295d&ipo=images

// Configure this shader for a 3D material (mesh).
shader_type spatial;

#include "res://shaders/utils/HashWithoutSine.gdshaderinc"
#include "res://shaders/utils/ValueNoise.gdshaderinc"

// ===== Constants =============================================================

// ----- (Wood) Grain Configuration --------------------------------------------

// Number of grain lines across a plank.
const float GRAIN_LINE_COUNT = 4.0;
// Darkening factor of a grain line on a plank.
const float GRAIN_LINE_DARKNESS = 0.5;
// How far grain lines curve away from a straight reference..
const float GRAIN_LINE_DEFLECTION = 2.0;
// Width of a grain line.
const float GRAIN_LINE_WIDTH = 0.08;

// Amount of noise cells across a plank's width.
const float GRAIN_NOISE_CELL_COUNT_ACROSS_WIDTH = 1.0;
// Amount of noise cells along a plank's length.
const float GRAIN_NOISE_CELL_COUNT_ALONG_LENGTH = 2.0;

// ----- Plank Coloration ------------------------------------------------------

// Base color of a wooden plank.
const vec3 PLANK_COLOR_BASE = vec3(0.059, 0.027, 0.012);
// Maximum random color difference for a wooden plank.
const vec2 PLANK_COLOR_VARIANCE = vec2(0.6, 0.2);

// ----- Plank Gap Configuration -----------------------------------------------

// Width of the gap between planks.
const float PLANK_GAP_WIDTH = 0.06;
// Darkening factor of a gap between planks.
const float PLANK_GAP_DARKNESS = 0.7;

// ----- Plank Physical Dimensions ---------------------------------------------

// Length of a single plank of flooring.
const float PLANK_DIMENSION_LENGTH = 48.0;
// Width of a single plank of flooring.
const float PLANK_DIMENSION_WIDTH = 4.0;

// ===== Mutable Global States =================================================

// (Interpolated) positions of each pixel.
varying vec3 worldPosition;

// ===== Helper Functions ======================================================

/**
 * @brief Compute the darkening factor of the gap between planks.
 */
float gapColor() {
    // Determine what tile we're in.
    float column = floor(worldPosition.x / PLANK_DIMENSION_WIDTH);
    float columnStagger = hash1I1O(column) * PLANK_DIMENSION_LENGTH;

    // Compute the fractional position within the plank.
    float positionAcrossWidth = fract(worldPosition.x / PLANK_DIMENSION_WIDTH);
    float positionAlongLength = fract((worldPosition.z + columnStagger) / PLANK_DIMENSION_LENGTH);

    // Compute the distance to the nearest plank edge, in inches.
    float horizontalEdgeDistance = min(positionAcrossWidth, 1.0 - positionAcrossWidth) * PLANK_DIMENSION_WIDTH;
    float verticalEdgeDistance = min(positionAlongLength, 1.0 - positionAlongLength) * PLANK_DIMENSION_LENGTH;
    float edgeDistance = min(horizontalEdgeDistance, verticalEdgeDistance);

    // Compute the darkening factor for the gap.
    float gap = 1.0 - smoothstep(0.0, PLANK_GAP_WIDTH, edgeDistance);
    float gapColorTint = 1.0 - PLANK_GAP_DARKNESS * gap;
    return gapColorTint;
}

/**
 * @brief Compute the color of the wood grain at the given location.
 */
float grainVariance() {
    // Determine what tile we're in.
    float column = floor(worldPosition.x / PLANK_DIMENSION_WIDTH);
    float columnStagger = hash1I1O(column) * PLANK_DIMENSION_LENGTH;
    float row = floor((worldPosition.z + columnStagger) / PLANK_DIMENSION_LENGTH);

    // Compute the fractional position within the plank.
    float positionAcrossWidth = fract(worldPosition.x / PLANK_DIMENSION_WIDTH);
    float positionAlongLength = fract((worldPosition.z + columnStagger) / PLANK_DIMENSION_LENGTH);

    // Sample noise noise stretched along the plank.
    vec2 noisePosition = vec2(positionAcrossWidth * GRAIN_NOISE_CELL_COUNT_ACROSS_WIDTH, positionAlongLength * GRAIN_NOISE_CELL_COUNT_ALONG_LENGTH);
    // Offset noise position randomly across the lattice of planks.
    noisePosition += hash2I2O(vec2(column, row)) * PLANK_DIMENSION_LENGTH;
    float sampledNoise = valueNoise2D(noisePosition);

    // Sample elevations on a 3D surface perturbed by the Value noise.
    float sampledElevation = GRAIN_LINE_COUNT * (positionAcrossWidth + sampledNoise * GRAIN_LINE_DEFLECTION);
    // Compute the distance to the nearest contour line.
    float distanceToNearestContour = abs(fract(sampledElevation + 0.5) - 0.5);
    // Smoothly anti-alias a line on the contours.
    float contourLine = 1.0 - smoothstep(0.0, GRAIN_LINE_WIDTH, distanceToNearestContour);

    // Compute the final grain color variance from our contour lines.
    float grainVariance = 1.0 - GRAIN_LINE_DARKNESS * contourLine;
    return grainVariance;
}

/**
 * @brief Compute the color of the wooden plank at the given location.
 */
float tintVariance() {
    // Determine what tile we're in.
    float column = floor(worldPosition.x / PLANK_DIMENSION_WIDTH);
    float columnStagger = hash1I1O(column) * PLANK_DIMENSION_LENGTH;
    float row = floor((worldPosition.z + columnStagger) / PLANK_DIMENSION_LENGTH);

    // Compute a tint based on the tile's position.
    float tint = hash2I1O(vec2(column, row));
    float tintVariance = mix(1.0 - PLANK_COLOR_VARIANCE.x, 1.0 + PLANK_COLOR_VARIANCE.y, tint);
    return tintVariance;
}

// ===== Driver Code ===========================================================

/**
 * @brief Responsible for computing colorations for each pixel of the mesh.
 */
void fragment() {
    // Configure the wood's color.
    ALBEDO = PLANK_COLOR_BASE * gapColor() * grainVariance() * tintVariance();
    // Apply clearcoat finish.
    CLEARCOAT = 1.0;
    // Set the finish as glossy.
    CLEARCOAT_ROUGHNESS = 0.1;
    // Set the wood as matte.
    ROUGHNESS = 0.5;
}

/**
 * @brief Responsible for transforming input geometry to output positioning.
 */
void vertex() {
    // Cache the vertex positions for use in the fragment shader.
    worldPosition = (MODEL_MATRIX * vec4(VERTEX, 1.0)).xyz;
}