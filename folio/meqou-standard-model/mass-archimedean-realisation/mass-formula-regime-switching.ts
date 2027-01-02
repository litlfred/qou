import { remark } from "../../schema/builders";

export default remark({
  label: "rem:mass-formula-regime-switching",
  renamedFrom: ["conj:mass-formula-regime-switching"],
  title: "Three evaluations of the binding energy, one for each pair-graph regime",
  interprets: "prop:pair-graph-regime-trichotomy",
  lean: { ref: "qou:QOU.MassTheory.MassFormulaConjectureTriage.regime_selector", validation: "not_checked" },
  uses: [
    "rem:np-discrepancy-resolution",
    "meqou-geometry-and-mass:prop:chirality-self-pairing-values",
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
    { kind: "status", date: "2027-01-02", body: "Conjecture to remark: a formula that does not branch on A and agrees with the three evaluations exists for any three evaluations (Lean: regime_selector), so the claim said nothing about them. The choice of the evaluation for each regime was made by comparison with measured values (owner card tap 2027-01-02 10:11:57Z, \"Yes, apply all the verdicts\", card cmsg_01CLiYvjTLE97k3bqmy2GDQM4mGEnYANhS3N9qbzbSZH32; verdicts in docs/audits/2027-01-02-archimedean-mass-conjectures.md). No number changed. Old text in fsh-guts/retired-blocks/one-rule-2027-01-02-mass-archimedean/." },
    { kind: "status", date: "2026-12-26", body: "The Lean definition takes the three binding prescriptions as arguments; the AME tables it used to hold are in fsh-guts (retired-lean/q0-windows-main-2026-12-26)." },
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
