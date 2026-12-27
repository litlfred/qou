import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:normalised-linear-equivalence",
  title: "A normalised linear equivalence is unique",
  lean: {
    ref: "qou:MathlibExt.ModuleCategoryRigidity.existsUnique_iso_of_normalised",
    validation: "leanok",
  },
  uses: [],
  proofs: ["prf:normalised-linear-equivalence"],
  cites: ["gaitsgory-raskin2024-glc1"],
  tags: ["geometric-langlands", "module-category", "rigidity"],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "Bean cj463. Lean: `lean/MathlibExt/CategoryTheory/ModuleCategoryRigidity.lean`. The statement and the Lean are about ordinary categories, not infinity-categories." },
  ],
});
