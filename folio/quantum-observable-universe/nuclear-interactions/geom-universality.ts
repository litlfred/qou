import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:geom-universality",
  title:
    "Universality of $\\mathrm{Geom}(K)$: the categorical volume form yields $\\mathrm{Vol}(K)$ and $\\mathrm{CS}(K)$",
  lean: { ref: "qou:QOU.BraidsAndKnots.geom_universality",
    validation: "not_checked",
  },
  uses: ["conj:geom-yekutieli-alignment"],
  cites: ["yekutieli2015", "neumann-zagier1985"],
  tags: [
    "tier:S",
    "universality",
    "volume-conjecture",
    "chern-simons",
    "neumann-zagier",
    "thurston",
    "rigid-dualizing",
    "frobenius-pairing",
  ],
  authorNotes: [
    { kind: "status", date: "2026-12-24", body: "The `[PLCorrectnessHypotheses]` binders in the sibling Lean are dropped and the class is in the Recycle Bin (fsh-guts `retired-lean/qou-szd6-2026-12-24`; owner card 2026-12-24): its one field was `0 \u2264 0`, and no block states a Picard\u2013Lefschetz claim for it to carry." },
    { kind: "deprecated", date: "2026-11-28", body: "Conjecture audit 2026-11-28 (chunk P0, docs/audits/2026-11-28-conjecture-audit-P0.md). Verdict: FALSE (uniqueness). Conditions (1) additivity and (3) normalisation do not determine Geom: knot signature σ is additive under #, σ(○) = σ(4₁) = 0 (4₁ is amphichiral) and σ(3₁) = ±2, so Geom + σ also satisfies (1) and (3). Condition (2) \"for some fibre functor τ\" is not defined. The Lean context field `claim_universality` is therefore unsatisfiable on the real knot monoid; it is a projection, not a proof. Lean: `QOU.BraidKnot.GeomUniversalityContext.false_of_extra_invariant` — any context with a second additive invariant vanishing on ○ and 4₁ but not everywhere is inconsistent. The knot signature is such an invariant (σ(4₁)=0, σ(3₁)=±2); that topological input is cited, not formalised.", see: "docs/audits/2026-11-28-conjecture-audit-P0.md" },
    {
      kind: "caveat",
      date: "2026-11-24",
      body: "Formalisation audit (`qou-x60n`): `2026-08-24-vacuous-prop-carrier-probe.lean` (`Cand22`) records that the pre-repair `PLCorrectnessHypotheses` field `(0 : ℝ) ≤ 0` was trivially inhabited.",
      see: "docs/audits/2026-08-24-vacuous-prop-carrier-probe.lean",
    },
  ],
});
