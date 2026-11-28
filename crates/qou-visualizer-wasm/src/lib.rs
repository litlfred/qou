#![forbid(unsafe_code)]
//! `qou-visualizer-wasm` — Thin `wasm-bindgen` browser facade over `qou-visualizer-core`.
//!
//! Exposes stateful engines (`DoubleSlitEngine`, `ParticleNetworkEngine`, `HuygensTautochroneEngine`)
//! returning `Vec<f64>` / `Vec<u32>` typed arrays (`Float64Array` / `Uint32Array` in JS) for
//! 60 fps HTML5 Canvas / WebGL rendering alongside structured JSON metadata.

use qou_visualizer_core::{
    constants::{
        q_int_rational, wenzl_partition_spectrum, ParticleSpecies, QouConstantsSummary, SplitMix64,
        E0_NUCLEAR_MEV,
    },
    double_slit::{
        fill_huygens_wavelet_radii_m, fill_julia_inverse_orbit, DoubleSlitConfig, DoubleSlitMode,
        DoubleSlitSimulator, WallDecayChannel, BACH_FIG3E_150_BINS,
    },
    integrators::HuygensTautochroneRace,
    network::{NetworkConfig, NetworkPreset, ParticleNetworkSimulator},
    presets::huygens_tautochrone_race,
};
use wasm_bindgen::prelude::*;

#[wasm_bindgen]
pub fn qou_visualizer_version() -> String {
    env!("CARGO_PKG_VERSION").to_string()
}

#[wasm_bindgen]
pub fn qou_viz_constants_json() -> String {
    serde_json::to_string(&QouConstantsSummary::default())
        .expect("infallible serialization of QouConstantsSummary")
}

#[wasm_bindgen]
pub fn qou_viz_species_catalog_json() -> String {
    let catalog: Vec<_> = ParticleSpecies::all()
        .iter()
        .map(|s| s.descriptor())
        .collect();
    serde_json::to_string(&catalog).expect("infallible serialization of species catalog")
}

#[wasm_bindgen]
pub fn qou_viz_quantum_integer(n: i32, q_num: i64, q_den: i64) -> String {
    q_int_rational(n, q_num, q_den).unwrap_or_else(|e| format!("ERR: {e}"))
}

#[wasm_bindgen]
pub fn qou_viz_wenzl_spectrum_json(n: usize, q: f64) -> String {
    serde_json::to_string(&wenzl_partition_spectrum(n, q, E0_NUCLEAR_MEV))
        .expect("infallible Wenzl spectrum JSON")
}

#[wasm_bindgen]
pub fn qou_viz_bach_fig3e_phys_bins() -> Vec<f64> {
    let mut out = Vec::with_capacity(BACH_FIG3E_150_BINS.len() * 2);
    for &(ang_sim, inten) in &BACH_FIG3E_150_BINS {
        out.push(ang_sim / 5.0);
        out.push(inten);
    }
    out
}

#[wasm_bindgen]
pub fn qou_viz_julia_inverse_orbit(q: f64, point_count: usize, seed: u64) -> Vec<f64> {
    let n = point_count.clamp(16, 8192);
    let mut out = vec![0.0_f64; 2 * n];
    let mut rng = SplitMix64::new(seed);
    let _ = fill_julia_inverse_orbit(q, &mut rng, &mut out);
    out
}

#[wasm_bindgen]
pub fn qou_viz_huygens_wavelets_m(
    wavelength_m: f64,
    q_eff: f64,
    phase_offset_rad: f64,
    max_radius_m: f64,
    max_crests: usize,
) -> Vec<f64> {
    let mut buf = vec![0.0_f64; max_crests.clamp(1, 512)];
    let written =
        fill_huygens_wavelet_radii_m(wavelength_m, q_eff, phase_offset_rad, max_radius_m, &mut buf);
    buf.truncate(written);
    buf
}

/// Stateful WebAssembly Double-Slit Interferometry & Monte-Carlo Buildup Engine.
#[wasm_bindgen]
pub struct DoubleSlitEngine {
    inner: DoubleSlitSimulator,
}

#[wasm_bindgen]
impl DoubleSlitEngine {
    #[wasm_bindgen(constructor)]
    pub fn new(seed: u64) -> Self {
        Self {
            inner: DoubleSlitSimulator::new(DoubleSlitConfig::default(), seed),
        }
    }

