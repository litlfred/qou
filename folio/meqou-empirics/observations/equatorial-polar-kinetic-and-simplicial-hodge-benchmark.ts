import { remark } from "../../schema/builders";

export default remark({
  label: "rem:equatorial-polar-kinetic-and-simplicial-hodge-benchmark",
  title:
    "Proton-calibrated diffusivity excess, tetrahedral-octahedral Hodge grading, and radial-star nuclear benchmarks",
  interprets: "meqou-standard-model:thm:equatorial-polar-kinetic-and-simplicial-hodge",
  uses: [
    "meqou-standard-model:thm:equatorial-polar-kinetic-and-simplicial-hodge",
    "meqou-standard-model:conj:star-homogenized-one-cell-kinetic-binding",
    "meqou-standard-model:conj:one-cell-edge-share-rule",
    "meqou-standard-model:prop:level-3a-two-row-isobaric-parabola",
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
    { kind: "note", date: "2026-12-11", body: "Owner card 2026-12-11, verbatim \"Extend the Dec 7 rule to all\": the cited Lean is restated symbolic in q (and in the masses); its q0-window, decimal-q0 and measured-mass enclosures are retired to fsh-guts (retired-lean/q0-windows-2026-12-11). The evaluation at q_0 stays in prose (Evaluation at q0), with no Lean." },
    {
      kind: "status",
      date: "2026-12-08",
      body: "85-dps verified benchmark summary for `thm:equatorial-polar-kinetic-and-simplicial-hodge` and `conj:star-homogenized-one-cell-kinetic-binding`, backed by `QOU/Transcendental/FluidDynamics/EquatorialPolarViscosityRatioReal.lean` (`debt: 0`) and `computations/probes/simplicial-hodge-binding-and-composite-qbeta.witness.json` (bean `qou-5p1k`).",
    },
  ],
});
