// Status-by-pattern fragment shader (design note §3.6).
// Solid = Proved, dashed = Conditional, dotted outline + faint fill = DrawnOnly.
// Codes match qou_scene::status_code.

const STATUS_PROVED: u32 = 0u;
const STATUS_CONDITIONAL: u32 = 1u;
const STATUS_DRAWN_ONLY: u32 = 2u;

struct Palette {
  // One sRGB colour per category (sign, species, strand), packed r, g, b, a from
  // the low byte; light/dark chosen on the CPU.
  colours: array<vec4<u32>, 2>,
  // 1 when the attachment is an *-srgb format, which wants linear values.
  linear_target: vec4<u32>,
};

@group(0) @binding(0) var<uniform> palette: Palette;

fn category_colour(category: u32) -> vec4<f32> {
  let i = category % 8u;
  let c = unpack4x8unorm(palette.colours[i / 4u][i % 4u]);
  if (palette.linear_target.x == 0u) { return c; }
  let low = c.rgb / 12.92;
  let high = pow((c.rgb + 0.055) / 1.055, vec3<f32>(2.4));
  return vec4<f32>(select(high, low, c.rgb <= vec3<f32>(0.04045)), c.a);
}

struct FragIn {
  @builtin(position) pos: vec4<f32>,
  @location(0) arc_length: f32,          // along the strand or edge, in pixels
  @location(1) @interpolate(flat) category: u32,
  @location(2) @interpolate(flat) status: u32,
  @location(3) @interpolate(flat) negative: u32, // 1 = hatched (minus sign)
};

@fragment
fn fs_status(in: FragIn) -> @location(0) vec4<f32> {
  var c = category_colour(in.category);
  if (in.status == STATUS_CONDITIONAL) {
    if (fract(in.arc_length / 12.0) > 0.6) { discard; }   // dashes
  } else if (in.status == STATUS_DRAWN_ONLY) {
    if (fract(in.arc_length / 4.0) > 0.5) { discard; }    // dots
    c = vec4<f32>(c.rgb, c.a * 0.35);                      // faint
  }
  if (in.negative == 1u) {
    // Diagonal hatching for the minus sign, independent of colour.
    if (fract((in.pos.x + in.pos.y) / 6.0) > 0.5) { c = vec4<f32>(c.rgb * 0.6, c.a); }
  }
  return c;
}
