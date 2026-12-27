import QOU.Transcendental.MathlibExt.KhesinClosed.GridFilling.SumLoopEq

/-!
# Filling a contractible loop by small cells: `sum_loop_eq_zero`

One step towards `exists_subdivision`; see `GridFilling.lean`.

Archimedean step: T1 sum_loop_eq_zero
-/

set_option autoImplicit false
open Filter Topology Set

namespace MathlibExt.KhesinClosed

variable {M : Type*} [MetricSpace M]

/-- **The sum along a contractible loop vanishes.** -/
theorem sum_loop_eq_zero {T : Set M} (hT : Dense T) {δ : ℝ} (hδ : 0 < δ) {n : M → M → ℝ}
    (hn : ∀ P ∈ T, n P P = 0) (hcell : ∀ P ∈ T, ∀ Q ∈ T, ∀ R ∈ T, ∀ S ∈ T, dist P Q < δ →
      dist Q R < δ → dist P S < δ → dist S R < δ → n P Q + n Q R = n S R + n P S)
    {H : ℝ × ℝ → M} (hH : ContinuousOn H (Icc 0 1 ×ˢ Icc 0 1))
    (hp : ∀ τ ∈ Icc (0 : ℝ) 1, H (τ, 1) = H (τ, 0)) {c : M}
    (hc : ∀ t ∈ Icc (0 : ℝ) 1, H (1, t) = c) :
    ∃ ρ : ℝ, 0 < ρ ∧ ∀ (K : ℕ) (t : ℕ → ℝ), t 0 = 0 → t K = 1 →
      (∀ j, t j ∈ Icc (0 : ℝ) 1) → (∀ j < K, dist (t (j + 1)) (t j) < ρ) →
      (∀ j, H (0, t j) ∈ T) →
      ∑ j ∈ Finset.range K, n (H (0, t j)) (H (0, t (j + 1))) = 0 := by
  obtain ⟨N, ρ, hρ, h⟩ := sum_loop_eq hT hδ hH hp hc
  refine ⟨ρ, hρ, fun K t t0 tK ht htρ hb => ?_⟩
  obtain ⟨P, hP, -, hd, hs⟩ := h (fun t => H (0, t))
    (fun t _ => by rw [dist_self]; linarith) (hp 0 ⟨le_rfl, zero_le_one⟩) K t t0 tK ht htρ hb
  refine (hs n hn).trans ?_
  refine Finset.sum_eq_zero fun i hi => Finset.sum_eq_zero fun j hj => ?_
  obtain ⟨d1, d2, d3, d4⟩ := hd i (Finset.mem_range.1 hi) j (Finset.mem_range.1 hj)
  have := hcell _ (hP i j) _ (hP i (j + 1)) _ (hP (i + 1) (j + 1)) _ (hP (i + 1) j) d1 d2 d3 d4
  linarith

end MathlibExt.KhesinClosed
