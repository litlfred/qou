import Mathlib.Algebra.MvPolynomial.PDeriv
import Mathlib.RingTheory.MvPolynomial.WeightedHomogeneous

/-!
# A weight ≤ 2 motivic-period layer: `ℚ[L, f₂]` with its new-primitive operator

Owner request (2026-12-04): motivic infrastructure in Lean for the Vol(4₁) programme.

**What is modelled (cited, not formalised).** For mixed Tate motives over `ℤ[ζ₆, 1/6]`
(Deligne; Brown's `f`-alphabet; Goncharov) the motivic periods carry a coaction, and in weight
two the extension group `Ext¹(ℚ(0), ℚ(2)) ≅ K₃(ℚ(√−3)) ⊗ ℚ` has rank one (Borel; in qou
`MathlibExt.MotivicPeriodFiltration.borelKRank_imagQuadratic_weight2_one`). Its generator is a
new weight-two primitive `f₂`, distinct from `L² = ((2πi)ᵐ)²`. For `Li₂ᵐ(ζ₆)` the coaction's mixed
term is `Li₁ᵐ(ζ₆) ⊗ logᵐ(ζ₆) = logᵐ(ζ₆) ⊗ logᵐ(ζ₆)` (because `1 − ζ₆ = ζ₆⁻¹`,
`PreArchimedeanBloch.phi6_facts`), a multiple of `L ⊗ L` that dies in the de Rham quotient, so
`Li₂ᵐ(ζ₆) = c·f₂ + r·L²` lies in the subalgebra `ℚ[L, f₂]` modelled here. (Naming: in Brown's
alphabet for `MT(ℤ)` the symbol `f₂` stands for `ζᵐ(2)`, a multiple of `L²`; here `f₂` is the
new weight-two generator over `ℤ[ζ₆, 1/6]`, which has no counterpart over `ℤ`.)

**What is proved here (purely algebraic, `ℚ`, no `ℝ`).**

* `MotAlg = ℚ[L, f₂]` with weights `w(L) = 1`, `w(f₂) = 2`; `li2m c r = c·f₂ + r·L²` is
  weighted-homogeneous of weight two (`li2m_isWeightedHomogeneous`).
* `D₂ = ∂/∂f₂`, the operator that detects the new primitive (the weight-two analogue of Brown's
  `D_{2r+1}`): `D₂ (li2m c r) = c` and `D₂` kills every polynomial in `L` (`D₂_L_pow`).
* `li2m_divided_power_iff`: `li2m c r` is a divided power of `L` (a rational multiple of
  `L²/2!`) **iff** `c = 0`. So requirement (R1), `c ≠ 0`, is exactly "`Li₂ᵐ(ζ₆)` is not a
  divided power of `2πi`".

The period map and its relation to `Fig8PeriodConjecture` live in
`QOU.Transcendental.MassTheory.Fig8MotivicPeriodMap`.
-/

namespace QOU.Core.WeightTwoMotivicLayer

open MvPolynomial

/-- Letters: `some () ↦ L` (motivic `2πi`, weight 1), `none ↦ f₂` (new primitive, weight 2).
The indexing matches `Fig8Motive.piWith`. -/
abbrev Letter := Option Unit

/-- The weight ≤ 2 motivic algebra `ℚ[L, f₂]`. -/
abbrev MotAlg := MvPolynomial Letter ℚ

/-- The motivic `2πi`. -/
noncomputable def L : MotAlg := X (some ())

/-- The new weight-two primitive. -/
noncomputable def f₂ : MotAlg := X none

/-- Weights: `w(L) = 1`, `w(f₂) = 2`. -/
def weight : Letter → ℕ
  | some _ => 1
  | none => 2

/-- The motivic dilogarithm at `ζ₆` in this layer: `c·f₂ + r·L²`. -/
noncomputable def li2m (c r : ℚ) : MotAlg := C c * f₂ + C r * L ^ 2

/-- The new-primitive operator `D₂ = ∂/∂f₂`. -/
noncomputable def D₂ : MotAlg →ₗ[ℚ] MotAlg := (pderiv none).toLinearMap

theorem D₂_apply (p : MotAlg) : D₂ p = pderiv none p := rfl

theorem D₂_L : D₂ L = 0 := by
  rw [D₂_apply, L, pderiv_X_of_ne (by simp)]

theorem D₂_f₂ : D₂ f₂ = 1 := by
  rw [D₂_apply, f₂, pderiv_X_self]

/-- `D₂` kills every power of `L`: divided powers of `2πi` carry no new primitive. -/
theorem D₂_L_pow (n : ℕ) : D₂ (L ^ n) = 0 := by
  rw [D₂_apply, Derivation.leibniz_pow, ← D₂_apply, D₂_L, smul_zero, smul_zero]

theorem D₂_C (a : ℚ) : D₂ (C a) = 0 := by
  rw [D₂_apply]; exact (pderiv none).map_algebraMap a

/-- `D₂` reads off the new-primitive coefficient. -/
theorem D₂_li2m (c r : ℚ) : D₂ (li2m c r) = C c := by
  unfold li2m
  rw [map_add, D₂_apply, D₂_apply, Derivation.leibniz, Derivation.leibniz, ← D₂_apply,
    ← D₂_apply, ← D₂_apply, ← D₂_apply, D₂_C, D₂_C, D₂_f₂, D₂_L_pow]
  simp

theorem isWeightedHomogeneous_L : IsWeightedHomogeneous weight L 1 := by
  simpa [L, weight] using isWeightedHomogeneous_X ℚ weight (some ())

theorem isWeightedHomogeneous_f₂ : IsWeightedHomogeneous weight f₂ 2 := by
  simpa [f₂, weight] using isWeightedHomogeneous_X ℚ weight none

/-- `li2m c r` has pure weight two. -/
theorem li2m_isWeightedHomogeneous (c r : ℚ) : IsWeightedHomogeneous weight (li2m c r) 2 := by
  unfold li2m
  apply IsWeightedHomogeneous.add
  · simpa using (isWeightedHomogeneous_C weight c).mul isWeightedHomogeneous_f₂
  · have h := (isWeightedHomogeneous_L.pow 2)
    simpa using (isWeightedHomogeneous_C weight r).mul h

/-- The second divided power `γ₂(L) = L²/2!`. -/
noncomputable def gamma2L : MotAlg := C (1 / 2 : ℚ) * L ^ 2

theorem D₂_C_mul_L_sq (s : ℚ) : D₂ (C s * L ^ 2) = 0 := by
  rw [D₂_apply, Derivation.leibniz, ← D₂_apply, ← D₂_apply, D₂_C, D₂_L_pow]
  simp

/-- **(R1) as a motivic statement.** `li2m c r` is a rational multiple of the divided power
`γ₂(L)` iff `c = 0`. -/
theorem li2m_divided_power_iff (c r : ℚ) :
    (∃ s : ℚ, li2m c r = C s * gamma2L) ↔ c = 0 := by
  constructor
  · rintro ⟨s, hs⟩
    have h := congrArg D₂ hs
    rw [D₂_li2m, gamma2L, ← mul_assoc, ← C_mul, D₂_C_mul_L_sq] at h
    exact C_eq_zero.mp h
  · rintro rfl
    refine ⟨2 * r, ?_⟩
    rw [li2m, gamma2L, ← mul_assoc, ← C_mul, C_0, zero_mul, zero_add]
    congr 2
    ring

end QOU.Core.WeightTwoMotivicLayer
