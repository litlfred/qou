import { proof } from "../../schema/builders";

export default proof({
  label: "prf:complex-volume-finite-volume",
  title: "Proof: the complex volume of every hyperbolic manifold of finite volume",
  uses: ["thm:complex-volume-finite-volume", "thm:complex-volume-rogers", "prf:complex-volume-rogers"],
  authorNotes: [
    { kind: "note", date: "2026-12-28", body: "Lean: the steps are listed in `QOU.Transcendental.HyperbolicVolume.Neumann.Cycle.ComplexVolume` and `QOU.Transcendental.HyperbolicVolume.Neumann.Cycle.ExtendedClass`. The ideal points: `IdealOrbits`, `exists_idealOrbit`, `eq_one_of_fixes_orbit`, `exists_smulH_eq_of_pow_eq_one`, and for cusps `CuspSystem.free_of_perm`, `CuspSystem.exists_stabilizer`. Step 1: `d_labels_mem_rel`, with cusps `CuspSystem.exists_cuspMap`, `CuspSystem.exists_integral_cycle`, `Kleinian.exists_integral_cycle`, without cusps `exists_idealCycle_of_compact`. Step 2: `exists_sum_sub_mem_rel`, `exists_gluing_of_cycle`, `IdealOrbits.exists_developed`. Step 3: `CuspSystem.exists_degree`, `ae_hasSum_of_setIntegral_invariant`, `Kleinian.exists_idealCycle_degree_one`, `exists_idealCycle`, `sum_wint_of_degree`. Step 4: `DevelopedGluing.exists_labelData`, `LabelData.im_value`, `wint_eq_blochD`. Step 5: `TileLabels.sum_flags_form`, `exists_generator_or_sq_eq_one`, `LabelData.exists_dep_of_cyclic`, `sum_alternating_eq_zero_of_dep`. Steps 2 to 5 for any ideal cycle and any degree: `IdealOrbits.exists_complexVolume_of_cycle`." },
  ],
});
