import { proof } from "../../schema/builders";

export default proof({
  label: "prf:frobenius-dual-twisted-bimodule",
  lean: { ref: "qou:QOU.QuantumObservableUniverse.Nakayama.frobenius_dual_twisted_bimodule" },
  title: "Proof: the twisted algebra is isomorphic to its dual",
  uses: ["prop:frobenius-dual-twisted-bimodule"],
});
