import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:brane-tower-z-habiro",
  lean: { ref: "qou:QOU.BraidKnot.BraneTowerZHabiro" },
  title: "Brane tower lives in the $z$-Habiro ring",
  uses: [
    "def:z-habiro-ring",
    "meqou-geometry-and-mass:def:habiro-ring",
    "meqou-geometry-and-mass:def:quantum-dilogarithm-disambiguation",
  ],
  tags: [
    "tier:S",
    "brane-tower",
    "habiro-ring",
    "cyclotomic-completion",
    "regularization",
    "quantum-dilogarithm",
    "open-problem",
    "partial-refutation-six-families",
    "closure-2026-05-11",
    "phase-3-leverage-15-users",
    "algebraic-cauchy-limit-half-open",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-26",
      body: "**Comparison with measured binding energies leaves Lean (owner card 2026-12-26, \"Clean all, keep comparisons as prose\").** The error percentages of the six probed families and the AME values are now a comment in the Lean sibling and prose in the block; the theorems that compared typed percentages with the 10 % threshold are in fsh-guts retired-lean/q0-windows-main-2026-12-26/.",
    },
    { kind: "note", date: "2026-12-07", body: "Tracking: bean qou-cj03 holds the open work on this conjecture (result-completeness case (b), issue #13032)." },
    {
      kind: "caveat",
      date: "2026-12-07",
      body: "`2026-08-30-context-classes-hand-adjudicated.lean` inhabits `ZHabiroConvergenceClass` (`MassTowerOpenProblemsClasses`) with the zero function and M = 1.",
      see: "docs/audits/2026-08-30-context-classes-hand-adjudicated.lean",
    },
    {
      kind: "status",
      date: "2026-12-07",
      body: "Two independent claims: (1) the brane tower Φ_mass^trans(β) = Σ Φ_q(z_i) has a Cauchy limit in the z-Habiro topology — open; (2) a level-selection rule n⋆(𝔥) picking the physical truncation depth — refuted across six probed families (scalar, operator-valued, multiplicity-refined, pair-knot product, pair-knot Markov-trace, regularisation sweep). Report the two separately; do not cite n⋆ as live.",
      see: "docs/audits/2026-06-07-conjecture-triage.md",
    },
  ],
});
