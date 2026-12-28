import { proof } from "../../schema/builders";

export default proof({
  label: "prf:quantum-exterior-algebra-free",
  title: "Proof: The quantum exterior algebra of $R^n \\otimes R^m$ is free of rank $2^{nm}$",
  uses: ["prop:quantum-exterior-algebra-free"],
  lean: { ref: "qou:MathlibExt.QuantumExterior.finrank_qExt" },
});
