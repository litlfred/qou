import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:particle-word-duals",
  title: "Particle and antiparticle have the same braid class",
  lean: { ref: "qou:QOU.StandardModel.Particles.SectorTwists.particle_duals", validation: "not_checked" },
  uses: ["def:antiparticle", "def:particle-conjugacy-class", "def:photon", "def:electron-knot", "def:muon", "def:tau-lepton", "def:neutrino-knot", "def:pion", "def:w-boson", "def:z-boson", "def:higgs-boson", "def:higgs-field", "def:categorical-proton"],
  tags: ["antiparticle", "braid-group", "conjugation", "duality"],
  proofs: ["prf:particle-word-duals"],
});
