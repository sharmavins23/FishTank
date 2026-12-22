/**
 * Value noise sampler.
 *
 * @see https://en.wikipedia.org/wiki/Value_noise
 */

#include "res://shaders/utils/HashWithoutSine.gdshaderinc"

// ===== Definition ============================================================

/**
 * Sample a smooth noisy value within [0, 1) in two dimensions.
 *
 * @param position The 2D position to sample noise at.
 * @return The interpolated noise value.
 */
float valueNoise2D(vec2 position){
    // Bucket the position into a two-dimensional cell.
    vec2 cell = floor(position);
    // Determine the offset within this cell.
    vec2 offset = fract(position);

    // Apply a smooth cubic as a weight to `x` and `y`.
    vec2 weightedOffset = offset * offset * (3.0 - 2.0 * offset);

    // Compute random values at the cell's four corners.
    float bottomLeft = hash2I1O(cell);
    float bottomRight = hash2I1O(cell + vec2(1.0, 0.0));
    float topLeft = hash2I1O(cell + vec2(0.0, 1.0));
    float topRight = hash2I1O(cell + vec2(1.0, 1.0));

    // Blend results near the edges.
    float mixedBottomEdge = mix(bottomLeft, bottomRight, weightedOffset.x);
    float mixedTopEdge = mix(topLeft, topRight, weightedOffset.x);
    float mixedCell = mix(mixedBottomEdge, mixedTopEdge, weightedOffset.y);
    return mixedCell;
}