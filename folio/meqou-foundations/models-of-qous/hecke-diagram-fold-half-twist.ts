import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:hecke-diagram-fold-half-twist",
  renamedFrom: ["prop:type-b-folding-half-twist"],
  title: "The diagram fold of the Hecke algebra on $n$ generators is conjugation by the positive half twist",
  lean: {
    ref: "qou:QOU.BraidsAndKnots.HalfTwist.halfTwist_folding_complete",
    validation: "leanok",
  },
  uses: [],
  proofs: ["prf:hecke-diagram-fold-half-twist"],
  cites: ["garside1969"],
  tags: ["type-b-folding", "half-twist", "garside", "hecke-algebra"],
});
