import { proof } from "../../schema/builders";

export default proof({
  label: "prf:quantum-six-j-tetrahedral-symmetry",
  title: "Proof: Tetrahedral symmetry of the Racah sum and the face factorials",
  uses: ["prop:quantum-six-j-tetrahedral-symmetry", "prop:quantum-six-j-identities"],
  lean: { ref: "qou:MathlibExt.QuantumSixJ.tetra_pull" },
});
