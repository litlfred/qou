import { proof } from "../../schema/builders";

export default proof({
  label: "prf:quantum-modules-no-symmetry",
  title: "Proof that the modules of $\\mathcal{U}_q(\\mathfrak{g})$ have no symmetry",
  uses: ["prop:quantum-modules-no-symmetry", "meqou-foundations:prop:quantum-group-weight-multiplicities"],
});
