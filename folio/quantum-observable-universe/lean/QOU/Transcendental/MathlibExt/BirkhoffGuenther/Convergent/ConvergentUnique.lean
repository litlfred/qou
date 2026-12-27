import QOU.Transcendental.MathlibExt.BirkhoffGuenther.Convergent.IterateBound

/-!
# The scalar equation of the Birkhoff–Guenther reduction: `convergent_unique`

A step of `Convergent`.

Archimedean step: T2 convergent_unique
-/

set_option autoImplicit false

namespace MathlibExt.BirkhoffGuenther

open Filter Topology

variable {R E : Type*} [NormedCommRing R] [NormedAddCommGroup E] [Module R E] [IsBoundedSMul R E]

variable {q : Rˣ} {d : ℕ}

/-- **Uniqueness**: the homogeneous equation outside the window `0 ≤ m < d` has no convergent
solution. -/
theorem convergent_unique (hq : ‖(↑q⁻¹ : R)‖ < 1) (hd : 0 < d) (T T' : E →ₗ[R] E) {c : ℝ}
    (hc : 0 ≤ c)
    (hT : ∀ x, ‖T x‖ ≤ c * ‖x‖) (hT' : ∀ x, T' (T x) = x) {X : ℤ → E} (hX : Convergent X)
    (h : ∀ m : ℤ, (m < 0 ∨ d ≤ m) → ((q ^ (m - d) : Rˣ) : R) • X (m - d) = T (X m)) : X = 0 := by
  obtain ⟨r, hr, hb⟩ := hX.bound
  obtain ⟨C, hC, hb⟩ := hb r le_rfl
  obtain ⟨⟨N, hN⟩, -⟩ := hX
  funext m
  rcases lt_or_ge m 0 with hm | hm
  · have key : ∀ k : ℕ, ∀ m < 0, m < N + k → X m = 0 := fun k => by
      induction k with
      | zero => exact fun m _ h => hN m (by simpa using h)
      | succ k ih =>
        intro m hm hk
        push_cast at hk
        rw [← hT' (X m), ← h m (.inl hm), ih (m - d) (by omega) (by omega), smul_zero, map_zero]
    exact key (m - N + 1).toNat m hm (by have := Int.self_le_toNat (m - N + 1); omega)
  · obtain ⟨n, rfl⟩ := Int.eq_ofNat_of_zero_le hm
    have hstep : ∀ n : ℕ, X n = ((q ^ (-(n : ℤ)) : Rˣ) : R) • T (X ((n + d : ℕ) : ℤ)) := fun n => by
      have := h (n + d) (.inr (by omega))
      rw [add_sub_cancel_right] at this
      push_cast
      rw [← this, smul_smul, ← Units.val_mul, ← zpow_add, neg_add_cancel, zpow_zero, Units.val_one,
          one_smul]
    have hbd := fun k => iterate_bound hq hc hT hd (y := fun _ n => X (n : ℤ)) hC hr
      (fun n => by simpa using hb n) (fun _ n => hstep n) k n
    have hs := (summable_gauss_geom (norm_nonneg (↑q⁻¹ : R)) hq (K := c * r ^ d)
        (by positivity)).tendsto_atTop_zero
    set K := c * r ^ d
    have hs' : Tendsto (fun k : ℕ => C * r ^ n * (K ^ (k + 1) * ‖(↑q⁻¹ : R)‖ ^ (k * (k - 1) / 2)))
        atTop (𝓝 0) := by
      simpa using hs.const_mul (C * r ^ n)
    refine norm_le_zero_iff.1 (ge_of_tendsto' hs' fun k => ?_)
    refine (hbd (k + 1)).trans ?_
    gcongr ?_ * (?_ * ?_)
    refine pow_le_pow_of_le_one (norm_nonneg _) hq.le ?_
    rw [Nat.triangle_succ]; omega

end MathlibExt.BirkhoffGuenther
