import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:figure-eight-stokes-leading",
  renamedFrom: ["meqou-annexes:prop:figure-eight-stokes-leading"],
  lean: {
    ref: "qou:QCalculus.FigureEightStokesQSeries.figureEight_stokes_all_orders",
    validation: "not_checked",
  },
  title:
    "The $4_1$ Stokes matrices are integral, unimodular and mutually inverse under transposition, with Stokes constants $\\pm 3$, and $\\det W_m(q) = 2$",
  tags: [
    "figure-eight",
    "stokes-matrix",
    "unimodular",
    "q-series",
    "resurgence",
  ],
  uses: ["prop:fivetwo-stokes-unimodular"],
  cites: ["garoufalidis-gu-marino2023peacock", "dimofte-gaiotto-gukov2014"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-28",
      body:
        "The first column of $S^+(q)$ is now proved to all orders to give Stokes constants in the analytic sense: " +
        "[the theorem on all singularities](#thm:figure-eight-borel-all-singularities) (bean qou-b5s2).",
    },
    {
      kind: "status",
      date: "2026-12-28",
      body:
        "The entry $S^+(0)_{\\sigma_1\\sigma_2} = 3$ is now also proved as a Stokes constant in the analytic sense: " +
        "[the theorem on the Borel transform](#thm:figure-eight-borel-singularity) (bean qou-3jgd). " +
        "The identification of the higher coefficients of $S^\\pm(q)$ with Stokes constants stays cited.",
    },
    {
      kind: "status",
      date: "2026-12-23",
      body:
        "**Extended to all orders in $q$.** `lean.ref` is now " +
        "`figureEight_stokes_all_orders` in `QCalculus/FigureEightStokesDeterminant.lean` " +
        "(standard axioms only), which contains the constant terms, $\\det W_m(q) = 2$ for " +
        "$m \\ge -1$ (GGM Theorem 9), integrality, $\\det S^\\pm(q) = 1$ and the inversion " +
        "relation. The caveat of 2026-11-28 below now applies only to the analytic " +
        "identification (GGM Conjecture 10).",
    },
    {
      kind: "status",
      date: "2026-11-28",
      body:
        "**Proved sorry-free** (bean `qou-s5qs`, PR #10142). Lean file " +
        "`QCalculus/FigureEightStokesQSeries.lean`, namespace " +
        "`QCalculus.FigureEightStokesQSeries`: `constantCoeff_W`, `det_W_zero`, " +
        "`stokesPlus_zero` and `stokesMinus_zero`, bundled with the halved form " +
        "as `figureEight_stokes_leading` (the block's `lean.ref`), " +
        "over an arbitrary commutative ring. Higher coefficients through $q^6$ " +
        "are checked by the exact-integer probe " +
        "`computations/probes/figure_eight_stokes_q_series_probe.py` (8/8), " +
        "witness `figure-eight-stokes-q-series.witness.json`.",
    },
    {
      kind: "caveat",
      date: "2026-11-28",
      body:
        "**Erratum in the source.** Garoufalidis–Gu–Mariño eq. (5.59a), as " +
        "printed (arXiv v3), has left factor `[[0, -1], [1, 1]]`. " +
        "With it the $q^0$ term is `[[-1, -3], [0, 1]]` and " +
        "$\\det S^+ = -1$, contradicting the same paper's eq. (5.60) and eq. (61). " +
        "QOU uses `[[0, 1], [1, 1]]` (first-row sign flipped). " +
        "The sign is fixed independently by GGM eq. (21), $S^+_{\\sigma_1\\sigma_1}(q) = " +
        "\\mathrm{Ind}^{\\mathrm{rot}}_{4_1}(0,1;q)$, computed from the " +
        "Dimofte–Gaiotto–Gukov tetrahedral index: $1 - 8q - 9q^2 + \\dots$, " +
        "leading $+1$. Recorded in the bibliographic entry as errata item " +
        "`ggm2023-5.59a-row-sign`.",
    },
    {
      kind: "caveat",
      date: "2026-11-28",
      body:
        "**Leading order only.** Integrality of $S^\\pm(q)$ beyond $q^0$, " +
        "$\\det W_{-1}(q) = 2$ for all $q$ (GGM Theorem 9), and the " +
        "identification of these $q$-series with the Stokes matrices of the " +
        "Borel-resummed perturbative series (GGM Conjecture 10) are not proved " +
        "here; the last is analytic and stays cited.",
    },
  ],
});
