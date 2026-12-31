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
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-30",
      body: "Wave-17 generic-QOU pullback of top open roots N48 and F39 (#22099): added pairwise-disjoint 35/114 (30.70 percent) cascade collapsing F39 to one binary custodial bit (q_R = q vs 1, gap [2]_q |Q| = 0.021912) and N48 to one antipodal close-packing symmetry choice (FCC vs HCP) generating all 7 nuclear magic numbers [2, 8, 20, 28, 50, 82, 126] identically. Certified by 8 Lean theorems and 128/120/85-dps dual-engine witness (max_rel_diff 7.76e-119, 0 fits, 0 fake retirements).",
      see: "docs/audits/2026-12-30-vol1234-wave17-track2-bring-and-ae.md",
    },
    {
      kind: "status",
      date: "2026-12-17",
      body: "85-dps proton-pinned zero-free-parameter comparison (`computations/nuclear/ntable-tier2-n44-fcc-cluster-n47-f4.witness.json`, `q0Anchor = 'proton'`, `0` float64, `0` fitted parameters, `selected = 'none'`).",
    },
  ],
});
