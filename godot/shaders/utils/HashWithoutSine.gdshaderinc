/**
 * * Definitions of performant hash functions that do not use `sin()`.
 *
 * Original sources/credit:
 *  - https://www.shadertoy.com/view/4djSRW
 *  - https://gist.github.com/davidar/5f9677a0ccfbd63d7a8657ad9af3a856
 *
 * Functions are named `hash<in>I<out>O`, where `<in>` and `<out>` are the
 * input and output component counts, e.g. `hash1I3O` takes one float and
 * returns a vec3.
 */

// ===== SISO Hash Function ====================================================

/**
 * @brief Hash one input into one output.
 *
 * @param value The (1-dimensional) value to hash.
 * @return The (1-dimensional) hashed value.
 */
float hash1I1O(float value) {
    value = fract(value * 0.1031);
    value *= value + 33.33;
    value *= value + value;
    return fract(value);
}

// ===== SIMO Hash Functions ===================================================

/**
 * @brief Hash one input into two outputs.
 *
 * @param value The (1-dimensional) value to hash.
 * @return The (2-dimensional) hashed value.
 */
vec2 hash1I2O(float value) {
    vec3 p3 = fract(vec3(value) * vec3(0.1031, 0.1030, 0.0973));
    p3 += dot(p3, p3.yzx + 33.33);
    return fract((p3.xx + p3.yz) * p3.zy);
}

/**
 * @brief Hash one input into three outputs.
 *
 * @param value The (1-dimensional) value to hash.
 * @return The (3-dimensional) hashed value.
 */
vec3 hash1I3O(float value) {
    vec3 p3 = fract(vec3(value) * vec3(0.1031, 0.1030, 0.0973));
    p3 += dot(p3, p3.yzx + 33.33);
    return fract((p3.xxy + p3.yzz) * p3.zyx);
}

/**
 * @brief Hash one input into four outputs.
 *
 * @param value The (1-dimensional) value to hash.
 * @return The (4-dimensional) hashed value.
 */
vec4 hash1I4O(float value) {
    vec4 p4 = fract(vec4(value) * vec4(0.1031, 0.1030, 0.0973, 0.1099));
    p4 += dot(p4, p4.wzxy + 33.33);
    return fract((p4.xxyz + p4.yzzw) * p4.zywx);
}

// ===== MISO Hash Functions ===================================================

/**
 * @brief Hash two inputs into one output.
 *
 * @param value The (2-dimensional) value to hash.
 * @return The (1-dimensional) hashed value.
 */
float hash2I1O(vec2 value) {
    vec3 p3 = fract(vec3(value.xyx) * 0.1031);
    p3 += dot(p3, p3.yzx + 33.33);
    return fract((p3.x + p3.y) * p3.z);
}

/**
 * @brief Hash three inputs into one output.
 *
 * @param value The (3-dimensional) value to hash.
 * @return The (1-dimensional) hashed value.
 */
float hash3I1O(vec3 value) {
    value = fract(value * 0.1031);
    value += dot(value, value.zyx + 33.33);
    return fract((value.x + value.y) * value.z);
}

/**
 * @brief Hash four inputs into one output.
 *
 * @param value The (4-dimensional) value to hash.
 * @return The (1-dimensional) hashed value.
 */
float hash4I1O(vec4 value) {
    value = fract(value * vec4(0.1031, 0.1030, 0.0973, 0.1099));
    value += dot(value, value.wzxy + 33.33);
    return fract((value.x + value.y) * (value.z + value.w));
}

// ===== MIMO Hash Functions ===================================================

/**
 * @brief Hash two inputs into two outputs.
 *
 * @param value The (2-dimensional) value to hash.
 * @return The (2-dimensional) hashed value.
 */
vec2 hash2I2O(vec2 value) {
    vec3 p3 = fract(vec3(value.xyx) * vec3(0.1031, 0.1030, 0.0973));
    p3 += dot(p3, p3.yzx + 33.33);
    return fract((p3.xx + p3.yz) * p3.zy);
}

/**
 * @brief Hash three inputs into two outputs.
 *
 * @param value The (3-dimensional) value to hash.
 * @return The (2-dimensional) hashed value.
 */
vec2 hash3I2O(vec3 value) {
    value = fract(value * vec3(0.1031, 0.1030, 0.0973));
    value += dot(value, value.yzx + 33.33);
    return fract((value.xx + value.yz) * value.zy);
}

/**
 * @brief Hash two inputs into three outputs.
 *
 * @param value The (2-dimensional) value to hash.
 * @return The (3-dimensional) hashed value.
 */
vec3 hash2I3O(vec2 value) {
    vec3 p3 = fract(vec3(value.xyx) * vec3(0.1031, 0.1030, 0.0973));
    p3 += dot(p3, p3.yxz + 33.33);
    return fract((p3.xxy + p3.yzz) * p3.zyx);
}

/**
 * @brief Hash three inputs into three outputs.
 *
 * @param value The (3-dimensional) value to hash.
 * @return The (3-dimensional) hashed value.
 */
vec3 hash3I3O(vec3 value) {
    value = fract(value * vec3(0.1031, 0.1030, 0.0973));
    value += dot(value, value.yxz + 33.33);
    return fract((value.xxy + value.yxx) * value.zyx);
}

/**
 * @brief Hash two inputs into four outputs.
 *
 * @param value The (2-dimensional) value to hash.
 * @return The (4-dimensional) hashed value.
 */
vec4 hash2I4O(vec2 value) {
    vec4 p4 = fract(vec4(value.xyxy) * vec4(0.1031, 0.1030, 0.0973, 0.1099));
    p4 += dot(p4, p4.wzxy + 33.33);
    return fract((p4.xxyz + p4.yzzw) * p4.zywx);
}

/**
 * @brief Hash three inputs into four outputs.
 *
 * @param value The (3-dimensional) value to hash.
 * @return The (4-dimensional) hashed value.
 */
vec4 hash3I4O(vec3 value) {
    vec4 p4 = fract(vec4(value.xyzx) * vec4(0.1031, 0.1030, 0.0973, 0.1099));
    p4 += dot(p4, p4.wzxy + 33.33);
    return fract((p4.xxyz + p4.yzzw) * p4.zywx);
}

/**
 * @brief Hash four inputs into four outputs.
 *
 * @param value The (4-dimensional) value to hash.
 * @return The (4-dimensional) hashed value.
 */
vec4 hash4I4O(vec4 value) {
    value = fract(value * vec4(0.1031, 0.1030, 0.0973, 0.1099));
    value += dot(value, value.wzxy + 33.33);
    return fract((value.xxyz + value.yzzw) * value.zywx);
}