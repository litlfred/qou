import { proof } from "../../schema/builders";

export default proof({
  label: "prf:torus-knot-kashaev-invariants",
  of: "thm:torus-knot-kashaev-invariants",
  title: "Proof of the expansion and the growth of the Kashaev invariants of a torus knot",
  uses: ["thm:torus-knot-kashaev-invariants", "meqou-geometry-and-mass:thm:torus-knot-n-dim-jones"],
  cites: ["murakami-murakami2001"],
});
