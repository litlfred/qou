import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:quantum-group-weight-multiplicities",
  renamedFrom: ["prop:quantum-weight-multiplicities"],
  title: "Highest-weight modules of $\\mathcal{U}_q(\\mathfrak{g})$ have the weight multiplicities of $\\mathfrak{g}$",
  lean: {
    ref: "qou:QuantumWeight.quantum_weight_multiplicities",
    validation: "leanok",
  },
  uses: [],
  proofs: ["prf:quantum-group-weight-multiplicities"],
  cites: ["rosso1988", "chari1994guide", "lusztig1993"],
  tags: ["drinfeld-jimbo", "highest-weight", "weight-multiplicity", "classical", "quantum-group"],
  computation: {
    engine: "python+mpmath",
    script:
      "computations/eightfold_way/eightfold_lattice_statmech_bring_weierstrass_probe.py",
    witness:
      "computations/eightfold_way/eightfold-lattice-statmech-bring-weierstrass.witness.json",
    status: "verified",
    requires: ["mpmath", "sympy"],
  },
});
