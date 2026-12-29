import { proof } from "../../schema/builders";

export default proof({
  label: "prf:habiro-residue-sum-equivalence",
  title: "Proof: the Habiro / residue-sum equivalence (Mittag-Leffler form)",
  uses: [
    "prop:habiro-residue-sum-equivalence",
    "prop:full-pole-structure-mass-trace",
    "prop:gb-residue-spectral-sum",
    "prop:markov-trace-habiro-mittag-leffler",
  ],
  cites: ["habiro2004", "jones1987"],
});
