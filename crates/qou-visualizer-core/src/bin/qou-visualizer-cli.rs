#![forbid(unsafe_code)]
//! Deterministic JSON CLI (`qou-visualizer-cli`) for cross-checking `qou-visualizer-core`
//! against QOU 80-dps Python witnesses (`qou-4qxj`, `qou-x9tm`, `qou-unqc`) and serving
//! thin Python wrappers in `simulations/q_dynamics_engine.py` and `simulations/q_double_slit.py`.

use std::env;

use qou_visualizer_core::{
    constants::{
        wenzl_partition_spectrum, ParticleSpecies, QouConstantsSummary, SplitMix64, E0_NUCLEAR_MEV,
        Q0_PROTON,
    },
    double_slit::{
        compute_profile, fill_julia_inverse_orbit, julia_hausdorff_dimension, mandelbrot_cardioid_c,
        DoubleSlitConfig,
    },
    network::{NetworkConfig, NetworkPreset, ParticleNetworkSimulator},
    presets::huygens_tautochrone_race,
};
use serde::Serialize;

#[derive(Serialize)]
struct CliSummaryReport {
    constants: QouConstantsSummary,
    bach2013_crosscheck: qou_visualizer_core::BachComparisonMetrics,
    aperture_a50nm_avg_q_minus_1: f64,
    wavelength_600ev_pm: f64,
    julia_d_h_q0: f64,
    slit_transit_energy_drift_400_steps: f64,
    slit_transit_max_q_local: f64,
    slit_transit_max_holonomy_sq: f64,
    slit_transit_mean_recoil_fm: f64,
    huygens_q1_arrival_spread_s: f64,
}

fn main() {
    let args: Vec<String> = env::args().collect();
    let subcmd = args.get(1).map_or("summary", String::as_str);

    match subcmd {
        "constants" => {
            println!(
                "{}",
                serde_json::to_string_pretty(&QouConstantsSummary::default()).unwrap()
            );
        }
        "double-slit" => {
            let mut cfg = DoubleSlitConfig::default();
            if let Some(mask_str) = args.get(2) {
                if let Ok(m) = mask_str.parse::<f64>() {
                    cfg.mask_u = m;
                }
            }
            if let Some(geom_flag) = args.get(3) {
                if geom_flag == "sem" {
                    cfg.slit_width_nm = 62.0;
                    cfg.slit_separation_nm = 272.0;
                }
            }
            let snap = compute_profile(&cfg);
            println!("{}", serde_json::to_string_pretty(&snap).unwrap());
        }
        "julia" => {
            let q = args
                .get(2)
                .and_then(|s| s.parse::<f64>().ok())
                .unwrap_or(Q0_PROTON);
            let (cr, ci) = mandelbrot_cardioid_c(q);
            let d_h = julia_hausdorff_dimension(q);
            let mut rng = SplitMix64::new(20261128);
            let mut pts = vec![0.0_f64; 128];
            let _ = fill_julia_inverse_orbit(q, &mut rng, &mut pts);
            println!(
                "{}",
                serde_json::to_string_pretty(&serde_json::json!({
                    "q": q,
                    "cardioid_c": [cr, ci],
                    "hausdorff_d_h": d_h,
                    "orbit_xy_sample": pts,
                }))
                .unwrap()
            );
        }
        "wenzl" => {
            let n = args
                .get(2)
                .and_then(|s| s.parse::<usize>().ok())
                .unwrap_or(6);
            let rows = wenzl_partition_spectrum(n, Q0_PROTON, E0_NUCLEAR_MEV);
            println!("{}", serde_json::to_string_pretty(&rows).unwrap());
        }
        "huygens" => {
            let q = args
                .get(2)
                .and_then(|s| s.parse::<f64>().ok())
                .unwrap_or(1.0);
            let mut race = huygens_tautochrone_race(q);
            race.step(1e-4, 16_000);
            println!("{}", serde_json::to_string_pretty(&race).unwrap());
        }
        "network" => {
            let preset = args
                .get(2)
                .and_then(|s| NetworkPreset::from_slug(s))
                .unwrap_or(NetworkPreset::SlitLatticeTransit);
            let proj = args
                .get(3)
                .and_then(|s| ParticleSpecies::from_slug(s))
                .unwrap_or(ParticleSpecies::Proton);
            let steps = args
                .get(4)
                .and_then(|s| s.parse::<usize>().ok())
                .unwrap_or(250);
            let slit_mat = args
                .get(5)
                .and_then(|s| ParticleSpecies::from_slug(s))
                .unwrap_or(ParticleSpecies::Carbon12);
            let mut cfg = NetworkConfig::for_preset(preset, proj);
            cfg.slit_material = slit_mat;
            let mut sim = ParticleNetworkSimulator::new(cfg);
            sim.step_symplectic(steps);
            println!("{}", serde_json::to_string_pretty(&sim.snapshot()).unwrap());
        }
        _ => {
            let ds_cfg = DoubleSlitConfig::default();
            let ds_snap = compute_profile(&ds_cfg);
            let net_cfg =
                NetworkConfig::for_preset(NetworkPreset::SlitLatticeTransit, ParticleSpecies::Proton);
            let mut net_sim = ParticleNetworkSimulator::new(net_cfg);
            net_sim.step_symplectic(400);
            let net_snap = net_sim.snapshot();

            let mut race = huygens_tautochrone_race(1.0);
            race.step(1e-4, 16_000);
            let arrivals: Vec<f64> = race
                .beads
                .iter()
                .filter_map(|b| b.first_vertex_arrival_time)
                .collect();
            let spread = arrivals.iter().copied().fold(0.0_f64, f64::max)
                - arrivals.iter().copied().fold(f64::INFINITY, f64::min);

            let report = CliSummaryReport {
                constants: QouConstantsSummary::default(),
                bach2013_crosscheck: ds_snap.bach_metrics,
                aperture_a50nm_avg_q_minus_1: ds_snap.aperture_avg_q_minus_1,
                wavelength_600ev_pm: ds_snap.wavelength_pm,
                julia_d_h_q0: julia_hausdorff_dimension(Q0_PROTON),
                slit_transit_energy_drift_400_steps: net_snap.relative_energy_drift,
                slit_transit_max_q_local: net_snap.max_q_local,
                slit_transit_max_holonomy_sq: net_snap.max_stokes_holonomy_sq,
                slit_transit_mean_recoil_fm: net_snap.mean_lattice_recoil_fm,
                huygens_q1_arrival_spread_s: spread,
            };
            println!("{}", serde_json::to_string_pretty(&report).unwrap());
        }
    }
}
