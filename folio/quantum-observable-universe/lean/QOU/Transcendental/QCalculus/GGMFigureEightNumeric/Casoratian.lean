import Mathlib.Analysis.Normed.Group.Tannery
import QOU.Transcendental.QCalculus.GGMFigureEightNumeric.Columns

/-!
# The Casoratian of the figure-eight sums is two

For `0 < ‖s‖ < 1` the Casoratian `G⁰_m G¹_{m+1} - G¹_m G⁰_{m+1}` does not depend on `m`, because both
columns solve the same three-term recurrence. As `m → ∞` the term `t_{m,n}(s) = s^{mn} t_{0,n}(s)`
tends to `0` for `n ≥ 1` and is `1` for `n = 0`, so `G⁰_m → 1` and `Σ_n t_{m,n} H_n → 0` by dominated
convergence, and the constant is `2`.

-- Ref: [garoufalidis-gu-marino2023peacock] eqs. (52), (54), §3.1

Archimedean step: T3 casoratian_of_norm_lt_one
-/

set_option autoImplicit false

open Filter Topology QCalculus.GGMFigureEight.AllIndices QCalculus.ThreeTerm

namespace QOU.QCalculus.GGMFigureEightNumeric

/-- **Eq. (52)** for `0 < ‖s‖ < 1`, every integer `m` and every constant `e`. -/
theorem casoratian_of_norm_lt_one {𝕜 : Type*} [NormedField 𝕜] [CompleteSpace 𝕜] (s : 𝕜ˣ)
    (hs : ‖(s : 𝕜)‖ < 1) (e : 𝕜) (m : ℤ) :
    G0 s m * G1 s e (m + 1) - G1 s e m * G0 s (m + 1) = 2 := by
  obtain ⟨h0, h1, split⟩ := isSol_columns s hs e
  have hmn : ∀ m n : ℕ, term s m n = term s 0 n * ((s : 𝕜) ^ n) ^ m := fun m n => by
    induction m with
    | zero => simp
    | succ m ih => rw [Nat.cast_succ, term_succ_index, ih, pow_succ, mul_assoc]
  -- dominated convergence: only the term `n = 0` survives
  have lim : ∀ g : ℕ → 𝕜, (Summable fun n => ‖term s 0 n * g n‖) →
      Tendsto (fun m : ℕ => ∑' n, term s m n * g n) atTop (𝓝 (g 0)) := fun g hg => by
    have h := tendsto_tsum_of_dominated_convergence (𝓕 := atTop)
      (f := fun (m : ℕ) n => term s m n * g n) (g := fun n => if n = 0 then g 0 else 0) hg
      (fun n => by
        rcases Nat.eq_zero_or_pos n with rfl | hn
        · simp [term]
        · have hl : ‖(s : 𝕜) ^ n‖ < 1 := by
            rw [norm_pow]; exact pow_lt_one₀ (norm_nonneg _) hs hn.ne'
          have := (tendsto_pow_atTop_nhds_zero_of_norm_lt_one hl).const_mul (term s 0 n * g n)
          rw [mul_zero] at this
          simp only [if_neg hn.ne']
          exact this.congr fun m => by rw [hmn]; ring)
      (Eventually.of_forall fun m n => by
        dsimp only
        rw [hmn, mul_right_comm, norm_mul _ (((s : 𝕜) ^ n) ^ m)]
        refine mul_le_of_le_one_right (norm_nonneg _) ?_
        rw [norm_pow, norm_pow]
        exact pow_le_one₀ (by positivity) (pow_le_one₀ (norm_nonneg _) hs.le))
    rwa [tsum_ite_eq] at h
  obtain ⟨a0, a1⟩ := summable_term s hs 0
  have L0 : Tendsto (fun m : ℕ => G0 s m) atTop (𝓝 1) := by
    simpa [G0] using lim (fun _ => 1) (by simpa using a0)
  have L1 : Tendsto (fun m : ℕ => ∑' n, term s m n * harm s n) atTop (𝓝 0) := by
    simpa [harm] using lim (harm s) a1
  have L0' := (tendsto_add_atTop_iff_nat 1).2 L0
  have L1' := (tendsto_add_atTop_iff_nat 1).2 L1
  have L := ((L0.mul L0').const_mul 2).add (((L0.mul L1').sub (L1.mul L0')).const_mul 2)
  have hc : ∀ m : ℕ, 2 * (G0 s m * G0 s (m + 1 : ℕ)) +
      2 * (G0 s m * (∑' n, term s (m + 1 : ℕ) n * harm s n) -
        (∑' n, term s m n * harm s n) * G0 s (m + 1 : ℕ)) =
      G0 s 0 * G1 s e 1 - G1 s e 0 * G0 s 1 := fun m => by
    rw [← h0.casoratian h1 m, split, split]
    push_cast
    ring
  have key := tendsto_nhds_unique (tendsto_const_nhds.congr fun m => (hc m).symm) L
  rw [h0.casoratian h1 m, key]
  ring

end QOU.QCalculus.GGMFigureEightNumeric
