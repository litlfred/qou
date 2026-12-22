//! The colour tokens and the uniform buffer `status_style.wgsl` reads.
//!
//! A palette is the token file `tokens/dataviz-default.json`: changing a colour
//! is an edit there, never in a shader (design note §3.6). The three sign colours
//! are those of `simulators/q_tetrahedra.html`, and the light strand colours are
//! the figure style's fixed-order identity colours
//! (`simulators/lib/qou-figure.css`). Status is drawn by pattern, not by colour.

use serde::Deserialize;

/// Colours in the uniform buffer; the shader's `array<vec4<f32>, 8>`.
pub const SLOTS: usize = 8;

/// Size of the uniform buffer in bytes.
pub const UNIFORM_BYTES: usize = SLOTS * 16;

/// The token file of the default palette.
pub const DEFAULT_TOKENS: &str = include_str!("../tokens/dataviz-default.json");

/// Which set of colours to use.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum Theme {
    /// Light background.
    Light,
    /// Dark background.
    Dark,
}

/// What the colour attachment expects from the fragment shader.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum Target {
    /// A plain `*unorm` format: the shader writes sRGB-encoded values.
    Encoded,
    /// An `*unorm-srgb` format: the shader writes linear values and the GPU encodes.
    Linear,
}

/// A parsed token file.
#[derive(Clone, Debug, Deserialize, PartialEq, Eq)]
pub struct Palette {
    /// Palette name, as a scene's `encoding.palette` gives it.
    pub name: String,
    /// Category names; the index is the `category` attribute.
    pub categories: [String; SLOTS],
    /// `#rrggbb` per category on a light background.
    pub light: [String; SLOTS],
    /// `#rrggbb` per category on a dark background.
    pub dark: [String; SLOTS],
}

/// `#rrggbb` as three bytes.
pub fn parse_hex(s: &str) -> Option<[u8; 3]> {
    let h = s.strip_prefix('#')?;
    if h.len() != 6 || !h.bytes().all(|b| b.is_ascii_hexdigit()) {
        return None;
    }
    let byte = |i: usize| u8::from_str_radix(&h[i..i + 2], 16).ok();
    Some([byte(0)?, byte(2)?, byte(4)?])
}

/// The sRGB decoding function (IEC 61966-2-1).
pub fn srgb_to_linear(c: u8) -> f32 {
    let x = f32::from(c) / 255.0;
    if x <= 0.040_45 {
        x / 12.92
    } else {
        ((x + 0.055) / 1.055).powf(2.4)
    }
}

impl Palette {
    /// Parse a token file. A colour that is not `#rrggbb` is an error.
    pub fn from_json(s: &str) -> Result<Self, String> {
        let p: Self = serde_json::from_str(s).map_err(|e| e.to_string())?;
        match p.light.iter().chain(&p.dark).find(|c| parse_hex(c).is_none()) {
            Some(bad) => Err(format!("not a #rrggbb colour: {bad}")),
            None => Ok(p),
        }
    }

    /// The category index of `name`.
    pub fn category(&self, name: &str) -> Option<u32> {
        self.categories.iter().position(|c| c == name).map(|i| i as u32)
    }

    /// The uniform buffer: eight opaque `vec4<f32>`, little-endian.
    pub fn uniform(&self, theme: Theme, target: Target) -> [u8; UNIFORM_BYTES] {
        let colours = match theme {
            Theme::Light => &self.light,
            Theme::Dark => &self.dark,
        };
        let mut out = [0u8; UNIFORM_BYTES];
        for (slot, hex) in out.chunks_exact_mut(16).zip(colours) {
            let rgb = parse_hex(hex).expect("checked by from_json");
            for (k, chan) in slot.chunks_exact_mut(4).enumerate() {
                let v = match rgb.get(k) {
                    None => 1.0, // alpha
                    Some(c) if target == Target::Linear => srgb_to_linear(*c),
                    Some(c) => f32::from(*c) / 255.0,
                };
                chan.copy_from_slice(&v.to_le_bytes());
            }
        }
        out
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    fn default() -> Palette {
        Palette::from_json(DEFAULT_TOKENS).unwrap()
    }

    fn floats(b: &[u8]) -> Vec<f32> {
        b.chunks_exact(4).map(|c| f32::from_le_bytes(c.try_into().unwrap())).collect()
    }

    #[test]
    fn uniform_layout() {
        let p = default();
        let e = floats(&p.uniform(Theme::Light, Target::Encoded));
        assert_eq!(e.len(), 32);
        assert_eq!(e[..4], [244.0 / 255.0, 114.0 / 255.0, 48.0 / 255.0, 1.0]);
        let l = floats(&p.uniform(Theme::Light, Target::Linear));
        assert!(l.iter().zip(&e).all(|(l, e)| l <= e), "decoding darkens");
        assert_eq!(p.category("minus"), Some(1));
    }

    #[test]
    fn colours_of_one_theme_are_distinct() {
        let p = default();
        for set in [&p.light, &p.dark] {
            let mut s = set.to_vec();
            s.sort();
            s.dedup();
            assert_eq!(s.len(), SLOTS);
        }
    }

    /// WCAG contrast of at least 3 (graphics) against the dark panel colour.
    #[test]
    fn dark_colours_stand_out_on_the_dark_panel() {
        let lum = |h: &str| {
            let [r, g, b] = parse_hex(h).unwrap().map(srgb_to_linear);
            0.2126 * r + 0.7152 * g + 0.0722 * b
        };
        let bg = lum("#0f2f50");
        for c in &default().dark {
            assert!((lum(c) + 0.05) / (bg + 0.05) >= 3.0, "{c}");
        }
    }

    #[test]
    fn bad_colours_are_rejected() {
        let bad = DEFAULT_TOKENS.replace("#f47230", "orange");
        assert!(Palette::from_json(&bad).is_err());
        assert_eq!(parse_hex("#12345"), None);
        assert_eq!(parse_hex("#ünf"), None);
    }
}
