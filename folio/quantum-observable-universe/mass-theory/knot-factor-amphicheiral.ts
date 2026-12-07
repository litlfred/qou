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
      kind: "caveat",
      date: "2026-11-29",
      body: "The Lean declaration knot_factor_amphicheiral proves $a_\\mathcal{K} = 1 - w_{\\mathrm{alt}}(1 + r_{\\mathrm{alt}}^2)$ under the hypothesis that the mirror character flips sign on the alternating block and a normalisation of the other blocks; the stated formula as a sum of squares under conjugacy of $\\beta^*_\\mathcal{K}$ and $\\beta_\\mathcal{K}$, and the hypothesis $w_\\lambda \\ge 0$ for non-negativity, are not formalised.",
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
