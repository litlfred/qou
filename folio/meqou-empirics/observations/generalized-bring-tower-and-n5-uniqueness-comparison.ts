import { remark } from "../../schema/builders";

export default remark({
  label: "rem:generalized-bring-tower-and-n5-uniqueness-comparison",
  title:
    "Generalized $S_N$ Bring tower $B_3$--$B_{10}$ Hurwitz symmetry-density profile, hyperbolic areas, and fixed-$N = 5$ fiber channel census at 85 dps",
  interprets: "meqou-geometry-and-mass:thm:generalized-bring-tower-and-n5-uniqueness",
  computation: {
    engine: "python+mpmath",
    status: "verified",
    script:
      "computations/foundations/generalized_bring_tower_and_n5_uniqueness_probe.py",
    witness:
      "computations/foundations/generalized-bring-tower-and-n5-uniqueness.witness.json",
  },
  uses: [
    "meqou-geometry-and-mass:thm:generalized-bring-tower-and-n5-uniqueness",
    "meqou-geometry-and-mass:thm:descartes",
    "meqou-foundations:def:brings-surface",
    "meqou-foundations:def:aether-parameter",
  ],
  cites: [
    "bring1786",
    "klein1884ikosaeder",
    "hurwitz1892",
    "edge1978",
    "codata2022",
  ],
  tags: [
    "brings-surface",
    "hurwitz-bound",
    "curve-tower",
    "benchmarks",
    "empirical-comparison",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-31",
      body: "Exact SymPy + 130-dps FLINT `arb` / 120-dps `mpmath` (85-dps output, max dual-engine discrepancy `2.23e-116`) comparison summary for `thm:generalized-bring-tower-and-n5-uniqueness`, backed by `computations/foundations/generalized-bring-tower-and-n5-uniqueness.witness.json` (`q0Anchor = 'proton'`, `selected = 'none'`, `fitted_parameters = 0`, `fake_retirements = 0`). Records exact genera, Hurwitz symmetry density peaking at `10/21` (`47.619%`) at `N = 5`, hyperbolic areas, and the open Regime A vs. Regime B architectural selection boundary.",
    },
  ],
});
