import { definition } from "../../schema/builders";

/**
 * Controlled QOU Double-Slit Visualizer — typed state schema for the Rust/WASM
 * interferometry and single-particle buildup engine (`crates/qou-visualizer-core`).
 */
export default definition({
  label: "def:viz-double-slit",
  title: "Double-slit interferometry viewport (Rust/WASM)",
  tags: ["visualizer", "double-slit", "q-deformation", "huygens", "wasm"],
  lean: {
    ref: "qou:QOU.Observations.DoubleSlitVisualizerState",
    validation: "not_checked",
  },
  cites: ["bach2013", "feynman1965"],
  uses: [],
});
