import { proof } from "../../schema/builders";

export default proof({
  label: "prf:cauchy-decomposition",
  of: "prop:cauchy-decomposition",
  title: "Proof of the Cauchy decomposition",
  uses: ["prop:cauchy-decomposition", "prop:hecke-semisimple-criterion", "prop:weyl-module-dimension"],
  lean: { ref: "qou:QOU.SchurWeyl.CauchyPairing.cauchy_decomposition" },
});
