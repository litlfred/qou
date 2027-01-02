import { remark } from "../../schema/builders";

export default remark({
  label: "rem:permutohedral-anstar-covering-kissing-and-voronoi-comparison",
  title:
    "90-dps lattice-geometry audit and $n = 1 \\dots 8$ covering-versus-packing comparison for permutohedral $A_n^*$",
  interprets:
    "meqou-geometry-and-mass:thm:permutohedral-anstar-covering-kissing-and-voronoi",
  uses: [
    "meqou-geometry-and-mass:thm:permutohedral-anstar-covering-kissing-and-voronoi",
    "meqou-geometry-and-mass:alg:rationalized-dual-slack-certificate",
  ],
  cites: [
    "conway-sloane1991",
    "conway-sloane1997",
    "conway-torquato2006-tetrahedra",
  ],
  computation: {
    engine: "python",
    status: "verified",
    script:
      "computations/standard_model/general_tower_permutohedral_anstar_covering_kissing_voronoi_probe.py",
    witness: [
      "computations/standard_model/general-tower-permutohedral-anstar-covering-kissing-voronoi.witness.json",
    ],
  },
  tags: [
    "permutohedron",
    "voronoi",
    "sphere-covering",
    "witness",
    "comparison",
    "appendix",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-31",
      body: "Backed by `computations/standard_model/general-tower-permutohedral-anstar-covering-kissing-voronoi.witness.json` (`q0Anchor = 'independent'`, `selected = 'none'`, `fitted_parameters = 0`, `fake_retirements = 0`, dual 135-dps python-flint arb + mpmath -> 90-dps output, max rel diff `3.13e-147`).",
    },
  ],
});
