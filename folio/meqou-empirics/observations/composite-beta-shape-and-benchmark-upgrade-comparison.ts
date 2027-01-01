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
      kind: "note",
      date: "2026-12-30",
      body: "Wave-15 F24 nuclear-pasta virial sequence and F25 15-emitter delta_C CVC bridge (#22072, downstream effective-theory consistency): proved calculus-free E_surf = 2 E_Coul virial minimum and universal 5-phase volume-fraction crossings (0.2153, 0.3550, 0.6450, 0.7847) with sigma_0^QOU = 1.0356 MeV/fm^2, plus zero-fit Damgaard HO delta_C collapsing 15-emitter superallowed ft stdev 2.70x from 12.45 s to 4.61 s (Woods-Saxon tails and shell-model delta_C1 honestly quarantined). Backed by 7 Lean theorems and 120/100/85-dps dual-engine witness (max_diff 1.22e-85, 0 fits, 0 fake retirements).",
      see: "docs/audits/2026-12-30-vol1234-wave15-ntable-ftable-master.md",
    },
    {
      kind: "status",
      date: "2026-12-09",
      body: "85-dps proton-pinned comparison-boundary evaluation (`0` fitted parameters, `0` `float64`) backed by `computations/probes/composite-beta-halflives-and-benchmark-qbeta-probe.witness.json` and `QOU/Nuclear/CompositeBetaShapeAndBenchmarkUpgrade.lean` (bean `qou-ac8h`): reduces ${}^{137}\\mathrm{Cs} \\to {}^{137}\\mathrm{Ba}^*$ (`1u`, $S_{\\mathrm{MJ}} = 1/96$) half-life residual from `+118.99%` (`+0.3404 dex`) bare to `+109.28%` (`+0.3207 dex`) under surface $\\delta\\lambda_2^{\\mathrm{FNS}}$ + Sirlin outer + EW inner dressing and `+108.28%` (`+0.3186 dex`; `+97.24%` vs the `94.70%` `1u` partial branch) under volume-convolved FNS + radiative dressing, while upgrading the six `[Unclassified]` 1D transfer-matrix $Q_{\\beta^-}$ benchmarks (`72.62%` branch median / `88.24%` gs median) to `6/6` exothermic Wigner--Sylvester predictions at `24.73%` ground-to-ground median (`89.44%` branch median); under the $\\Lambda_{\\mathrm{FCC}}$ site-sum Coulomb energy (#12890) the pure $T_d$ radial star is exothermic on `4/6` at `376.6%` / `313.4%` median.",
    },
  ],
});
