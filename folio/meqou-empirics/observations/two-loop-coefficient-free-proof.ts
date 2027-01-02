import { proof } from "../../schema/builders";

export default proof({
  label: "prf:two-loop-coefficient-free",
  of: "prop:two-loop-coefficient-free",
  title: "Proof that the two-loop coefficient is free",
  uses: ["prop:two-loop-coefficient-free"],
  lean: { ref: "qou:QOU.Archimedean.FormCTwoLoopIndependence.two_loop_coefficient_free" },
});
