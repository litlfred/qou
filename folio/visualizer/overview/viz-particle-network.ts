import { definition } from "../../schema/builders";

/**
 * Evolving Particle, Vortex-Filament & Huygens Tautochrone Network Visualizer —
 * typed state schema for the symplectic Rust/WASM N-body and topological surgery engine.
 */
export default definition({
  label: "def:viz-particle-network",
  title: "Evolving particle & vortex network viewport (Rust/WASM)",
  tags: ["visualizer", "particle-network", "vortex-reconnection", "huygens", "wasm"],
  lean: {
    ref: "qou:QOU.Observations.ParticleNetworkVisualizerState",
    validation: "not_checked",
  },
  cites: ["enciso2017", "scheeler2014"],
  uses: [],
});
