import { proof } from "../../schema/builders";

export default proof({
  label: "prf:masbaum-twist-coefficients",
  title: "Proof: Masbaum's twist coefficients solve the node evaluation system, uniquely",
  uses: ["prop:masbaum-twist-coefficients"],
});
