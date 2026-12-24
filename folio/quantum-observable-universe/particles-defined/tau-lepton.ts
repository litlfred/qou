import { definition } from "../../schema/builders";

export default definition({
  label: "def:tau-lepton",
  title: "Tau lepton",
  tags: ["tau", "lepton", "torus-link", "braid-word"],
  defines: ["tau-lepton"],
  lean: { ref: "qou:QOU.StandardModel.Particles.tauWord", validation: "not_checked" },
  uses: ["def:muon"],
});
