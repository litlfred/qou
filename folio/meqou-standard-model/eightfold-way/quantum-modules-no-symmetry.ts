import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:quantum-modules-no-symmetry",
  title: "Modules of $\\mathcal{U}_q(\\mathfrak{g})$ are not tensor-equivalent to modules of $\\mathfrak{g}$",
  proofs: ["prf:quantum-modules-no-symmetry"],
  lean: {
    ref: "qou:QuantumWeight.quantum_modules_no_symmetry",
    validation: "leanok",
  },
  uses: ["prop:quantum-weight-multiplicities"],
  tags: ["drinfeld-jimbo", "quantum-group", "highest-weight", "braiding"],
});
