import { proof } from "../../schema/builders";

export default proof({
  label: "prf:quartic-family-through-brings-curve",
  of: "prop:quartic-family-through-brings-curve",
  title: "Proof: A family of curves through Bring's curve, from quartic polynomials",
  uses: ["prop:quartic-family-through-brings-curve"],
  cites: ["kani-rosen1989", "silverman1994"],
  lean: { ref: "qou:QOU.MassTheory.BringS4LegendreFamily.bring_jE" },
});
