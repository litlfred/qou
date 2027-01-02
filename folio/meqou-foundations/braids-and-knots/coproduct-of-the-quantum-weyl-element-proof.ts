import { proof } from "../../schema/builders";

export default proof({
  label: "prf:coproduct-of-the-quantum-weyl-element",
  of: "prop:coproduct-of-the-quantum-weyl-element",
  title: "Proof: The coproduct of the quantum Weyl element",
  uses: ["prop:coproduct-of-the-quantum-weyl-element"],
  lean: { ref: "qou:QOU.Mass.QuantumSl2.Alg.weyl_coproduct" },
});
