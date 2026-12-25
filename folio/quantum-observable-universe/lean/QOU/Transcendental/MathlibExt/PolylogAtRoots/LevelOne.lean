import QOU.Transcendental.MathlibExt.MultipleZetaReal.TendstoZetaTrunc
import QOU.Transcendental.MathlibExt.PolylogAtRoots.Span

/-!
# The values at level one

At level `1` every letter has `ζ = 1`, so the partial sums are the ones of the multiple zeta values.

Archimedean step: T3 `value_level_one`: the inclusion of `ℝ` in `ℂ` is continuous.
-/

set_option autoImplicit false

open Filter Topology MZV

/-- **At level `1` the value of a word is a multiple zeta value.** -/
theorem value_level_one {w : ℕ} {l : List (ℕ × ℂ)} (h : IsPolylogWord 1 w l) {v : ℂ}
    (hv : Tendsto (polylogSum l) atTop (𝓝 v)) :
    ∃ m : List ℕ, Admissible m ∧ m.sum = w ∧ v = (mzv m : ℂ) := by
  obtain ⟨m, rfl, h1, h2, h3⟩ := h.of_level_one
  have hsum : ∀ (m : List ℕ) (K : ℕ), polylogSum (m.map fun s => (s, 1)) K = (zetaTrunc m K : ℂ) := by
    intro m
    induction m with
    | nil => intro K; simp [polylogSum]
    | cons s m ih =>
      intro K
      rw [List.map_cons, polylogSum, zetaTrunc_cons, Complex.ofReal_sum]
      exact Finset.sum_congr rfl fun k _ => by rw [ih]; push_cast; rw [one_pow]
  refine ⟨m, ⟨h1, h2⟩, h3, tendsto_nhds_unique hv ?_⟩
  exact ((Complex.continuous_ofReal.tendsto _).comp (tendsto_zetaTrunc ⟨h1, h2⟩)).congr fun K => (hsum m K).symm
