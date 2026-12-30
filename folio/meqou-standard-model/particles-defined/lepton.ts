import { definition } from "../../schema/builders";

export default definition({
  label: "def:lepton",
  title: "Lepton",
  tags: ["lepton", "braid-word", "generation"],
  defines: ["lepton"],
  lean: { ref: "qou:QOU.StandardModel.Particles.Lepton", validation: "not_checked" },
  uses: ["def:electron-knot", "def:muon", "def:tau-lepton", "def:neutrino-knot", "def:antiparticle"],
});
