import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:topological-mass-formula",
  title: "Topological mass formula (Archimedean)",
  tags: ["mass", "archimedean", "knot-volume", "quantum-planck"],
  uses: [
    "conj:topological-mass",
    "def:quantum-planck-constant",
  ],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "Owner card tap by Carl 2026-12-26 14:17:20Z (decision cmsg_01CLiYvjTLE97k3bqmy2GDQM65R8QtkHasmi3fmeLxMZG1), verbatim option \"Restate both definitions\" on \"Restate the Higgs boson and Higgs field definitions to match the ruling?\"; follows the 13:12:03Z ruling (T(2,8) carries the doublet H, h is its A+ part, 4_1 the mass mechanism). def:higgs-boson is now the bar-even A+ part of the T(2,8) word sigma_0^8; def:higgs-field (label kept) now defines the Higgs mass mechanism, the 4_1 word, with symbol \\mathfrak{K}_H (as in the knot-notation table), so Phi names only the N12 bidoublet. No number changed. Former wording: \"the figure-eight knot $4_1$ with the Higgs field)\"." },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: every chapter strict): ;\n[Kashaev volume density](#rem:kashaev-volume-density)" },
    {
      kind: "status",
      date: "2026-11-20",
      body: "Demoted from `prop:topological-mass-formula` (owner ruling 1(a), 2026-11-20, PR #8526 comment 7041693067; bean qou-tm3c). The derivation starts from the equality in [conj:topological-mass](#conj:topological-mass), which is open since #8555. Step 2 also takes the dilogarithm sum identity as a hypothesis (field `exceptional_sum_eq` of the Lean structure `QOU.Torsion.ArchimedeanMassFormula`). The Lean sibling proves only Step 3: given both evaluations, the sum is $\\mathrm{Vol}(K)/\\hbar_q^2$.",
    },
  ],
  lean: { ref: "qou:QOU.Torsion.ArchimedeanMassFormula",
    validation: "not_checked",
  },
  authorNotes: [
    {
      kind: "deprecated",
      date: "2026-11-28",
      body: "Conjecture audit M2 (docs/audits/2026-11-28-conjecture-audit-M2.md): verdict NOT-A-CONJECTURE. The rho_q = 1/hbar_q^2 ansatz with the stale Vol(4_1)/hbar_q^2 relation; Step 2 misattributes KMM; only Step 3 is proved. Kept for the record; not to be reworked on its old basis.",
    },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): The Lean formalisation isolates this identity as a hypothesis on\nthe archimedean structure rather than a derived theorem;" },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): $q$-deformation; this is `Hypothesis 2 (Dilogarithm evaluation)`\non the Lean structure\n[`qou:QOU.ArchimedeanMassFormula`](https://github.com/litlfred/qou/blob/main/folio/quantum-observable-universe/lean/QOU/ArchimedeanMassFormula.lean),\nfield `exceptional_sum_eq`):" },
  ],
});
