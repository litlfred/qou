import { corollary } from "../../schema/builders";

export default corollary({
  label: "cor:knot-factor-amphicheiral",
  title:
    "Knot factor for Markov-amphicheiral knots: sum of positive squares",
  lean: {
    ref: "qou:QOU.BraidKnot.knot_factor_amphicheiral",
    validation: "not_checked",
  },
  uses: ["prop:knot-factor-spectral-form"],
  tags: [
    "knot-factor",
    "amphicheiral",
    "figure-eight",
    "alternating-block",
    "tritium",
    "helium-3",
  ],
  computation: {
    engine: "sympy",
    script: "computations/probes/knot_factor_amphicheiral_BD_probe.py",
    witness: "computations/probes/knot-factor-amphicheiral-BD-probe.witness.json",
    status: "verified",
  },
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-07",
      body: "The Lean `knot_factor_amphicheiral` matches the statement: from conjugacy $\\beta^*_\\mathcal{K} = w\\beta_\\mathcal{K}w^{-1}$ with $w$ a unit, and characters that are traces ($\\chi_\\lambda(xy) = \\chi_\\lambda(yx)$), it derives $\\chi_\\lambda(\\beta^*) = \\chi_\\lambda(\\beta)$ and concludes $a_\\mathcal{K} = \\sum_\\lambda w_\\lambda \\chi_\\lambda(\\beta)^2/\\chi_\\lambda(\\mathbf{1})^2$; `knot_factor_amphicheiral_nonneg` adds $a_\\mathcal{K} \\ge 0$ over an ordered field when every $w_\\lambda \\ge 0$. The identification of the abstract `HeckeExpansion` data with the characters enters as the hypotheses `hc`, `hc_mirror`. The earlier alternating-block sign-flip form is kept as `knot_factor_amphicheiral_sign_flip`.",
    },
    {
      kind: "note",
      body:
        "**§7c base ring.** `HeckeExpansion` is generic over its Hecke base " +
        "ring `{R : Type*} [Field R]`, so `Amphicheiral`, `altRatio` and " +
        "`knot_factor_amphicheiral` are too; nothing in either file uses an " +
        "ordering, `Real.*` or any archimedean input. A field (not a " +
        "`CommRing`) is required: the pairing is normalised by " +
        "$\\chi_\\lambda(\\mathbf{1})^2 = (\\dim_q V_\\lambda)^2$, which is " +
        "a Laurent polynomial in $q$ and not a unit of " +
        "$\\mathbb{Z}[q^{\\pm 1}]$, so the quotient lands in the fraction " +
        "field $\\mathbb{Q}(q)$. $R := \\mathbb{R}$ is an instance for " +
        "archimedean evaluation.",
    },
  ],
});
