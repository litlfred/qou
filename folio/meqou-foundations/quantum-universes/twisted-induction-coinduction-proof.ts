import { proof } from "../../schema/builders";

export default proof({
  label: "prf:twisted-induction-coinduction",
  lean: { ref: "qou:QOU.QuantumObservableUniverse.Nakayama.twisted_induction_coinduction" },
  title: "Proof: twisted equivariant maps correspond to linear maps",
  uses: ["prop:twisted-induction-coinduction", "prop:frobenius-dual-twisted-bimodule"],
});
