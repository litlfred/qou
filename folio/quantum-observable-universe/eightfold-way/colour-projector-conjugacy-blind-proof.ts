import { proof } from "../../schema/builders";

export default proof({
  label: "prf:colour-projector-conjugacy-blind",
  of: "prop:colour-projector-conjugacy-blind",
  title: "Proof: a trace cannot separate a strand-interface conjugate from the generator",
  lean: {
    ref: "qou:QOU.EightfoldWay.ColourWeightObstructionsThreeGenAndSu3Fibre.trace_invariant_under_unit_conjugation",
  },
  uses: ["prop:colour-projector-conjugacy-blind"],
});
