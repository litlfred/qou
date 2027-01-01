import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:equatorial-polar-kinetic-and-simplicial-hodge",
  lean: {
    ref: "qou:QOU.FluidDynamics.EquatorialPolarKineticAndSimplicialHodge.equatorial_polar_kinetic_and_simplicial_hodge_package",
  },
  title:
    "Equatorial polar kinetic splitting, glued simplicial Hodge-$2$ trace, one-cell edge share excess, and Garland--Oppenheim link localization",
  uses: [
    "meqou-geometry-and-mass:prop:discrete-quantum-pressure",
    "meqou-geometry-and-mass:prop:relational-quantum-pressure-gradient",
    "prop:level-3a-two-row-isobaric-parabola",
    "conj:one-cell-edge-share-rule",
  ],
  cites: [
    "podles1987",
    "woronowicz1987-twisted-su2",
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
    { kind: "status", date: "2026-12-23", body: "The kinetic cube ratio over any commutative ring in which $2$, $3$, $m_p$ and $m_\\pi$ are not zero divisors, where it was over an integral domain of characteristic zero. Owner 2026-12-23: 'If a proof is over a field, reprove COMMRING r'." },
    { kind: "note", date: "2026-12-11", body: "Owner card 2026-12-11, verbatim \"Extend the Dec 7 rule to all\": the cited Lean is restated symbolic in q (and in the masses); its q0-window, decimal-q0 and measured-mass enclosures are retired to fsh-guts (retired-lean/q0-windows-2026-12-11). The evaluation at q_0 stays in prose (Evaluation at q0), with no Lean." },
    {
      kind: "status",
      date: "2026-12-08",
      body: "Machine-checked (`0` `sorry`, `0` custom axioms, `0` `ℝ`/`ℂ` imports, `0` `[Field]` binders, `0` `field_simp`, `0` `classical`, `0` array-operator imports in `QOU/FluidDynamics/EquatorialPolarKineticAndSimplicialHodge.lean`, `outside boundary: 0`; single-theorem Archimedean `ℝ` companion `equatorialPolarViscosity_and_pionSphere_real_package` in `QOU/Transcendental/FluidDynamics/EquatorialPolarViscosityRatioReal.lean`, `debt: 0`). Companion 85-dps witness: `computations/probes/simplicial-hodge-binding-and-composite-qbeta.witness.json` (bean `qou-5p1k`).",
    },
  ],
});
