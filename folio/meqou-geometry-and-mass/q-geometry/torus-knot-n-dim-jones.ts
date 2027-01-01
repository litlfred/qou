import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:torus-knot-n-dim-jones",
  title: "Rosso--Jones and Morton formulas for the $N$-dimensional Jones polynomials of torus knots",
  lean: {
    ref: "qou:QOU.Mass.QuantumSl2.Alg.coloured_jones_torus_knots",
    validation: "leanok",
  },
  uses: ["thm:knot-habiro-cyclotomic-expansion"],
  proofs: ["prf:torus-knot-n-dim-jones"],
  cites: ["rosso-jones1993", "morton1995", "murakami-murakami2001", "habiro2008"],
  tags: ["torus-knot", "trefoil", "rosso-jones", "knot-invariant", "commutative-ring"],
});
