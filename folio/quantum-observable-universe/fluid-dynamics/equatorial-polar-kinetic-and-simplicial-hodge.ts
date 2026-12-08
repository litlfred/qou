import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:equatorial-polar-kinetic-and-simplicial-hodge",
  lean: {
    ref: "qou:QOU.FluidDynamics.EquatorialPolarKineticAndSimplicialHodge.equatorial_polar_kinetic_and_simplicial_hodge_package",
  },
  title:
    "Equatorial polar kinetic splitting, glued simplicial Hodge-$2$ trace, one-cell edge share excess, and Garland--Oppenheim link localization",
  uses: [
    "prop:discrete-quantum-pressure",
    "prop:relational-quantum-pressure-gradient",
    "prop:level-3a-two-row-isobaric-parabola",
    "conj:one-cell-edge-share-rule",
  ],
  cites: [
    "podles1987",
    "woronowicz1987",
    "woronowicz1989",
    "madelung1927",
    "eckmann1944",
    "horak-jost2013",
    "garland1973",
    "oppenheim2018",
    "danielewicz-lee2009",
  ],
  proofs: ["prf:equatorial-polar-kinetic-and-simplicial-hodge"],
  tags: [
    "quantum-pressure",
    "madelung",
    "fluid-dynamics",
    "simplicial-hodge",
    "garland-method",
    "symmetry-energy",
    "edge-share",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-08",
      body: "Machine-checked (`0` `sorry`, `0` custom axioms, `0` `ℝ`/`ℂ` imports, `0` `[Field]` binders, `0` `field_simp`, `0` `classical`, `0` array-operator imports in `QOU/FluidDynamics/EquatorialPolarKineticAndSimplicialHodge.lean`, `outside boundary: 0`; single-theorem Archimedean `ℝ` companion `equatorialPolarViscosity_and_pionSphere_real_package` in `QOU/Transcendental/FluidDynamics/EquatorialPolarViscosityRatioReal.lean`, `debt: 0`). Companion 85-dps witness: `computations/probes/simplicial-hodge-binding-and-composite-qbeta.witness.json` (bean `qou-5p1k`).",
    },
  ],
});
