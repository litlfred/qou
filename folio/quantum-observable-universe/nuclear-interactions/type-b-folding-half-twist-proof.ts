import { proof } from "../../schema/builders";

export default proof({
  label: "prf:type-b-folding-half-twist",
  title: "Proof that the diagram fold is conjugation by the half twist",
  uses: ["prop:type-b-folding-half-twist"],
  cites: ["garside1969"],
  lean: { ref: "qou:QOU.BraidsAndKnots.HalfTwist.half_twist_every_item" },
});
