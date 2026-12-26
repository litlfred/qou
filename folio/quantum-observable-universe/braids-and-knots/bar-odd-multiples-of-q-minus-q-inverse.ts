import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:bar-odd-multiples-of-q-minus-q-inverse",
  title: "Bar-odd functions are exactly the multiples of q − q⁻¹ by bar-even functions",
  lean: { ref: "qou:QOU.Observations.BarParityRankOne.isBarOdd_iff",
    validation: "not_checked",
  },
  uses: ["def:bar-involution", "lem:bar-involution-parity-decomposition"],
  proofs: ["prf:bar-odd-multiples-of-q-minus-q-inverse"],
  tags: ["bar-invariance", "bar-involution", "hecke-coefficient", "parity", "field"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "New block for a QOU.Observations Lean module with no block (bean qou-qzlg, epic qou-qm2d). Module: lean/QOU/Observations/BarParityRankOne.lean, no sorry and no axiom. Part 1 is isBarOdd_iff (named by lean.ref); part 2 is IsBarEven.mul, IsBarEven.mul_barOdd, IsBarOdd.mul_barOdd and IsBarOdd.div_barOdd; part 3 is IsBarOdd.eq_zero_of_inv_self and skein_eq_zero_iff; part 4 is qPowOdd_barOdd with isBarOdd_iff (skein_eq_qPowOdd_one for n = 1). Lean is over a Field K (base-ring strangler; another thread owns restatements). The slug says 'free rank one', but the Lean proves generation only: g is determined at every q with q² ≠ 1 and is arbitrary at q = ±1, where q − q⁻¹ vanishes, so the bar-odd functions are not literally a free module over the bar-even ones. The statement says only what is proved. The ring-dependence discussion in the module docstring (ℤ[q^{±1}] against ℤ[q^{±1/2}]) rests on a probe and is not stated." },
  ],
});
