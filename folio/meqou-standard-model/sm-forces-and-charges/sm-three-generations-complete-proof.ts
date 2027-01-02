import { proof } from "../../schema/builders";

export default proof({
  of: "prop:sm-three-generations-complete",
  label: "prf:sm-three-generations-complete",
  title: "Proof of three generations from the axioms",
  lean: {
    ref: "qou:QOU.StandardModel.Axioms.three_generations_complete",
    validation: "leanok",
  },
  uses: [
    "prop:sm-three-generations-complete",
    "def:standard-model",
    "prop:sm-charge",
    "prop:sm-anomalies",
    "meqou-foundations:prop:two-eigenvalue-strand",
    "meqou-foundations:prop:sector-independence",
  ],
});
