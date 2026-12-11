import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:brane-tower-z-habiro",
  lean: { ref: "qou:QOU.BraidKnot.BraneTowerZHabiro" },
  title: "Brane tower lives in the $z$-Habiro ring",
  uses: [
    "def:z-habiro-ring",
    "def:habiro-ring",
    "conj:quantum-dilogarithm",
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
    { kind: "status", date: "2026-12-11", body: "Lean strengthened (agent:strengthen-2026-12-11): the partial sums are built from the volumes. towerPartialSum Φ V N = Σ_{i<N} Φ(V i) with towerPartialSum_succ and towerPartialSum_sub; isZHabiroCauchy_towerPartialSum_iff proves the tower is z-Habiro Cauchy iff at every level n the summands are eventually divisible by P_n (terms → 0 criterion); isZHabiroCauchy_towerPartialSum_of_vanish (finite tower) and isZHabiroCauchy_towerPartialSum_of_depth (unbounded divisibility depth) are sufficient conditions. The class BraneTowerZHabiro now takes (q, Φ, V) instead of a partial-sum parameter; braneTowerZHabiro_iff restates claim (1) on the summands. OPEN: the per-generator summand Φ is still a parameter (which truncated-dilogarithm family reproduces Φ_q is the stated algebraic gap); claim (1) itself has no instance." },
    { kind: "status", date: "2026-12-11", body: "Lean made symbolic (owner ruling 2026-12-11, verbatim option \"Symbolic + remark (Recommended)\"). The class BraneTowerZHabiro now states claim (1), Cauchy convergence in the z-Habiro topology, ring-first (q a unit, partial sums in R[z], P_n the z-Pochhammer); claim (2) is the separate class BraneTowerLevelSelection over symbolic projections, targets and tolerance. Neither has an instance: the True-valued recoversBinding and its global instance are removed. The AME values and the six witness comparisons moved to rem:brane-tower-z-habiro-measured-comparison; levelSelection_isEmpty_of_miss states the refutation symbolically (elementary once symbolic). The partial sums are a parameter, not constructed from the volumes." },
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
