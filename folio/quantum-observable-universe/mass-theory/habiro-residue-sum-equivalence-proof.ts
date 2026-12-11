import { proof } from "../../schema/builders";

export default proof({
  label: "prf:habiro-residue-sum-equivalence",
  title: "Proof sketch (the claim is a conjecture): the Habiro / residue-sum equivalence (Mittag-Leffler form)",
  uses: [
    "conj:habiro-residue-sum-equivalence",
    "conj:full-pole-structure-mass-trace",
    "conj:gb-residue-spectral-sum",
  ],
  cites: ["habiro2004", "jones1987"],
});
