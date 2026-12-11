import QOU.Core.Sl2Cross
import QOU.FluidDynamics.LambCalculus
import QOU.Transcendental.FluidDynamics.BeltramiSteadyEuler
import QOU.Transcendental.FluidDynamics.LambCalculusArchimedean.Sl2Lamb

/-!
# The two archimedean Lamb calculi

* `coord`: ℝ³ in coordinates, scalar fields `SField`, vector fields `Fin 3 → SField`.
  The Lamb identity is `lamb₁/₂/₃` of `BeltramiSteadyEuler`, on fields with
  differentiable coordinate slices. This is where the analysis (`deriv`) lives.
* `sl2 s`: left-invariant fields on `(sl₂(ℝ), diag(1,1,s²))` in the basis `(X, Y, V)`,
  with the Koszul connection and the metric cross product. Here `|u|²` is constant, so
  the gradient is zero and the Lamb identity reads `∇_u u = −u × curl u`, which is
  polynomial algebra (`sl2_lamb`).

Both instances feed `LambCalculus.steady_euler_of_beltrami`. For `sl2` this gives
`∇_V V = 0` from `curl V = −s V` (`sl2_nab_V`), recovering `L3.nab_VV` from the class.

Archimedean step: T3 sl2_curl_V

The other archimedean statements of this file are a chain of modules under
`LambCalculusArchimedean/`, one each (`qou-lean-rules` §7e).
-/

namespace QOU.FluidDynamics.LambCalculusArchimedean

open QOU.FluidDynamics BeltramiSteadyEuler

/-! ## Coordinates on ℝ³ -/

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
  ext i; fin_cases i <;>
    simp [sl2, ofL3, toL3, L3.curl, L3.g, L3.br, L3.e3, L3.eX, L3.eY, L3.eV] <;>
    field_simp

/-- **`∇_V V = 0`, from the class.** `V` is Beltrami, so by
`LambCalculus.adv_eq_grad_of_beltrami` its self-advection is the gradient of a constant. -/
theorem sl2_nab_V {s : ℝ} (hs : s ≠ 0) : ofL3 (L3.nab s L3.eV L3.eV) = 0 := by
  have h := (sl2 hs).adv_eq_grad_of_beltrami trivial (sl2_curl_V hs)
  simpa [sl2, toL3, ofL3] using h

end QOU.FluidDynamics.LambCalculusArchimedean
