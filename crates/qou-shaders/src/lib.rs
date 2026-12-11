#![forbid(unsafe_code)]
#![warn(missing_docs)]
//! # `qou-shaders` (skeleton)
//!
//! WGSL sources shared by the WebGPU and `wgpu` renderers, and the CPU
//! reference kernels that are their test oracles (issue #11112).

/// A shader program and its entry point.
#[derive(Clone, Copy, Debug)]
pub struct Shader {
    /// Short name.
    pub name: &'static str,
    /// WGSL source.
    pub source: &'static str,
    /// Entry point function.
    pub entry: &'static str,
    /// Whether the output is a candidate for an exact value (checked on the CPU)
    /// rather than drawing only.
    pub exact_candidate: bool,
}

/// Status-by-pattern fragment shader.
pub const STATUS_STYLE: Shader = Shader {
    name: "status_style",
    source: include_str!("../wgsl/status_style.wgsl"),
    entry: "fs_status",
    exact_candidate: false,
};

/// One level of 1 → 3 facet subdivision (drawing only).
pub const SUBDIVIDE_EXPAND: Shader = Shader {
    name: "subdivide_expand",
    source: include_str!("../wgsl/subdivide_expand.wgsl"),
    entry: "cs_expand",
    exact_candidate: false,
};

/// One step of a mod-p normal-form sweep (candidate for exact values).
pub const SWEEP_MOD_P: Shader = Shader {
    name: "sweep_mod_p",
    source: include_str!("../wgsl/sweep_mod_p.wgsl"),
    entry: "cs_sweep_step",
    exact_candidate: true,
};

/// Every shader in the crate.
pub const ALL: [Shader; 3] = [STATUS_STYLE, SUBDIVIDE_EXPAND, SWEEP_MOD_P];

pub mod cpu;

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn every_entry_point_is_defined() {
        for s in ALL {
            assert!(s.source.contains(&format!("fn {}(", s.entry)), "{}", s.name);
        }
    }
}
