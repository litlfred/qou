import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:categorical-instanton-exists",
  title: "Existence of categorical instantons",
  lean: {
    ref: "qou:QOU.QuaternionInstanton.categorical_instantons_exist",
    validation: "leanok",
  },
  uses: ["def:categorical-instanton"],
  proofs: ["prf:categorical-instanton-exists"],
  cites: ["belavin-polyakov-schwartz-tyupkin1975"],
  tags: ["existence", "instanton", "self-duality"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-26",
      body: "Formerly conj:categorical-instanton-exists (bean qou-vqbn). Lean: `lean/QOU/Core/CategoricalInstanton.lean` (`CategoricalInstanton.ofFlat`, `CategoricalInstanton.exists`), `lean/QOU/Core/DerivationInstanton.lean` (`curvature_component`, `selfDual_iff`) and `lean/QOU/Core/QuaternionInstanton.lean` (`der_selfDual`, `curvature_ne_zero`). The descent of the classical instanton is conj:categorical-instanton-bpst.",
    },
  ],
});
