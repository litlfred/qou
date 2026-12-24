import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.Analysis.Calculus.Deriv.Add
import Mathlib.Tactic.LinearCombination

/-!
# The Coulomb dipole resolvent: `lift_ode`

One archimedean statement of `QOU.Transcendental.Observations.CoulombDipoleResolvent`.

Archimedean step: T2 lift_ode
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Observations.CoulombDipoleResolvent

open Set Filter Topology

/-- **The ladder step on a resolvent.** With `A† = −d/dr + g`: if `−y″ + (g² + g′ + c) y = φ` then `u = A†y` solves `−u″ + (g² − g′ + c) u = A†φ`. -/
theorem lift_ode {y y' g g' φ : ℝ → ℝ} {g'' φ' c : ℝ} {r : ℝ} (hr : 0 < r)
    (hy : ∀ x, 0 < x → HasDerivAt y (y' x) x)
    (hy' : ∀ x, 0 < x → HasDerivAt y' ((g x ^ 2 + g' x + c) * y x - φ x) x)
    (hg : ∀ x, 0 < x → HasDerivAt g (g' x) x) (hg' : HasDerivAt g' g'' r)
    (hφ : HasDerivAt φ φ' r) :
    ∃ u' : ℝ → ℝ, ∃ u'' : ℝ, (∀ x, 0 < x → HasDerivAt (fun x => -y' x + g x * y x) (u' x) x) ∧
      HasDerivAt u' u'' r ∧
      -u'' + (g r ^ 2 - g' r + c) * (-y' r + g r * y r) = -φ' + g r * φ r := by
  refine ⟨fun x => -((g x * g x + g' x + c) * y x - φ x) + (g' x * y x + g x * y' x), _,
    fun x hx => ((hy' x hx).neg.add ((hg x hx).mul (hy x hx))).congr_deriv (by ring),
    (((((((hg r hr).mul (hg r hr)).add hg').add_const c).mul (hy r hr)).sub hφ).neg).add
      ((hg'.mul (hy r hr)).add ((hg r hr).mul (hy' r hr))), ?_⟩
  simp only [Pi.add_apply, Pi.mul_apply]
  ring

end QOU.Observations.CoulombDipoleResolvent
