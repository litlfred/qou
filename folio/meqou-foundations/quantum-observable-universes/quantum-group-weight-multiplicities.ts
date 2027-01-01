import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:quantum-group-weight-multiplicities",
  title: "Highest-weight modules of $\\mathcal{U}_q(\\mathfrak{g})$ have classical weight multiplicities",
  lean: {
    ref: "qou:QuantumWeight.quantum_weight_multiplicities",
    validation: "leanok",
  },
  uses: [],
  proofs: ["prf:quantum-group-weight-multiplicities"],
  cites: ["rosso1988", "chari1994guide", "lusztig1993"],
  tags: ["drinfeld-jimbo", "highest-weight", "weight-multiplicity", "quantum-group"],
});
