import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:q-gl-fiber-functor",
  renamedFrom: ["conj:q-gl-fiber-functor"],
  proofs: ["prf:q-gl-fiber-functor"],
  title: "What fixes the normalisation of the $q$-Langlands correspondence",
  lean: {
    ref: "qou:MathlibExt.ModuleCategoryRigidity.normalising_objects",
    validation: "leanok",
  },
  uses: ["prop:normalised-linear-equivalence"],
  cites: ["gaitsgory-raskin2024-glc1"],
  tags: ["geometric-langlands", "module-category", "whittaker-normalisation"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "Settles conj:q-gl-fiber-functor (beans qou-skf0, cj463). The conjecture asked for a construction of the normalising object from the automorphic side alone. Item 3 shows that the category with its Hecke action does not determine one, as soon as the spectral side has a nontrivial line bundle; item 4 names the extra datum. Lean: `lean/MathlibExt/CategoryTheory/NormalisingObject.lean`; items 1 to 3 are `normalising_objects`, item 4 is `normalised_iff_corepresents`. Ordinary categories, not infinity-categories. The paragraph on the q-Langlands correspondence assumes that conjecture and is not in Lean." },
    { kind: "status", date: "2026-12-27", body: "Restated (bean cj463). The earlier wording claimed that the Hecke action and the fibre functor determine the equivalence up to a unique isomorphism; prop:fibre-functor-not-normalisation is a counterexample. Its Hom formula also paired a functor with values in modules with a representation category." },
  ],
});
