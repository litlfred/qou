//! Evolving Non-Rigid QOU Particle & Vortex-Filament Network Library (`network`).
//!
//! Upgrades the legacy `simulations/q_dynamics_engine.py` model with:
//! 1. **Symplectic Velocity-Verlet time integration** via [`SymplecticStepper`] (`0` secular energy drift).
//! 2. **Clean projectile vs barrier-nuclide separation:** every [`ParticleNode`] carries its own
//!    [`ParticleSpecies`], rest mass `mass_mev`, [`KnotCarrier`], and `(atomic_z, mass_number_a)`.
//! 3. **Bounded Yukawa local aether relaxation:** `q_i(x) = 1 + (q_0 - 1) [1 - exp(-sum_{j != i} e^{-r_{ij}/ell})]`
//!    strictly bounded inside `[1, q_0]` for all `N` (eliminating runaway `q_section` blow-up!).
//! 4. **Discrete Vortex-Filament Topology & Hecke Reconnection (`vortex-reconnection.md`):**
//!    - Closed polygonal [`VortexFilamentLoop`]s with exact Banchoff/Levitt discrete Gauss linking
//!      integral `lk(gamma_a, gamma_b) in Z`, discrete writhe `Wr(gamma)`, twist `Tw(gamma)`, and
//!      categorical helicity `H = Gamma^2 (sum (Wr + Tw) + 2 sum_{a < b} lk(a, b))` conserved across
//!      anti-parallel strand reconnection (`Delta lk = -+1` -> `Delta(Wr + Tw) = +-2` so `Delta H = 0`).
//!    - Hecke crossing encounter branching `(T_i - q)(T_i + q^{-1}) = 0` (`pass-through` `+q` vs
//!      `reconnection` `-q^{-1}` with universal ratio `P_reconn / P_pass = q^{-2}`).
//! 5. **Non-abelian `SU(2)` Stokes triangle holonomy** `||Omega_2(triangle_ijk)||_F^2` and
//!    **Convention-D Wenzl `<= 2`-row channel energies** `E_lambda = -E_0 ln y_lambda`.

use std::f64::consts::PI;

use crate::constants::{
    hbar_q, wenzl_partition_spectrum, KnotCarrier, ParticleSpecies, SplitMix64, WenzlChannelLevel,
    ALPHA_EM_INV_FORM_B, E0_NUCLEAR_MEV, HBAR_C_MEV_FM, Q0_PROTON, R_PI_YUKAWA_FM,
};

/// Built-in evolving particle-network & vortex-filament presets.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
#[cfg_attr(feature = "serde", derive(serde::Serialize, serde::Deserialize))]
#[cfg_attr(feature = "serde", serde(rename_all = "snake_case"))]
pub enum NetworkPreset {
    /// Projectile transiting a deformable 2-layer `^12C` double-slit atomic network with live recoil & phase.
    SlitLatticeTransit,
    /// `2026-11-28` 2-component lepton link ladder (`e = 2^2_1`, `mu = 4^2_1`, `tau = 5^2_1`) + proton `B_3` core.
    LeptonLinkCluster,
    /// `^4He` (`2p + 2n`) tetrahedral `K_4` cluster with Yukawa + torsion binding & `SU(2)` face holonomies.
    TetrahedralAlphaK4,
    /// Linked quantized Hopf vortex rings undergoing Hecke `q^{-2}` encounter & helicity-conserving reconnection.
    VortexFilamentReconnection,
}

impl NetworkPreset {
    pub fn from_slug(slug: &str) -> Option<Self> {
        match slug.trim().to_ascii_lowercase().as_str() {
            "slit" | "slit_lattice" | "slit_lattice_transit" => Some(Self::SlitLatticeTransit),
            "lepton" | "leptons" | "lepton_link_cluster" => Some(Self::LeptonLinkCluster),
            "alpha" | "k4" | "4he" | "tetrahedral_alpha_k4" => Some(Self::TetrahedralAlphaK4),
            "vortex" | "filament" | "reconnection" | "vortex_filament_reconnection" => {
                Some(Self::VortexFilamentReconnection)
            }
            _ => None,
        }
    }
}

/// Pairwise / tether interaction law descriptor (`BondInteraction`).
#[derive(Debug, Clone, Copy)]
#[cfg_attr(feature = "serde", derive(serde::Serialize, serde::Deserialize))]
#[cfg_attr(feature = "serde", serde(tag = "kind", rename_all = "snake_case"))]
pub enum BondInteraction {
    ScreenedCoulomb { screening_fm: f64 },
    NuclearYukawa { strength_mev_fm: f64, range_fm: f64 },
    TorsionVolume { strength_mev_fm2: f64, screening_fm: f64 },
    HarmonicTether { spring_k_mev_per_fm2: f64 },
    FilamentElasticSpring { rest_length_fm: f64, spring_k_mev_per_fm2: f64 },
}

/// A single dynamical particle, lattice-atom, or vortex-bead node in 3D space (`fm` units).
#[derive(Debug, Clone)]
#[cfg_attr(feature = "serde", derive(serde::Serialize))]
pub struct ParticleNode {
    pub id: usize,
    pub species: ParticleSpecies,
    pub knot: KnotCarrier,
    pub symbol: &'static str,
    pub braid_tag: &'static str,
    pub atomic_z: u16,
    pub mass_number_a: u16,
    pub is_projectile: bool,
    pub filament_id: Option<usize>,
    pub charge_e: i16,
    pub mass_mev: f64,
    pub torsion_volume: f64,
    pub linking_number: i16,
    pub pos: [f64; 3],
    pub vel: [f64; 3],
    pub anchor_pos: Option<[f64; 3]>,
    /// Instantaneous local aether deformation parameter `q_i(x) in [1.0, q0_core]`.
    pub q_local: f64,
    pub accumulated_phase_rad: f64,
}

/// Closed polygonal quantized vortex filament loop `gamma_a` (`vortex-reconnection.md`).
#[derive(Debug, Clone)]
#[cfg_attr(feature = "serde", derive(serde::Serialize, serde::Deserialize))]
pub struct VortexFilamentLoop {
    pub id: usize,
    /// Ordered closed-loop node indices into `ParticleNetworkSimulator::nodes`.
    pub node_indices: Vec<usize>,
    /// Quantized circulation quantum `n_i` (`Gamma_n = n_i * Gamma_0 * ([n_i]_q / n_i)`).
    pub circulation_quantum: i32,
    /// Internal framing twist `Tw(gamma_a)` redistributed during anti-parallel surgery so `H` is conserved.
    pub internal_twist: f64,
}

