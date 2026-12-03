import { definition } from "../../schema/builders";

export default definition({
  label: "def:muon",
  title: "Muon",
  tags: ["muon", "lepton", "torus-link", "braid-word"],
  defines: ["muon"],
  lean: { ref: "qou:QOU.StandardModel.Particles.muonWord", validation: "not_checked" },
  uses: ["def:electron-knot"],
});
