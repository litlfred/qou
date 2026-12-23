import MathlibExt.KZHolonomy.InnerPerm
import MathlibExt.IdemCorner

/-!
# The block symmetriser absorbs in-block permutations; the in-block residue is a scalar there

Step 2b, part 2, of the higher-spin Drinfeld–Kohno plan
(`docs/audits/2026-12-20-drinfeld-kohno-higher-spin-plan.md`, bean `qou-86jb`).

When the `bl` strands of a block collide, the KZ connection has a regular singularity whose
residue is the sum of the strand residues over distinct pairs in the block (`Σ_{a<b}`, or
`Σ_{a≠b}` in the ordered-pair convention of `kzFormOf`). This file proves that every such
in-block sum acts on the symmetric corner as a scalar, for the permutation residues
`Ω_xy = ρ(s_xy) − c`, for any representation `ρ` and any `c`:

* `innerPerm_mul_innerSym`, `innerSym_mul_innerPerm`: `ρ(innerPerm τ) · S = S = S · ρ(innerPerm τ)`
  for the block symmetriser `S = innerSym ρ` (reindexing the sum over `τ`).
* `swap_eq_innerPerm`: a transposition of two strands of one block is an in-block permutation.
* `sum_innerPerm_sub_mul_innerSym`: any finite sum of terms `ρ(innerPerm τ_a) − c` acts on the
  corner as `#s · (1 − c)`.
* `offDiag_mul_innerSym`: the collision residue `Σ_{i≠j}(ρ(s_{(P,i),(P,j)}) − c)` acts as
  `bl(bl − 1)(1 − c)`.
* `blockSum_self_mul_innerSym`, `innerSym_mul_blockSum_self`: the full in-block sum
  `blockSum Ω P P`, which also contains the `bl` diagonal terms `Ω_xx = 1 − c` (not residues),
  acts as `bl²(1 − c)`.
* `innerSymNorm`, `isIdempotentElem_innerSymNorm`: given a named unit `u` with
  `u · (bl!)^m = 1` (the hypothesis `hu`, discharged over a `ℚ`-algebra where the corner is
  used), the normalised symmetriser `e = u · innerSym ρ` is an idempotent. No `⅟` or fraction
  appears; every fraction-free fact above is stated without the unit.
* `innerSymCornerHom`: a group representation that commutes with `innerSym ρ` restricts to the
  corner `e R e` (`IsIdempotentElem.cornerUnitsHom`, `MathlibExt.IdemCorner`). With
  `kzBraidRepBlock_comm_innerSym` this is the spin-`j` braid representation on the symmetric
  corner (`m + 1` blocks there).

Any ring (an algebra over a commutative ring `k` for the residue scalar); no division, no
analysis, no measured values.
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

/-- Any finite sum of in-block permutation residues acts on the symmetric corner by its count. -/
theorem sum_innerPerm_sub_mul_innerSym {ι : Type*} (s : Finset ι)
    (ρ : Equiv.Perm (Fin m × Fin bl) →* R) (τ : ι → Fin m → Equiv.Perm (Fin bl)) (c : k) :
    (∑ a ∈ s, (ρ (innerPerm (τ a)) - algebraMap k R c)) * innerSym ρ =
      (s.card : R) * (1 - algebraMap k R c) * innerSym ρ := by
  simp only [Finset.sum_mul, sub_mul, innerPerm_mul_innerSym, Finset.sum_const, nsmul_eq_mul,
    ← one_sub_mul, mul_assoc]

/-- **The collision residue proper**: over distinct ordered strand pairs of block `P`, it acts on
the symmetric corner as the scalar `bl (bl − 1)(1 − c)`. -/
theorem offDiag_mul_innerSym (ρ : Equiv.Perm (Fin m × Fin bl) →* R) (c : k) (P : Fin m) :
    (∑ ij ∈ (Finset.univ : Finset (Fin bl)).offDiag,
        (ρ (Equiv.swap (P, ij.1) (P, ij.2)) - algebraMap k R c)) * innerSym ρ =
      ((bl * (bl - 1) : ℕ) : R) * (1 - algebraMap k R c) * innerSym ρ := by
  simp only [swap_eq_innerPerm]
  rw [sum_innerPerm_sub_mul_innerSym, Finset.offDiag_card, Finset.card_univ, Fintype.card_fin,
    Nat.mul_sub_one]

