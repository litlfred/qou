import { proof } from "../../schema/builders";

export default proof({
  label: "prf:surreal-asymptotic-rate-calculus",
  renamedFrom: ["prf:surreal-rate-calculus"],
  title: "Proof of the non-archimedean rate calculus for $\\varepsilon^3$ and $\\varepsilon^{-1}$ scalings",
  of: "prop:surreal-asymptotic-rate-calculus",
  uses: ["prop:surreal-asymptotic-rate-calculus"],
});
