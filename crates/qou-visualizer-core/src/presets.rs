//! Named Benchmark & Literature Presets (`presets`).

use crate::{
    constants::{ParticleSpecies, Q0_PROTON, VOL_BORROMEAN_B3},
    double_slit::{DoubleSlitConfig, DoubleSlitMode, WallDecayChannel},
    integrators::{HuygensTautochrone, HuygensTautochroneRace},
    network::{NetworkConfig, NetworkPreset},
};

/// Bach, Pope, Liou & Batelaan (2013) `600 eV` single-electron FIB nominal geometry (`50 / 280 nm`).
pub fn bach_2013_fib_600ev() -> DoubleSlitConfig {
    DoubleSlitConfig::default()
}

/// Bach et al. (2013) `600 eV` single-electron SEM-measured geometry (`62 / 272 nm`).
pub fn bach_2013_sem_600ev() -> DoubleSlitConfig {
    DoubleSlitConfig {
        slit_width_nm: 62.0,
        slit_separation_nm: 272.0,
        ..DoubleSlitConfig::default()
    }
}

/// Arndt et al. (1999) macromolecular `C_60` fullerene diffraction (`50 / 100 nm` grating, `lambda ~ 2.5 pm`).
pub fn arndt_1999_c60() -> DoubleSlitConfig {
    DoubleSlitConfig {
        mode: DoubleSlitMode::MassiveLocalVacuum,
        species: ParticleSpecies::FullereneC60,
        kinetic_energy_ev: 0.18,
        wavelength_override_pm: Some(2.5),
        slit_width_nm: 50.0,
        slit_separation_nm: 100.0,
        screen_distance_m: 1.25,
        wall_channel: WallDecayChannel::PionYukawaSaturating,
        theta_max_mrad: 0.10,
        ..DoubleSlitConfig::default()
    }
}

/// Photonic Mode-2 Golden-Julia diffraction at proton-pinned `q_0^{(p)}` (`lambda = 500 nm`).
pub fn photonic_golden_julia() -> DoubleSlitConfig {
    DoubleSlitConfig {
        mode: DoubleSlitMode::PhotonicJulia,
        species: ParticleSpecies::Photon,
        kinetic_energy_ev: 2.479_684, // ~500 nm visible photon
        wavelength_override_pm: Some(500_000.0),
        slit_width_nm: 500.0,
        slit_separation_nm: 2_000.0,
        screen_distance_m: 1.0,
        exploratory_q: Q0_PROTON,
        wall_knot_volume: VOL_BORROMEAN_B3,
        theta_max_mrad: 1_200.0,
        ..DoubleSlitConfig::default()
    }
}

/// Coupled deformable `^12C` double-slit lattice transit with proton projectile.
pub fn slit_lattice_transit() -> NetworkConfig {
    NetworkConfig::for_preset(NetworkPreset::SlitLatticeTransit, ParticleSpecies::Proton)
}

/// `2026-11-28` 2-component lepton link ladder (`2^2_1, 4^2_1, 5^2_1`) + proton `B_3` core.
pub fn lepton_link_cluster() -> NetworkConfig {
    NetworkConfig::for_preset(NetworkPreset::LeptonLinkCluster, ParticleSpecies::Muon)
}

/// `^4He` (`2p + 2n`) tetrahedral `K_4` nuclear cluster.
pub fn tetrahedral_alpha_k4() -> NetworkConfig {
    NetworkConfig::for_preset(NetworkPreset::TetrahedralAlphaK4, ParticleSpecies::Alpha4He)
}

/// Hopf-linked quantized vortex rings undergoing Hecke `q^{-2}` reconnection.
pub fn vortex_filament_reconnection() -> NetworkConfig {
    NetworkConfig::for_preset(
        NetworkPreset::VortexFilamentReconnection,
        ParticleSpecies::Electron,
    )
}

/// Huygens 1673 *Horologium Oscillatorium* 4-bead simultaneous tautochrone race.
pub fn huygens_tautochrone_race(q_modulus: f64) -> HuygensTautochroneRace {
    let curve = HuygensTautochrone {
        radius_r: 1.0,
        gravity_g: 9.806_65,
        q_modulus,
        torsion_anharmonicity: 1.0,
    };
    HuygensTautochroneRace::new(curve, &[0.35, 1.05, 1.85, 2.65])
}