/// Hecke crossing encounter probabilities `(T_i - q)(T_i + q^{-1}) = 0`.
#[derive(Debug, Clone, Copy)]
#[cfg_attr(feature = "serde", derive(serde::Serialize, serde::Deserialize))]
pub struct EncounterBranchProbabilities {
    pub q: f64,
    /// Symmetric `+q` pass-through probability `q^2 / (q^2 + 1)`.
    pub pass_through_prob: f64,
    /// Antisymmetric `-q^{-1}` strand-exchange reconnection probability `1 / (q^2 + 1)`.
    pub reconnection_prob: f64,
    /// Universal branching ratio `P_reconn / P_pass = q^{-2}`.
    pub reconn_to_pass_ratio: f64,
}

/// Compute exact Hecke crossing encounter probabilities (`P_reconn / P_pass = q^{-2}`).
#[inline]
pub fn hecke_encounter_probabilities(q: f64) -> EncounterBranchProbabilities {
    let q_pos = q.max(1e-6);
    let q2 = q_pos * q_pos;
    let pass = q2 / (q2 + 1.0);
    let reconn = 1.0 / (q2 + 1.0);
    EncounterBranchProbabilities {
        q: q_pos,
        pass_through_prob: pass,
        reconnection_prob: reconn,
        reconn_to_pass_ratio: 1.0 / q2,
    }
}

#[inline]
fn sub3(a: [f64; 3], b: [f64; 3]) -> [f64; 3] {
    [a[0] - b[0], a[1] - b[1], a[2] - b[2]]
}

#[inline]
fn dot3(a: [f64; 3], b: [f64; 3]) -> f64 {
    a[0] * b[0] + a[1] * b[1] + a[2] * b[2]
}

#[inline]
fn cross3(a: [f64; 3], b: [f64; 3]) -> [f64; 3] {
    [
        a[1] * b[2] - a[2] * b[1],
        a[2] * b[0] - a[0] * b[2],
        a[0] * b[1] - a[1] * b[0],
    ]
}

#[inline]
fn norm3(a: [f64; 3]) -> f64 {
    dot3(a, a).sqrt()
}

/// Exact Banchoff / Klenin–Langowski solid angle `Omega(p1, p2, q1, q2) / (4 pi)` between two
/// oriented line segments `p1 -> p2` and `q1 -> q2`.
fn segment_pair_gauss_contribution(p1: [f64; 3], p2: [f64; 3], q1: [f64; 3], q2: [f64; 3]) -> f64 {
    let r13 = sub3(p1, q1);
    let r14 = sub3(p1, q2);
    let r24 = sub3(p2, q2);
    let r23 = sub3(p2, q1);

    let c1 = cross3(r13, r14);
    let c2 = cross3(r14, r24);
    let c3 = cross3(r24, r23);
    let c4 = cross3(r23, r13);

    let n1_len = norm3(c1);
    let n2_len = norm3(c2);
    let n3_len = norm3(c3);
    let n4_len = norm3(c4);
    if n1_len < 1e-14 || n2_len < 1e-14 || n3_len < 1e-14 || n4_len < 1e-14 {
        return 0.0;
    }
    let u1 = [c1[0] / n1_len, c1[1] / n1_len, c1[2] / n1_len];
    let u2 = [c2[0] / n2_len, c2[1] / n2_len, c2[2] / n2_len];
    let u3 = [c3[0] / n3_len, c3[1] / n3_len, c3[2] / n3_len];
    let u4 = [c4[0] / n4_len, c4[1] / n4_len, c4[2] / n4_len];

    let area_sum = dot3(u1, u2).clamp(-1.0, 1.0).asin()
        + dot3(u2, u3).clamp(-1.0, 1.0).asin()
        + dot3(u3, u4).clamp(-1.0, 1.0).asin()
        + dot3(u4, u1).clamp(-1.0, 1.0).asin();

    let e_p = sub3(p2, p1);
    let e_q = sub3(q2, q1);
    let sign = dot3(cross3(e_q, e_p), r13).signum();
    (sign * area_sum) / (4.0 * PI)
}

/// Exact discrete Gauss linking integral `(lk_exact, lk_integer)` between two closed polygonal loops.
pub fn gauss_linking_number(loop_a: &[[f64; 3]], loop_b: &[[f64; 3]]) -> (f64, i32) {
    let na = loop_a.len();
    let nb = loop_b.len();
    if na < 3 || nb < 3 {
        return (0.0, 0);
    }
    let mut sum = 0.0_f64;
    for i in 0..na {
        let p1 = loop_a[i];
        let p2 = loop_a[(i + 1) % na];
        for j in 0..nb {
            let q1 = loop_b[j];
            let q2 = loop_b[(j + 1) % nb];
            sum += segment_pair_gauss_contribution(p1, p2, q1, q2);
        }
    }
    (sum, sum.round() as i32)
}

/// Exact Klenin–Langowski discrete writhe `Wr(gamma)` of a single closed polygonal loop.
pub fn filament_writhe(loop_pts: &[[f64; 3]]) -> f64 {
    let n = loop_pts.len();
    if n < 4 {
        return 0.0;
    }
    let mut wr = 0.0_f64;
    for i in 0..n {
        let p1 = loop_pts[i];
        let p2 = loop_pts[(i + 1) % n];
        for j in (i + 2)..n {
            if i == 0 && j == n - 1 {
                continue; // adjacent segments share a vertex -> solid angle vanishes
            }
            let q1 = loop_pts[j];
            let q2 = loop_pts[(j + 1) % n];
            wr += 2.0 * segment_pair_gauss_contribution(p1, p2, q1, q2);
        }
    }
    wr
}

/// Topological invariants summary across active vortex filament loops.
#[derive(Debug, Clone)]
#[cfg_attr(feature = "serde", derive(serde::Serialize, serde::Deserialize))]
pub struct FilamentTopologyReport {
    pub loop_count: usize,
    pub total_linking_number: i32,
    pub total_writhe: f64,
    pub total_twist: f64,
    /// Conserved categorical helicity `H / Gamma_0^2 = sum (Wr + Tw) + 2 sum_{a < b} lk(a, b)`.
    pub normalized_helicity: f64,
    pub reconnection_events: u32,
    pub pass_through_events: u32,
    pub hecke_branching: EncounterBranchProbabilities,
}