    #[allow(clippy::too_many_arguments)]
    pub fn configure(
        &mut self,
        mode_slug: &str,
        species_slug: &str,
        kinetic_energy_ev: f64,
        slit_width_nm: f64,
        slit_separation_nm: f64,
        mask_u: f64,
        exploratory_q: f64,
        wall_channel_slug: &str,
        reeb_coupling: f64,
        detector_decoherence: f64,
        theta_max_mrad: f64,
        grid_points: usize,
        reset_hits: bool,
    ) {
        let mode = match mode_slug {
            "uniform" | "massive_uniform_aether" => DoubleSlitMode::MassiveUniformAether,
            "jackson" | "massive_jackson_q_bessel" => DoubleSlitMode::MassiveJacksonQBessel,
            "photon" | "photonic_julia" => DoubleSlitMode::PhotonicJulia,
            _ => DoubleSlitMode::MassiveLocalVacuum,
        };
        let species = ParticleSpecies::from_slug(species_slug).unwrap_or(ParticleSpecies::Electron);
        let wall_channel = match wall_channel_slug {
            "pion" | "pion_yukawa_saturating" => WallDecayChannel::PionYukawaSaturating,
            "em" | "electron_compton_em_vertex" => WallDecayChannel::ElectronComptonEmVertex,
            _ => WallDecayChannel::ElectronComptonSaturating,
        };
        let mut cfg = self.inner.config().clone();
        cfg.mode = mode;
        cfg.species = species;
        cfg.kinetic_energy_ev = kinetic_energy_ev;
        cfg.slit_width_nm = slit_width_nm;
        cfg.slit_separation_nm = slit_separation_nm;
        cfg.mask_u = mask_u;
        cfg.exploratory_q = exploratory_q;
        cfg.wall_channel = wall_channel;
        cfg.reeb_coupling = reeb_coupling;
        cfg.detector_decoherence = detector_decoherence;
        cfg.theta_max_mrad = theta_max_mrad;
        cfg.grid_points = grid_points.max(65);
        self.inner.update_config(cfg, reset_hits);
    }

    pub fn configure_photonic_hecke(
        &mut self,
        phi0: f64,
        phi1: f64,
        psi0: f64,
        psi1: f64,
        polarization_rad: f64,
        reset_hits: bool,
    ) {
        let mut cfg = self.inner.config().clone();
        cfg.phi0 = phi0;
        cfg.phi1 = phi1;
        cfg.psi0 = psi0;
        cfg.psi1 = psi1;
        cfg.polarization_rad = polarization_rad;
        self.inner.update_config(cfg, reset_hits);
    }

    pub fn theta_mrad(&self) -> Vec<f64> {
        self.inner.snapshot().theta_mrad.clone()
    }

    pub fn intensity_p12(&self) -> Vec<f64> {
        self.inner.snapshot().intensity_p12.clone()
    }

    pub fn intensity_p1(&self) -> Vec<f64> {
        self.inner.snapshot().intensity_p1.clone()
    }

    pub fn intensity_p2(&self) -> Vec<f64> {
        self.inner.snapshot().intensity_p2.clone()
    }

    pub fn intensity_incoherent_sum(&self) -> Vec<f64> {
        self.inner.snapshot().intensity_incoherent_sum.clone()
    }

    pub fn intensity_fraunhofer_ref(&self) -> Vec<f64> {
        self.inner.snapshot().intensity_fraunhofer_ref.clone()
    }

    pub fn envelope(&self) -> Vec<f64> {
        self.inner.snapshot().envelope.clone()
    }

    pub fn sample_detections(&mut self, count: usize) -> Vec<f64> {
        self.inner.sample_detections(count)
    }

    pub fn hits_xy(&self) -> Vec<f64> {
        self.inner.hits_xy().to_vec()
    }

    pub fn reset_buildup(&mut self) {
        self.inner.reset_buildup();
    }

    pub fn histogram(&self) -> Vec<u32> {
        self.inner.histogram().to_vec()
    }

    pub fn total_hits(&self) -> u64 {
        self.inner.total_hits()
    }

    pub fn metrics_json(&self) -> String {
        let s = self.inner.snapshot();
        serde_json::to_string(&serde_json::json!({
            "wavelength_pm": s.wavelength_pm,
            "effective_q": s.effective_q,
            "julia_hausdorff_d_h": s.julia_hausdorff_d_h,
            "julia_cardioid_c": s.julia_cardioid_c,
            "aperture_avg_q_minus_1": s.aperture_avg_q_minus_1,
            "slit1_open_fraction": s.slit1_open_fraction,
            "slit2_open_fraction": s.slit2_open_fraction,
            "coherence_visibility": s.coherence_visibility,
            "fringe_spacing_mrad": s.fringe_spacing_mrad,
            "envelope_halfwidth_mrad": s.envelope_halfwidth_mrad,
            "bach_metrics": s.bach_metrics,
        }))
        .expect("infallible metrics JSON")
    }
}

