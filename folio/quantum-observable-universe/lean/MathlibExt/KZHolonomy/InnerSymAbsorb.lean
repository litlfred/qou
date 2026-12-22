import MathlibExt.KZHolonomy.InnerPerm

/-!
# The block symmetriser absorbs in-block permutations; the in-block residue is a scalar there

Step 2b, part 2, of the higher-spin Drinfeld–Kohno plan
(`docs/audits/2026-12-20-drinfeld-kohno-higher-spin-plan.md`, bean `qou-86jb`).

When the `bl` strands of a block collide, the KZ connection of the strands has a regular
singularity whose residue is the sum of the strand residues inside the block,
`blockSum Ω P P = Σ_{i,j} Ω_{(P,i),(P,j)}`. The plan's step 2 needs that this residue is a
scalar on the symmetric corner. This file proves it for the permutation residues
`Ω_xy = ρ(s_xy) − c`, for any representation `ρ` and any `c`:

* `innerPerm_mul_innerSym`, `innerSym_mul_innerPerm`: `ρ(innerPerm τ) · S = S = S · ρ(innerPerm τ)`
  for the block symmetriser `S = innerSym ρ` (reindexing the sum over `τ`).
* `swap_eq_innerPerm`: a transposition of two strands of one block is an in-block permutation.
* `blockSum_self_mul_innerSym`, `innerSym_mul_blockSum_self`: on the corner the in-block residue
  is the scalar `bl² (1 − c)`:
  `(Σ_{i,j} (ρ(s_{(P,i),(P,j)}) − c)) · S = bl² (1 − c) · S`, and the same on the right.
  The `bl` diagonal terms (`s_xx = 1`) contribute `bl (1 − c)`; the off-diagonal ones, each
  unordered pair twice, contribute `bl (bl − 1)(1 − c)`.

Any ring that is an algebra over a commutative ring `k`; no division, no analysis, no measured
values.
-/

set_option autoImplicit false

open Finset

namespace KZHolonomy.General

variable {k : Type*} [CommRing k] {R : Type*} [Ring R] [Algebra k R]
variable {m bl : ℕ}

/-- The block symmetriser absorbs an in-block permutation on the left. -/
theorem innerPerm_mul_innerSym (ρ : Equiv.Perm (Fin m × Fin bl) →* R)
    (τ : Fin m → Equiv.Perm (Fin bl)) :
    ρ (innerPerm τ) * innerSym ρ = innerSym ρ := by
  simp only [innerSym, Finset.mul_sum, ← map_mul, innerPerm_mul]
  exact Fintype.sum_equiv (Equiv.mulLeft τ) _ _ fun _ => rfl

/-- The block symmetriser absorbs an in-block permutation on the right. -/
theorem innerSym_mul_innerPerm (ρ : Equiv.Perm (Fin m × Fin bl) →* R)
    (τ : Fin m → Equiv.Perm (Fin bl)) :
    innerSym ρ * ρ (innerPerm τ) = innerSym ρ := by
  simp only [innerSym, Finset.sum_mul, ← map_mul, innerPerm_mul]
  exact Fintype.sum_equiv (Equiv.mulRight τ) _ _ fun _ => rfl

/-- A transposition of two strands of the same block is an in-block permutation. -/
theorem swap_eq_innerPerm (P : Fin m) (i j : Fin bl) :
    Equiv.swap (P, i) (P, j) = innerPerm (Function.update 1 P (Equiv.swap i j)) := by
  ext ⟨Q, l⟩
  · simp only [innerPerm_apply, Equiv.swap_apply_def, Prod.mk.injEq]
    split_ifs <;> simp_all
  · by_cases hQ : Q = P
    · subst hQ
      simp only [innerPerm_apply, Equiv.swap_apply_def, Prod.mk.injEq, true_and,
        Function.update_self]
      split_ifs <;> simp_all
    · simp only [innerPerm_apply, Equiv.swap_apply_def, Prod.mk.injEq, hQ, false_and,
        if_false, Function.update_of_ne hQ, Pi.one_apply, Equiv.Perm.one_apply]

/-- **On the symmetric corner the in-block residue is the scalar `bl² (1 − c)`** (left action). -/
theorem blockSum_self_mul_innerSym (ρ : Equiv.Perm (Fin m × Fin bl) →* R) (c : k) (P : Fin m) :
    blockSum (fun x y => ρ (Equiv.swap x y) - algebraMap k R c) P P * innerSym ρ =
      ((bl ^ 2 : ℕ) : R) * (1 - algebraMap k R c) * innerSym ρ := by
  simp only [blockSum, Finset.sum_mul, sub_mul, swap_eq_innerPerm, innerPerm_mul_innerSym]
  simp only [Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul, ← one_sub_mul]
  push_cast
  rw [← mul_assoc, ← sq, ← mul_assoc]

/-- **On the symmetric corner the in-block residue is the scalar `bl² (1 − c)`** (right action). -/
theorem innerSym_mul_blockSum_self (ρ : Equiv.Perm (Fin m × Fin bl) →* R) (c : k) (P : Fin m) :
    innerSym ρ * blockSum (fun x y => ρ (Equiv.swap x y) - algebraMap k R c) P P =
      ((bl ^ 2 : ℕ) : R) * (1 - algebraMap k R c) * innerSym ρ := by
  simp only [blockSum, Finset.mul_sum, mul_sub, swap_eq_innerPerm, innerSym_mul_innerPerm]
  simp only [Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul]
  rw [(Algebra.commutes c (innerSym ρ)).symm]
  push_cast
  rw [← mul_assoc, ← sq]
  simp only [mul_sub, sub_mul, mul_one, mul_assoc]

end KZHolonomy.General
