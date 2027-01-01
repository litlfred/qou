import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    { kind: "caveat", date: "2026-12-29", body: "Statement restated to what the Lean `orbit_sum_all_depths` proves: an integral domain with a primitive $N$-th root of unity and an arbitrary $N$-dilation-invariant linear evaluation `DirichletEval`, quantified over $N$. The real Clausen-series form, previously the statement, now follows it as the motivating specialisation, which the narrative proof carries out (RT-3 rank 3, owner card 2026-12-29; bean qou-da6d)." },
    {
      kind: "note",
      date: "2026-12-07",
      body:
        "The Lean declaration `orbit_sum_all_depths` is proved without `sorry` (axioms: propext, Classical.choice, Quot.sound). " +
        "It works over any characteristic-zero field $K$ with a primitive $N$-th root of unity $\\zeta$: the cosine and sine kernels are " +
        "$(\\zeta^{km} \\pm \\zeta^{-km})/2$, and the series $\\mathrm{Cl}_n$ and $\\zeta(n)$ are evaluated by an arbitrary $K$-linear, " +
        "$N$-dilation-invariant functional (`DirichletEval`), so character orthogonality gives the parity dichotomy exactly. " +
        "The finite-horizon form `orbit_sum_partial_all_depths` holds on every partial sum up to $MN$. " +
        "The specialisation to the convergent real series (absolute convergence for $n \\ge 2$) is the step the narrative proof supplies and Lean does not.",
    },
  ],
  label: "prop:cyclotomic-orbit-sum-all-depths",
  uses: ["meqou-geometry-and-mass:prop:jonquiere-cyclotomic-bernoulli-rationality", "prop:cyclotomic-cl3-orbit-sum-general"],
  title:
    "Orbit sum at every depth for an $N$-dilation-invariant evaluation: $(N^{1-n} - 1)\\,Z(n)$ for $n$ odd, $0$ for $n$ even",
  lean: {
    ref: "qou:QOU.BraidKnot.CyclotomicOrbitSumAllDepths.orbit_sum_all_depths",
    validation: "not_checked",
  },
  computation: {
    engine: "mpmath",
    script: "computations/jonquiere_cyclotomic_general.py",
    witness:
      "computations/jonquiere-cyclotomic-general.witness.json",
    status: "verified",
  },
  cites: ["bloch2000", "zagier1986"],
  tags: [
    "multiplication-formula",
    "orbit-sum",
    "all-depths",
    "general-form",
    "polylogarithm",
    "cyclotomic",
    "graded-mikusinski",
    "theorem-level",
  ],
});