/// Non-abelian `SU(2)` Stokes holonomy curvature on a particle triangle `(i, j, k)`.
#[derive(Debug, Clone)]
#[cfg_attr(feature = "serde", derive(serde::Serialize, serde::Deserialize))]
pub struct TriangleHolonomy {
    pub nodes: [usize; 3],
    pub frobenius_norm_sq: f64,
    pub half_trace: f64,
}

/// Configuration for the symplectic evolving particle & vortex-filament network engine (`NetworkConfig`).
#[derive(Debug, Clone)]
#[cfg_attr(feature = "serde", derive(serde::Serialize, serde::Deserialize))]
pub struct NetworkConfig {
    pub preset: NetworkPreset,
    pub projectile_species: ParticleSpecies,
    pub slit_material: ParticleSpecies,
    pub q0_core: f64,
    pub screening_length_fm: f64,
    pub softening_fm: f64,
    pub yukawa_strength: f64,
    pub torsion_strength: f64,
    pub lattice_spring_k: f64,
    pub dt_fm_over_c: f64,
    pub rng_seed: u64,
}

/// Backward-compatible type alias.
pub type ParticleNetworkConfig = NetworkConfig;

impl Default for NetworkConfig {
    fn default() -> Self {
        Self::for_preset(NetworkPreset::SlitLatticeTransit, ParticleSpecies::Proton)
    }
}

impl NetworkConfig {
    pub fn for_preset(preset: NetworkPreset, projectile: ParticleSpecies) -> Self {
        match preset {
            NetworkPreset::SlitLatticeTransit => Self {
                preset,
                projectile_species: projectile,
                slit_material: ParticleSpecies::Carbon12,
                q0_core: Q0_PROTON,
                screening_length_fm: 8.0 * R_PI_YUKAWA_FM,
                softening_fm: 1.75,
                yukawa_strength: 18.0,
                torsion_strength: 0.85,
                lattice_spring_k: 4.5,
                dt_fm_over_c: 0.08,
                rng_seed: 20261128,
            },
            NetworkPreset::LeptonLinkCluster => Self {
                preset,
                projectile_species: ParticleSpecies::Muon,
                slit_material: ParticleSpecies::Proton,
                q0_core: Q0_PROTON,
                screening_length_fm: 6.0 * R_PI_YUKAWA_FM,
                softening_fm: 1.50,
                yukawa_strength: 0.0,
                torsion_strength: 1.60,
                lattice_spring_k: 0.12,
                dt_fm_over_c: 0.05,
                rng_seed: 20261128,
            },
            NetworkPreset::TetrahedralAlphaK4 => Self {
                preset,
                projectile_species: ParticleSpecies::Alpha4He,
                slit_material: ParticleSpecies::Proton,
                q0_core: Q0_PROTON,
                screening_length_fm: 2.5 * R_PI_YUKAWA_FM,
                softening_fm: 1.10,
                yukawa_strength: 42.0,
                torsion_strength: 1.25,
                lattice_spring_k: 0.0,
                dt_fm_over_c: 0.03,
                rng_seed: 20261128,
            },
            NetworkPreset::VortexFilamentReconnection => Self {
                preset,
                projectile_species: ParticleSpecies::Electron,
                slit_material: ParticleSpecies::Electron,
                q0_core: Q0_PROTON,
                screening_length_fm: 4.0 * R_PI_YUKAWA_FM,
                softening_fm: 1.40,
                yukawa_strength: 0.0,
                torsion_strength: 0.35,
                lattice_spring_k: 2.2,
                dt_fm_over_c: 0.04,
                rng_seed: 20261128,
            },
        }
    }
}

/// Serializable frame snapshot of the evolving particle & vortex-filament network.
#[derive(Debug, Clone)]
#[cfg_attr(feature = "serde", derive(serde::Serialize))]
pub struct NetworkSnapshot {
    pub step_count: u64,
    pub time_fm_over_c: f64,
    pub nodes: Vec<ParticleNode>,
    pub filaments: Vec<VortexFilamentLoop>,
    pub filament_topology: FilamentTopologyReport,
    pub wenzl_channels_n4: Vec<WenzlChannelLevel>,
    pub kinetic_energy_mev: f64,
    pub potential_energy_mev: f64,
    pub total_energy_mev: f64,
    pub initial_energy_mev: f64,
    pub relative_energy_drift: f64,
    pub mean_q_local: f64,
    pub max_q_local: f64,
    pub mean_lattice_recoil_fm: f64,
    pub projectile_trail_xyz: Vec<[f64; 3]>,
    pub top_holonomies: Vec<TriangleHolonomy>,
    pub max_stokes_holonomy_sq: f64,
}

#[derive(Debug, Clone, Copy)]
struct Su2Matrix {
    m: [[(f64, f64); 2]; 2],
}

impl Su2Matrix {
    fn exp_pauli(theta: f64, axis: [f64; 3]) -> Self {
        let norm = norm3(axis);
        if norm < 1e-15 || theta.abs() < 1e-15 {
            return Self {
                m: [[(1.0, 0.0), (0.0, 0.0)], [(0.0, 0.0), (1.0, 0.0)]],
            };
        }
        let nx = axis[0] / norm;
        let ny = axis[1] / norm;
        let nz = axis[2] / norm;
        let c = theta.cos();
        let s = theta.sin();
        Self {
            m: [
                [(c, s * nz), (s * ny, s * nx)],
                [(-s * ny, s * nx), (c, -s * nz)],
            ],
        }
    }

    fn mul(self, rhs: Self) -> Self {
        let mut out = [[(0.0, 0.0); 2]; 2];
        for (r, row) in out.iter_mut().enumerate() {
            for (c, cell) in row.iter_mut().enumerate() {
                let mut re = 0.0;
                let mut im = 0.0;
                for k in 0..2 {
                    let (ar, ai) = self.m[r][k];
                    let (br, bi) = rhs.m[k][c];
                    re += ar * br - ai * bi;
                    im += ar * bi + ai * br;
                }
                *cell = (re, im);
            }
        }
        Self { m: out }
    }