/-- **The full in-block sum `blockSum Ω P P` (diagonal included) acts on the corner as the
scalar `bl² (1 − c)`** (left action). -/
theorem blockSum_self_mul_innerSym (ρ : Equiv.Perm (Fin m × Fin bl) →* R) (c : k) (P : Fin m) :
    blockSum (fun x y => ρ (Equiv.swap x y) - algebraMap k R c) P P * innerSym ρ =
      ((bl ^ 2 : ℕ) : R) * (1 - algebraMap k R c) * innerSym ρ := by
  simp only [blockSum, Finset.sum_mul, sub_mul, swap_eq_innerPerm, innerPerm_mul_innerSym]
  simp only [Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul, ← one_sub_mul]
  push_cast
  rw [← mul_assoc, ← sq, ← mul_assoc]

/-- **The full in-block sum `blockSum Ω P P` (diagonal included) acts on the corner as the
scalar `bl² (1 − c)`** (right action). -/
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

/-! ## The normalised symmetriser and the restriction to the symmetric corner -/

namespace KZHolonomy.General

variable {R : Type*} [Ring R] {m bl : ℕ}

/-- The normalised block symmetriser `e = u · innerSym ρ`, for a named unit `u` with
`u · (bl!)^m = 1`. -/
def innerSymNorm (ρ : Equiv.Perm (Fin m × Fin bl) →* R) (u : R) : R := u * innerSym ρ

/-- **The normalised block symmetriser is an idempotent**, given `u · (bl!)^m = 1`. -/
theorem isIdempotentElem_innerSymNorm (ρ : Equiv.Perm (Fin m × Fin bl) →* R) {u : R}
    (hu : u * ((bl.factorial ^ m : ℕ) : R) = 1) : IsIdempotentElem (innerSymNorm ρ u) := by
  unfold IsIdempotentElem innerSymNorm
  have hc : Commute u (innerSym ρ) := by
    have hcu : Commute u ((bl.factorial ^ m : ℕ) : R) := (Nat.cast_commute _ u).symm
    have hN : ((bl.factorial ^ m : ℕ) : R) * u = 1 := hcu.eq ▸ hu
    calc u * innerSym ρ = u * innerSym ρ * (((bl.factorial ^ m : ℕ) : R) * u) := by rw [hN, mul_one]
      _ = u * (((bl.factorial ^ m : ℕ) : R) * innerSym ρ) * u := by
          rw [mul_assoc u (innerSym ρ), ← mul_assoc (innerSym ρ),
            ← (Nat.cast_commute _ (innerSym ρ)).eq]
          simp only [mul_assoc]
      _ = innerSym ρ * u := by rw [← mul_assoc, hu, one_mul]
  rw [mul_assoc, ← mul_assoc (innerSym ρ), ← hc.eq, mul_assoc u (innerSym ρ) (innerSym ρ),
    innerSym_mul_self, ← mul_assoc u ((bl.factorial ^ m : ℕ) : R), hu, one_mul]

/-- Anything that commutes with `innerSym ρ` and with `u` commutes with `u · innerSym ρ`. -/
theorem Commute.innerSymNorm {ρ : Equiv.Perm (Fin m × Fin bl) →* R} {u x : R}
    (hu : Commute u x) (hx : Commute (innerSym ρ) x) : Commute (innerSymNorm ρ u) x :=
  hu.mul_left hx

/-- **Restriction to the symmetric corner.** A group representation `f` that commutes with the
block symmetriser restricts to the corner `e R e` of `e = u · innerSym ρ`: `g ↦ f(g) e`. For
`f = kzBraidRepBlock ρ c κ` the hypothesis is `kzBraidRepBlock_comm_innerSym`, and this is the
spin-`j` braid representation on the symmetric corner. The unit `u` must commute with every
`f g`; a central `u`, such as the inverse of `(bl!)^m` in a `ℚ`-algebra, does. -/
def innerSymCornerHom {G : Type*} [Group G] (ρ : Equiv.Perm (Fin m × Fin bl) →* R) {u : R}
    (hu : u * ((bl.factorial ^ m : ℕ) : R) = 1) (f : G →* Rˣ)
    (huf : ∀ g, Commute u (f g : R)) (hf : ∀ g, Commute (innerSym ρ) (f g : R)) :
    G →* (isIdempotentElem_innerSymNorm ρ hu).Cornerˣ :=
  (isIdempotentElem_innerSymNorm ρ hu).cornerUnitsHom f fun g =>
    Commute.innerSymNorm (huf g) (hf g)

end KZHolonomy.General
