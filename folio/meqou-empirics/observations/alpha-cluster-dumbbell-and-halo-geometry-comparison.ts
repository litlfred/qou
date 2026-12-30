import { remark } from "../../schema/builders";

export default remark({
  label: "rem:alpha-cluster-dumbbell-and-halo-geometry-comparison",
  title:
    "Zero-parameter $85$-dps ${}^8\\mathrm{Be} \\to 2\\alpha$ R-matrix resonance width, ${}^6\\mathrm{Li}$ halo $12 / 12$ fusion sign scorecard, and Ikeda $3\\alpha / 4\\alpha$ cluster-ring benchmarks",
  interprets: "meqou-standard-model:prop:alpha-cluster-dumbbell-and-halo-geometry",
  uses: [
    "meqou-standard-model:prop:alpha-cluster-dumbbell-and-halo-geometry",
    "meqou-standard-model:prop:level-3a-two-row-isobaric-parabola",
    "meqou-standard-model:prop:seniority-alpha-preformation-and-qalpha-split",
  ],
  cites: [
    "ikeda-takigawa-horiuchi1968",
    "saito1969",
    "teichmann-wigner1952",
    "lane-thomas1958",
    "gamow1928",
    "ame2020",
    "nubase2020",
    "codata2022",
    "pdg2024",
  ],
  tags: [
    "alpha-clustering",
    "beryllium-8",
    "lithium-6",
    "carbon-12",
    "oxygen-16",
    "light-ion-fusion",
    "r-matrix",
    "benchmarks",
  ],
  computation: {
    engine: "mpmath",
    script: "computations/probes/alpha_cluster_dumbbell_be8_and_halo_probe.py",
    witness:
      "computations/probes/alpha-cluster-dumbbell-be8-and-halo-probe.witness.json",
    status: "verified",
    requires: ["mpmath", "sympy"],
  },
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-08",
      body: "85-dps proton-pinned zero-parameter benchmark comparison for `prop:alpha-cluster-dumbbell-and-halo-geometry`, certified in `computations/probes/alpha-cluster-dumbbell-be8-and-halo-probe.witness.json` (`0` float64, `0` fitted parameters) for bean `qou-ac9f`.",
    },
  ],
});
