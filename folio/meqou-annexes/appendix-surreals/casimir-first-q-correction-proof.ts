import { proof } from "../../schema/builders";

export default proof({
  label: "prf:casimir-first-q-correction",
  title: "Proof: the figure-eight weight",
  uses: ["prop:casimir-first-q-correction"],
  authorNotes: [
    { kind: "note", date: "2027-01-01", body: "Lean: `jones41_eq_sform`, `sSq_sub_hSq`, `jones41_three_quarters_cleared`, `jones41_remainder_denom_pos`, `jones41_three_quarters`." },
  ],
});
