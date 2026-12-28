import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:particle-word-mirrors",
  title: "Which particle words are conjugate to their mirrors",
  lean: { ref: "qou:QOU.StandardModel.Particles.SectorTwists.particle_mirrors", validation: "not_checked" },
  uses: ["def:antiparticle", "def:particle-conjugacy-class", "def:photon", "def:electron-knot", "def:positron-knot", "def:muon", "def:antimuon", "def:tau-lepton", "def:antitau", "def:neutrino-knot", "def:antineutrino-knot", "def:pion", "def:w-boson", "def:z-boson", "def:higgs-boson", "def:higgs-field", "def:categorical-proton"],
  tags: ["antiparticle", "braid-group", "conjugation", "chirality", "writhe"],
  proofs: ["prf:particle-word-mirrors"],
});
