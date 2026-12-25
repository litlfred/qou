import { lemma } from "../../schema/builders";

export default lemma({
  label: "lem:categorical-irreducible",
  renamedFrom: ["conj:categorical-irreducible"],
  title: "Irreducibility from Schur's lemma",
  lean: { ref: "qou:QOU.CategoricalIrreducible.hom_unit_adjoint_eq_zero", validation: "not_checked" },
  uses: ["def:categorical-instanton", "thm:su2-emergence"],
  proofs: ["prf:categorical-irreducible"],
  tags: ["irreducibility", "instanton"],
  cites: ["kassel1995"],
  authorNotes: [
    { kind: "status", date: "2026-12-22", body: "Restated from a conjecture and proved (bean qou-fps7; owner card 2026-12-22, verbatim option \"Open one PR with all seven\"; issue #17141). Lean: `QOU.CategoricalIrreducible.hom_unit_adjoint_eq_zero`." },
  ],
});
