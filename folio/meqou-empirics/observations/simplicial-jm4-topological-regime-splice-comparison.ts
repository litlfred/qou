import { remark } from "../../schema/builders";

export default remark({
  label: "rem:simplicial-jm4-topological-regime-splice-comparison",
  title:
    "Cutoff-free $85$-dps light-to-bulk topological splice across $A = 2\\dots 16$ (`n = 65`) and the $2{,}542$-nuclide `AME2020` binding table",
  interprets: "meqou-standard-model:prop:simplicial-jm4-topological-regime-boundary",
  uses: [
    "meqou-standard-model:prop:simplicial-jm4-topological-regime-boundary",
    "meqou-standard-model:prop:alpha-cluster-dumbbell-and-halo-geometry",
    "meqou-standard-model:prop:jucys-murphy-four-row-wigner-cusp",
  ],
  cites: [
    "ikeda-takigawa-horiuchi1968",
    "wigner1937",
    "saito1969",
    "murphy1992",
    "ame2020",
    "codata2022",
    "pdg2024",
  ],
  tags: [
    "simplicial-homology",
    "jucys-murphy",
    "alpha-clustering",
    "oxygen-16",
    "deuteron",
    "triton",
    "light-nuclei",
    "benchmarks",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-09",
      body: "85-dps proton-pinned zero-parameter benchmark comparison for `prop:simplicial-jm4-topological-regime-boundary` across all 65 `AME2020` light nuclides (`2 <= A <= 16`) and the full 2,542-nuclide `Z >= 1, N >= 1` binding table (`selectedArm = 'none'`, `0` float64, `0` fitted parameters, `0` numerical mass-number cutoffs), certified in `computations/nuclear/simplicial-regime-topological-splice.witness.json` for bean `qou-w5n2`.",
    },
  ],
  computation: {
    engine: "mpmath",
    script: "computations/nuclear/simplicial_regime_topological_splice_probe.py",
    witness: "computations/nuclear/simplicial-regime-topological-splice.witness.json",
    status: "experimental",
  },
});