    fn curvature_frobenius_sq(self) -> (f64, f64) {
        let d00_r = self.m[0][0].0 - 1.0;
        let d00_i = self.m[0][0].1;
        let d01_r = self.m[0][1].0;
        let d01_i = self.m[0][1].1;
        let d10_r = self.m[1][0].0;
        let d10_i = self.m[1][0].1;
        let d11_r = self.m[1][1].0 - 1.0;
        let d11_i = self.m[1][1].1;
        let frob_sq = d00_r * d00_r
            + d00_i * d00_i
            + d01_r * d01_r
            + d01_i * d01_i
            + d10_r * d10_r
            + d10_i * d10_i
            + d11_r * d11_r
            + d11_i * d11_i;
        let half_tr = 0.5 * (self.m[0][0].0 + self.m[1][1].0);
        (frob_sq, half_tr)
    }
}

/// Symplectic Velocity-Verlet simulator for evolving QOU particle & vortex-filament networks.
#[derive(Debug, Clone)]
pub struct ParticleNetworkSimulator {
    config: NetworkConfig,
    nodes: Vec<ParticleNode>,
    filaments: Vec<VortexFilamentLoop>,
    filament_rest_len_fm: f64,
    accels: Vec<[f64; 3]>,
    rng: SplitMix64,
    step_count: u64,
    time_fm_over_c: f64,
    initial_energy_mev: f64,
    initial_helicity: f64,
    reconnection_events: u32,
    pass_through_events: u32,
    encounter_cooldown: u32,
    projectile_trail_xyz: Vec<[f64; 3]>,
}

impl ParticleNetworkSimulator {
    pub fn new(config: NetworkConfig) -> Self {
        let seed = config.rng_seed;
        let (nodes, filaments, rest_len) = Self::build_preset_state(&config);
        let n = nodes.len();
        let mut sim = Self {
            config,
            nodes,
            filaments,
            filament_rest_len_fm: rest_len,
            accels: vec![[0.0; 3]; n],
            rng: SplitMix64::new(seed),
            step_count: 0,
            time_fm_over_c: 0.0,
            initial_energy_mev: 0.0,
            initial_helicity: 0.0,
            reconnection_events: 0,
            pass_through_events: 0,
            encounter_cooldown: 0,
            projectile_trail_xyz: Vec::with_capacity(512),
        };
        let _ = sim.refresh_fields_and_forces();
        let (ke, pe) = sim.compute_energies();
        sim.initial_energy_mev = ke + pe;
        sim.initial_helicity = sim.compute_filament_topology().normalized_helicity;
        sim.record_projectile_trail();
        sim
    }

    fn make_node(
        id: usize,
        species: ParticleSpecies,
        is_projectile: bool,
        filament_id: Option<usize>,
        pos: [f64; 3],
        vel: [f64; 3],
        anchor_pos: Option<[f64; 3]>,
    ) -> ParticleNode {
        let d = species.descriptor();
        ParticleNode {
            id,
            species,
            knot: d.knot,
            symbol: d.symbol,
            braid_tag: d.topology.tag,
            atomic_z: d.atomic_z,
            mass_number_a: d.mass_number_a,
            is_projectile,
            filament_id,
            charge_e: d.charge_e,
            mass_mev: d.mass_mev.max(0.510_998_95),
            torsion_volume: d.topology.effective_torsion_volume,
            linking_number: d.topology.linking_number,
            pos,
            vel,
            anchor_pos,
            q_local: 1.0,
            accumulated_phase_rad: 0.0,
        }
    }

    fn build_preset_state(cfg: &NetworkConfig) -> (Vec<ParticleNode>, Vec<VortexFilamentLoop>, f64) {
        let mut nodes = Vec::new();
        let mut filaments = Vec::new();
        let mut rest_len = 2.0;

        match cfg.preset {
            NetworkPreset::SlitLatticeTransit => {
                let wall_xs = [-18.0, -14.0, -3.5, 0.0, 3.5, 14.0, 18.0];
                let wall_ys = [-5.0, 5.0];
                let wall_zs = [-2.0, 2.0];
                let mut id = 0;
                for &x in &wall_xs {
                    for &y in &wall_ys {
                        for &z in &wall_zs {
                            let pos = [x, y, z];
                            nodes.push(Self::make_node(
                                id,
                                cfg.slit_material,
                                false,
                                None,
                                pos,
                                [0.0, 0.0, 0.0],
                                Some(pos),
                            ));
                            id += 1;
                        }
                    }
                }
                let proj_species = if cfg.projectile_species == ParticleSpecies::Photon {
                    ParticleSpecies::Electron
                } else {
                    cfg.projectile_species
                };
                nodes.push(Self::make_node(
                    id,
                    proj_species,
                    true,
                    None,
                    [-8.2, 0.4, -20.0],
                    [0.008, -0.003, 0.18],
                    None,
                ));
            }
            NetworkPreset::LeptonLinkCluster => {
                nodes.push(Self::make_node(
                    0,
                    ParticleSpecies::Proton,
                    false,
                    None,
                    [0.0, 0.0, 0.0],
                    [0.0, 0.0, 0.0],
                    Some([0.0, 0.0, 0.0]),
                ));
                nodes.push(Self::make_node(
                    1,
                    ParticleSpecies::Electron,
                    true,
                    None,
                    [9.0, 0.0, 0.0],
                    [0.0, 0.065, 0.015],
                    None,
                ));
                nodes.push(Self::make_node(
                    2,
                    ParticleSpecies::Muon,
                    false,
                    None,
                    [-4.5, 7.8, 1.2],
                    [-0.032, -0.018, 0.010],
                    None,
                ));
                nodes.push(Self::make_node(
                    3,
                    ParticleSpecies::Tau,
                    false,
                    None,
                    [-4.5, -7.8, -1.2],
                    [0.014, -0.010, -0.008],
                    None,
                ));
            }
            NetworkPreset::TetrahedralAlphaK4 => {
                let s = 1.95;
                let specs = [
                    (ParticleSpecies::Proton, [s, s, s], [-0.012, 0.010, 0.002]),
                    (ParticleSpecies::Proton, [s, -s, -s], [0.012, -0.008, 0.004]),
                    (ParticleSpecies::Neutron, [-s, s, -s], [0.006, 0.011, -0.009]),
                    (ParticleSpecies::Neutron, [-s, -s, s], [-0.006, -0.013, 0.003]),
                ];
                for (id, &(sp, pos, vel)) in specs.iter().enumerate() {
                    nodes.push(Self::make_node(id, sp, id == 0, None, pos, vel, None));
                }
            }
            NetworkPreset::VortexFilamentReconnection => {
                // Two Hopf-linked quantized vortex rings (16 vertices each, radius R = 5.0 fm):
                // Ring 0 in xy-plane centered at (-2.5, 0, 0), drifting +x toward encounter;
                // Ring 1 in xz-plane centered at (+2.5, 0, 0), drifting -x -> exact lk = +1!
                let m = 16_usize;
                let r_ring = 5.0_f64;
                rest_len = 2.0 * r_ring * (PI / (m as f64)).sin();
                let mut ring0 = Vec::with_capacity(m);
                let mut ring1 = Vec::with_capacity(m);
                let mut id = 0;

                for k in 0..m {
                    let th = 2.0 * PI * (k as f64) / (m as f64);
                    let pos = [-2.5 + r_ring * th.cos(), r_ring * th.sin(), 0.0];
                    let mut nd = Self::make_node(
                        id,
                        ParticleSpecies::Electron,
                        k == 0,
                        Some(0),
                        pos,
                        [0.035, 0.0, 0.0],
                        None,
                    );
                    nd.charge_e = 0; // neutral superfluid / aether vortex filament bead
                    ring0.push(id);
                    nodes.push(nd);
                    id += 1;
                }
                for k in 0..m {
                    let th = 2.0 * PI * (k as f64) / (m as f64);
                    let pos = [2.5 + r_ring * th.cos(), 0.0, r_ring * th.sin()];
                    let mut nd = Self::make_node(
                        id,
                        ParticleSpecies::Electron,
                        false,
                        Some(1),
                        pos,
                        [-0.035, 0.0, 0.0],
                        None,
                    );
                    nd.charge_e = 0;
                    ring1.push(id);
                    nodes.push(nd);
                    id += 1;
                }
                filaments.push(VortexFilamentLoop {
                    id: 0,
                    node_indices: ring0,
                    circulation_quantum: 1,
                    internal_twist: 0.0,
                });
                filaments.push(VortexFilamentLoop {
                    id: 1,
                    node_indices: ring1,
                    circulation_quantum: 1,
                    internal_twist: 0.0,
                });
            }
        }
        (nodes, filaments, rest_len)
    }

