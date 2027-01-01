import { remark } from "../../schema/builders";

export default remark({
  interprets: "meqou-foundations:def:brings-surface",
  label: "rem:bring-first-eigenvalue-cuts",
  title: "Rigorous cuts on the first eigenvalue of Bring's surface",
  lean: { ref: "qou:QOU.BringsSurface.FirstEigenvalueCuts.multiplicity_values" },
  uses: ["meqou-foundations:def:brings-surface", "rem:bring-symmetry-character-table", "rem:bring-tree-cotree", "prop:triangle-surface-one-dimensional-representations"],
  cites: ["yang-yau1980", "fortierbourque2023", "cook2021"],
  tags: ["brings-surface", "spectral-geometry", "representation-theory"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-07",
      body:
        "Owner card 2026-12-07 (\"Do both\"). Lean, standard axioms only: `bring_lemma92_area`, `yangYau_cut`, `multiplicity_values`, `multiplicity_ge_four`, `multiplicity_ne_seven` in `QOU/BringsSurface/BringFirstEigenvalueCuts.lean`. The analytic inputs (Yang–Yau; Fortier Bourque–Petri Lemma 9.2 and the LP bound m₁ ≤ 10) are cited, not formalised; the Lean proves the finite arithmetic that combines them. Source held at library/arxiv-2302.02540v3 (§8.2 Table 3, §9.2 Lemma 9.2 and Table 5). No rigorous lower cut on λ₁ is used. PR #12788.",
    },
  ],
});
