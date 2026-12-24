import HeckeTemperleyLieb.BraidedStrandAction

/-!
# The braid that carries a block of strands past the next block

In the braid group on the strands `0, …, L`, `cableC s n m` is the positive braid that moves the
block `[s, s+n]` past the block `[s+n+1, s+n+m+1]`, without a crossing inside a block:

`cableH s m = σ_{s+m} ⋯ σ_{s+1} σ_s`,  `cableC s n m = cableH s m · cableH (s+1) m ⋯ cableH (s+n) m`.

These are the words of the cable crossings of `TLCableBraiding` (`H`, `C` there), now in the braid
group itself, so that they can be evaluated in every representation.

* `inv_braidPerm_cableC`: the permutation of `cableC s n m` exchanges the two blocks.
* **`map_cableC_mul`** (positive lift): let `Ψ` be a function on permutations with
  `θ(σ_j) Ψ(π) = Ψ(s_j π)` whenever `π⁻¹ j < π⁻¹ (j+1)`. Then `θ(cableC s n m) Ψ(π) = Ψ(c π)`, with
  `c` the permutation of `cableC s n m`, whenever `π⁻¹` puts the first block before the second.
  The word is reduced, so each step of the product meets the condition. The function `Ψ` that is
  used is the flat section of the KZ connection read at the permuted base points.

Group theory only: no ring, no analysis.

-- Ref: [kassel1995] Kassel, *Quantum groups*, XIV (cabling).
-/

set_option autoImplicit false

namespace QOU.HeckeTemperleyLieb.CableBraid

open QOU.MathlibExt.Braid QOU.HeckeTemperleyLieb.BraidedStrandAction

variable {L : ℕ}

/-- `σ_i` by natural index, `1` when there is no such generator. -/
def gen (L i : ℕ) : BraidGroup L := if h : i < L then σ ⟨i, h⟩ else 1

/-- `σ_{s+m} ⋯ σ_{s+1} σ_s`: strand `s` moves past the next `m + 1` strands. -/
def cableH (L s : ℕ) : ℕ → BraidGroup L
  | 0 => gen L s
  | m + 1 => gen L (s + m + 1) * cableH L s m

/-- The block `[s, s+n]` moves past the block `[s+n+1, s+n+m+1]`. -/
def cableC (L s : ℕ) : ℕ → ℕ → BraidGroup L
  | 0, m => cableH L s m
  | n + 1, m => cableC L s n m * cableH L (s + n + 1) m

theorem inv_braidPerm_gen {i : ℕ} (h : i < L) (y : Fin (L + 1)) :
    (((braidPerm L (gen L i))⁻¹ y : Fin (L + 1)) : ℕ) =
      if (y : ℕ) = i then i + 1 else if (y : ℕ) = i + 1 then i else y := by
  rw [gen, dif_pos h, braidPerm_σ, Equiv.swap_inv, Equiv.swap_apply_def]
  simp only [Fin.ext_iff, Fin.coe_castSucc, Fin.val_succ]
  split_ifs <;> rfl

theorem inv_braidPerm_cableH (s : ℕ) : ∀ m, s + m < L → ∀ y : Fin (L + 1),
    (((braidPerm L (cableH L s m))⁻¹ y : Fin (L + 1)) : ℕ) =
      if (y : ℕ) = s + m + 1 then s else if s ≤ y ∧ (y : ℕ) ≤ s + m then y + 1 else y
  | 0, h, y => by
    rw [cableH, inv_braidPerm_gen (show s < L by omega)]
    split_ifs <;> omega
  | m + 1, h, y => by
    rw [cableH, map_mul, mul_inv_rev, Equiv.Perm.mul_apply, inv_braidPerm_cableH s m (by omega),
      inv_braidPerm_gen (by omega)]
    split_ifs <;> omega

/-- The permutation of `cableC s n m` exchanges the two blocks. -/
theorem inv_braidPerm_cableC (s m : ℕ) : ∀ n, s + n + m < L → ∀ y : Fin (L + 1),
    (((braidPerm L (cableC L s n m))⁻¹ y : Fin (L + 1)) : ℕ) =
      if s ≤ y ∧ (y : ℕ) ≤ s + m then y + (n + 1)
      else if s + m + 1 ≤ y ∧ (y : ℕ) ≤ s + n + m + 1 then y - (m + 1) else y
  | 0, h, y => by
    rw [cableC, inv_braidPerm_cableH s m (by omega)]
    split_ifs <;> omega
  | n + 1, h, y => by
    rw [cableC, map_mul, mul_inv_rev, Equiv.Perm.mul_apply, inv_braidPerm_cableH _ m (by omega),
      inv_braidPerm_cableC s m n (by omega)]
    split_ifs <;> omega

