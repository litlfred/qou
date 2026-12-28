import { proof } from "../../schema/builders";

export default proof({
  label: "prf:quantum-plane-pbw-basis",
  title: "Proof: The ordered monomials are a basis of the quantum plane",
  uses: ["prop:quantum-plane-pbw-basis"],
  lean: { ref: "qou:QuantumPlane.mono_linearIndependent" },
});
