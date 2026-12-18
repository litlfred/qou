import Mathlib.Tactic
import Mathlib.Data.Fin.VecNotation
import QOU.Core.BeltramiSteadyEuler
import QOU.FluidDynamics.LambCalculus

/-!
# The metric cross product and left-invariant Lamb calculus on `(sl₂(ℝ), diag(1,1,s²))`

Moved out of `QOU.Transcendental.FluidDynamics.LambCalculusArchimedean` by the per-theorem
strangler (names and namespace unchanged): explicit polynomial coordinates and Lie-algebraic
Koszul/Lamb identities (`0` derivatives, `0` limits).
-/

set_option autoImplicit false

namespace QOU.FluidDynamics.LambCalculusArchimedean

open QOU.FluidDynamics BeltramiSteadyEuler

/-- The metric cross product of `diag(1,1,s²)`, orientation `(X, Y, V)`, in the basis
`(X, Y, V)`: pass to the orthonormal frame `(X, Y, V/s)`, take the cross product, and
pass back. -/
noncomputable def sl2Cross (s : ℝ) : (Fin 3 → ℝ) →ₗ[ℝ] (Fin 3 → ℝ) →ₗ[ℝ] (Fin 3 → ℝ) :=
  LinearMap.mk₂ ℝ
    (fun u w => ![s * (u 1 * w 2 - u 2 * w 1), s * (u 2 * w 0 - u 0 * w 2),
      (u 0 * w 1 - u 1 * w 0) / s])
    (fun _ _ _ => by ext i; fin_cases i <;> simp <;> ring)
    (fun _ _ _ => by ext i; fin_cases i <;> simp <;> ring)
    (fun _ _ _ => by ext i; fin_cases i <;> simp <;> ring)
    (fun _ _ _ => by ext i; fin_cases i <;> simp <;> ring)

theorem sl2Cross_apply (s : ℝ) (u w : Fin 3 → ℝ) :
    sl2Cross s u w = ![s * (u 1 * w 2 - u 2 * w 1), s * (u 2 * w 0 - u 0 * w 2),
      (u 0 * w 1 - u 1 * w 0) / s] := rfl

/-- Coefficients `(a, b, c)` as an `L3`. -/
def toL3 (v : Fin 3 → ℝ) : L3 ℝ := ⟨v 0, v 1, v 2⟩

/-- An `L3` as a coefficient vector. -/
def ofL3 (u : L3 ℝ) : Fin 3 → ℝ := ![u.a, u.b, u.c]

/-- **The left-invariant Lamb identity** on `(sl₂(ℝ), diag(1,1,s²))`:
`∇_u u = −u × curl u`. -/
theorem sl2_lamb {s : ℝ} (hs : s ≠ 0) (v : Fin 3 → ℝ) :
    ofL3 (L3.nab s (toL3 v) (toL3 v)) = 0 - sl2Cross s v (ofL3 (L3.curl s (toL3 v))) := by
  have hus : IsUnit s := IsUnit.mk0 s hs
  have hu2 : IsUnit (2 : ℝ) := IsUnit.mk0 2 (by norm_num)
  have es : s * s⁻¹ = 1 := mul_inv_cancel₀ hs
  rw [L3.nab_eq hus hu2]
  ext i
  fin_cases i <;>
    simp [ofL3, toL3, sl2Cross_apply, L3.curl, L3.g, L3.br, L3.e3, L3.eX, L3.eY,
      Ring.inverse_eq_inv, div_eq_mul_inv]
  · linear_combination (-v 1 * v 2 * s ^ 2 - v 1 * v 2) * es
  · linear_combination (v 0 * v 2 * s ^ 2 + v 0 * v 2) * es
  · ring

/-- **The left-invariant Lamb calculus** on `(sl₂(ℝ), diag(1,1,s²))`. The kinetic energy
of a left-invariant field is constant, so the gradient is zero. -/
noncomputable def sl2 {s : ℝ} (hs : s ≠ 0) : LambCalculus ℝ (Fin 3 → ℝ) where
  good _ := True
  adv v := ofL3 (L3.nab s (toL3 v) (toL3 v))
  ke v := L3.g s (toL3 v) (toL3 v) / 2
  grad _ := 0
  curl v := ofL3 (L3.curl s (toL3 v))
  cross := sl2Cross s
  cross_self u := by ext i; fin_cases i <;> simp [sl2Cross_apply, mul_comm]
  grad_neg _ := by simp
  lamb v _ := sl2_lamb hs v

/-- `curl V = −s V` in coefficients. -/
theorem sl2_curl_V {s : ℝ} (hs : s ≠ 0) :
    (sl2 hs).curl (ofL3 L3.eV) = (-s) • ofL3 L3.eV := by
  have h := L3.curl_V (IsUnit.mk0 s hs)
  have he : toL3 (ofL3 (L3.eV : L3 ℝ)) = L3.eV := by ext <;> rfl
  show ofL3 (L3.curl s (toL3 (ofL3 L3.eV))) = (-s) • ofL3 L3.eV
  rw [he, h]
  ext i
  fin_cases i <;> simp [ofL3, L3.smul, L3.eV]

/-- **`∇_V V = 0`, from the class.** `V` is Beltrami, so by
`LambCalculus.adv_eq_grad_of_beltrami` its self-advection is the gradient of a constant. -/
theorem sl2_nab_V {s : ℝ} (hs : s ≠ 0) : ofL3 (L3.nab s L3.eV L3.eV) = 0 := by
  have h := (sl2 hs).adv_eq_grad_of_beltrami trivial (sl2_curl_V hs)
  simpa [sl2, toL3, ofL3] using h

end QOU.FluidDynamics.LambCalculusArchimedean
