import QOU.Transcendental.MathlibExt.SummatoryContinuation

/-!
# Zero-free half-planes of `ζ` and the Mertens function

Step of `QOU.Transcendental.MathlibExt.SummatoryContinuation`; bean qou-pddf.

Archimedean step: T2 riemannZeta_ne_zero_iff
-/

set_option autoImplicit false

namespace SummatoryContinuation

open Filter Topology Asymptotics Set Complex MeasureTheory

/-- `ζ` has no zero with `Re s > r` if and only if the Mertens function is `O(n^σ)` for every
`σ > r`. -/
theorem riemannZeta_ne_zero_iff {r : ℝ} (hr : 0 ≤ r) :
    (∀ s : ℂ, r < s.re → s ≠ 1 → riemannZeta s ≠ 0) ↔
    ∀ σ : ℝ, r < σ → (fun n : ℕ => ∑ k ∈ Finset.Icc 1 n,
      (ArithmeticFunction.moebius k : ℂ)) =O[atTop] fun n : ℕ => (n : ℝ) ^ σ := by
  have := LFunction_ne_zero_iff (1 : DirichletCharacter ℂ 1) hr
  have h1 : ∀ k : ℕ, (1 : DirichletCharacter ℂ 1) k = 1 := fun k =>
    MulChar.one_apply (isUnit_of_subsingleton _)
  simpa only [DirichletCharacter.LFunction_modOne_eq, h1, one_mul] using this

end SummatoryContinuation
