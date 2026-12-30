import { corollary } from "../../schema/builders";

/**
 * The kinetic scale 2mτ = ħ² of the Bohr scale balance from the leading term of the
 * Pauli elimination. Owner card 2026-12-21 ("Revive 14740, then derive τ"); bean qou-5cni.
 */
export default corollary({
  label: "cor:bohr-kinetic-scale-from-dirac",
  title: "The kinetic scale of the Bohr model from the Dirac operator",
  lean: {
    ref: "qou:QOU.Observations.BohrVacuumRing.bohr_kinetic_scale_every_item",
    validation: "not_checked",
  },
  uses: [
    "prop:dirac-coulomb-large-component",
    "cor:bohr-model-physical-scale",
    "conj:bohr-model-closure",
    "meqou-standard-model:def:three-calibration-discipline",
    "meqou-foundations:cor:vacuum-ring",
    "meqou-foundations:def:categorical-dirac-operator",
    "meqou-foundations:rem:dirac-operator-origin",
  ],
  tags: ["hydrogen", "bohr-model", "bohr-radius", "dirac", "kinetic-scale", "classical-recovery"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item: QOU.Observations.BohrVacuumRing.bohr_kinetic_scale_every_item (QOU/Observations/BohrKineticEveryItem.lean); before, it named bohr_radius_of_dirac only. The scalars lie in the vacuum ring of the category, as on the page. Axioms propext, Classical.choice, Quot.sound at most. Issue #21324." },
    { kind: "status", date: "2026-12-21", body: "(Superseded 2026-12-28.) Lean `QOU.Observations.BohrKineticScale` (sorry-free; axioms propext, Classical.choice, Quot.sound): `leading_kinetic_rescale`, `kinetic_scale_of_dirac`, `bohrScaleHypotheses_of_dirac`, `bohr_radius_of_dirac`. Removes the kinetic field of `BohrScaleHypotheses` as an input; the Coulomb field and the identification of the Dirac mass with the electron unit stay premises. Owner card 2026-12-21; bean qou-5cni." },
    { kind: "status", date: "2026-12-21", body: "(Superseded 2026-12-28.) Pulled back to the vacuum ring (owner 2026-12-21: \"look at the twisted dirac from Franme coaction. Pull.statements back to vacuum ring\"). Lean `QOU.Observations.BohrVacuumRing` (sorry-free): `vacuumAlgebra` (End Y is an End(𝟙)-algebra via scalarSMul), `pauli_elimination_vacuum`, `pauli_elimination_categorical_dirac` (T = the categorical Dirac morphism), `kinetic_scale_vacuum`." },
  ],
});
