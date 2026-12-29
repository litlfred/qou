import QOU.Transcendental.MathlibExt.BirkhoffGuenther.Convergent.ConvergentUnique

/-!
# The scalar equation of the Birkhoff–Guenther reduction: `convergent_exists_nonneg`

A step of `Convergent`.

Archimedean step: T2 convergent_exists_nonneg
-/

set_option autoImplicit false

namespace MathlibExt.BirkhoffGuenther

open Filter Topology

variable {R E : Type*} [NormedCommRing R] [NormedAddCommGroup E] [Module R E] [IsBoundedSMul R E]

variable {q : Rˣ} {d : ℕ}

/-- Existence when `w` has no negative coefficients. -/
theorem convergent_exists_nonneg [CompleteSpace E] (hq : ‖(↑q⁻¹ : R)‖ < 1) (hd : 0 < d)
    (T : E →ₗ[R] E) {c : ℝ}
    (hc : 0 ≤ c) (hT : ∀ x, ‖T x‖ ≤ c * ‖x‖) {w : ℤ → E} (hw : Convergent w) (h0 : ∀ n < 0,
        w n = 0) :
    ∃ X, Convergent X ∧ ∀ m : ℤ, (m < 0 ∨ d ≤ m) →
      ((q ^ (m - d) : Rˣ) : R) • X (m - d) - T (X m) = w m := by
  obtain ⟨r, hr, hb⟩ := hw.bound
  obtain ⟨C, hC, hb⟩ := hb r le_rfl
  let y : ℕ → ℕ → E := fun k => Nat.rec (fun n => ((q ^ (-(n : ℤ)) : Rˣ) : R) • w ((n + d : ℕ) : ℤ))
    (fun _ f n => ((q ^ (-(n : ℤ)) : Rˣ) : R) • T (f (n + d))) k
  have hy0 : ∀ n, ‖y 0 n‖ ≤ C * r ^ d * r ^ n := fun n => by
    refine (norm_unit_zpow_neg_le q n _).trans ?_
    have h1 : ‖(↑q⁻¹ : R)‖ ^ n ≤ 1 := pow_le_one₀ (norm_nonneg _) hq.le
    refine (mul_le_of_le_one_left (norm_nonneg _) h1).trans ((hb _).trans (le_of_eq ?_))
    rw [zpow_natCast, pow_add]; ring
  have hyb := iterate_bound hq hc hT hd (y := y) (by positivity : 0 ≤ C * r ^ d) hr hy0 fun _ _ =>
      rfl
  set K := c * r ^ d
  have hK : 0 ≤ K := by positivity
  set g : ℕ → ℝ := fun k => K ^ k * ‖(↑q⁻¹ : R)‖ ^ (k * (k - 1) / 2) with hg
  have hgs : Summable g := by
    rcases hK.eq_or_lt with h | h
    · refine summable_of_ne_finset_zero (s := {0}) fun k hk => ?_
      rw [hg, ← h]; simp only
      rw [zero_pow (by simpa using hk), zero_mul]
    · refine ((summable_gauss_geom (norm_nonneg (↑q⁻¹ : R)) hq hK).mul_left K⁻¹).congr fun k => ?_
      rw [hg, pow_succ]; field_simp
  have hyb' : ∀ k n, ‖y k n‖ ≤ C * r ^ d * r ^ n * g k := fun k n => (hyb k n).trans (by
    simp only [hg]
    have := pow_le_pow_of_le_one (norm_nonneg (↑q⁻¹ : R)) hq.le (Nat.le_add_left (k * (k - 1) / 2)
        (n * k))
    gcongr)
  have hsum : ∀ n, Summable fun k => y k n := fun n =>
    Summable.of_norm_bounded (hgs.mul_left _) fun k => hyb' k n
  have hTc : Continuous T := AddMonoidHomClass.continuous_of_bound T c hT
  let X : ℤ → E := fun m => if m < 0 then 0 else ∑' k, y k m.toNat
  have hXn : ∀ n : ℕ, X n = ∑' k, y k n := fun n => by simp [X]
  have hstep : ∀ n : ℕ, X n = ((q ^ (-(n : ℤ)) : Rˣ) : R) • (w ((n + d : ℕ) : ℤ) +
      T (X ((n + d : ℕ) : ℤ))) :=
    fun n => by
      rw [hXn, hXn, (hsum n).tsum_eq_zero_add, smul_add]
      congr 1
      have h1 := (hsum (n + d)).hasSum.map T hTc
      have h2 := h1.const_smul (((q ^ (-(n : ℤ)) : Rˣ) : R))
      exact h2.tsum_eq
  refine ⟨X, ⟨⟨0, fun n hn => if_pos hn⟩, C * r ^ d * ∑' k, g k, r, hr, fun m => ?_⟩,
      fun m hm => ?_⟩
  · rcases lt_or_ge m 0 with hm | hm
    · rw [show X m = 0 from if_pos hm, norm_zero]
      have : 0 ≤ ∑' k, g k := tsum_nonneg fun k => by positivity
      positivity
    · obtain ⟨n, rfl⟩ := Int.eq_ofNat_of_zero_le hm
      rw [hXn, zpow_natCast]
      refine (tsum_of_norm_bounded (hgs.mul_left _).hasSum fun k => hyb' k n).trans (le_of_eq ?_)
      rw [tsum_mul_left]; ring
  · rcases hm with hm | hm
    · rw [show X m = 0 from if_pos hm, show X (m - d) = 0 from if_pos (by omega), h0 m hm]; simp
    · obtain ⟨n, hn⟩ := Int.eq_ofNat_of_zero_le (show 0 ≤ m - d by omega)
      obtain rfl : m = ((n + d : ℕ) : ℤ) := by push_cast; omega
      rw [hn, hstep n, smul_smul, ← Units.val_mul, ← zpow_add, add_neg_cancel, zpow_zero,
          Units.val_one,
        one_smul, add_sub_cancel_right]

end MathlibExt.BirkhoffGuenther
