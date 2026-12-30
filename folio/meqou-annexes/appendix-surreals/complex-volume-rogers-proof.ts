import { proof } from "../../schema/builders";

export default proof({
  label: "prf:complex-volume-rogers",
  title: "Proof: the complex volume is a value of the Rogers dilogarithm",
  uses: ["thm:complex-volume-rogers", "meqou-geometry-and-mass:thm:ideal-tetrahedron-volume", "meqou-geometry-and-mass:prop:thurston-volume-additivity"],
  cites: ["neumann2004", "neumann-cspaper", "neumann-zagier1985"],
  citedSteps: [{ cite: "neumann-zagier1985" }],
  authorNotes: [
    { kind: "note", date: "2026-12-27", body: "Lean: the steps are listed in `QOU.Transcendental.HyperbolicVolume.Neumann.ComplexVolumeRogers`. $R$ on $\\widehat{\\mathcal P}(\\mathbb C)$: `neumann_proposition_2_5`. $\\hat\\nu$: `defect_of_mem`, `AddMonoidHom.alternating_fiveTerm`, `PreBloch.dehn_of`. Step 1: `Surgery.exists_labelData`, `Surgery.re_complexVolume`. Step 2: `TileLabels.sum_flags_form`. Step 3: `NeumannGluing.two_nsmul_sum_alternating`, `exists_generator_or_sq_eq_one`, `LabelData.exists_dep_of_cyclic`, `LabelData.sum_edgeLog_form_of_dep`. Step 4: `NeumannGluing.eval_dual`, `NeumannGluing.isTangent_dual`, `NeumannGluing.exists_isSolution`, `Surgery.exists_integral_solution`. Step 5: `Surgery.exists_eq_rogers`, `Surgery.extendedClass_mem`." },
  ],
});
