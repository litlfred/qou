import { proof } from "../../schema/builders";

export default proof({
  label: "prf:knot-factor-shell-closed",
  title: "Proof that the knot factor is the trivial-block weight under the shell-closure equilibrium hypothesis",
  uses: ["cor:knot-factor-shell-closed", "meqou-geometry-and-mass:prop:knot-factor-spectral-form"],
});
