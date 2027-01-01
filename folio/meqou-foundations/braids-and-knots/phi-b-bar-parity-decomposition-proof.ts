import { proof } from "../../schema/builders";

export default proof({
  label: "prf:phi-b-bar-parity-decomposition",
  title: "Proof of the bar-parity (sinh/cosh) decomposition",
  uses: ["prop:phi-b-bar-parity-decomposition", "lem:bar-involution-parity-decomposition"],
});
