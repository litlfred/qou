import { simulator } from "../../schema/builders";

/**
 * Interactive Rust/WASM Evolving Particle, Vortex-Filament & Huygens Tautochrone Visualizer.
 */
export default simulator({
  label: "sim:viz-particle-network",
  title: "QOU Evolving Particle & Vortex Network Visualizer (Rust/WASM)",
  html: "simulators/qou_particle_network_visualizer.html",
  uses: ["def:viz-particle-network"],
  cites: ["enciso2017", "scheeler2014"],
  tags: ["visualizer", "particle-network", "vortex-reconnection", "huygens", "simulation"],
  defaultView: {
    name: "slit-transit",
    title: "Deformable ¹²C slit-lattice transit (symplectic)",
    params: {
      preset: "slit_lattice_transit",
      projectile: "proton",
      q: 1.1099785827513808,
    },
  },
  views: [
    {
      name: "vortex-reconnection",
      title: "Hopf vortex-filament Hecke $q^{-2}$ reconnection ($\\mathrm{lk} \\to \\mathrm{Wr}+\\mathrm{Tw}$)",
      params: {
        preset: "vortex_filament_reconnection",
        projectile: "electron",
        q: 1.1099785827513808,
      },
    },
    {
      name: "lepton-ladder",
      title: "2-component lepton link ladder ($2^2_1, 4^2_1, 5^2_1$) + $p$ core",
      params: {
        preset: "lepton_link_cluster",
        projectile: "muon",
        q: 1.1099785827513808,
      },
    },
    {
      name: "huygens-tautochrone",
      title: "Huygens 1673 cycloid tautochrone & evolute cheeks ($q=1$ vs $q_0^{(p)}$)",
      params: {
        preset: "huygens_tautochrone_race",
        projectile: "proton",
        q: 1.0,
      },
    },
  ],
});