/// Stateful WebAssembly Symplectic Particle & Vortex-Filament Network Engine.
#[wasm_bindgen]
pub struct ParticleNetworkEngine {
    inner: ParticleNetworkSimulator,
}

#[wasm_bindgen]
impl ParticleNetworkEngine {
    #[wasm_bindgen(constructor)]
    pub fn new(preset_slug: &str, projectile_slug: &str) -> Self {
        let preset =
            NetworkPreset::from_slug(preset_slug).unwrap_or(NetworkPreset::SlitLatticeTransit);
        let proj = ParticleSpecies::from_slug(projectile_slug).unwrap_or(ParticleSpecies::Proton);
        Self {
            inner: ParticleNetworkSimulator::new(NetworkConfig::for_preset(preset, proj)),
        }
    }

    pub fn reset(&mut self, preset_slug: &str, projectile_slug: &str, q0_core: f64) {
        let preset =
            NetworkPreset::from_slug(preset_slug).unwrap_or(NetworkPreset::SlitLatticeTransit);
        let proj = ParticleSpecies::from_slug(projectile_slug).unwrap_or(ParticleSpecies::Proton);
        let mut cfg = NetworkConfig::for_preset(preset, proj);
        cfg.q0_core = q0_core.max(1.0);
        self.inner.reset(cfg);
    }

    pub fn step(&mut self, substeps: usize) {
        self.inner.step_symplectic(substeps);
    }

    pub fn trigger_reconnection(&mut self) -> bool {
        self.inner.perform_filament_reconnection(0, 8)
    }

    pub fn packed_nodes(&self) -> Vec<f64> {
        self.inner.packed_node_state()
    }

    pub fn snapshot_json(&mut self) -> String {
        serde_json::to_string(&self.inner.snapshot()).expect("infallible network snapshot JSON")
    }
}

/// Stateful WebAssembly Huygens Cycloid Tautochrone & Evolute Cheek Engine.
#[wasm_bindgen]
pub struct HuygensTautochroneEngine {
    inner: HuygensTautochroneRace,
}

#[wasm_bindgen]
impl HuygensTautochroneEngine {
    #[wasm_bindgen(constructor)]
    pub fn new(q_modulus: f64) -> Self {
        Self {
            inner: huygens_tautochrone_race(q_modulus),
        }
    }

    pub fn step(&mut self, dt: f64, substeps: usize) {
        self.inner.step(dt, substeps);
    }

    pub fn snapshot_json(&self) -> String {
        serde_json::to_string(&self.inner).expect("infallible Huygens tautochrone JSON")
    }
}

#[cfg(test)]
mod tests {
    use super::*;
    use qou_visualizer_core::double_slit::compute_profile;

    #[test]
    fn wasm_facade_roundtrips_all_engines_cleanly() {
        assert_eq!(qou_visualizer_version(), "0.1.0");
        assert_eq!(qou_viz_quantum_integer(2, 2, 1), "5/2");
        assert_eq!(qou_viz_bach_fig3e_phys_bins().len(), 300);
        assert_eq!(qou_viz_julia_inverse_orbit(1.109_978_58, 64, 7).len(), 128);
        assert!(!qou_viz_huygens_wavelets_m(50e-12, 1.0, 0.0, 500e-12, 32).is_empty());

        let mut ds = DoubleSlitEngine::new(42);
        assert_eq!(ds.intensity_p12().len(), 401);
        let hits = ds.sample_detections(100);
        assert_eq!(hits.len(), 200);

        let mut net = ParticleNetworkEngine::new("vortex_filament_reconnection", "electron");
        net.step(20);
        assert!(net.trigger_reconnection());
        let snap_val: serde_json::Value = serde_json::from_str(&net.snapshot_json()).unwrap();
        assert_eq!(snap_val["filament_topology"]["loop_count"], 1);

        let mut huy = HuygensTautochroneEngine::new(1.0);
        huy.step(1e-3, 1600);
        let h_val: serde_json::Value = serde_json::from_str(&huy.snapshot_json()).unwrap();
        assert!(h_val["beads"][0]["first_vertex_arrival_time"].is_number());
        let _ = compute_profile(&DoubleSlitConfig::default());
    }
}
