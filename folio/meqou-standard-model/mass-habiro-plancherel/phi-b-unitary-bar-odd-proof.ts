import { proof } from "../../schema/builders";

export default proof({
  label: "prf:phi-b-unitary-bar-odd",
  title: "Proof that unitary phases are bar-odd",
  uses: ["prop:phi-b-unitary-bar-odd", "meqou-foundations:prop:phi-b-bar-parity-decomposition"],
});
