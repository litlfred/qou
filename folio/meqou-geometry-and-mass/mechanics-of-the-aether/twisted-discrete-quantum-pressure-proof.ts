import { proof } from "../../schema/builders";

export default proof({
  of: "prop:twisted-discrete-quantum-pressure",
  label: "prf:twisted-discrete-quantum-pressure",
  lean: {
    ref: "qou:QOU.FluidDynamics.TwistedQuantumPressure.twisted_quantum_pressure",
    validation: "leanok",
  },
  uses: ["prop:twisted-discrete-quantum-pressure", "prop:discrete-quantum-pressure"],
});
