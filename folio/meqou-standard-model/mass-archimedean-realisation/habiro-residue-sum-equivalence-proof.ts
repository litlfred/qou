import { proof } from "../../schema/builders";

export default proof({
  label: "prf:habiro-residue-sum-equivalence",
  title: "Proof: the Habiro / residue-sum equivalence (Mittag-Leffler form)",
  uses: [
    "prop:habiro-residue-sum-equivalence",
    "prop:full-pole-structure-mass-trace",
    "meqou-geometry-and-mass:prop:gb-residue-spectral-sum",
  ],
  cites: ["habiro2004cyclotomic", "jones1987"],
});
