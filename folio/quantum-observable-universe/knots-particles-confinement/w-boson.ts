import { definition } from "../../schema/builders";

export default definition({
  label: "def:w-boson",
  title: "W boson",
  tags: ["w-boson", "boson", "torus-link", "braid-word"],
  defines: ["w-boson"],
  lean: { ref: "qou:QOU.StandardModel.Particles.wBosonWord", validation: "not_checked" },
  uses: ["def:antiparticle", "ident:electroweak-higgs-torus-link-triplet"],
});