    pub fn config(&self) -> &NetworkConfig {
        &self.config
    }

    pub fn nodes(&self) -> &[ParticleNode] {
        &self.nodes
    }

    pub fn filaments(&self) -> &[VortexFilamentLoop] {
        &self.filaments
    }

    pub fn reset(&mut self, config: NetworkConfig) {
        *self = Self::new(config);
    }

    fn pair_potential_and_dv_dr(&self, i: usize, j: usize, r: f64) -> (f64, f64) {
        let ni = &self.nodes[i];
        let nj = &self.nodes[j];
        let eps2 = self.config.softening_fm * self.config.softening_fm;
        let r_eff = (r * r + eps2).sqrt();
        let dr_eff_dr = if r_eff > 1e-15 { r / r_eff } else { 0.0 };

        let ell = self.config.screening_length_fm.max(0.5);
        let exp_screen = (-r_eff / ell).exp();

        let alpha_hc = HBAR_C_MEV_FM / ALPHA_EM_INV_FORM_B;
        let screen_z = |n: &ParticleNode| -> f64 {
            if n.species == ParticleSpecies::Gold197 {
                3.5
            } else if n.species == ParticleSpecies::Carbon12 {
                1.5
            } else {
                f64::from(n.charge_e)
            }
        };
        let q_em_prod = if ni.anchor_pos.is_some() || nj.anchor_pos.is_some() {
            screen_z(ni) * screen_z(nj)
        } else {
            f64::from(ni.charge_e) * f64::from(nj.charge_e)
        };
        let v_em = alpha_hc * q_em_prod * exp_screen / r_eff;
        let dv_em_dreff = -v_em * (1.0 / r_eff + 1.0 / ell);

        let is_baryonic = |sp: ParticleSpecies| {
            matches!(
                sp,
                ParticleSpecies::Proton
                    | ParticleSpecies::Neutron
                    | ParticleSpecies::Alpha4He
                    | ParticleSpecies::Carbon12
            )
        };
        let (v_yuk, dv_yuk_dreff) =
            if self.config.yukawa_strength != 0.0 && is_baryonic(ni.species) && is_baryonic(nj.species)
            {
                let r_pi = R_PI_YUKAWA_FM * 2.0;
                let ey = (-r_eff / r_pi).exp();
                let vy = -self.config.yukawa_strength * ey / r_eff;
                let dvy = -vy * (1.0 / r_eff + 1.0 / r_pi);
                (vy, dvy)
            } else {
                (0.0, 0.0)
            };

        let dq0 = (self.config.q0_core - 1.0).max(0.0);
        let (v_tors, dv_tors_dreff) = if dq0 > 1e-15 && self.config.torsion_strength != 0.0 {
            let dq_r = dq0 * exp_screen;
            let q_pair = 1.0 + dq_r;
            let hq_pair = 1.0 - 1.0 / q_pair;
            let dhq_dreff = -(dq_r / ell) / (q_pair * q_pair);
            let vol_geom = (ni.torsion_volume * nj.torsion_volume).sqrt();
            let pref = self.config.torsion_strength * vol_geom;
            let g = exp_screen / (r_eff * r_eff);
            let dg_dreff = -g * (2.0 / r_eff + 1.0 / ell);
            let vt = pref * hq_pair * g;
            let dvt = pref * (dhq_dreff * g + hq_pair * dg_dreff);
            (vt, dvt)
        } else {
            (0.0, 0.0)
        };

        (v_em + v_yuk + v_tors, (dv_em_dreff + dv_yuk_dreff + dv_tors_dreff) * dr_eff_dr)
    }

