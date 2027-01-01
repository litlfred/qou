import { proof } from "../../schema/builders";

export default proof({
  label: "prf:explicit-alpha-k-h3",
  title: "Proof of the explicit $\\alpha_k$ at $H_3(R, q)$",
  uses: [
    "prop:explicit-alpha-k-h3",
    "prop:spectral-sequence-h3-explicit",
  ],
});
