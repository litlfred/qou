import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:torus-knot-n-dim-jones",
  renamedFrom: ["thm:torus-knot-coloured-jones"],
  title: "The $N$-dimensional Jones polynomials of the torus knots",
  lean: {
    ref: "qou:QOU.Mass.QuantumSl2.Alg.coloured_jones_torus_knots",
    validation: "leanok",
  },
  uses: ["thm:knot-habiro-cyclotomic-expansion"],
  cites: ["rosso-jones1993", "morton1995", "murakami-murakami2001", "habiro2008"],
  proofs: ["prf:torus-knot-n-dim-jones"],
  tags: ["coloured-jones", "torus-knot", "trefoil", "rosso-jones", "classical", "knot-invariant", "commutative-ring"],
});
