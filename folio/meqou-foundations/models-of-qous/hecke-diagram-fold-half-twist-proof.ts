import { proof } from "../../schema/builders";

export default proof({
  label: "prf:hecke-diagram-fold-half-twist",
  title: "Proof of prop:hecke-diagram-fold-half-twist",
  proves: "prop:hecke-diagram-fold-half-twist",
  uses: ["prop:hecke-diagram-fold-half-twist"],
  cites: ["garside1969"],
  tags: ["type-b-folding", "half-twist", "garside", "hecke-algebra"],
  lean: { ref: "qou:QOU.BraidsAndKnots.HalfTwist.half_twist_every_item" },
});
