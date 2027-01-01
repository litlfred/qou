import { proof } from "../../schema/builders";

export default proof({
  label: "prf:finite-volume-rogers-complex-volume",
  renamedFrom: ["prf:complex-volume-finite-volume"],
  title: "Proof of the Rogers-dilogarithm complex-volume theorem for general finite-volume hyperbolic 3-manifolds",
  of: "thm:finite-volume-rogers-complex-volume",
  uses: ["thm:finite-volume-rogers-complex-volume", "thm:hyperbolic-complex-volume-rogers"],
  cites: ["neumann2004"],
});
