import Mathlib.Tactic

/-!
# The inner-correction bracket over an abstract logarithm (generic commutative ring)

Algebra of `QOU.Transcendental.StandardModel.NeutronInnerRadiativeBox`, moved here by the
per-theorem strangler (issue #12311). Nothing here names `ℝ`, `Real.log` or `π`, and no
division: the logarithm is an arbitrary function `L : R → R`, the two scale ratios `M_Z/m_p`
and `M_Z/m_A` are arguments `rp`, `ra`, and the axial coefficient `6 Q̄` is an argument `ax`.
The only property of `L` used is additivity on the two products that occur, supplied as
hypotheses. The archimedean step (additivity of `Real.log`, and the `π` in the prefactor
`α/2π`) stays in the Transcendental module as its single archimedean statement.

-- Ref: [leitner2026] Weak sector, free-neutron lifetime item (open).
-/

namespace QOU.Core.InnerRadiativeBoxAlgebra

variable {R : Type*} [CommRing R]

/-- The bracket `3 L(M_Z/m_p) + ax · L(M_Z/m_A) + 2 C_Born + A_g` for an abstract logarithm `L`,
with the two ratios `rp = M_Z/m_p`, `ra = M_Z/m_A` and the axial coefficient `ax = 6 Q̄` given. -/
def bracketOf (L : R → R) (ax rp ra CBorn Ag : R) : R :=
  3 * L rp + ax * L ra + 2 * CBorn + Ag

/-- Rescaling both ratios by `k` shifts the bracket by `(3 + ax) L(k)`, given that `L` is
additive on `k · rp` and `k · ra`. -/
theorem bracketOf_scale (L : R → R) (ax rp ra CBorn Ag k : R)
    (h₁ : L (k * rp) = L k + L rp) (h₂ : L (k * ra) = L k + L ra) :
    bracketOf L ax (k * rp) (k * ra) CBorn Ag = bracketOf L ax rp ra CBorn Ag + (3 + ax) * L k := by
  unfold bracketOf
  rw [h₁, h₂]
  ring

/-- A value `a · B + rest` moves by `a · c` when the bracket `B` moves by `c`. -/
theorem affine_shift (a B B' c rest : R) (h : B' = B + c) :
    a * B' + rest = (a * B + rest) + a * c := by
  subst h
  ring

end QOU.Core.InnerRadiativeBoxAlgebra
