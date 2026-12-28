import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:particle-word-turns",
  title: "The turns of the particle words",
  lean: { ref: "qou:QOU.StandardModel.Particles.SectorTwists.particle_turns", validation: "not_checked" },
  uses: ["def:strand-turn", "def:pion", "def:w-boson", "def:z-boson", "def:higgs-boson", "def:neutrino-knot", "def:muon", "def:tau-lepton", "def:antimuon", "def:antitau", "def:electron-knot", "def:positron-knot"],
  tags: ["braid-group", "full-twist", "w-boson", "z-boson", "muon", "tau", "electron"],
  proofs: ["prf:particle-word-turns"],
});
