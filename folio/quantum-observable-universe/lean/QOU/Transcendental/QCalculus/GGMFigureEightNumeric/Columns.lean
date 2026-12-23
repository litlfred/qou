import QOU.Transcendental.QCalculus.GGMFigureEightNumeric.Summable

/-!
# The figure-eight sums solve the three-term recurrence

For `s` in a complete normed field with `0 < ‖s‖ < 1`, the sums `G⁰_m(s)` and `G¹_m(s; e)` satisfy
`y_{m+1} - (2 - s^m) y_m + y_{m-1} = 0` for every integer `m`, by telescoping: the same algebraic
step of the terms as for formal series, `t_{m-1,n+1} (1 - s^{n+1})² = -s^m t_{m,n}`.

-- Ref: [garoufalidis-gu-marino2023peacock] eq. (49), §3.1

Archimedean step: T3 isSol_columns
-/

set_option autoImplicit false

open Filter Topology QCalculus.GGMFigureEight.AllIndices QCalculus.ThreeTerm

namespace QOU.QCalculus.GGMFigureEightNumeric

/-- **Eq. (49)** for both columns, for `0 < ‖s‖ < 1`, together with the splitting
`G¹_m(s; e) = (2m + e) G⁰_m(s) + 2 Σ_n t_{m,n}(s) H_n(s)`. -/
theorem isSol_columns {𝕜 : Type*} [NormedField 𝕜] [CompleteSpace 𝕜] (s : 𝕜ˣ)
    (hs : ‖(s : 𝕜)‖ < 1) (e : 𝕜) :
    IsSol (fun m => 2 - ((s ^ m : 𝕜ˣ) : 𝕜)) (G0 s) ∧
    IsSol (fun m => 2 - ((s ^ m : 𝕜ˣ) : 𝕜)) (G1 s e) ∧
    ∀ m, G1 s e m = (2 * (m : 𝕜) + e) * G0 s m + 2 * ∑' n, term s m n * harm s n := by
  have hu : ∀ j : ℕ, IsUnit (1 - (s : 𝕜) ^ (j + 1)) := fun j => by
    refine isUnit_iff_ne_zero.2 (sub_ne_zero.2 fun h => ?_)
    have h1 := congrArg norm h
    rw [norm_one, norm_pow] at h1
    exact absurd h1.symm (pow_lt_one₀ (norm_nonneg _) hs j.succ_ne_zero).ne
  have S0 : ∀ m, Summable (term s m) := fun m => (summable_term s hs m).1.of_norm
  have S1 : ∀ m, Summable fun n => term s m n * harm s n := fun m => (summable_term s hs m).2.of_norm
  -- telescoping
  have shift : ∀ (E g : ℕ → 𝕜) (c : 𝕜), Summable E → E 0 = 0 → (∀ n, E (n + 1) = c * g n) →
      ∑' n, E n = c * ∑' n, g n := fun E g c hE h0 h => by
    rw [hE.tsum_eq_zero_add, h0, zero_add, ← tsum_mul_left]
    exact tsum_congr h
  have i1 := fun (m : ℤ) n => term_succ_index s m n
  have i2 : ∀ (m : ℤ) n, term s m n = term s (m - 1) n * (s : 𝕜) ^ n := fun m n => by
    simpa using term_succ_index s (m - 1) n
  have sol0 : IsSol (fun m => 2 - ((s ^ m : 𝕜ˣ) : 𝕜)) (G0 s) := fun m => by
    have key := shift (fun n => term s (m + 1) n - 2 * term s m n + term s (m - 1) n) (term s m)
      (-((s ^ m : 𝕜ˣ) : 𝕜)) (((S0 _).sub ((S0 _).mul_left 2)).add (S0 _))
      (by dsimp only; rw [i1, i2 m]; ring)
      (fun n => by
        have st := term_step s hu m n
        dsimp only
        rw [i1, i2 m (n + 1)]
        linear_combination st)
    rw [((S0 _).sub ((S0 _).mul_left 2)).tsum_add (S0 _), (S0 _).tsum_sub ((S0 _).mul_left 2),
      tsum_mul_left] at key
    unfold G0
    linear_combination key
  have split : ∀ m, G1 s e m = (2 * (m : 𝕜) + e) * G0 s m + 2 * ∑' n, term s m n * harm s n :=
    fun m => by
      unfold G1 G0
      rw [← tsum_mul_left, ← tsum_mul_left, ← ((S0 m).mul_left _).tsum_add ((S1 m).mul_left 2)]
      exact tsum_congr fun n => by ring
  refine ⟨sol0, fun m => ?_, split⟩
  have E1 := ((S1 (m + 1)).sub ((S1 m).mul_left 2)).add (S1 (m - 1))
  have E2 := (S0 (m + 1)).sub (S0 (m - 1))
  have key := shift (fun n => (term s (m + 1) n * harm s n - 2 * (term s m n * harm s n) +
      term s (m - 1) n * harm s n) + (term s (m + 1) n - term s (m - 1) n))
    (fun n => term s m n * harm s n) (-((s ^ m : 𝕜ˣ) : 𝕜)) (E1.add E2)
    (by dsimp only; rw [i1, i2 m]; simp [harm])
    (fun n => by
      have st := term_step s hu m n
      have hv := Ring.inverse_mul_cancel _ (hu n)
      dsimp only
      rw [i1, i2 m (n + 1), harm_succ]
      generalize Ring.inverse (1 - (s : 𝕜) ^ (n + 1)) = B at hv ⊢
      linear_combination harm s n * st + (term s (m - 1) (n + 1) * (1 - (s : 𝕜) ^ (n + 1)) *
        (1 + (s : 𝕜) ^ (n + 1))) * hv)
  rw [E1.tsum_add E2, ((S1 _).sub ((S1 _).mul_left 2)).tsum_add (S1 _),
    (S1 _).tsum_sub ((S1 _).mul_left 2), tsum_mul_left, (S0 _).tsum_sub (S0 _)] at key
  have h0 := sol0 m
  rw [split, split, split]
  unfold G0 at h0 ⊢
  simp only [Int.cast_add, Int.cast_sub, Int.cast_one] at h0 ⊢
  linear_combination 2 * key + (2 * (m : 𝕜) + e) * h0

end QOU.QCalculus.GGMFigureEightNumeric
