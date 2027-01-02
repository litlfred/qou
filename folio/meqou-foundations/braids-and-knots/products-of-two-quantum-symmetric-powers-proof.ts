import { proof } from "../../schema/builders";

export default proof({
  label: "prf:products-of-two-quantum-symmetric-powers",
  of: "prop:products-of-two-quantum-symmetric-powers",
  title: "Proof: Products of two quantum symmetric powers",
  uses: ["prop:products-of-two-quantum-symmetric-powers"],
  lean: { ref: "qou:QOU.Mass.QuantumSl2.Alg.pair_decomposition" },
});
