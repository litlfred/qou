import QOU.Core.QExtDerivUniversal

/-!
# The aether deformation parameter at ring level

Serves `def:aether-parameter`. Over a commutative ring `R`, in an `R`-linear category, take a
morphism `d : X ⟶ Y` (a differential) and a **vertical splitting** of its target: an idempotent
`π_V : Y ⟶ Y`, with horizontal complement `π_H = 𝟙 − π_V`. For a unit `q` (inverse carried as
data, `q * qinv = 1`) the interpolating operator is

  `d_q = q⁻¹ d + (1 − q⁻¹) π_V ∘ d`  (Lean: `QOU.QExtDeriv.dq qinv d πV`, diagrammatic order).

No Reeb generator, torus, transcription functor or real number enters: the contact projection
`Θ_A ∧ ι_ξ` of a quantum observable universe is one vertical splitting among many, and the
archimedean value `q₀` is one specialisation `R → ℝ`.

* `aether_parameter_ring` (bundled):
  1. `d_q` is the unique morphism with `π_H ∘ d_q = q⁻¹ π_H ∘ d` and `π_V ∘ d_q = π_V ∘ d`
     (reusing `QOU.QExtDeriv.dq_universal`);
  2. fraction-free form `q d_q = π_H ∘ d + q π_V ∘ d`;
  3. `d_q` determines the parameter: if `r • (π_H ∘ d) = 0 → r = 0` for `r ∈ R` (the horizontal
     part of `d` is torsion-free), then `d_{q₁} = d_{q₂}` forces `q₁⁻¹ = q₂⁻¹`, hence `q₁ = q₂`;
  4. at `q = 1`, `d_q = d`.

Ring-first, no division, no field, no `ℝ`.
-/

set_option autoImplicit false

namespace QOU.AetherParameterRing

open CategoryTheory CategoryTheory.Limits QOU.QExtDeriv

universe u v w

variable {R : Type w} [CommRing R] {C : Type u} [Category.{v} C] [Preadditive C] [Linear R C]
  {X Y : C}

/-- Fraction-free form: `q • d_q = π_H ∘ d + q • (π_V ∘ d)`. -/
theorem q_smul_dq {q qinv : R} (hq : q * qinv = 1) (d : X ⟶ Y) (πV : Y ⟶ Y) :
    q • dq qinv d πV = d ≫ horiz πV + q • (d ≫ πV) := by
  have lhs : q • dq qinv d πV = d + (q - 1) • (d ≫ πV) := by
    rw [dq, smul_add, smul_smul, smul_smul, hq, one_smul, mul_sub, mul_one, hq]
  have rhs : d ≫ horiz πV + q • (d ≫ πV) = d + (q - 1) • (d ≫ πV) := by
    rw [horiz, Preadditive.comp_sub, Category.comp_id, sub_smul, one_smul]
    abel
  rw [lhs, rhs]

/-- The operator determines its parameter when the horizontal part of `d` is torsion-free. -/
theorem qinv_eq_of_dq_eq {πV : Y ⟶ Y} (h : πV ≫ πV = πV) {d : X ⟶ Y}
    (htf : ∀ r : R, r • (d ≫ horiz πV) = 0 → r = 0) {a b : R}
    (hab : dq a d πV = dq b d πV) : a = b := by
  have ha := dq_comp_horiz (qinv := a) (d := d) h
  have hb := dq_comp_horiz (qinv := b) (d := d) h
  rw [hab] at ha
  have : (a - b) • (d ≫ horiz πV) = 0 := by rw [sub_smul, ← ha, ← hb, sub_self]
  exact sub_eq_zero.mp (htf _ this)

/-- Units with equal inverses are equal. -/
theorem q_eq_of_qinv_eq {q₁ q₂ qinv₁ qinv₂ : R} (h₁ : q₁ * qinv₁ = 1) (h₂ : q₂ * qinv₂ = 1)
    (h : qinv₁ = qinv₂) : q₁ = q₂ := by
  calc q₁ = q₁ * (q₂ * qinv₂) := by rw [h₂, mul_one]
    _ = q₂ * (q₁ * qinv₁) := by rw [h]; ring
    _ = q₂ := by rw [h₁, mul_one]

/-- At the classical value `q⁻¹ = 1` the operator is `d`. -/
theorem dq_qinv_one (d : X ⟶ Y) (πV : Y ⟶ Y) : dq (1 : R) d πV = d := by
  simp [dq]

/-- **The aether deformation parameter at ring level** (`def:aether-parameter`). For a vertical splitting
`π_V` (an idempotent) of the target of `d` and a unit `q`:
1. `d_q` is the unique morphism scaling the horizontal component by `q⁻¹` and fixing the vertical
   one;
2. `q • d_q = π_H ∘ d + q • (π_V ∘ d)` (no inverse);
3. if the horizontal part of `d` is torsion-free, `d_q` determines `q`;
4. `q = 1` gives `d_q = d`. -/
theorem aether_parameter_ring {πV : Y ⟶ Y} (h : πV ≫ πV = πV) (d : X ⟶ Y) {q qinv : R}
    (hq : q * qinv = 1) :
    (∀ D : X ⟶ Y, (D ≫ horiz πV = qinv • (d ≫ horiz πV) ∧ D ≫ πV = d ≫ πV) ↔
        D = dq qinv d πV) ∧
      q • dq qinv d πV = d ≫ horiz πV + q • (d ≫ πV) ∧
      ((∀ r : R, r • (d ≫ horiz πV) = 0 → r = 0) →
        ∀ q' qinv' : R, q' * qinv' = 1 → dq qinv' d πV = dq qinv d πV → q' = q) ∧
      (q = 1 → dq qinv d πV = d) := by
  refine ⟨fun D => dq_universal h D, q_smul_dq hq d πV, ?_, ?_⟩
  · intro htf q' qinv' hq' heq
    exact q_eq_of_qinv_eq hq' hq (qinv_eq_of_dq_eq h htf heq)
  · intro h1
    have : qinv = 1 := by rw [← hq, h1, one_mul]
    rw [this, dq_qinv_one]

end QOU.AetherParameterRing
