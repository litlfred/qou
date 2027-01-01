import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:multiplicative-families-of-shapes",
  title: "The families of shapes that multiply and count the strand once are the symmetric and the exterior one",
  lean: { ref: "qou:QOU.MTower.StrandColourFamily.colour_family_cases" },
  proofs: ["prf:multiplicative-families-of-shapes"],
  uses: ["prop:exterior-states-of-a-sum"],
  tags: ["young-diagram", "schur-functor", "symmetric-power", "exterior-power", "branching"],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "KG backfill (bean qou-1j0b, group 10). Lean (QOU/MassTheory/MTower/StrandColourFamily.lean): colour_family_cases is the statement; isColourFamily_row shows that the row family satisfies the condition, and IsColourFamily.transpose exchanges rows and columns. The passage from the product to the condition, the excluded family and the two examples are on this page only. This is mathematics about shapes. It does not change which colours the mass formula sums." },
  ],
});
