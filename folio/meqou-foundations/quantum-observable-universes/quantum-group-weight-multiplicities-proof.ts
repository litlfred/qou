import { proof } from "../../schema/builders";

export default proof({
  label: "prf:quantum-group-weight-multiplicities",
  of: "prop:quantum-group-weight-multiplicities",
  title: "Proof that highest-weight modules of $\\mathcal{U}_q(\\mathfrak{g})$ have classical weight multiplicities",
  uses: ["prop:quantum-group-weight-multiplicities"],
  lean: { ref: "qou:QuantumWeight.quantum_weight_multiplicities" },
  cites: ["rosso1988", "chari1994guide", "lusztig1993"],
});
