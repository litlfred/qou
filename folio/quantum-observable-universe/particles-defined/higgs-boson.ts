import { definition } from "../../schema/builders";

export default definition({
  label: "def:higgs-boson",
  title: "Higgs boson",
  tags: ["higgs", "boson", "torus-link", "braid-word"],
  defines: ["higgs-boson"],
  lean: { ref: "qou:QOU.StandardModel.Particles.higgsBosonWord", validation: "not_checked" },
  uses: ["ident:electroweak-higgs-torus-link-triplet"],
});
