// Status-by-pattern fragment shader (design note §3.6).
// Solid = Proved, dashed = Conditional, dotted outline + faint fill = DrawnOnly.
// Codes match qou_scene::status_code.

const STATUS_PROVED: u32 = 0u;
const STATUS_CONDITIONAL: u32 = 1u;
const STATUS_DRAWN_ONLY: u32 = 2u;

struct Palette {
  // One colour per category (sign, species, strand); light/dark chosen on the CPU.
  colours: array<vec4<f32>, 8>,
};

@group(0) @binding(0) var<uniform> palette: Palette;

struct FragIn {
  @builtin(position) pos: vec4<f32>,
  @location(0) arc_length: f32,          // along the strand or edge, in pixels
  @location(1) @interpolate(flat) category: u32,
  @location(2) @interpolate(flat) status: u32,
  @location(3) @interpolate(flat) negative: u32, // 1 = hatched (minus sign)
};

@fragment
fn fs_status(in: FragIn) -> @location(0) vec4<f32> {
  var c = palette.colours[in.category % 8u];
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
