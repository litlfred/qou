import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:twisted-discrete-quantum-pressure",
  title: "Twisted discrete quantum pressure and gauge invariance",
  lean: {
    ref: "qou:QOU.FluidDynamics.TwistedQuantumPressure.twisted_quantum_pressure",
    validation: "leanok",
  },
  uses: [
    "prop:discrete-quantum-pressure",
    "meqou-foundations:def:categorical-module-connection",
  ],
  proofs: ["prf:twisted-discrete-quantum-pressure"],
  cites: ["madelung1927", "bohm1952"],
  tags: ["madelung", "quantum-pressure", "fluid-dynamics", "gauge", "twist", "magnetic", "discrete"],
});
