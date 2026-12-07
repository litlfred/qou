import { remark } from "../../schema/builders";

export default remark({
  label: "rem:tetrahedron-loop-routing-numerical-comparison",
  title: "Empirical comparison of light-nuclear loop routing, colour-slot summation, and tetrahedral folding",
  interprets: "thm:tetrahedron-plaquette-hinge-spectral-bridge",
  uses: [
    "thm:tetrahedron-plaquette-hinge-spectral-bridge",
    "prop:electrical-collision-rewrite-bridge",
  ],
  cites: ["ame2020", "yekutieli2015"],
  tags: [
    "nuclear-binding",
    "comparison-boundary",
    "tetrahedron",
    "non-abelian-stokes",
    "loop-current",
  ],
  lean: {
    ref: "qou:QOU.Nuclear.TetrahedronPlaquetteAndSpectralBinding.k4_plaquette_and_hinge_enclosures",
    validation: "leanok",
  },
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-01",
      body:
        "Empirical comparison boundary (`AGENTS.md`, `calibration-and-fitting.md`, zero fitted parameters) backed by 85-dps witness `computations/probes/k4_colour_tower_slots_k2/k4-colour-tower-slots-k2.witness.json` and 90-dps witness `computations/probes/symmetry_energy/whole-nucleus-weight-state.witness.json`, with ordered-field interval enclosures proved in `QOU/Nuclear/TetrahedronPlaquetteAndSpectralBindingBridge.lean` (`spectral_deuteron_scale_enclosures`, `k4_plaquette_and_hinge_enclosures`, `k2_colour_tower_shape_dichotomy`).",
    },
  ],
});
