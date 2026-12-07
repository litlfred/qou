import QOU.MassTheory.MTower.Links12

/-!
# Pairing telescope (`prop:mtower-pairing-telescope`) — partial backing

Items (1), (2), (4) as stated, and item (3) under the additional hypothesis that the trace form is
nondegenerate on every `S_k` (which `Links12.ratio_mul` / `Z_mul` need to get the tower property
`E_k ∘ E_m = E_k` and `E_k b = τ(b)·1` below the cut). Item (4): a positive definite trace form
makes every `S_k` nondegenerate and forces `R_k(x) ≥ 1`.

-- Ref: [leitner2026] quantum-observable-universe/mass-theory/mtower-pairing-telescope.md
-/

set_option autoImplicit false

namespace QOU.MassTheory.Backing.MtowerPairingTelescope

open QOU.MTowerF3e

variable {A : Type*} [Ring A] [StarRing A] [Algebra ℝ A] [StarModule ℝ A] {n : ℕ}
  (T : MarkovTower A n)

/-- A positive definite trace form is nondegenerate on every `S_k`. -/
theorem nondeg_of_posdef (hdef : ∀ y, T.N y = 0 → y = 0) (k : ℕ) : T.Nondeg k := by
  intro d hd h
  exact hdef d (h (star d) (T.star_mem k hd))

/-- **Item (4).** If the trace form is positive definite, `R_k(x) ≥ 1` (where defined). -/
theorem ratio_ge_one (hpos : ∀ y, 0 ≤ T.N y) (hdef : ∀ y, T.N y = 0 → y = 0) (k : ℕ) (x : A)
    (hne : T.N (T.E k x) ≠ 0) : 1 ≤ T.ratio k x := by
  have hp := T.pythagoras (nondeg_of_posdef T hdef k) (Nat.le_succ k) x
  have h0 : 0 < T.N (T.E k x) := lt_of_le_of_ne (hpos _) (Ne.symm hne)
  unfold MarkovTower.ratio
  rw [le_div_iff₀ h0, one_mul, hp]
  linarith [hpos (T.E (k + 1) x - T.E k x)]

/-- **Items (1), (2), (4)** of `prop:mtower-pairing-telescope`. -/
theorem mtower_pairing_telescope_partial :
    (∀ x : A, (∀ k ≤ n, T.N (T.E k x) ≠ 0) →
      ∏ k ∈ Finset.range n, (T.ratio k x)⁻¹ = T.τ x ^ 2 / T.N x) ∧
    (∀ (k : ℕ) (x : A), T.Nondeg k → T.N (T.E k x) ≠ 0 → T.N (T.E (k + 1) x) ≠ 0 →
      (T.ratio k x)⁻¹
        = T.P (T.E k x) (T.E (k + 1) x) ^ 2 / (T.N (T.E k x) * T.N (T.E (k + 1) x))) ∧
    ((∀ y, 0 ≤ T.N y) → (∀ y, T.N y = 0 → y = 0) →
      ∀ (k : ℕ) (x : A), T.N (T.E k x) ≠ 0 → 1 ≤ T.ratio k x) :=
  ⟨fun x hne => T.Z_eq x hne, fun k x hnd hj hk => T.inv_ratio_cos_sq k hnd x hj hk,
    fun hpos hdef k x hne => ratio_ge_one T hpos hdef k x hne⟩

end QOU.MassTheory.Backing.MtowerPairingTelescope
