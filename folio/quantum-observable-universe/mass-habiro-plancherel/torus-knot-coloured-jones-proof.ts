import { proof } from "../../schema/builders";

export default proof({
  label: "prf:torus-knot-coloured-jones",
  of: "thm:torus-knot-coloured-jones",
  title: "Proof of the formulas for the coloured Jones polynomials of the torus knots",
  uses: ["thm:torus-knot-coloured-jones", "prop:habiro-trefoil-cyclotomic-expansion"],
});
