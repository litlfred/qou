import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:linear-deformation-equivalence",
  proofs: ["prf:linear-deformation-equivalence"],
  title: "A formal family of functors is an equivalence if its value at $q = 1$ is",
  lean: {
    ref: "qou:MathlibExt.LinearDeformation.isEquivalence_iff_equivMod",
    validation: "leanok",
  },
  uses: [],
  cites: [],
  tags: ["category-theory", "deformation", "classical-limit"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "Bean cj1f2. Lean: `lean/MathlibExt/CategoryTheory/LinearDeformation.lean`. Ordinary linear categories. For the derived categories of the correspondence the completeness and torsion conditions would have to be replaced by derived completeness; that version is not proved here." },
  ],
});
