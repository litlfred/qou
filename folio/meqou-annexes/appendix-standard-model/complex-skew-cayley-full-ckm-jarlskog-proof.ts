import { proof } from "../../schema/builders";

export default proof({
  label: "prf:complex-skew-cayley-full-ckm-jarlskog",
  of: "thm:complex-skew-cayley-full-ckm-jarlskog",
  title:
    "Adjugate-cleared two-sector skew-Cayley algebra over $R[i]$, row-orthogonality plaquette reduction, and unit-circle linear combination",
  uses: ["thm:complex-skew-cayley-full-ckm-jarlskog"],
  lean: {
    ref: "qou:QOU.StandardModel.ComplexSkewCayleyJarlskog.complex_skew_cayley_jarlskog_package",
  },
  authorNotes: [
    { kind: "note", date: "2026-12-09", body: "Relocated from reader prose during Tranche 12 voice drain (qou-6dtd): Lean declarations: `CkmGauss R`, `CkmMat3 R`, `two_sector_ckm_unitarity_and_real_cube_det`, `single_sector_cayley_unitarity_and_cube_det`, `CkmMat3.mul_assoc`, `CkmMat3.conjTranspose_conjTranspose`, `CkmMat3.conjTranspose_mul`, `CkmMat3.mul_scaleReal`, `CkmMat3.scaleReal_mul`, `CkmMat3.det3_mul`, `CkmMat3.det3_conjTranspose`, `ckm_v12_v13_phase_interference_and_quadrature`, `ckm_v12_and_v13_exact_entries`, `jarlskog_plaquette_subblock_equality`, `ckm_offdiag_and_jarlskog_linear_in_sin_phi1`, `jarlskog_strict_max_at_orthogonal_complex_structure`." },
    {
      kind: "status",
      date: "2026-12-09",
      body: "Machine-checked item-by-item at Stage T2 in `QOU/StandardModel/ComplexSkewCayleyJarlskog.lean` (`0` `sorry`, `0` `[Field]` binders, `0` `field_simp`, `0` `Matrix`, `0` `ModuleCat`, `0` `classical`, standard axioms only): Item 1 via `single_sector_cayley_unitarity_and_cube_det`, `CkmMat3.det3_mul`, `CkmMat3.det3_conjTranspose`, and `two_sector_ckm_unitarity_and_real_cube_det`; Item 2 via `ckm_v12_and_v13_exact_entries` and `ckm_v12_v13_phase_interference_and_quadrature`; Item 3 via `jarlskog_plaquette_subblock_equality`, `ckm_offdiag_and_jarlskog_linear_in_sin_phi1`, and `jarlskog_strict_max_at_orthogonal_complex_structure`, bundled in `complex_skew_cayley_jarlskog_package`.",
    },
  ],
});
