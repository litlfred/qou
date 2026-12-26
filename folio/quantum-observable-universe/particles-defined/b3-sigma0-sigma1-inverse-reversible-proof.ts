import { proof } from "../../schema/builders";

export default proof({
  label: "prf:b3-sigma0-sigma1-inverse-reversible",
  title: "Proof: σ₀σ₁⁻¹ is conjugate to its inverse in B₃, and conjugation-invariant homogeneous functions vanish on it",
  uses: ["prop:b3-sigma0-sigma1-inverse-reversible", "prop:lepton-connector-monodromy"],
});
