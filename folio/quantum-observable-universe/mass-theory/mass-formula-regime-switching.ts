import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:mass-formula-regime-switching",
  title:
    "Mass formula regime switch: an $A$-uniform evaluation whose dominant term changes at the pair-graph regime boundaries $A = 2 \\mid 3$ and $4 \\mid 5$",
  lean: {
    ref: "qou:QOU.BraidKnot.regimeSwitchedBinding",
    validation: "not_checked",
  },
  uses: [
    "rem:np-discrepancy-resolution",
    "prop:chirality-from-frobenius-self-pairing",
    "prop:pair-graph-regime-trichotomy",
  ],
  tags: [
    "mass-formula",
    "unification",
    "regime-switching",
    "bethe-weizsacker",
    "schur-weyl",
    "chirality",
  ],
  authorNotes: [
    { kind: "status", date: "2026-12-11", body: "Lean made symbolic (owner ruling 2026-12-11, verbatim option \"Symbolic + remark (Recommended)\"): regimeSwitchedBinding takes the three evaluations as arbitrary functions, with dispatch theorems for every A in each regime and the boundary criterion (A-3)(A-4) = 0 iff 3 ≤ A ≤ 4. The AME values that stood in for the evaluations moved to rem:mass-formula-regime-switching-measured-comparison. Once symbolic the dispatch theorems are trivial (they unfold an if); the conjectured A-uniform evaluation is still not stated in Lean." },
    { kind: "status", date: "2026-12-07", body: "Open conjecture; the work to prove, refute or narrow it is tracked by bean qou-dnoz." },
    {
      kind: "deprecated",
      date: "2026-11-28",
      body: "Conjecture audit M2 (docs/audits/2026-11-28-conjecture-audit-M2.md): verdict NOT-A-CONJECTURE. A per-case dispatch fit; the Lean hardcodes AME values. Kept for the record; not to be reworked on its old basis.",
    },
    { kind: "status", date: "2026-11-16", body: "Restated (issue #8094): the conjecture is now the existence of an A-uniform evaluation that changes character at the boundaries of prop:pair-graph-regime-trichotomy, which proves the cut-offs from A alone. The AME selection, the 5% tolerance and the 'non-additive' wording are moved to a marked comparison paragraph or dropped. The sibling Lean holds AME tables and if-branch evaluations; it is data for the comparison, not support for the conjecture." },
    { kind: "status", date: "2026-11-16", body: "Demoted from proposition on owner ruling 2026-11-16 (card \"Demote all six\"): the claim is not proved from established results, so it is stated as a conjecture. Label renamed conj:mass-formula-regime-switching -> conj:mass-formula-regime-switching." },
    {
      kind: "caveat",
      date: "2026-11-16",
      body: "Per-A regime dispatch (A=2 / 3-4 / >=5) is selected against AME (Table 2), which AGENTS.md counts as fitting by per-case dispatch. The earlier claim that each regime is a convergent limit of an exact unified mass functional is unproved and was removed. Queued for demotion to a conjecture or remark; the Lean hardcodes AME values and proves nothing about a derivation.",
    },
  ],
});
