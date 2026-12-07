import { proof } from "../../schema/builders";

export default proof({
  label: "prf:x5-bring-weight-identification",
  title: "Proof of $\\mathbb{Z}_5$-weight identification: $x$ on $\\mathcal{X}_5$ matches $w_1$ on Bring",
  uses: [
    "prop:x5-bring-weight-identification",
    "prop:x5-z5-automorphism",
    "prop:lagrange-resolvent-transform",
  ],
});
