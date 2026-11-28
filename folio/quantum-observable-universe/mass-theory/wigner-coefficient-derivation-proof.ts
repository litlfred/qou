import { proof } from "../../schema/builders";

export default proof({
  label: "prf:wigner-coefficient-derivation",
  title: "Proof of Wigner coefficient $[5]_q! \\cdot m_e$ from Frobenius reciprocity",
  uses: ["prop:wigner-coefficient-derivation"],
});
