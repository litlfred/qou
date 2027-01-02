import { remark } from "../../schema/builders";

export default remark({
  interprets: "prop:habiro-residue-sum-equivalence",
  label: "rem:habiro-residue-sum-equivalence-interpretation",
  title: "Two integer rewritings of the same cleared numerator",
  uses: [
    "prop:habiro-residue-sum-equivalence",
    "cor:habiro-expansion-atomic",
    "meqou-geometry-and-mass:prop:gb-residue-spectral-sum",
    "prop:full-pole-structure-mass-trace",
  ],
});
