import { definition } from "../../schema/builders";

export default definition({
  label: "def:w-boson",
  title: "W boson",
  tags: ["w-boson", "boson", "torus-link", "braid-word", "charged-current"],
  defines: ["w-boson"],
  lean: { ref: "qou:QOU.StandardModel.WeakTripletVertex.vertex", validation: "not_checked" },
  uses: ["prop:weak-triplet-vertex", "def:antiparticle", "ident:electroweak-higgs-torus-link-triplet"],
});
