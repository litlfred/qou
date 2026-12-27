import { proof } from "../../schema/builders";

export default proof({
  label: "prf:complex-volume-cusped",
  title: "Proof: the complex volume of every hyperbolic manifold with cusps",
  uses: ["thm:complex-volume-cusped", "thm:complex-volume-rogers", "prf:complex-volume-rogers"],
  authorNotes: [
    { kind: "note", date: "2026-12-27", body: "Lean: the steps are listed in `QOU.Transcendental.HyperbolicVolume.Neumann.Cycle.ComplexVolumeOfCusped` and `QOU.Transcendental.HyperbolicVolume.Neumann.Cycle.ExtendedClass`. Step 1: `CuspSystem.exists_cuspMap`, `d_labels_mem_rel`, `CuspSystem.exists_integral_cycle`, `Kleinian.exists_integral_cycle`. Step 2: `exists_sum_sub_mem_rel`, `exists_gluing_of_cycle`, `CuspSystem.exists_developed`. Step 3: `CuspSystem.exists_degree`, `sum_wint_of_degree`. Step 4: `DevelopedGluing.exists_labelData`, `LabelData.im_value`, `wint_eq_blochD`. Step 5: `TileLabels.sum_flags_form`, `LabelData.exists_dep_of_cyclic`, `sum_alternating_eq_zero_of_dep`. Steps 2 to 5 for any ideal cycle and any degree: `CuspSystem.exists_complexVolume_of_cycle`." },
  ],
});