section Lift

variable {A : Type*} [Monoid A] {θ : BraidGroup L →* A} {Ψ : Equiv.Perm (Fin (L + 1)) → A}

/-- `θ` and `Ψ` satisfy `θ(σ_j) Ψ(π) = Ψ(s_j π)` whenever `π⁻¹ j < π⁻¹ (j+1)`. -/
def IsPositiveLift (θ : BraidGroup L →* A) (Ψ : Equiv.Perm (Fin (L + 1)) → A) : Prop :=
  ∀ (j : Fin L) (π : Equiv.Perm (Fin (L + 1))), π⁻¹ j.castSucc < π⁻¹ j.succ →
    θ (σ j) * Ψ π = Ψ (adjSwap j * π)

theorem map_gen_mul (hΨ : IsPositiveLift θ Ψ) {i : ℕ} (h : i < L) {π : Equiv.Perm (Fin (L + 1))}
    (hπ : ∀ x y : Fin (L + 1), (x : ℕ) = i → (y : ℕ) = i + 1 → π⁻¹ x < π⁻¹ y) :
    θ (gen L i) * Ψ π = Ψ (braidPerm L (gen L i) * π) := by
  rw [gen, dif_pos h, braidPerm_σ]
  exact hΨ _ _ (hπ _ _ rfl rfl)

theorem map_cableH_mul (hΨ : IsPositiveLift θ Ψ) (s : ℕ) : ∀ m, s + m < L →
    ∀ π : Equiv.Perm (Fin (L + 1)),
      (∀ x y : Fin (L + 1), (x : ℕ) = s → s + 1 ≤ y → (y : ℕ) ≤ s + m + 1 → π⁻¹ x < π⁻¹ y) →
      θ (cableH L s m) * Ψ π = Ψ (braidPerm L (cableH L s m) * π)
  | 0, h, π, hπ => map_gen_mul hΨ h fun x y hx hy => hπ x y hx (by omega) (by omega)
  | m + 1, h, π, hπ => by
    rw [cableH, map_mul, mul_assoc,
      map_cableH_mul hΨ s m (by omega) π fun x y hx h1 h2 => hπ x y hx h1 (by omega),
      map_gen_mul hΨ (by omega) ?_, map_mul, mul_assoc]
    intro x y hx hy
    simp only [mul_inv_rev, Equiv.Perm.mul_apply]
    have e1 := inv_braidPerm_cableH s m (by omega) x
    have e2 := inv_braidPerm_cableH s m (by omega) y
    refine hπ _ _ ?_ ?_ ?_
    · rw [e1, if_pos (by omega)]
    all_goals rw [e2]; split_ifs <;> omega

/-- **The cable crossing acts on `Ψ` by its permutation.** -/
theorem map_cableC_mul (hΨ : IsPositiveLift θ Ψ) (s m : ℕ) : ∀ n, s + n + m < L →
    ∀ π : Equiv.Perm (Fin (L + 1)),
      (∀ x y : Fin (L + 1), s ≤ x → (x : ℕ) ≤ s + n → s + n + 1 ≤ y → (y : ℕ) ≤ s + n + m + 1 →
        π⁻¹ x < π⁻¹ y) →
      θ (cableC L s n m) * Ψ π = Ψ (braidPerm L (cableC L s n m) * π)
  | 0, h, π, hπ => map_cableH_mul hΨ s m (by omega) π fun x y hx h1 h2 =>
      hπ x y (by omega) (by omega) (by omega) (by omega)
  | n + 1, h, π, hπ => by
    rw [cableC, map_mul, mul_assoc,
      map_cableH_mul hΨ (s + n + 1) m (by omega) π fun x y hx h1 h2 =>
        hπ x y (by omega) (by omega) (by omega) (by omega),
      map_cableC_mul hΨ s m n (by omega) _ ?_, map_mul, mul_assoc]
    intro x y h1 h2 h3 h4
    simp only [mul_inv_rev, Equiv.Perm.mul_apply]
    have e1 := inv_braidPerm_cableH (s + n + 1) m (by omega) x
    have e2 := inv_braidPerm_cableH (s + n + 1) m (by omega) y
    refine hπ _ _ ?_ ?_ ?_ ?_
    · rw [e1]; split_ifs <;> omega
    · rw [e1]; split_ifs <;> omega
    · rw [e2]; split_ifs <;> omega
    · rw [e2]; split_ifs <;> omega

end Lift

end QOU.HeckeTemperleyLieb.CableBraid
