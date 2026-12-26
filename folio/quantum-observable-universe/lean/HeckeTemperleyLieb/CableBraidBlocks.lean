import HeckeTemperleyLieb.CableBraid
import MathlibExt.KZHolonomy.BlockStrands

/-!
# The permutations of the block crossings

On `(m+1)(k+1)` strands in blocks of `k+1` (`MathlibExt.KZHolonomy.BlockStrands`):

* `blockCrossing j`: the braid that carries block `j` past block `j+1`; its permutation exchanges the
  two blocks (`braidPerm_blockCrossing`).
* `inBlock a i`: the generator that crosses the strands `i` and `i+1` of block `a`; its permutation
  exchanges them (`braidPerm_inBlock`).
-/

set_option autoImplicit false

namespace QOU.HeckeTemperleyLieb.CableBraid

open QOU.MathlibExt.Braid QOU.HeckeTemperleyLieb.BraidedStrandAction KZHolonomy.General

variable {m k : ℕ}

/-- The number of generators of the braid group on `(m+1)(k+1)` strands. -/
abbrev len (m k : ℕ) : ℕ := (m + 1) * k + m

/-- Block `j` passes block `j+1`. -/
def blockCrossing (k : ℕ) (j : Fin m) : BraidGroup (len m k) := cableC (len m k) ((k + 1) * j) k k

/-- The strands `i` and `i+1` of block `a` cross. -/
def inBlock (a : Fin (m + 1)) (i : Fin k) : BraidGroup (len m k) := gen (len m k) ((k + 1) * a + i)

theorem blockCrossing_lt (j : Fin m) : (k + 1) * j + k + k < len m k := by
  have h := Nat.mul_le_mul_left (k + 1) (Nat.succ_le_iff.2 j.2)
  rw [Nat.mul_succ] at h
  have e : len m k = (k + 1) * m + k := by unfold len; ring
  omega

theorem inBlock_lt (a : Fin (m + 1)) (i : Fin k) : (k + 1) * a + i < len m k := by
  have h := Nat.mul_le_mul_left (k + 1) (Nat.lt_succ_iff.1 a.2)
  have e : len m k = (k + 1) * m + k := by unfold len; ring
  have := i.2
  omega

theorem val_swap {n : ℕ} (j : Fin n) (x : Fin (n + 1)) :
    ((Equiv.swap j.castSucc j.succ x : Fin (n + 1)) : ℕ) =
      if (x : ℕ) = j then (j : ℕ) + 1 else if (x : ℕ) = (j : ℕ) + 1 then (j : ℕ) else (x : ℕ) := by
  rw [Equiv.swap_apply_def]
  simp only [Fin.ext_iff, Fin.coe_castSucc, Fin.val_succ]
  split_ifs <;> rfl

theorem outerPerm_inv (π : Equiv.Perm (Fin (m + 1))) :
    (outerPerm (k := k) π)⁻¹ = outerPerm π⁻¹ := by
  refine inv_eq_of_mul_eq_one_left (Equiv.ext fun x => ext_bk_ps ?_ ?_) <;>
    simp [Equiv.Perm.mul_apply]

theorem val_outerPerm (π : Equiv.Perm (Fin (m + 1))) (x : Fin ((m + 1) * (k + 1))) :
    ((outerPerm π x : Fin ((m + 1) * (k + 1))) : ℕ) = ps x + (k + 1) * π (bk x) := by
  rw [val_eq, bk_outerPerm, ps_outerPerm]

theorem val_innerPermAt (a : Fin (m + 1)) (τ : Equiv.Perm (Fin (k + 1)))
    (x : Fin ((m + 1) * (k + 1))) : ((innerPermAt a τ x : Fin ((m + 1) * (k + 1))) : ℕ) =
      (if bk x = a then τ (ps x) else ps x) + (k + 1) * bk x := by
  rw [val_eq, bk_innerPermAt, ps_innerPermAt]

