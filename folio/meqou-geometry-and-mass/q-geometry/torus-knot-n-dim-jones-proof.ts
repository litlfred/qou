import { proof } from "../../schema/builders";

export default proof({
  label: "prf:torus-knot-n-dim-jones",
  renamedFrom: ["prf:torus-knot-coloured-jones"],
  of: "thm:torus-knot-n-dim-jones",
  title: "Proof of the formulas for the $N$-dimensional Jones polynomials of the torus knots",
  uses: ["thm:torus-knot-n-dim-jones"],
  lean: { ref: "qou:QOU.Mass.QuantumSl2.Alg.coloured_jones_torus_knots" },
});
