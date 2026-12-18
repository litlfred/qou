import { definition } from "../../schema/builders";

export default definition({
  label: "def:z-boson",
  title: "Z boson",
  tags: ["z-boson", "boson", "torus-link", "braid-word"],
  defines: ["z-boson"],
  lean: { ref: "qou:QOU.StandardModel.Particles.zBosonWord", validation: "not_checked" },
  uses: ["ident:electroweak-higgs-torus-link-triplet"],
});
