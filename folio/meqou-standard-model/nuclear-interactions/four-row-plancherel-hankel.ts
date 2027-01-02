import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:four-row-plancherel-hankel",
  title: "The sum of the $q$-Plancherel weights over shapes with at most four rows is, up to an explicit factor, a coefficient of a $4 \\times 4$ Hankel determinant",
  lean: { ref: "qou:QOU.Nuclear.SU4FourRowHankelNormalization.z4_eq_hankel_det_coeff" },
  proofs: ["prf:four-row-plancherel-hankel"],
  uses: ["prop:jucys-murphy-four-row-wigner-cusp"],
  tags: ["q-plancherel", "hook-length", "hankel-determinant", "wigner-su4"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-v1a8, spin-isospin cluster). Restated over a commutative ring (bean qou-aq30). Lean, sorry-free: `SU4FourRowHankelNormalization.z4_eq_hankel_det_coeff`, `z4_eq_hankel_det_coeff_of_isUnit`, `w4_pos`, `w4_lt_z4`, `sum_w4Norm_eq_one`, `w4Norm_mem_Ioo`, and `w4Norm_mem_Ioo_field` for an ordered field; the hook identity is `fourRow_hook_shiftedPart_identity`, its determinant form `det_minor_mul_hooks`, and the weight as a square `w4_eq_minor_sq`. The value at n = 2 in the text is a hand computation." },
  ],
});
