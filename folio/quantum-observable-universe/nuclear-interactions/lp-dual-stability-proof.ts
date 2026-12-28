import { proof } from "../../schema/builders";

export default proof({
  label: "prf:lp-dual-stability",
  title: "Proof of LP dual stability of the confined optimum",
  uses: ["thm:lp-duality-ordered-ring", "prop:ordered-ring-farkas", "prop:lp-dual-stability", "def:lp-stable", "prop:stability-matrix-form"],
});