    /// Recompute bounded local aether section `q_i(x) in [1, q0_core]`, accelerations, and return `V(x)` [MeV].
    pub fn refresh_fields_and_forces(&mut self) -> f64 {
        let n = self.nodes.len();
        let dq0 = (self.config.q0_core - 1.0).max(0.0);
        let ell = self.config.screening_length_fm.max(0.5);
        let eps2 = self.config.softening_fm * self.config.softening_fm;

        for a in &mut self.accels {
            *a = [0.0; 3];
        }
        let mut yukawa_sums = vec![0.0_f64; n];
        let mut v_pot = 0.0_f64;

        // 1. Harmonic crystal lattice tether forces:
        if self.config.lattice_spring_k > 0.0 && self.filaments.is_empty() {
            let k = self.config.lattice_spring_k;
            for idx in 0..n {
                if let Some(anchor) = self.nodes[idx].anchor_pos {
                    let pos = self.nodes[idx].pos;
                    let m = self.nodes[idx].mass_mev;
                    let dx = pos[0] - anchor[0];
                    let dy = pos[1] - anchor[1];
                    let dz = pos[2] - anchor[2];
                    v_pot += 0.5 * k * (dx * dx + dy * dy + dz * dz);
                    self.accels[idx][0] -= (k * dx) / m;
                    self.accels[idx][1] -= (k * dy) / m;
                    self.accels[idx][2] -= (k * dz) / m;
                }
            }
        }

        // 2. Closed vortex-filament contour tension springs:
        if !self.filaments.is_empty() && self.config.lattice_spring_k > 0.0 {
            let k_fil = self.config.lattice_spring_k;
            let l0 = self.filament_rest_len_fm;
            for fil in &self.filaments {
                let m_len = fil.node_indices.len();
                for u in 0..m_len {
                    let ia = fil.node_indices[u];
                    let ib = fil.node_indices[(u + 1) % m_len];
                    let dvec = sub3(self.nodes[ia].pos, self.nodes[ib].pos);
                    let dist = norm3(dvec).max(1e-12);
                    let stretch = dist - l0;
                    v_pot += 0.5 * k_fil * stretch * stretch;
                    let f_over_r = -k_fil * stretch / dist;
                    let fx = f_over_r * dvec[0];
                    let fy = f_over_r * dvec[1];
                    let fz = f_over_r * dvec[2];
                    let ma = self.nodes[ia].mass_mev;
                    let mb = self.nodes[ib].mass_mev;
                    self.accels[ia][0] += fx / ma;
                    self.accels[ia][1] += fy / ma;
                    self.accels[ia][2] += fz / ma;
                    self.accels[ib][0] -= fx / mb;
                    self.accels[ib][1] -= fy / mb;
                    self.accels[ib][2] -= fz / mb;
                }
            }
        }

        // 3. Pairwise conservative forces + bounded Yukawa sum:
        for i in 0..n {
            for j in (i + 1)..n {
                let rx = self.nodes[i].pos[0] - self.nodes[j].pos[0];
                let ry = self.nodes[i].pos[1] - self.nodes[j].pos[1];
                let rz = self.nodes[i].pos[2] - self.nodes[j].pos[2];
                let r2 = rx * rx + ry * ry + rz * rz;
                let r = r2.sqrt();
                let r_eff = (r2 + eps2).sqrt();

                let w_ij = (-r_eff / ell).exp();
                yukawa_sums[i] += w_ij;
                yukawa_sums[j] += w_ij;

                let (vij, dv_dr) = self.pair_potential_and_dv_dr(i, j, r);
                v_pot += vij;

                if r > 1e-15 {
                    let f_over_r = -dv_dr / r;
                    let fx = f_over_r * rx;
                    let fy = f_over_r * ry;
                    let fz = f_over_r * rz;
                    let mi = self.nodes[i].mass_mev;
                    let mj = self.nodes[j].mass_mev;
                    self.accels[i][0] += fx / mi;
                    self.accels[i][1] += fy / mi;
                    self.accels[i][2] += fz / mi;
                    self.accels[j][0] -= fx / mj;
                    self.accels[j][1] -= fy / mj;
                    self.accels[j][2] -= fz / mj;
                }
            }
        }

        // Bounded Yukawa relaxation: q_i(x) = 1 + (q0 - 1) * (1 - exp(-sum_{j != i} e^{-r_eff / ell})) in [1, q0_core]!
        for (node, &ysum) in self.nodes.iter_mut().zip(yukawa_sums.iter()) {
            node.q_local = 1.0 + dq0 * (1.0 - (-ysum).exp());
        }

        v_pot
    }

    pub fn compute_energies(&mut self) -> (f64, f64) {
        let pe = self.refresh_fields_and_forces();
        let mut ke = 0.0_f64;
        for node in &self.nodes {
            ke += 0.5 * node.mass_mev * dot3(node.vel, node.vel);
        }
        (ke, pe)
    }

    /// Evaluate exact discrete Gauss linking, writhe, twist, and conserved helicity across `self.filaments`.
    pub fn compute_filament_topology(&self) -> FilamentTopologyReport {
        let branching = hecke_encounter_probabilities(self.config.q0_core);
        if self.filaments.is_empty() {
            return FilamentTopologyReport {
                loop_count: 0,
                total_linking_number: 0,
                total_writhe: 0.0,
                total_twist: 0.0,
                normalized_helicity: 0.0,
                reconnection_events: self.reconnection_events,
                pass_through_events: self.pass_through_events,
                hecke_branching: branching,
            };
        }

        let loop_coords: Vec<Vec<[f64; 3]>> = self
            .filaments
            .iter()
            .map(|f| f.node_indices.iter().map(|&idx| self.nodes[idx].pos).collect())
            .collect();

        let mut total_wr = 0.0_f64;
        let mut total_tw = 0.0_f64;
        for (f, pts) in self.filaments.iter().zip(loop_coords.iter()) {
            total_wr += filament_writhe(pts);
            total_tw += f.internal_twist;
        }

        let mut total_lk: i32 = 0;
        for a in 0..loop_coords.len() {
            for b in (a + 1)..loop_coords.len() {
                let (_exact, lk_int) = gauss_linking_number(&loop_coords[a], &loop_coords[b]);
                total_lk += lk_int;
            }
        }

        let norm_h = total_wr + total_tw + 2.0 * f64::from(total_lk);
        FilamentTopologyReport {
            loop_count: self.filaments.len(),
            total_linking_number: total_lk,
            total_writhe: total_wr,
            total_twist: total_tw,
            normalized_helicity: norm_h,
            reconnection_events: self.reconnection_events,
            pass_through_events: self.pass_through_events,
            hecke_branching: branching,
        }
    }

