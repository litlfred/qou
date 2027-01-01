import { proof } from "../../schema/builders";

export default proof({
  label: "prf:hyperbolic-chern-simons-exists",
  renamedFrom: ["prf:chern-simons-exists"],
  title: "Proof of existence and uniqueness modulo $\\pi^2$ of the Chern--Simons invariant",
  of: "thm:hyperbolic-chern-simons-exists",
  uses: ["thm:hyperbolic-chern-simons-exists"],
});
