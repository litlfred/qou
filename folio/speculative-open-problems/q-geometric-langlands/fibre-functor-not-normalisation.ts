import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:fibre-functor-not-normalisation",
  title: "The fibre functor does not determine a linear equivalence",
  lean: {
    ref: "qou:MathlibExt.ModuleCategoryRigidity.WeightLine.exists_linear_fibre_compatible_not_iso",
    validation: "leanok",
  },
  uses: ["prop:normalised-linear-equivalence"],
  proofs: ["prf:fibre-functor-not-normalisation"],
  tags: ["geometric-langlands", "fiber-functor", "counterexample"],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "Bean cj463. Counterexample to the earlier wording of conj:q-gl-fiber-functor, in the rank-one case that its proof sketch named as the archetype. Lean: `lean/MathlibExt/CategoryTheory/ModuleCategoryRigidity.lean`." },
  ],
});
