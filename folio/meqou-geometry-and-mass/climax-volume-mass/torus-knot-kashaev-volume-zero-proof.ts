import { proof } from "../../schema/builders";

export default proof({
  label: "prf:torus-knot-kashaev-volume-zero",
  renamedFrom: ["prf:torus-knot-kashaev-invariants"],
  of: "thm:torus-knot-kashaev-volume-zero",
  title: "Proof of the expansion and growth of the Kashaev invariants of a torus knot",
  uses: ["thm:torus-knot-kashaev-volume-zero", "thm:torus-knot-n-dim-jones"],
  lean: { ref: "qou:QOU.BraidsAndKnots.torus_knot_kashaev" },
  cites: ["murakami-murakami2001"],
});
