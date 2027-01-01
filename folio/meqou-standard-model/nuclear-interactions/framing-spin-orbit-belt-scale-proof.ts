import { proof } from "../../schema/builders";

export default proof({
  label: "prf:framing-spin-orbit-belt-scale",
  of: "prop:framing-spin-orbit-belt-scale",
  title: "Proof of the ribbon spin--orbit shape, equatorial belt unification, and coupling-window proposition",
  uses: [
    "prop:framing-spin-orbit-belt-scale",
    "meqou-foundations:def:quantum-observable-universe",
    "meqou-foundations:def:categorical-lagrangian",
    "prop:shell-closure-stability",
    "prop:light-nuclei-v3-bond-deficit",
    "prop:demand-stability",
  ],
  lean: {
    ref: "qou:QOU.Nuclear.FramingSpinOrbitBeltScaleBridge.framing_spinOrbit_belt_scale_package",
  },
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-02",
      body: "Proved item-by-item in QOU/Nuclear/FramingSpinOrbitBeltScaleBridge.lean (0 sorry, standard axioms [propext, Classical.choice, Quot.sound]): Item 1 via dressedRibbonTwist_spinOrbit_ratio_eq and ribbonTwist_spinOrbit_ratio_eq_q_pow; Item 2 via intruderSubshell_eq_equatorialBelt and mayerJensen_and_equatorialBelt_closures_agree; Item 3 via twiceNilssonCentroidEnergy_scale, spinOrbit_cones_scale_invariant, and inZeroFPSevenMagicGapChamber_projection_bounds; items 1-3 together via framing_spinOrbit_belt_scale_package. The evaluation at the input q_0 has no Lean (owner card 2026-12-11).",
    },
  ],
});
