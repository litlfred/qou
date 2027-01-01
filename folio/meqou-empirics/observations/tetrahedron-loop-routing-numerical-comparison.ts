import { remark } from "../../schema/builders";

export default remark({
  label: "rem:tetrahedron-loop-routing-numerical-comparison",
  title: "Empirical comparison of light-nuclear loop routing, colour-slot summation, and tetrahedral folding",
  interprets: "meqou-geometry-and-mass:thm:tetrahedron-plaquette-hinge-spectral-bridge",
  uses: [
    "meqou-geometry-and-mass:thm:tetrahedron-plaquette-hinge-spectral-bridge",
    "meqou-foundations:prop:electrical-collision-rewrite-bridge",
  ],
  cites: ["ame2020", "yekutieli2015"],
  tags: [
    "nuclear-binding",
    "comparison-boundary",
    "tetrahedron",
    "non-abelian-stokes",
    "loop-current",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-01",
      body:
        "Empirical comparison boundary (`AGENTS.md`, `calibration-and-fitting.md`, zero fitted parameters) backed by 85-dps witness `computations/probes/k4_colour_tower_slots_k2/k4-colour-tower-slots-k2.witness.json` and 90-dps witness `computations/probes/symmetry_energy/whole-nucleus-weight-state.witness.json`. A comparison with measured ratios carries no Lean: the former interval enclosures are in fsh-guts under `retired-lean/q0-windows-main-2026-12-26/` (owner ruling 2026-12-11).",
    },
  ],
});
