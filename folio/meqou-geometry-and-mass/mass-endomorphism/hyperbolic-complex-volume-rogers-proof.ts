import { proof } from "../../schema/builders";

export default proof({
  label: "prf:hyperbolic-complex-volume-rogers",
  renamedFrom: ["prf:complex-volume-rogers"],
  title: "Proof of Neumann's Rogers-dilogarithm formula for hyperbolic complex volume",
  of: "thm:hyperbolic-complex-volume-rogers",
  uses: ["thm:hyperbolic-complex-volume-rogers"],
  cites: ["neumann2004"],
});
