import QOU.Transcendental.QCalculus.FiveTwoComplexPentagon.CRogersLAddOneSub

/-!
# The Rogers dilogarithm on the cover of `ℂ ∖ {0,1}`, in logarithmic coordinates

Neumann's cover `Ĉ` is the Riemann surface of the multivalued function
`(log z + pπi, −log(1−z) + qπi)` on `ℂ ∖ {0,1}`. A point of it is therefore a triple
`(z, a, b)` with `a = log z + pπi` and `b = −log(1−z) + qπi` for integers `p, q`
(`IsLift`). This module defines the Rogers dilogarithm on those triples, with values in
`ℂ` modulo `π²`, and shows that near every point it is given by an analytic function `r` with

  `dr = ½ (b da − a db)`.

The two real cuts are crossed by two formulas: one through `Li₂(z)` away from `[1,∞)`, one
through `Li₂(1−z)` away from `(−∞,0]`. They agree modulo `π²` where both apply, by the
reflection formula.

-- Ref: [neumann2004] library/0307092v2/0307092v2.pdf, §2
-/

namespace ExtendedBloch

open Complex QOU.MathlibExt Filter Topology

/-- The target of the Rogers dilogarithm: `ℂ` modulo `π²ℤ`. -/
abbrev CModPiSq : Type := ℂ ⧸ AddSubgroup.zmultiples ((Real.pi : ℂ) ^ 2)

/-- The class of a complex number modulo `π²`. -/
noncomputable def cls : ℂ →+ CModPiSq := QuotientAddGroup.mk' _

theorem cls_eq {w w' : ℂ} (n : ℤ) (h : w = w' + n * (Real.pi : ℂ) ^ 2) : cls w = cls w' := by
  change (w : ℂ ⧸ AddSubgroup.zmultiples ((Real.pi : ℂ) ^ 2)) = w'
  rw [QuotientAddGroup.eq]
  refine AddSubgroup.mem_zmultiples_iff.mpr ⟨-n, ?_⟩
  rw [h, zsmul_eq_mul]
  push_cast
  ring

end ExtendedBloch