/-- The permutation of `blockCrossing j` exchanges the blocks `j` and `j+1`. -/
theorem braidPerm_blockCrossing (j : Fin m) :
    braidPerm (len m k) (blockCrossing k j) = outerPerm (k := k) (adjSwap j) := by
  refine inv_injective (Equiv.ext fun y => Fin.ext ?_)
  rw [blockCrossing, inv_braidPerm_cableC _ _ _ (blockCrossing_lt j), outerPerm_inv]
  refine Eq.trans ?_ (val_outerPerm _ y).symm
  rw [adjSwap, Equiv.swap_inv]
  have hy : (y : ℕ) = ps y + (k + 1) * bk y := val_eq y
  have hp := (ps y).2
  have hsw := val_swap j (bk y)
  rw [hsw]
  rcases Nat.lt_trichotomy (bk y : ℕ) j with h | h | h
  · have h1 := Nat.mul_le_mul_left (k + 1) (Nat.succ_le_iff.2 h)
    rw [Nat.mul_succ] at h1
    rw [if_neg (by omega), if_neg (by omega), if_neg (by omega), if_neg (by omega)]
    exact hy
  · rw [h] at hy
    rw [if_pos (by omega), if_pos h, Nat.mul_succ]
    omega
  · rcases Nat.eq_or_lt_of_le (Nat.succ_le_iff.2 h) with h' | h'
    · rw [← h', Nat.succ_eq_add_one, Nat.mul_succ] at hy
      rw [if_neg (by omega), if_pos (by omega), if_neg (by omega), if_pos (by omega)]
      omega
    · have h1 := Nat.mul_le_mul_left (k + 1) (Nat.succ_le_iff.2 h')
      rw [Nat.mul_succ, Nat.mul_add_one] at h1
      rw [if_neg (by omega), if_neg (by omega), if_neg (by omega), if_neg (by omega)]
      exact hy

theorem innerPermAt_inv (a : Fin (m + 1)) (τ : Equiv.Perm (Fin (k + 1))) :
    (innerPermAt a τ)⁻¹ = innerPermAt a τ⁻¹ := by
  refine inv_eq_of_mul_eq_one_left (Equiv.ext fun x => ext_bk_ps ?_ ?_)
  · simp [Equiv.Perm.mul_apply]
  · by_cases h : bk x = a <;> simp [Equiv.Perm.mul_apply, h]

/-- The permutation of `inBlock a i` exchanges the strands `i` and `i+1` of block `a`. -/
theorem braidPerm_inBlock (a : Fin (m + 1)) (i : Fin k) :
    braidPerm (len m k) (inBlock a i) = innerPermAt a (adjSwap i) := by
  refine inv_injective (Equiv.ext fun y => Fin.ext ?_)
  rw [inBlock, inv_braidPerm_gen (inBlock_lt a i), innerPermAt_inv]
  refine Eq.trans ?_ (val_innerPermAt a _ y).symm
  rw [adjSwap, Equiv.swap_inv]
  have hy : (y : ℕ) = ps y + (k + 1) * bk y := val_eq y
  have hp := (ps y).2
  have hi := i.2
  have hsw := val_swap i (ps y)
  rcases Nat.lt_trichotomy (bk y : ℕ) a with h | h | h
  · have h1 := Nat.mul_le_mul_left (k + 1) (Nat.succ_le_iff.2 h)
    rw [Nat.mul_succ] at h1
    rw [if_neg (by omega), if_neg (by omega), if_neg (fun e => by rw [e] at h; omega)]
    exact hy
  · have h' : bk y = a := Fin.ext h
    rw [if_pos h', hsw]
    rw [h] at hy ⊢
    split_ifs <;> omega
  · have h1 := Nat.mul_le_mul_left (k + 1) (Nat.succ_le_iff.2 h)
    rw [Nat.mul_succ] at h1
    rw [if_neg (by omega), if_neg (by omega), if_neg (fun e => by rw [e] at h; omega)]
    exact hy

end QOU.HeckeTemperleyLieb.CableBraid
