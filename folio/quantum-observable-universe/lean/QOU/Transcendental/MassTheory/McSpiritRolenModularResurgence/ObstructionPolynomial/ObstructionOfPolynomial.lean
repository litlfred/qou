import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence.Type6CuspExpansion

/-!
# `obstruction_of_polynomial`

A step of `ObstructionPolynomial`.

Archimedean step: T2 obstruction_of_polynomial
-/

set_option autoImplicit false

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum Asymptotics
open scoped Real

namespace QOU.MassTheory.McSpiritRolenModularResurgence

/-- **The obstruction is a Borel–Laplace sum.** For `γ` with `c ≠ 0`, the function `g` has an
asymptotic series at `γ⁻¹(i∞) = -d/c`, and on the upper half-plane the modular obstruction
`g - μ(γ) (cz + d)^{-κ} g(γz)` is the Borel–Laplace sum of this series in `z + d/c`, in every
direction `θ` on the side `c cos θ > 0` that is admissible at `z + d/c`. -/
def ObstructionIsBorelSum (g : ℂ → ℂ) (κ : ℂ) (μ : SL2Z → ℂ) (γ : SL2Z) : Prop :=
  ∃ φ : PowerSeries ℂ, IsAsymptoticAt g (-(γ.d / γ.c : ℝ)) φ ∧
    ∀ z ∈ upperHalf, ∀ θ : ℝ, 0 < Real.cos (θ - (z + γ.d / γ.c).arg) →
      0 < (γ.c : ℝ) * Real.cos θ → IsBorelLaplaceSum φ θ (z + γ.d / γ.c)
        (g z - μ γ * ((γ.c : ℂ) * z + γ.d) ^ (-κ) * g (moebius γ z))

/-- **Polynomial obstructions.** If the obstruction is the polynomial `P`, then `g` has the finite
expansion of `P` at `-d/c`, and `P` is its Borel–Laplace sum. -/
theorem obstruction_of_polynomial {b : ℕ → ℂ} (hb : QCoeff b) {g : ℂ → ℂ}
    (hg : ∀ z : ℂ, 0 < z.im → HasSum (fun n : ℕ => b n * exp (2 * π * I * n * z)) (g z))
    {γ : SL2Z} (hc : γ.c ≠ 0) {κ : ℂ} {j : ℤ} (hj : κ = -j) {P : Polynomial ℂ}
    (hP : ∀ z ∈ upperHalf, g z - ((γ.c : ℂ) * z + γ.d) ^ j * g (moebius γ z) = P.eval z) :
    ObstructionIsBorelSum g κ (fun _ => 1) γ := by
  set Q : Polynomial ℂ := P.comp (Polynomial.X - Polynomial.C ((γ.d : ℂ) / γ.c)) with hQ
  have hQe : ∀ w : ℂ, Q.eval w = P.eval (w - γ.d / γ.c) := fun w => by simp [hQ]
  refine ⟨Q, fun N => ?_, fun z hz θ h1 h2 => ?_⟩
  · have hx : ((-(γ.d / γ.c : ℝ) : ℝ) : ℂ) = -((γ.d : ℂ) / γ.c) := by push_cast; rfl
    have hW := watson (φ := (Q : PowerSeries ℂ)) (θ := π / 2) (f := fun t : ℝ => Q.eval (I * t)) (by
      filter_upwards [self_mem_nhdsWithin] with t ht
      have ht : 0 < t := ht
      refine isBorelLaplaceSum_polynomial Q ?_ (by simp [ht.ne'])
      rw [mul_comm I, arg_real_mul _ ht, arg_I, sub_self, Real.cos_zero]; exact one_pos) N
    refine (hW.add (flat_of_qseries hb hg hc j N)).congr' ?_ .rfl
    filter_upwards [self_mem_nhdsWithin] with t ht
    have ht : 0 < t := ht
    have := hP (((-(γ.d / γ.c : ℝ) : ℝ) : ℂ) + I * t) (by show 0 < Complex.im _; simpa using ht)
    rw [hQe, show I * (t : ℂ) - γ.d / γ.c = ((-(γ.d / γ.c : ℝ) : ℝ) : ℂ) + I * t by
      rw [hx]; ring, ← this]
    ring
  · have him : 0 < (z + γ.d / γ.c).im := by simpa [upperHalf] using hz
    have h3 := isBorelLaplaceSum_polynomial Q h1 fun h => by rw [h] at him; simp at him
    rw [hQe, add_sub_cancel_right, ← hP z hz] at h3
    rw [one_mul, hj, neg_neg, cpow_intCast]
    exact h3

end QOU.MassTheory.McSpiritRolenModularResurgence
