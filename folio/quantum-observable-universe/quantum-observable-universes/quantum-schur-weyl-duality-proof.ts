import { proof } from "../../schema/builders";

export default proof({
  label: "prf:quantum-schur-weyl-duality",
  of: "prop:quantum-schur-weyl-duality",
  title: "Proof of quantum Schur--Weyl duality away from roots of unity",
  uses: ["prop:quantum-schur-weyl-duality", "prop:hoefsmit-seminormal-form"],
  cites: ["jimbo1986", "ram1991"],
  lean: { ref: "qou:QOU.SchurWeyl.QuantumGL.quantum_schur_weyl_duality" },
});
