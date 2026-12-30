import { proof } from "../../schema/builders";

export default proof({
  label: "prf:charm-lock-coefficient-from-bar-even-mass",
  of: "prop:charm-lock-coefficient-from-bar-even-mass",
  title:
    "Proof that premise B gives $c_{10} = [3]_q^2$ and turns the charm lock into the lepton-square lock",
  uses: [
    "prop:charm-lock-coefficient-from-bar-even-mass",
    "conj:bar-even-vertex-conjugate-mass",
    "meqou-foundations:def:bar-involution",
  ],
  lean: {
    ref: "qou:QOU.StandardModel.BarEvenVertexConjugateMass.charm_lock_norm_iff_lepton_square_lock",
    validation: "not_checked",
  },
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-18",
      body:
        "Follows `bar_gjVertex`, `gj_norm`, `gj_sq_bar_defect`, `conj_coupling_eq_bar`, `c10_eq_three_sq` and `charm_lock_norm_iff_lepton_square_lock` in `QOU/StandardModel/BarEvenVertexConjugateMass.lean`. Not built in the authoring container (no toolchain).",
    },
  ],
});
