import { proof } from "../../schema/builders";

export default proof({
  label: "prf:classical-limit-stpart",
  title: "Proof: the standard part of a rational structure constant at $q = 1 + \\varepsilon$",
  uses: ["prop:classical-limit-stpart", "meqou-foundations:def:surreal-standard-part-functor", "rem:valuation-ring-finite-surreals"],
  authorNotes: [
    { kind: "note", date: "2027-01-01", body: "Lean: step 1 `standardPart_polySubstrateEval` and `polySubstrateEval_isFinite`; step 2 `isFinite_of_polySubstrateEval_mul_eq`; step 3 `standardPart_of_polySubstrateEval_mul_eq` (with `standardPart_mul`)." },
  ],
});
