import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:photon-pair-cubic",
  title: "The photon-pair cubic and the 27-word expansion",
  lean: { ref: "qou:QOU.Confinement.PhotonPairPolygon.pow_mul_pow_mul_pow_expand",
    validation: "not_checked",
  },
  uses: ["def:photon", "def:photon-pair-transfer"],
  tags: ["photon-pair", "cubic-relation", "transfer-matrix", "three-particle", "hecke"],
  authorNotes: [
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration pow_mul_pow_mul_pow_expand proves item 3, the expansion of $X^aY^bZ^cW$ for elements satisfying the cubic with central $x$; items 1, 2 and 4 are proved by sibling declarations in the same file (V_trace, V_det, V_quadratic, V_cubic on the $(2,1)$ block; pow_eq_coeff; V_trace_rec) and are not reached from this reference." },
  ],
});