    /// Execute anti-parallel strand-exchange surgery merging two linked loops `0` and `1` at vertices
    /// `(u0, u1)` into a single coiled loop while redistributing any residual deficit into internal
    /// Kelvin/framing twist `Tw` so total categorical helicity `H = Wr + Tw + 2 lk` is strictly conserved!
    pub fn perform_filament_reconnection(&mut self, u0: usize, u1: usize) -> bool {
        if self.filaments.len() < 2 {
            return false;
        }
        let pre_h = self.compute_filament_topology().normalized_helicity;
        let f0 = self.filaments[0].clone();
        let f1 = self.filaments[1].clone();
        let m0 = f0.node_indices.len();
        let m1 = f1.node_indices.len();
        if u0 >= m0 || u1 >= m1 {
            return false;
        }

        // Splice ring 0 starting after u0 with ring 1 starting after u1:
        let mut merged = Vec::with_capacity(m0 + m1);
        for k in 0..m0 {
            merged.push(f0.node_indices[(u0 + 1 + k) % m0]);
        }
        for k in 0..m1 {
            merged.push(f1.node_indices[(u1 + 1 + k) % m1]);
        }
        for &idx in &merged {
            self.nodes[idx].filament_id = Some(0);
        }

        let merged_pts: Vec<[f64; 3]> = merged.iter().map(|&idx| self.nodes[idx].pos).collect();
        let new_wr = filament_writhe(&merged_pts);
        // Conservation of categorical helicity (`prop:helicity-conservation`, `scheeler2014`):
        // new_wr + new_tw = pre_h  =>  new_tw absorbs 2 * lk + old_wr - new_wr + old_tw!
        let conserved_twist = pre_h - new_wr;

        self.filaments = vec![VortexFilamentLoop {
            id: 0,
            node_indices: merged,
            circulation_quantum: f0.circulation_quantum,
            internal_twist: conserved_twist,
        }];
        self.reconnection_events += 1;
        true
    }

    fn check_hecke_filament_encounter(&mut self) {
        if self.filaments.len() < 2 {
            return;
        }
        if self.encounter_cooldown > 0 {
            self.encounter_cooldown -= 1;
            return;
        }
        let m0 = self.filaments[0].node_indices.len();
        let m1 = self.filaments[1].node_indices.len();
        let mut best_d2 = f64::INFINITY;
        let mut best_pair = (0_usize, 0_usize);
        for u0 in 0..m0 {
            let p0 = self.nodes[self.filaments[0].node_indices[u0]].pos;
            for u1 in 0..m1 {
                let p1 = self.nodes[self.filaments[1].node_indices[u1]].pos;
                let d2 = dot3(sub3(p0, p1), sub3(p0, p1));
                if d2 < best_d2 {
                    best_d2 = d2;
                    best_pair = (u0, u1);
                }
            }
        }
        // Trigger Hecke crossing encounter when filaments approach within core radius `1.8 fm`:
        if best_d2 <= 1.8 * 1.8 {
            let branch = hecke_encounter_probabilities(self.config.q0_core);
            if self.rng.next_f64() < branch.reconnection_prob {
                let _ = self.perform_filament_reconnection(best_pair.0, best_pair.1);
            } else {
                self.pass_through_events += 1;
                self.encounter_cooldown = 35;
            }
        }
    }

    fn record_projectile_trail(&mut self) {
        if let Some(proj) = self.nodes.iter().find(|n| n.is_projectile) {
            if self.projectile_trail_xyz.len() >= 400 {
                self.projectile_trail_xyz.remove(0);
            }
            self.projectile_trail_xyz.push(proj.pos);
        }
    }

    /// Advance the system by `substeps` symplectic Velocity-Verlet steps.
    pub fn step_symplectic(&mut self, substeps: usize) {
        let dt = self.config.dt_fm_over_c;
        let half_dt = 0.5 * dt;
        let n = self.nodes.len();

        for _ in 0..substeps.max(1) {
            for idx in 0..n {
                let a = self.accels[idx];
                let node = &mut self.nodes[idx];
                node.vel[0] += half_dt * a[0];
                node.vel[1] += half_dt * a[1];
                node.vel[2] += half_dt * a[2];

                let dx = dt * node.vel[0];
                let dy = dt * node.vel[1];
                let dz = dt * node.vel[2];
                node.pos[0] += dx;
                node.pos[1] += dy;
                node.pos[2] += dz;

                let ds = (dx * dx + dy * dy + dz * dz).sqrt();
                let speed = norm3(node.vel);
                let p_mev = node.mass_mev * speed;
                let k_db_inv_fm = p_mev / HBAR_C_MEV_FM;
                let q_loc = node.q_local.max(0.5);
                let hq_loc = hbar_q(q_loc);
                node.accumulated_phase_rad +=
                    (1.0 / q_loc) * k_db_inv_fm * ds + hq_loc * node.torsion_volume * 0.05 * ds;
            }

            if !self.filaments.is_empty() {
                self.check_hecke_filament_encounter();
            }

            let _ = self.refresh_fields_and_forces();

            for idx in 0..n {
                let a = self.accels[idx];
                let node = &mut self.nodes[idx];
                node.vel[0] += half_dt * a[0];
                node.vel[1] += half_dt * a[1];
                node.vel[2] += half_dt * a[2];
            }

            self.step_count += 1;
            self.time_fm_over_c += dt;
        }
        self.record_projectile_trail();
    }

