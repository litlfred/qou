//! The colour tokens and the uniform buffer `status_style.wgsl` reads.
//!
//! A palette is the token file `tokens/dataviz-default.json`: changing a colour
//! is an edit there, never in a shader (design note §3.6). The three sign colours
//! are those of `simulators/q_tetrahedra.html`, and the light strand colours are
//! the figure style's fixed-order identity colours
//! (`simulators/lib/qou-figure.css`). Status is drawn by pattern, not by colour.

use serde::Deserialize;

/// Colours in the uniform buffer; packed four to a `vec4<u32>`.
pub const SLOTS: usize = 8;

/// Size of the uniform buffer in bytes: eight packed colours and one flag, padded.
pub const UNIFORM_BYTES: usize = 48;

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
    /// An `*unorm-srgb` format: the shader decodes to linear values and the GPU encodes.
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

    /// The uniform buffer: one `r, g, b, 255` per category, then a `u32` that is 1
    /// for [`Target::Linear`]. The shader unpacks and decodes the bytes.
    pub fn uniform(&self, theme: Theme, target: Target) -> [u8; UNIFORM_BYTES] {
        let colours = match theme {
            Theme::Light => &self.light,
            Theme::Dark => &self.dark,
        };
        let mut out = [0u8; UNIFORM_BYTES];
        for (slot, hex) in out.chunks_exact_mut(4).zip(colours) {
            let [r, g, b] = parse_hex(hex).expect("checked by from_json");
            slot.copy_from_slice(&[r, g, b, 255]);
        }
        out[4 * SLOTS] = u8::from(target == Target::Linear);
        out
    }
}

#[cfg(test)]
mod tests {
    use super::*;
    use num_bigint::BigUint;

    fn default() -> Palette {
        Palette::from_json(DEFAULT_TOKENS).unwrap()
    }

    #[test]
    fn uniform_layout() {
        let p = default();
        let e = p.uniform(Theme::Light, Target::Encoded);
        assert_eq!(e[..4], [0xf4, 0x72, 0x30, 255]);
        assert!(e[32..].iter().all(|&b| b == 0));
        let l = p.uniform(Theme::Light, Target::Linear);
        assert_eq!((&l[..32], u32::from_le_bytes(l[32..36].try_into().unwrap())), (&e[..32], 1));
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

    /// The sRGB decoding function (IEC 61966-2-1) times `2^40`, rounded down and up:
    /// `c/3294.6` for `c ≤ 10`, else `((200c + 2805)/53805)^(12/5)`.
    fn decoded(c: u8) -> (BigUint, BigUint) {
        let floor = if c <= 10 {
            (BigUint::from(c) * 10u32 << 40) / 32_946u32
        } else {
            let n: BigUint = BigUint::from(200 * u32::from(c) + 2805).pow(12) << 200;
            let n: BigUint = n / BigUint::from(53_805u32).pow(12);
            n.nth_root(5)
        };
        let ceil = &floor + 1u32;
        (floor, ceil)
    }

    /// Relative luminance times `10^4 · 2^40`, as a lower and an upper bound.
    fn luminance(h: &str) -> (BigUint, BigUint) {
        let rgb = parse_hex(h).unwrap().map(decoded);
        let sum = |pick: fn(&(BigUint, BigUint)) -> &BigUint| {
            rgb.iter().zip([2126u32, 7152, 722]).map(|(c, w)| pick(c) * w).sum::<BigUint>()
        };
        (sum(|c| &c.0), sum(|c| &c.1))
    }

    /// WCAG contrast of at least 3 (graphics) against the dark panel colour.
    #[test]
    fn dark_colours_stand_out_on_the_dark_panel() {
        let flare = BigUint::from(500u32) << 40; // 0.05
        let bg = luminance("#0f2f50").1;
        assert_eq!(luminance("#ffffff").1 >> 40, BigUint::from(10_000u32));
        for c in &default().dark {
            assert!(luminance(c).0 + &flare >= (&bg + &flare) * 3u32, "{c}");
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
