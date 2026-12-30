import { proof } from "../../schema/builders";

export default proof({
  label: "prf:quantum-pressure-conformal-potential",
  of: "prop:quantum-pressure-conformal-potential",
  title: "Proof: Quantum pressure as the potential of a conjugated Laplacian",
  uses: ["prop:quantum-pressure-conformal-potential"],
  lean: { ref: "qou:QOU.FluidDynamics.DiscreteWeylConjugation.quantum_pressure_conformal_potential" },
});
