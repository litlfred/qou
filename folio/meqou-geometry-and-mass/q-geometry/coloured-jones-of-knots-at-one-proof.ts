import { proof } from "../../schema/builders";

export default proof({
  label: "prf:coloured-jones-of-knots-at-one",
  of: "prop:coloured-jones-of-knots-at-one",
  title: "Proof: At $q = 1$ the coloured Jones polynomial does not see the knot",
  uses: ["prop:coloured-jones-of-knots-at-one"],
  cites: ["kassel1995"],
  lean: { ref: "qou:QOU.Mass.QuantumSl2.ColouredJones.hasRes_colouredJones_of_isKnotClosure" },
});
