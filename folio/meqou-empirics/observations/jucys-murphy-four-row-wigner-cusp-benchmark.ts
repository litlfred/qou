import { remark } from "../../schema/builders";

export default remark({
  label: "rem:jucys-murphy-four-row-wigner-cusp-benchmark",
  title:
    "Empirical comparison of the $[k^4]$ $A = 16$ zero-crossing, $q$-Wigner $\\mathrm{SU}(4)$ isobar cusp, and $O(1)$ mass-table evaluation across $2{,}542$ nuclides",
  interprets: "meqou-standard-model:prop:jucys-murphy-four-row-wigner-cusp",
  uses: [
    "meqou-standard-model:prop:jucys-murphy-four-row-wigner-cusp",
  ],
  computation: {
    engine: "mpmath",
    script: "computations/probes/jucys_murphy_4row_wigner_mass_table_probe.py",
    witness:
      "computations/probes/jucys-murphy-4row-wigner-mass-table.witness.json",
    status: "verified",
  },
  cites: [
    "ame2020",
    "codata2022",
    "pdg2024",
    "wigner1937",
    "saito1969",
    "okounkov-vershik1996",
    "cherednik1992",
  ],
  tags: [
    "jucys-murphy",
    "wigner-su4",
    "oxygen-16",
    "alpha-clustering",
    "ame2020",
    "benchmark",
    "pauli-exclusion",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-08",
      body: "85-dps proton-pinned comparison-boundary evaluation (`0` fitted parameters, `0` `float64`, `20.38 ms` O(1) sweep across all `2,542` measured bound AME2020 nuclides; Track 3C-2 midpoint average excluded per anti-fit discipline; spatial coordination cap `z_nn <= 12` labeled conditional diagnostic without modifying scored `ACCURACY.md` rows) backed by `computations/probes/jucys-murphy-4row-wigner-mass-table.witness.json` and `QOU/Nuclear/JucysMurphyFourRowWigner.lean`.",
    },
  ],
});
