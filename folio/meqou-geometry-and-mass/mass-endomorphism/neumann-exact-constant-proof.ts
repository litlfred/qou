import { proof } from "../../schema/builders";

export default proof({
  label: "prf:neumann-exact-constant",
  renamedFrom: ["prf:chern-simons-exact-constant"],
  title: "Proof of the exact vertex-order and sign-system constant modulo $\\pi^2$",
  of: "prop:neumann-exact-constant",
  uses: ["prop:neumann-exact-constant", "thm:hyperbolic-complex-volume-rogers"],
});
