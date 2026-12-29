import QOU.Transcendental.QCalculus.GGMFigureEightNumeric.Summable

/-!
# The figure-eight sums solve the three-term recurrence

For a unit `s` of a complete normed commutative ring with `sⁿ → 0`, the sums `G⁰_m(s)` and `G¹_m(s; e)` satisfy
`y_{m+1} - (2 - s^m) y_m + y_{m-1} = 0` for every integer `m`, by telescoping: the same algebraic
step of the terms as for formal series, `t_{m-1,n+1} (1 - s^{n+1})² = -s^m t_{m,n}`.

-- Ref: [garoufalidis-gu-marino2023peacock] eq. (49), §3.1

Archimedean step: T3 isSol_columns
-/

set_option autoImplicit false

open Filter Topology QCalculus.GGMFigureEight.AllIndices QCalculus.ThreeTerm

namespace QOU.QCalculus.GGMFigureEightNumeric

/-- **Eq. (49)** for both columns, for `sⁿ → 0`, together with the splitting
`G¹_m(s; e) = (2m + e) G⁰_m(s) + 2 Σ_n t_{m,n}(s) H_n(s)`. -/
theorem isSol_columns {A : Type*} [NormedCommRing A] [CompleteSpace A] (s : Aˣ)
    (hs : Tendsto (fun n : ℕ => (s : A) ^ n) atTop (𝓝 0)) (e : A) :
    IsSol (fun m => 2 - ((s ^ m : Aˣ) : A)) (G0 s) ∧
    IsSol (fun m => 2 - ((s ^ m : Aˣ) : A)) (G1 s e) ∧
    ∀ m, G1 s e m = (2 * (m : A) + e) * G0 s m + 2 * ∑' n, term s m n * harm s n := by
  have hu := (MathlibExt.QEulerSeries.isUnit_one_sub_pow hs).1
  have S0 : ∀ m, Summable (term s m) := fun m => (summable_term s hs m).1.of_norm
  have S1 : ∀ m, Summable fun n => term s m n * harm s n := fun m => (summable_term s hs m).2.of_norm
  -- telescoping
  have shift : ∀ (E g : ℕ → A) (c : A), Summable E → Summable g → E 0 = 0 → (∀ n, E (n + 1) = c * g n) →
      ∑' n, E n = c * ∑' n, g n := fun E g c hE hg h0 h => by
    rw [hE.tsum_eq_zero_add, h0, zero_add, ← hg.tsum_mul_left]
    exact tsum_congr h
  have i1 := fun (m : ℤ) n => term_succ_index s m n
  have i2 : ∀ (m : ℤ) n, term s m n = term s (m - 1) n * (s : A) ^ n := fun m n => by
    simpa using term_succ_index s (m - 1) n
  have sol0 : IsSol (fun m => 2 - ((s ^ m : Aˣ) : A)) (G0 s) := fun m => by
    have key := shift (fun n => term s (m + 1) n - 2 * term s m n + term s (m - 1) n) (term s m)
      (-((s ^ m : Aˣ) : A)) (((S0 _).sub ((S0 _).mul_left 2)).add (S0 _)) (S0 m)
      (by (try dsimp only); rw [i1, i2 m]; ring)
      (fun n => by
        have st := term_step s hu m n
        try dsimp only
        rw [i1, i2 m (n + 1)]
        linear_combination st)
    rw [((S0 _).sub ((S0 _).mul_left 2)).tsum_add (S0 _), (S0 _).tsum_sub ((S0 _).mul_left 2),
      (S0 m).tsum_mul_left] at key
    unfold G0
    linear_combination key
  have split : ∀ m, G1 s e m = (2 * (m : A) + e) * G0 s m + 2 * ∑' n, term s m n * harm s n :=
    fun m => by
      unfold G1 G0
      rw [← (S0 m).tsum_mul_left, ← (S1 m).tsum_mul_left, ← ((S0 m).mul_left _).tsum_add ((S1 m).mul_left 2)]
      exact tsum_congr fun n => by ring
  refine ⟨sol0, fun m => ?_, split⟩
  have E1 := ((S1 (m + 1)).sub ((S1 m).mul_left 2)).add (S1 (m - 1))
  have E2 := (S0 (m + 1)).sub (S0 (m - 1))
  have key := shift (fun n => (term s (m + 1) n * harm s n - 2 * (term s m n * harm s n) +
      term s (m - 1) n * harm s n) + (term s (m + 1) n - term s (m - 1) n))
    (fun n => term s m n * harm s n) (-((s ^ m : Aˣ) : A)) (E1.add E2) (S1 m)
    (by (try dsimp only); rw [i1, i2 m]; simp [harm])
    (fun n => by
      have st := term_step s hu m n
      have hv := Ring.inverse_mul_cancel _ (hu n)
      try dsimp only
      rw [i1, i2 m (n + 1), harm_succ]
      generalize Ring.inverse (1 - (s : A) ^ (n + 1)) = B at hv ⊢
      linear_combination harm s n * st + (term s (m - 1) (n + 1) * (1 - (s : A) ^ (n + 1)) *
        (1 + (s : A) ^ (n + 1))) * hv)
  rw [E1.tsum_add E2, ((S1 _).sub ((S1 _).mul_left 2)).tsum_add (S1 _),
    (S1 _).tsum_sub ((S1 _).mul_left 2), (S1 m).tsum_mul_left, (S0 _).tsum_sub (S0 _)] at key
  have h0 := sol0 m
  rw [split, split, split]
  unfold G0 at h0 ⊢
  simp only [Int.cast_add, Int.cast_sub, Int.cast_one] at h0 ⊢
  linear_combination 2 * key + (2 * (m : A) + e) * h0

end QOU.QCalculus.GGMFigureEightNumeric
