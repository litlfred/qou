import { proof } from "../../schema/builders";

export default proof({
  label: "prf:torus-knot-kashaev-resurgence",
  of: "thm:torus-knot-kashaev-resurgence",
  title: "Proof of the conjecture of Costin and Garoufalidis for torus knots",
  uses: ["thm:torus-knot-kashaev-resurgence", "meqou-geometry-and-mass:thm:knot-habiro-cyclotomic-expansion", "thm:torus-knot-kashaev-invariants"],
  cites: ["crew2023"],
});
