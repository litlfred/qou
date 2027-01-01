import { proof } from "../../schema/builders";

export default proof({
  label: "prf:co-lp-dual-binding",
  title: "Proof of LP dual for $CO$: covalent active-set $2$ ($+$ dative $=$ triple)",
  uses: [
    "prop:co-lp-dual-binding",
    "def:co-molecular-braid",
    "prop:h2-lp-dual-binding",
    "conj:q-integer-mass-formula",
  ],
  cites: ["bertsimas1997"],
  citedSteps: [{ cite: "bertsimas1997" }],
});
