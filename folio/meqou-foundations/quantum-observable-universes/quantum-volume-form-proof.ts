import { proof } from "../../schema/builders";

export default proof({
  label: "prf:quantum-volume-form",
  of: "prop:quantum-volume-form",
  title: "Proof of the invariance of the quantum volume form",
  uses: ["prop:quantum-volume-form"],
  lean: { ref: "qou:QOU.AlgebraicSubstrate.OqMat.quantum_volume_form" },
});
