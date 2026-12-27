import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence.Type6Cusp

/-!
# McSpirit–Rolen, Theorem 1.5: the Type-6 expansion at a rational cusp: `type6_obstruction`

A step of `Type6CuspExpansion`.

Archimedean step: T2 type6_obstruction
-/

set_option autoImplicit false

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum Asymptotics
open MathlibExt.EisensteinHalf
open scoped Real

namespace QOU.MassTheory.McSpiritRolenModularResurgence

/-- The singular part of the Type-6 function at `-d/c`, in `w = z + d/c`. For `c = 1` it is
`type6Singular`. -/
noncomputable def type6SingularAt (c : ℤ) (w : ℂ) : ℂ :=
  (|c| : ℤ) * type6Singular ((c : ℂ) ^ 2 * w)

/-- **Type 6, the obstruction at a rational cusp.** -/
theorem type6_obstruction {γ : SL2Z} (hc : γ.c ≠ 0) :
    ∃ φ : PowerSeries ℂ, ∀ (θ : ℝ) (w : ℂ), 0 < w.im → 0 < Real.cos (θ - w.arg) →
      0 < (γ.c : ℝ) * Real.cos θ → IsBorelLaplaceSum φ θ w
        (type6 (-(γ.d / γ.c) + w) - (γ.c * w)⁻¹ * type6 (moebius γ (-(γ.d / γ.c) + w)) -
          (type6SingularAt γ.c w - (γ.c * w)⁻¹)) := by
  have hdet : γ.a * γ.d - γ.b * γ.c = 1 := MathlibExt.SLTwoEntries.det_eq γ
  have hc2 : 0 < γ.c * γ.c := mul_self_pos.2 hc
  obtain ⟨φ, hφ⟩ := type6_obstruction_aux (a := γ.a - γ.c * γ.c * (|γ.a| + 1))
    (b := γ.b - γ.c * γ.d * (|γ.a| + 1)) (c := γ.c) (d := γ.d) hc
    (by nlinarith [le_abs_self γ.a, abs_nonneg γ.a]) (by linear_combination hdet)
  refine ⟨φ, fun θ w hw h1 h2 => ?_⟩
  have hw0 : w ≠ 0 := by rintro rfl; simp at hw
  have hcC : (γ.c : ℂ) ≠ 0 := by exact_mod_cast hc
  have e1 : (γ.c : ℂ) * (-(γ.d / γ.c) + w) + γ.d = γ.c * (w) :=
    MathlibExt.MoebiusAtCusp.denom_eq (mul_inv_cancel₀ hcC) _
  have e2 : moebius γ (-(γ.d / γ.c) + w) = γ.a / γ.c - 1 / ((γ.c : ℂ) ^ 2 * (w)) := by
    have h : (γ.a : ℂ) * γ.d - γ.b * γ.c = 1 := by
      exact_mod_cast MathlibExt.SLTwoEntries.det_eq γ
    have h' := MathlibExt.MoebiusAtCusp.value_eq h (mul_inv_cancel₀ hcC) (mul_inv_cancel₀ hw0)
    rw [moebius, e1, div_eq_mul_inv, mul_inv]
    refine h'.trans ?_
    ring
  have h3 := hφ θ w hw h1 h2
  have e : type6 (γ.a / γ.c - 1 / ((γ.c : ℂ) ^ 2 * w)) =
      type6 (((γ.a - γ.c * γ.c * (|γ.a| + 1) : ℤ) : ℂ) / γ.c - 1 / ((γ.c : ℂ) ^ 2 * w)) := by
    rw [← type6_add_int _ (-(γ.c * (|γ.a| + 1)))]
    congr 1
    push_cast; field_simp; ring
  rw [e2, e]
  exact h3

end QOU.MassTheory.McSpiritRolenModularResurgence
