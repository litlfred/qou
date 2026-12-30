import { remark } from "../../schema/builders";

export default remark({
  label: "rem:composite-beta-shape-and-benchmark-upgrade-comparison",
  title:
    "Empirical comparison of finite-nuclear-size and radiatively dressed composite $\\beta^-$ half-lives and three-dimensional Wigner--Sylvester / radial-star $Q_{\\beta^-}$ benchmarks",
  interprets: "meqou-standard-model:thm:composite-beta-shape-and-benchmark-upgrade",
  uses: [
    "meqou-standard-model:thm:composite-beta-shape-and-benchmark-upgrade",
    "meqou-standard-model:conj:composite-beta-fns-and-3d-benchmark-qbeta",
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
    "baroni2016",
    "ramirez-jimenez-etal2026",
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
      body: "85-dps proton-pinned comparison-boundary evaluation (`0` fitted parameters, `0` `float64`) backed by `computations/probes/composite-beta-halflives-and-benchmark-qbeta-probe.witness.json` and `QOU/Nuclear/CompositeBetaShapeAndBenchmarkUpgrade.lean` (bean `qou-ac8h`): reduces ${}^{137}\\mathrm{Cs} \\to {}^{137}\\mathrm{Ba}^*$ (`1u`, $S_{\\mathrm{MJ}} = 1/96$) half-life residual from `+118.99%` (`+0.3404 dex`) bare to `+109.28%` (`+0.3207 dex`) under surface $\\delta\\lambda_2^{\\mathrm{FNS}}$ + Sirlin outer + EW inner dressing and `+108.28%` (`+0.3186 dex`; `+97.24%` vs the `94.70%` `1u` partial branch) under volume-convolved FNS + radiative dressing, while upgrading the six `[Unclassified]` 1D transfer-matrix $Q_{\\beta^-}$ benchmarks (`71.66%` branch median / `88.47%` gs median) to `6/6` exothermic Wigner--Sylvester predictions at `16.18%` ground-to-ground median (`34.94%` branch median); under the $\\Lambda_{\\mathrm{FCC}}$ site-sum Coulomb energy (#12890) the pure $T_d$ radial star is exothermic on `4/6` at `367.7%` / `313.4%` median.",
    },
  ],
});
