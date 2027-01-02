import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:particle-word-vertex-letters",
  title: "The muon and the tau hold one vertex letter, the electron and the pure windings none",
  lean: { ref: "qou:QOU.StandardModel.Particles.SectorTwists.particle_letters", validation: "not_checked" },
  uses: ["def:vertex-letter-count", "def:strand-turn", "prop:particle-word-duals", "def:muon", "def:tau-lepton", "def:antimuon", "def:antitau", "def:electron-knot", "def:positron-knot"],
  tags: ["braid-group", "photon", "vertex", "muon", "tau", "electron", "sl2z"],
  proofs: ["prf:particle-word-vertex-letters"],
});
