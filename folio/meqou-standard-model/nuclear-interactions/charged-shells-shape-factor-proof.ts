import { proof } from "../../schema/builders";

export default proof({
  label: "prf:charged-shells-shape-factor",
  of: "prop:charged-shells-shape-factor",
  title: "Proof: The shape factor of concentric charged shells does not change under dilations",
  uses: ["prop:charged-shells-shape-factor"],
  lean: { ref: "qou:QOU.Nuclear.CoulombShell.shapeFactorSq_dilate" },
});
