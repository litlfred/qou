import { definition } from "../../schema/builders";

export default definition({
  label: "def:higgs-field",
  title: "Higgs field",
  tags: ["higgs", "figure-eight-knot", "amphichiral", "braid-word", "hyperbolic"],
  defines: ["higgs-field"],
  lean: { ref: "qou:QOU.StandardModel.Particles.higgsFieldWord", validation: "not_checked" },
  uses: ["rem:knot-particle-dictionary", "def:higgs-boson"],
});
