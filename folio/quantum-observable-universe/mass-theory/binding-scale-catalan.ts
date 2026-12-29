import { definition } from "../../schema/builders";

export default definition({
  label: "def:binding-scale-catalan",
  renamedFrom: ["conj:binding-scale-catalan"],
  defines: ["borromean-energy-scale"],
  title: "Borromean energy scale $\\alpha = m_e \\times 8G$",
  lean: { ref: "qou:QOU.BindingScale.bindingScale_value",
    validation: "not_checked",
  },
  uses: ["def:borromean-baryon", "def:deep-block-trace-mass", "prop:plancherel-term-7-rescaling"],
  computation: {
    engine: "python",
    script: "computations/catalan_binding.py",
    witness: "computations/catalan-binding.witness.json",
    status: "verified",
    requires: ["mpmath"],
  },
  authorNotes: [
    { kind: "caveat", date: "2026-12-26", body: "Where alpha is read as the prefactor of the curvature-rank tail m^{>=4} = alpha * sum_{k>=4} Phi_k (conj:gravity-spectral-prefactor, the mass-tower table), with m^{>=4} the log of the deep-block trace (def:deep-block-trace-mass), the prefactor is forced to 1/W_{>=4} and no constant exists for n >= 5 (prop:plancherel-term-7-rescaling). The stated value alpha = m_e * 8G is unchanged. Tracked by qou-asae and qou-j4cz." },
    {
      kind: "status",
      date: "2026-12-27",
      body:
        "Was a conjecture that the scale equals the algebraic quantum volume at the physical $q$ times $m_e$. That equation is false for $1/2 \\le q \\le 2$ " +
        "(`QOU.MassTheory.BorromeanVolumeScale.scale_ne`, `docs/audits/2026-12-27-binding-scale-8g.md`, bean `qou-asae`). Owner card 2026-12-27: \"Change all five, merge when green\".",
    },
    {
      kind: "status",
      date: "2026-07-27",
      body:
        "The analytic backing of the `8G` scale is upgraded: the Borromean " +
        "volume-conjecture instance `(2π/N)·log⟨𝓑₃⟩_N → 8·Cl₂(π/2) = 8G` " +
        "is machine-proved sorry-free in-repo " +
        "(`QOU.Knot.FigureEightVolume.tendsto_log_borromeanKashaev_vol`, " +
        "`BorromeanVolume.lean`, PR #4381) — previously a van der Veen " +
        "literature citation. The Catalan value itself carries certified " +
        "rational bounds (`CatalanValueBounds.lean`: |G − rational| ≤ 1/24, " +
        "|Vol_Borromean − 7.3277247534| < 2/5). The identification of the " +
        "positive-sum carrier with the diagrammatic invariant remains the " +
        "cited Habiro/GL2011 input, per the carrier file's epistemic-status " +
        "header.",
    },
  ],
});
