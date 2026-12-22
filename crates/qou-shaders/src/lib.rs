#![forbid(unsafe_code)]
#![warn(missing_docs)]
//! # `qou-shaders`
//!
//! WGSL sources shared by the WebGPU and `wgpu` renderers, and the CPU
//! reference kernels that are their test oracles (issue #11112).
//!
//! The tests here parse and validate every shader with `naga`, the WGSL compiler
//! `wgpu` uses. Running the compute shaders on a GPU, or on a software one, and
//! comparing them with [`cpu`] is the job of the `qou-shaders-native` crate.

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
pub mod palette;

#[cfg(test)]
mod tests {
    use super::*;
    use naga::valid::{Capabilities, ValidationFlags, Validator};

    fn validated(s: &Shader) -> naga::Module {
        let module = naga::front::wgsl::parse_str(s.source)
            .unwrap_or_else(|e| panic!("{}: {}", s.name, e.emit_to_string(s.source)));
        Validator::new(ValidationFlags::all(), Capabilities::empty())
            .validate(&module)
            .unwrap_or_else(|e| panic!("{}: {e:?}", s.name));
        module
    }

    #[test]
    fn every_shader_validates_and_has_its_entry_point() {
        for s in ALL {
            let m = validated(&s);
            assert!(m.entry_points.iter().any(|e| e.name == s.entry), "{}", s.name);
        }
    }

    /// The uniform the CPU writes has the size the shader declares.
    #[test]
    fn palette_uniform_has_the_declared_size() {
        let m = validated(&STATUS_STYLE);
        let (_, var) = m
            .global_variables
            .iter()
            .find(|(_, v)| v.space == naga::AddressSpace::Uniform)
            .expect("the palette uniform");
        let size = m.types[var.ty].inner.size(m.to_ctx());
        assert_eq!(size as usize, palette::UNIFORM_BYTES);
    }
}
