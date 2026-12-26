import QOU.Transcendental.MathlibExt.PolylogAtRoots.NormBound

/-!
# The averages of a partial sum tend to zero

The partial sum of a multiple zeta value grows more slowly than every power of the bound, so `S(k) / (k + 1)` tends to
zero for every word on the unit circle.

Archimedean step: T3 `tendsto_average`: the growth bound for the partial sums.
-/

set_option autoImplicit false

open Filter Topology MZV

/-- The averages `S(k) / (k + 1)` of a partial sum tend to zero. -/
theorem tendsto_average {l : List (ℕ × ℂ)} (h : ∀ a ∈ l, 1 ≤ a.1 ∧ ‖a.2‖ = 1) :
    Tendsto (fun k => polylogSum l k / ((k + 1 : ℕ) : ℂ)) atTop (𝓝 0) := by
  have hm : ∀ s ∈ l.map Prod.fst, 1 ≤ s := fun s hs => by
    obtain ⟨a, ha, rfl⟩ := List.mem_map.1 hs; exact (h a ha).1
  set n := (l.map Prod.fst).length
  set δ : ℝ := 1 / (2 * ((n : ℝ) + 1)) with hδ
  have hδ0 : 0 < δ := by positivity
  have hδn : δ * n ≤ 1 / 2 := by
    rw [hδ, div_mul_eq_mul_div, div_le_div_iff₀ (by positivity) (by norm_num)]; linarith
  have hlim : Tendsto (fun k : ℕ => compConst δ ^ n * ((k : ℝ) + 1) ^ (-(1 / 2 : ℝ))) atTop (𝓝 0) := by
    have h1 : Tendsto (fun k : ℕ => (k : ℝ) + 1) atTop atTop :=
      tendsto_atTop_add_const_right _ _ tendsto_natCast_atTop_atTop
    simpa using ((tendsto_rpow_neg_atTop (show (0 : ℝ) < 1 / 2 by norm_num)).comp h1).const_mul (compConst δ ^ n)
  refine squeeze_zero_norm (fun k => ?_) hlim
  have hk : (0 : ℝ) < (k : ℝ) + 1 := by positivity
  have hC : 0 ≤ compConst δ ^ n := pow_nonneg (compConst_nonneg δ) n
  have hS : ‖polylogSum l k‖ ≤ compConst δ ^ n * ((k : ℝ) + 1) ^ (1 / 2 : ℝ) := by
    refine ((norm_polylogSum_le (fun a ha => (h a ha).2) k).trans (zetaTrunc_le_rpow hδ0 _ hm k)).trans ?_
    refine mul_le_mul_of_nonneg_left ?_ hC
    exact (Real.rpow_le_rpow (by positivity) (by linarith) (by positivity)).trans
      (Real.rpow_le_rpow_of_exponent_le (by linarith [(Nat.cast_nonneg k : (0 : ℝ) ≤ k)]) hδn)
  rw [norm_div, Complex.norm_natCast, div_le_iff₀ (by positivity)]
  refine hS.trans (le_of_eq ?_)
  push_cast
  rw [mul_assoc]
  congr 1
  nth_rewrite 3 [← Real.rpow_one ((k : ℝ) + 1)]
  rw [← Real.rpow_add hk]
  norm_num
