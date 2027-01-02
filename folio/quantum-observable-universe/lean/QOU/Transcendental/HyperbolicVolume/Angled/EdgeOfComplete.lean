import QOU.Core.AngledGluingAround
import QOU.Transcendental.HyperbolicVolume.Angled.LogShape

/-!
# The completeness equations contain the edge equations

A small curve around a vertex of a link is a closed normal curve, and its holonomy is the sum of the
logarithms of the shapes around an edge. For an angle structure the imaginary part of this sum is
`2π`. So the edge equation follows if the exponential of the sum is `1`.

Archimedean step: T3 edgeEquations_of_completenessEquations
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Angled

open QOU.Core.IdealGluingCombinatorics QOU.Core.AngledGluing

/-- **The completeness equations, for all closed normal curves, give the edge equations.** -/
theorem edgeEquations_of_completenessEquations {n : ℕ} {G : Gluing n} (h : G.WellFormed)
    {p : Fin n × Fin 3 → ℝ} (hp : IsAngled G Real.pi p)
    (hH : CompletenessEquations G (shape p)) : EdgeEquations G (shape p) := by
  intro φ hφ
  obtain ⟨e, rfl⟩ : ∃ e : ProperSide n, cornerFlag e.1 = φ := by
    have : ∀ k l : Fin 4, k ≠ l → ∃ v m, v ≠ m ∧ rotFace v m = k ∧
        rotFace v (rotFace v m) = l := by decide
    obtain ⟨i, k, l⟩ := φ
    obtain ⟨v, m, hv, rfl, rfl⟩ := this k l hφ
    exact ⟨⟨(i, v, m), hv⟩, rfl⟩
  obtain ⟨s, N', hs, hx⟩ := exists_curve_around h hφ
  have h1 := hH s N' hs
  rw [hx, Complex.exp_neg, inv_eq_one] at h1
  rw [edgeSum_cornerFlag h] at h1 ⊢
  set N := Function.minimalPeriod (aroundSide h) e with hN
  have h3 := hp.sum_around h e
  rw [← hN] at h3
  have h4 : ∑ j ∈ Finset.range N, Complex.log (shape p (sideKey ((aroundSide h)^[j] e).1)) =
      ((∑ j ∈ Finset.range N, (logSin p ((sideKey ((aroundSide h)^[j] e).1).1,
        (sideKey ((aroundSide h)^[j] e).1).2 + 1) - logSin p ((sideKey ((aroundSide h)^[j] e).1).1,
          (sideKey ((aroundSide h)^[j] e).1).2 + 2)) : ℝ) : ℂ) + 2 * Real.pi * Complex.I := by
    rw [Finset.sum_congr rfl fun j _ => log_shape hp _, Finset.sum_add_distrib, ← Finset.sum_mul,
      ← Complex.ofReal_sum, ← Complex.ofReal_sum, h3]
    push_cast
    ring
  rw [h4] at h1 ⊢
  rw [Complex.exp_add, Complex.exp_two_pi_mul_I, mul_one, ← Complex.ofReal_exp] at h1
  rw [Real.exp_eq_one_iff _ |>.1 (Complex.ofReal_eq_one.1 h1), Complex.ofReal_zero, zero_add]

end QOU.HyperbolicVolume.Angled
