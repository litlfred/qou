import { remark } from "../../schema/builders";

export default remark({
  label: "rem:composite-beta-shape-and-benchmark-upgrade-comparison",
  title:
    "Empirical comparison of finite-nuclear-size and radiatively dressed composite $\\beta^-$ half-lives and three-dimensional Wigner--Sylvester / radial-star $Q_{\\beta^-}$ benchmarks",
  interprets: "thm:composite-beta-shape-and-benchmark-upgrade",
  uses: [
    "thm:composite-beta-shape-and-benchmark-upgrade",
    "conj:composite-beta-fns-and-3d-benchmark-qbeta",
    "rem:fcc-gamow-teller-halflife-benchmarks",
    "rem:borromean-diquark-quadrupole-split-comparison",
  ],
  computation: {
    engine: "mpmath",
    script: "computations/probes/composite_beta_halflives_and_benchmark_qbeta_probe.py",
    witness:
      "computations/probes/composite-beta-halflives-and-benchmark-qbeta-probe.witness.json",
    status: "verified",
    requires: ["mpmath"],
  },
  cites: [
    "ame2020",
    "codata2022",
    "pdg2024",
    "behrens-buhring1971",
    "behrens-buhring1982",
    "wilkinson1982",
    "rose1936",
    "sirlin1967",
    "wigner1937",
    "mayer1949",
  ],
  tags: [
    "beta-decay",
    "half-life",
    "shape-factor",
    "finite-nuclear-size",
    "radiative-corrections",
    "ame2020",
    "benchmark",
    "wigner-su4",
    "radial-star",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-09",
      body: "85-dps proton-pinned comparison-boundary evaluation (`0` fitted parameters, `0` `float64`) backed by `computations/probes/composite-beta-halflives-and-benchmark-qbeta-probe.witness.json` and `QOU/Nuclear/CompositeBetaShapeAndBenchmarkUpgrade.lean` (bean `qou-ac8h`): reduces ${}^{137}\\mathrm{Cs} \\to {}^{137}\\mathrm{Ba}^*$ (`1u`, $S_{\\mathrm{MJ}} = 1/48$) half-life residual from `+9.49%` (`+0.0394 dex`) bare down to `+4.64%` (`+0.0197 dex`) under surface $\\delta\\lambda_2^{\\mathrm{FNS}}$ + Sirlin outer + EW inner dressing and `+4.14%` (`+0.0176 dex`; `-1.38%` vs the `94.70%` `1u` partial branch) under volume-convolved FNS + radiative dressing, while upgrading the six `[Unclassified]` 1D transfer-matrix $Q_{\\beta^-}$ benchmarks (`71.66%` branch median / `88.47%` gs median) to `6/6` exothermic predictions at `16.64%` ground-to-ground median (`37.88%` branch median; `89.59%` / `131.7%` pure $T_d$ radial-star median, lifting `3/6` discrete site-ordered exothermicity to `6/6`).",
    },
  ],
});
