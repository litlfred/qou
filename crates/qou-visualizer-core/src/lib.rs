#![forbid(unsafe_code)]
//! `qou-visualizer-core` — Ultra-lightweight, zero-unsafe pure-Rust computational physics,
//! interferometry, and topological-network library for the QOU Interactive Visualizer.
//!
//! # Architecture & Design Guarantees (`2026-11-28` Owner Rulings)
//! - **`#![forbid(unsafe_code)]` & zero mandatory dependencies:** compiles cleanly with
//!   `--no-default-features` using pure Rust `std` only (`0` C-FFI, `0` `rug`/`mpfr`, `0` `rand`),
//!   and enables structured serialization via the optional `serde` feature.
//! - **Five clean, composable public modules:**
//!   - [`constants`] — proton-pinned `Q0_PROTON = 1.1099785827513808` (`2026-11-28` active pin),
//!     exact `i128` rational quantum integers `[n]_q`, `KnotCarrier` & `ParticleSpecies` registries,
//!     Convention-D Wenzl `<= 2`-row channel weights & level energies `E_lambda = -E_0 ln y_lambda`,
//!     and caller-supplied deterministic PRNGs (`SplitMix64`, `Xoshiro256StarStar`).
//!   - [`double_slit`] — strictly SI-meter [`SlitGeometry`], [`BeamSpec`], [`MaskState`], and
//!     [`InterferenceMode`] (parameter-free evanescent `q_local(y)`, uniform-`q` Hodge `q_eff^2`
//!     broadening, cylindrical Jackson `q`-Bessel `2 J_1^{(1)}(beta; q) / beta`, photonic
//!     Mandelbrot cardioid `c(q)` + `d_H(q) = (2q-1)^2/q^3` + inverse-iteration balanced Julia
//!     measure `mu_J`, and secondary Huygens wavelet rings), with zero-allocation slice-filling
//!     kernels (`fill_intensity_profile`, `fill_channel_profiles`).
//!   - [`integrators`] — generic [`ConservativeSystem`] trait, zero-allocation [`SymplecticStepper`]
//!     (Velocity-Verlet), and Huygens's *Horologium Oscillatorium* (1673) cycloid tautochrone &
//!     evolute cheek constraint (`HuygensTautochrone`, `HuygensTautochroneRace`).
//!   - [`network`] — non-rigid particle & deformable slit-lattice networks with bounded Yukawa
//!     relaxation `q_i(x) in [1, q_0^{(p)}]`, discrete Gauss linking integral `lk in Z`, writhe +
//!     twist helicity `H = lk + Wr + Tw` conservation across anti-parallel strand reconnection,
//!     Hecke encounter branching `P_reconn / P_pass = q^{-2}`, and `SU(2)` Stokes holonomy.
//!   - [`presets`] — ready-to-run literature & QOU benchmark configurations (`Bach 2013` FIB & SEM,
//!     `Arndt 1999 C_60`, `Photonic Golden-Julia`, `SlitLatticeTransit`, `VortexFilamentReconnection`,
//!     `HuygensTautochroneRace`).

pub mod constants;
pub mod double_slit;
pub mod integrators;
pub mod network;
pub mod presets;

/// Backward-compatible module alias for [`network`].
pub use network as particle_network;

pub use constants::{
    AnchorMode, BraidLinkTopology, KnotCarrier, ParticleDescriptor, ParticleSpecies,
    QouConstantsSummary, SplitMix64, WenzlChannelLevel, Xoshiro256StarStar,
};
pub use double_slit::{
    BachComparisonMetrics, BeamSpec, DoubleSlitConfig, DoubleSlitMode, DoubleSlitModel,
    DoubleSlitProfileSnapshot, DoubleSlitSimulator, InterferenceMode, MaskState, SlitGeometry,
    WallAmplitudeScale, WallDecayChannel, WallLengthScale,
};
pub use integrators::{
    ConservativeSystem, HuygensTautochrone, HuygensTautochroneRace, SymplecticStepper,
    TautochroneBead,
};
pub use network::{
    BondInteraction, EncounterBranchProbabilities, FilamentTopologyReport, NetworkConfig,
    NetworkPreset, NetworkSnapshot, ParticleNetworkSimulator, ParticleNode, TriangleHolonomy,
    VortexFilamentLoop,
};
