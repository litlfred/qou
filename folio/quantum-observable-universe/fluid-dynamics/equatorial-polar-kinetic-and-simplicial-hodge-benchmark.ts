import { remark } from "../../schema/builders";

export default remark({
  label: "rem:equatorial-polar-kinetic-and-simplicial-hodge-benchmark",
  title:
    "Proton-calibrated diffusivity excess, tetrahedral-octahedral Hodge grading, and radial-star nuclear benchmarks",
  interprets: "thm:equatorial-polar-kinetic-and-simplicial-hodge",
  uses: [
    "thm:equatorial-polar-kinetic-and-simplicial-hodge",
    "conj:star-homogenized-one-cell-kinetic-binding",
    "conj:one-cell-edge-share-rule",
    "prop:level-3a-two-row-isobaric-parabola",
  ],
  cites: [
    "ame2020",
    "codata2022",
    "pdg2024",
    "danielewicz-lee2009",
    "eckmann1944",
    "horak-jost2013",
    "garland1973",
    "oppenheim2018",
  ],
  tags: [
    "quantum-pressure",
    "fluid-dynamics",
    "simplicial-hodge",
    "garland-method",
    "nuclear-binding",
    "beta-decay",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-08",
      body: "85-dps verified benchmark summary for `thm:equatorial-polar-kinetic-and-simplicial-hodge` and `conj:star-homogenized-one-cell-kinetic-binding`, backed by `QOU/Transcendental/FluidDynamics/EquatorialPolarViscosityRatioReal.lean` (`debt: 0`) and `computations/probes/simplicial-hodge-binding-and-composite-qbeta.witness.json` (bean `qou-5p1k`).",
    },
  ],
});
