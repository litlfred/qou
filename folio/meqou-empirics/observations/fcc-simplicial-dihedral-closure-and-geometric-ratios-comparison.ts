import { remark } from "../../schema/builders";

export default remark({
  label: "rem:fcc-simplicial-dihedral-closure-and-geometric-ratios-comparison",
  title:
    "Hafstad--Teller $2 D_3$ $\\alpha$-polyhedra, 18-nuclide zero-free-parameter AME2020 binding benchmark, and $|S_3| = 6$ Weyl-chamber Higgs fold at $q_0$",
  interprets: "meqou-standard-model:thm:fcc-simplicial-dihedral-closure-and-geometric-ratios",
  uses: [
    "meqou-standard-model:thm:fcc-simplicial-dihedral-closure-and-geometric-ratios",
    "meqou-standard-model:thm:shared-cluster-octupole-alpha-and-spin-projected-beta",
  ],
  cites: [
    "hafstad-teller1938",
    "ame2020",
    "pdg2024",
    "ame2020tables",
  ],
  tags: [
    "nuclear-binding",
    "alpha-clustering",
    "higgs",
    "benchmarks",
  ],
  computation: {
    engine: "mpmath",
    script:
      "computations/nuclear/ntable_tier2_n44_fcc_cluster_n47_f4_probe.py",
    witness:
      "computations/nuclear/ntable-tier2-n44-fcc-cluster-n47-f4.witness.json",
    status: "verified",
    requires: ["mpmath", "sympy"],
  },
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-17",
      body: "85-dps proton-pinned zero-free-parameter comparison (`computations/nuclear/ntable-tier2-n44-fcc-cluster-n47-f4.witness.json`, `q0Anchor = 'proton'`, `0` float64, `0` fitted parameters, `selected = 'none'`).",
    },
  ],
});
