import { remark } from "../../schema/builders";

export default remark({
  label: "rem:su3-goldstone-cloud-and-unit-tetrahedron-weight-comparison",
  title:
    "Static versus recoil-split $(\\pi, K, \\eta)$ Goldstone baryon cloud benchmarks and tetrahedral unit-weight sensitivity at 85 dps",
  interprets:
    "meqou-standard-model:thm:su3-goldstone-cloud-and-unit-tetrahedron-weight",
  computation: {
    engine: "python",
    status: "verified",
    script:
      "computations/standard_model/su3_goldstone_cloud_and_f31_unit_weight_probe.py",
    witness: [
      "computations/standard_model/su3-goldstone-cloud-and-f31-unit-weight-bridge.witness.json",
    ],
  },
  uses: [
    "meqou-standard-model:thm:su3-goldstone-cloud-and-unit-tetrahedron-weight",
    "meqou-foundations:def:aether-parameter",
  ],
  cites: [
    "codata2022",
    "pdg2024",
    "okubo1962",
    "de-rujula-georgi-glashow1975",
    "neumann-zagier1985",
  ],
  tags: [
    "baryon",
    "meson",
    "gell-mann-okubo",
    "hyperbolic-volume",
    "proton",
    "empirical-comparison",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-30",
      body: "85-dps proton-pinned comparison boundary summary for `thm:su3-goldstone-cloud-and-unit-tetrahedron-weight`, backed by `computations/standard_model/su3-goldstone-cloud-and-f31-unit-weight-bridge.witness.json` (`q0Anchor = 'proton'`, `selected = 'none'`, `fitted_parameters = 0`, `fake_retirements = 0`, `0` float64).",
    },
  ],
});
