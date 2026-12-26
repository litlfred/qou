import { proof } from "../../schema/builders";

export default proof({
  label: "prf:dirac-sommerfeld-levels-from-radial-pair",
  title: "Proof: the Dirac–Sommerfeld levels from the radial Dirac pair",
  uses: ["prop:dirac-sommerfeld-levels-from-radial-pair", "prop:coulomb-ladder-from-radial-equation"],
});
