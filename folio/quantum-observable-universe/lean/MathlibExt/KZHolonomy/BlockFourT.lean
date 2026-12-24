import MathlibExt.KZHolonomy.FlatnessGeneral

/-!
# Block sums of 4T residues satisfy 4T

Step 2a of the higher-spin Drinfeld–Kohno plan
(`docs/audits/2026-12-20-drinfeld-kohno-higher-spin-plan.md`, bean `qou-86jb`).

Spin `j` is carried by blocks of `bl = 2j` strands. For residues `Ω_xy` on the strands
`ι = Fin m × Fin bl`, the block residue between blocks `P` and `Q` is
`B(P,Q) = Σ_{i,j} Ω_{(P,i),(Q,j)}` (`blockSum`); with `Ω_xy = ρ(s_xy) − c` this is, by `rfl`, the cluster
residue `KZHolonomy.Cluster.clus` of `QOU.Core.KZClusterResidues` (PR #17126, not yet on main). This file proves that if the strand residues
satisfy the 4T relations (`PairFourT`, the 4T hypotheses on an arbitrary index type), then the
block residues satisfy them (`blockSum_fourT`). This supplies the `FourT` hypothesis of
`General.kzOpOf_commute`; with the Arnold weights of `KZHolonomy.kzOpOf_dlog_commute` it gives a
flat KZ form for the block residues. The permutation residues are an instance on any index type
(`permResid_pairFourT`).

## Proof

Disjoint blocks give disjoint strand pairs, which commute. For distinct blocks `a, b, d` fix a
strand pair `x = (a,i)`, `y = (b,j)`. In `B(a,d) + B(b,d)` the terms through `x` or `y` pair up
as `Σ_l (Ω_{x,(d,l)} + Ω_{y,(d,l)})`, each of which commutes with `Ω_xy` by the strand 4T
relation; every other term `Ω_{(a,i'),(d,l)}` with `i' ≠ i`, or `Ω_{(b,j'),(d,l)}` with `j' ≠ j`,
is disjoint from `{x, y}`. Summing over `x, y` gives `[B(a,b), B(a,d) + B(b,d)] = 0`.

Any commutative ring `k`; no division, no analysis, no measured values.

-- Ref: [kohno1987] Kohno, Ann. Inst. Fourier 37 (1987), §2.2 (higher spin by fusion).
-/

set_option autoImplicit false

open Finset

namespace KZHolonomy.General

variable {R : Type*} [Ring R]

/-- The 4T hypotheses for residues on an arbitrary index type. -/
structure PairFourT {ι : Type*} (Ω : ι → ι → R) : Prop where
  symm : ∀ x y, Ω x y = Ω y x
  disj : ∀ x y z w, x ≠ z → x ≠ w → y ≠ z → y ≠ w → Commute (Ω x y) (Ω z w)
  tri : ∀ x y w, x ≠ y → y ≠ w → x ≠ w → Commute (Ω x y) (Ω x w + Ω y w)

/-- On `Fin n` the two forms of the 4T hypotheses agree. -/
theorem PairFourT.fourT {n : ℕ} {Ω : Fin n → Fin n → R} (h : PairFourT Ω) : FourT Ω :=
  ⟨h.symm, h.disj, h.tri⟩

variable {m bl : ℕ}

/-- The block residue `B(P,Q) = Σ_{i,j} Ω_{(P,i),(Q,j)}`. -/
def blockSum (Ω : Fin m × Fin bl → Fin m × Fin bl → R) (P Q : Fin m) : R :=
  ∑ i, ∑ j, Ω (P, i) (Q, j)

variable {Ω : Fin m × Fin bl → Fin m × Fin bl → R}

private lemma ne_of_fst {P Q : Fin m} (h : P ≠ Q) (i j : Fin bl) : ((P, i) : Fin m × Fin bl) ≠ (Q, j) :=
  fun e => h (congrArg Prod.fst e)

private lemma ne_of_snd {P : Fin m} {i i' : Fin bl} (h : i' ≠ i) :
    ((P, i) : Fin m × Fin bl) ≠ (P, i') :=
  fun e => h (congrArg Prod.snd e).symm

/-- **Block sums of 4T residues satisfy 4T.** -/
theorem blockSum_fourT (hΩ : PairFourT Ω) : FourT (blockSum Ω) where
  symm a b := by
    unfold blockSum
    rw [Finset.sum_comm]
    exact Finset.sum_congr rfl fun _ _ => Finset.sum_congr rfl fun _ _ => hΩ.symm _ _
  disj a b c d hac had hbc hbd := by
    unfold blockSum
    refine Commute.sum_left _ _ _ fun i _ => Commute.sum_left _ _ _ fun j _ =>
      Commute.sum_right _ _ _ fun i' _ => Commute.sum_right _ _ _ fun j' _ => ?_
    exact hΩ.disj _ _ _ _ (ne_of_fst hac i i') (ne_of_fst had i j') (ne_of_fst hbc j i')
      (ne_of_fst hbd j j')
  tri a b d hab hbd had := by
    unfold blockSum
    refine Commute.sum_left _ _ _ fun i _ => Commute.sum_left _ _ _ fun j _ => ?_
    -- split off the terms through `x = (a,i)` and `y = (b,j)`
    have hA : ∑ i', ∑ l, Ω (a, i') (d, l) =
        ∑ l, Ω (a, i) (d, l) + ∑ i' ∈ univ.erase i, ∑ l, Ω (a, i') (d, l) :=
      (Finset.add_sum_erase _ _ (Finset.mem_univ i)).symm
    have hB : ∑ j', ∑ l, Ω (b, j') (d, l) =
        ∑ l, Ω (b, j) (d, l) + ∑ j' ∈ univ.erase j, ∑ l, Ω (b, j') (d, l) :=
      (Finset.add_sum_erase _ _ (Finset.mem_univ j)).symm
    have e : ∀ A B C D : R, A + C + (B + D) = (A + B) + (C + D) := fun A B C D => by abel
    rw [hA, hB, e, ← Finset.sum_add_distrib]
    refine Commute.add_right (Commute.sum_right _ _ _ fun l _ => ?_)
      (Commute.add_right (Commute.sum_right _ _ _ fun i' hi' => Commute.sum_right _ _ _
        fun l _ => ?_) (Commute.sum_right _ _ _ fun j' hj' => Commute.sum_right _ _ _
        fun l _ => ?_))
    · exact hΩ.tri _ _ _ (ne_of_fst hab i j) (ne_of_fst hbd j l) (ne_of_fst had i l)
    · exact hΩ.disj _ _ _ _ (ne_of_snd (Finset.ne_of_mem_erase hi')) (ne_of_fst had i l)
        (ne_of_fst (Ne.symm hab) j i') (ne_of_fst hbd j l)
    · exact hΩ.disj _ _ _ _ (ne_of_fst hab i j') (ne_of_fst had i l)
        (ne_of_snd (Finset.ne_of_mem_erase hj')) (ne_of_fst hbd j l)

section Perm

variable {k : Type*} [CommRing k] [Algebra k R] {ι : Type*} [DecidableEq ι]

/-- The permutation residues `ρ(s_xy) − c` satisfy 4T on any index type. -/
theorem permResid_pairFourT (ρ : Equiv.Perm ι →* R) (c : k) :
    PairFourT (fun x y => ρ (Equiv.swap x y) - algebraMap k R c) where
  symm x y := by rw [Equiv.swap_comm]
  disj x y z w h1 h2 h3 h4 := by
    refine (Commute.sub_right ?_ (Algebra.commute_algebraMap_right _ _)).sub_left
      (Algebra.commute_algebraMap_left _ _)
    show ρ _ * ρ _ = ρ _ * ρ _
    rw [← map_mul, ← map_mul]
    congr 1
    ext t
    simp only [Equiv.Perm.mul_apply, Equiv.swap_apply_def]
    split_ifs <;> simp_all
  tri x y w hxy hyw hxw := by
    have e1 : ρ (Equiv.swap x y) * ρ (Equiv.swap x w) =
        ρ (Equiv.swap y w) * ρ (Equiv.swap x y) := by
      rw [← map_mul, ← map_mul]
      congr 1
      ext t
      simp only [Equiv.Perm.mul_apply, Equiv.swap_apply_def]
      split_ifs <;> simp_all
    have e2 : ρ (Equiv.swap x y) * ρ (Equiv.swap y w) =
        ρ (Equiv.swap x w) * ρ (Equiv.swap x y) := by
      rw [← map_mul, ← map_mul]
      congr 1
      ext t
      simp only [Equiv.Perm.mul_apply, Equiv.swap_apply_def]
      split_ifs <;> simp_all
    have hrhs : ρ (Equiv.swap x w) - algebraMap k R c + (ρ (Equiv.swap y w) - algebraMap k R c) =
        (ρ (Equiv.swap x w) + ρ (Equiv.swap y w)) - algebraMap k R (c + c) := by
      rw [map_add]; abel
    rw [hrhs]
    refine (Commute.sub_right ?_ (Algebra.commute_algebraMap_right _ _)).sub_left
      (Algebra.commute_algebraMap_left _ _)
    show _ * _ = _ * _
    rw [mul_add, add_mul, e1, e2, add_comm]

/-- The block residues of the permutation residues satisfy 4T. -/
theorem permBlock_fourT (ρ : Equiv.Perm (Fin m × Fin bl) →* R) (c : k) :
    FourT (blockSum (fun x y => ρ (Equiv.swap x y) - algebraMap k R c)) :=
  blockSum_fourT (permResid_pairFourT ρ c)

/-- Non-vacuity: three blocks of two strands, trivial representation, `c = 0`. -/
example : FourT (blockSum (m := 3) (bl := 2)
    (fun x y => (1 : Equiv.Perm (Fin 3 × Fin 2) →* ℤ) (Equiv.swap x y) - algebraMap ℤ ℤ 0)) :=
  permBlock_fourT 1 0

end Perm

end KZHolonomy.General
