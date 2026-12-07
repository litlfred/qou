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
    { kind: "note", date: "2026-12-07", body: "Statement restated (owner-approved) to name the hypothesis $w_\\lambda = \\tau(e_\\lambda) \\ge 0$ needed for non-negativity of each summand. The Lean knot_factor_amphicheiral still proves a different formula, $a = 1 - w_{\\mathrm{alt}}(1+h^2)$ under a mirror sign-flip hypothesis, and carries neither the conjugacy hypothesis nor $w_\\lambda \\ge 0$." },
    {
      kind: "caveat",
      date: "2026-11-29",
      body: "The Lean declaration knot_factor_amphicheiral proves $a_\\mathcal{K} = 1 - w_{\\mathrm{alt}}(1 + r_{\\mathrm{alt}}^2)$ under the hypothesis that the mirror character flips sign on the alternating block and a normalisation of the other blocks; the stated formula as a sum of positive squares under conjugacy of $\\beta^*_\\mathcal{K}$ and $\\beta_\\mathcal{K}$ is not formalised.",
    },
    {
      kind: "caveat",
      date: "2026-08-21",
      body:
        "**The Lean now proves $a = 1 - w_{\\mathrm{alt}}(1 + h^2)$, not the " +
        "displayed $a = 1 - h^2$ — and the gap is real, not a " +
        "rearrangement.** `knot_factor_amphicheiral` used to conclude " +
        "$\\exists a,\\ a = 1 - w_{\\mathrm{alt}} h^2$, proved `⟨_, rfl⟩`. " +
        "That holds for every $\\beta$, $\\beta^*$ and every choice of " +
        "alternating block, so it used neither the amphicheirality " +
        "hypothesis nor the off-block normalisation; it was found by the " +
        "`lean-self-assuming-audit` sweep once the detector learned to see " +
        "an unnamed witness. The theorem now derives the pairing from " +
        "`Amphicheiral` and the normalisation, and what comes out is " +
        "$1 - w_{\\mathrm{alt}} - w_{\\mathrm{alt}} h^2$: the alternating " +
        "block contributes $-w_{\\mathrm{alt}} h^2$ by the mirror sign flip, " +
        "the rest contribute $1 - w_{\\mathrm{alt}}$ by hypothesis. " +
        "Recovering the displayed $1 - h^2$ needs the non-alternating " +
        "blocks to sum to $1$, not to $1 - w_{\\mathrm{alt}}$. **Which " +
        "normalisation the chapter intends is an authoring decision** — " +
        "the two agree only at $w_{\\mathrm{alt}} = 0$, where the corollary " +
        "says nothing about $h$. The `computation` probe below should be " +
        "re-read against whichever is chosen before this block leaves " +
        "`not_checked`.",
    },
    {
      kind: "refined-framing",
      date: "2026-08-09",
      body:
        "**§7c base ring — the `ℝ` is gone; superseded 2026-08-09.** The " +
        "2026-08-07 note recorded that `altRatio` and the knot factor `a` " +
        "were typed over `ℝ` *inherited from* `HeckeExpansion` in " +
        "`KnotFactorSpectralDerivation`. That root cause has now been " +
        "removed rather than documented: `HeckeExpansion` is generic over " +
        "its Hecke base ring `{R : Type*} [Field R]`, so `Amphicheiral`, " +
        "`altRatio` and `knot_factor_amphicheiral` are too. Nothing in " +
        "either file uses an ordering, `Real.*`, or any archimedean input, " +
        "so no specialisation remains to acknowledge. A field (not a " +
        "`CommRing`) is still required: the pairing is normalised by " +
        "$\\chi_\\lambda(\\mathbf{1})^2 = (\\dim_q V_\\lambda)^2$, which is " +
        "a Laurent polynomial in $q$ and not a unit of " +
        "$\\mathbb{Z}[q^{\\pm 1}]$, so the quotient lands in the fraction " +
        "field $\\mathbb{Q}(q)$ — matching the narrative's *\"holds exactly " +
        "in $R$\"*. $R := \\mathbb{R}$ remains an instance for archimedean " +
        "evaluation at the substrate anchor.",
    },
  ],
});