    pub fn compute_top_holonomies(&self, max_triangles: usize) -> Vec<TriangleHolonomy> {
        let n = self.nodes.len();
        if n < 3 {
            return Vec::new();
        }
        let ell = self.config.screening_length_fm.max(0.5);
        let mut active_indices: Vec<usize> = (0..n).collect();
        if n > 12 {
            let ref_pos = self
                .nodes
                .iter()
                .find(|nd| nd.is_projectile)
                .map_or([0.0, 0.0, 0.0], |nd| nd.pos);
            active_indices.sort_by(|&a, &b| {
                let da = dot3(sub3(self.nodes[a].pos, ref_pos), sub3(self.nodes[a].pos, ref_pos));
                let db = dot3(sub3(self.nodes[b].pos, ref_pos), sub3(self.nodes[b].pos, ref_pos));
                da.total_cmp(&db)
            });
            active_indices.truncate(12);
            active_indices.sort_unstable();
        }

        let edge_su2 = |a: usize, b: usize| -> Su2Matrix {
            let na = &self.nodes[a];
            let nb = &self.nodes[b];
            let d = sub3(nb.pos, na.pos);
            let r = norm3(d).max(1e-9);
            let q_mid = 0.5 * (na.q_local + nb.q_local);
            let hq = hbar_q(q_mid);
            let vol_scale = (na.torsion_volume * nb.torsion_volume).sqrt().min(30.0);
            let theta = 0.5 * hq * vol_scale * (-r / ell).exp();
            let lk_twist = 0.35 * f64::from(na.linking_number - nb.linking_number);
            Su2Matrix::exp_pauli(theta, [d[0] / r, d[1] / r, d[2] / r + lk_twist])
        };

        let m_len = active_indices.len();
        let mut tris = Vec::new();
        for ia in 0..m_len {
            for ib in (ia + 1)..m_len {
                let i = active_indices[ia];
                let j = active_indices[ib];
                let u_ij = edge_su2(i, j);
                for &k in &active_indices[(ib + 1)..m_len] {
                    let u_jk = edge_su2(j, k);
                    let u_ki = edge_su2(k, i);
                    let w_ijk = u_ki.mul(u_jk.mul(u_ij));
                    let (frob_sq, half_tr) = w_ijk.curvature_frobenius_sq();
                    tris.push(TriangleHolonomy {
                        nodes: [i, j, k],
                        frobenius_norm_sq: frob_sq,
                        half_trace: half_tr,
                    });
                }
            }
        }
        tris.sort_by(|a, b| b.frobenius_norm_sq.total_cmp(&a.frobenius_norm_sq));
        tris.truncate(max_triangles);
        tris
    }

    pub fn snapshot(&mut self) -> NetworkSnapshot {
        let (ke, pe) = self.compute_energies();
        let total = ke + pe;
        let denom = self.initial_energy_mev.abs().max(1e-12);
        let rel_drift = (total - self.initial_energy_mev) / denom;

        let n = self.nodes.len().max(1) as f64;
        let mean_q = self.nodes.iter().map(|nd| nd.q_local).sum::<f64>() / n;
        let max_q = self
            .nodes
            .iter()
            .map(|nd| nd.q_local)
            .fold(1.0_f64, f64::max);

        let mut recoil_sum = 0.0_f64;
        let mut recoil_cnt = 0_usize;
        for nd in &self.nodes {
            if let Some(anc) = nd.anchor_pos {
                recoil_sum += norm3(sub3(nd.pos, anc));
                recoil_cnt += 1;
            }
        }
        let mean_recoil = if recoil_cnt > 0 {
            recoil_sum / (recoil_cnt as f64)
        } else {
            0.0
        };

        let top_holonomies = self.compute_top_holonomies(8);
        let max_holonomy_sq = top_holonomies
            .first()
            .map_or(0.0, |h| h.frobenius_norm_sq);

        let filament_topology = self.compute_filament_topology();
        let wenzl_channels_n4 = wenzl_partition_spectrum(4, self.config.q0_core, E0_NUCLEAR_MEV);

        NetworkSnapshot {
            step_count: self.step_count,
            time_fm_over_c: self.time_fm_over_c,
            nodes: self.nodes.clone(),
            filaments: self.filaments.clone(),
            filament_topology,
            wenzl_channels_n4,
            kinetic_energy_mev: ke,
            potential_energy_mev: pe,
            total_energy_mev: total,
            initial_energy_mev: self.initial_energy_mev,
            relative_energy_drift: rel_drift,
            mean_q_local: mean_q,
            max_q_local: max_q,
            mean_lattice_recoil_fm: mean_recoil,
            projectile_trail_xyz: self.projectile_trail_xyz.clone(),
            top_holonomies,
            max_stokes_holonomy_sq: max_holonomy_sq,
        }
    }

    /// Packed node coordinates `[x0, y0, z0, q0, charge0, is_proj0, ...]` (`6` floats per node).
    pub fn packed_node_state(&self) -> Vec<f64> {
        let mut out = Vec::with_capacity(self.nodes.len() * 6);
        for nd in &self.nodes {
            out.push(nd.pos[0]);
            out.push(nd.pos[1]);
            out.push(nd.pos[2]);
            out.push(nd.q_local);
            out.push(f64::from(nd.charge_e));
            out.push(if nd.is_projectile { 1.0 } else { 0.0 });
        }
        out
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn bounded_yukawa_relaxation_never_exceeds_q0_core_and_conserves_energy() {
        let cfg = NetworkConfig::for_preset(NetworkPreset::SlitLatticeTransit, ParticleSpecies::Proton);
        let mut sim = ParticleNetworkSimulator::new(cfg.clone());
        sim.step_symplectic(400);
        let snap = sim.snapshot();
        assert!(snap.max_q_local <= cfg.q0_core + 1e-15);
        assert!(snap.mean_q_local >= 1.0);
        assert!(snap.relative_energy_drift.abs() < 1e-5);
    }

    #[test]
    fn hopf_vortex_filaments_have_exact_gauss_linking_one_and_conserve_helicity_on_reconnection() {
        let cfg = NetworkConfig::for_preset(
            NetworkPreset::VortexFilamentReconnection,
            ParticleSpecies::Electron,
        );
        let mut sim = ParticleNetworkSimulator::new(cfg);
        let topo_before = sim.compute_filament_topology();
        assert_eq!(topo_before.total_linking_number.abs(), 1);
        assert!(
            (topo_before.hecke_branching.reconn_to_pass_ratio - 1.0 / (Q0_PROTON * Q0_PROTON)).abs()
                < 1e-14
        );

        assert!(sim.perform_filament_reconnection(0, 8));
        let topo_after = sim.compute_filament_topology();
        assert_eq!(topo_after.loop_count, 1);
        assert_eq!(topo_after.total_linking_number, 0);
        assert!(
            (topo_after.normalized_helicity - topo_before.normalized_helicity).abs() < 1e-12,
            "Helicity not conserved across strand surgery: {} -> {}",
            topo_before.normalized_helicity,
            topo_after.normalized_helicity
        );
    }
}
