import { proof } from "../../schema/builders";

export default proof({
  label: "prf:two-bridge-one-loop-torsion",
  title: "Proof that the $1$-loop invariant of a $2$-bridge knot is the inverse adjoint torsion",
  uses: ["prop:two-bridge-one-loop-torsion"],
});
