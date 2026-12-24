import MathlibExt.KZHolonomy.BlockFourT
import MathlibExt.KZHolonomy.EquivariantResidues

/-!
# The residue of a collision of clusters commutes with the residues of the clusters

Residues `Ω_xy` on a finite set of strands `ι` satisfying the 4T relations (`PairFourT`), cut into
clusters by a map `b : ι → β`. The residue of the collision of all clusters is
`D = Σ_{x ≠ y, b x = b y} Ω_xy` (`clusterSum b Ω`).

* `commute_clusterSum_of_same`: `D` commutes with `Ω_st` when `s` and `t` lie in one cluster.
* `commute_clusterSum_blockSum`: on `Fin m × Fin bl`, `D` commutes with the block residue
  `B(P,Q) = Σ_{i,j} Ω_{(P,i),(Q,j)}` of two different blocks.
* `commute_clusterSum_perm`: `D` commutes with every permutation of strands that carries clusters
  to clusters.

Both proofs pair the terms through `s` with the terms through `t` and use the 4T relation
`[Ω_st, Ω_sy + Ω_ty] = 0`; all other terms are disjoint from `{s, t}`. Any ring; no division.

-- Ref: [kohno1987] Kohno, Ann. Inst. Fourier 37 (1987), §2.2.
-/

set_option autoImplicit false

open Finset

namespace KZHolonomy.General

variable {R : Type*} [Ring R] {ι : Type*} [Fintype ι] [DecidableEq ι] {β : Type*} [DecidableEq β]

/-- `Σ_{x ≠ y, b x = b y} Ω_xy`. -/
def clusterSum (b : ι → β) (Ω : ι → ι → R) : R :=
  ∑ x, ∑ y, if b x = b y ∧ x ≠ y then Ω x y else 0

omit [DecidableEq β] in
/-- An element that commutes with `g s + g t` and with every other `g x` commutes with `Σ g`. -/
theorem commute_sum_pair {c : R} {g : ι → R} {s t : ι} (hst : s ≠ t) (h : Commute c (g s + g t))
    (h' : ∀ x, x ≠ s → x ≠ t → Commute c (g x)) : Commute c (∑ x, g x) := by
  rw [← Finset.add_sum_erase _ _ (mem_univ s),
    ← Finset.add_sum_erase _ _ (mem_erase.2 ⟨hst.symm, mem_univ t⟩), ← add_assoc]
  refine h.add_right (Commute.sum_right _ _ _ fun x hx => ?_)
  simp only [mem_erase, mem_univ, and_true] at hx
  exact h' x hx.2 hx.1

variable {b : ι → β} {Ω : ι → ι → R}

/-- The residue inside a cluster commutes with `D`. -/
theorem commute_clusterSum_of_same (hΩ : PairFourT Ω) {s t : ι} (hb : b s = b t) (hst : s ≠ t) :
    Commute (Ω s t) (clusterSum b Ω) := by
  refine commute_sum_pair hst ?_ fun x hs ht => commute_sum_pair hst ?_ fun y hs' ht' => ?_
  · rw [← Finset.sum_add_distrib]
    refine Commute.sum_right _ _ _ fun y _ => ?_
    by_cases hys : y = s
    · subst hys; simp [hb, hst.symm, hΩ.symm t y]
    by_cases hyt : y = t
    · subst hyt; simp [hb, hst]
    rw [hb]
    by_cases hy : b t = b y
    · simp only [hy, true_and, ne_eq, Ne.symm hys, Ne.symm hyt, not_false_eq_true, if_true]
      exact hΩ.tri _ _ _ hst (Ne.symm hyt) (Ne.symm hys)
    · simp [hy]
  · rw [hb]
    by_cases hx : b x = b t
    · simp only [hx, true_and, ne_eq, hs, ht, not_false_eq_true, if_true]
      rw [hΩ.symm x s, hΩ.symm x t]
      exact hΩ.tri _ _ _ hst (Ne.symm ht) (Ne.symm hs)
    · simp [hx]
  · split_ifs
    · exact hΩ.disj _ _ _ _ (Ne.symm hs) (Ne.symm hs') (Ne.symm ht) (Ne.symm ht')
    · exact Commute.zero_right _

omit [Fintype ι] [DecidableEq ι] [DecidableEq β] in
/-- The 4T relations pull back along an injection of strands. -/
theorem PairFourT.comp {ι' : Type*} (hΩ : PairFourT Ω) {f : ι' → ι} (hf : Function.Injective f) :
    PairFourT fun x y => Ω (f x) (f y) where
  symm _ _ := hΩ.symm _ _
  disj _ _ _ _ h1 h2 h3 h4 := hΩ.disj _ _ _ _ (hf.ne h1) (hf.ne h2) (hf.ne h3) (hf.ne h4)
  tri _ _ _ h1 h2 h3 := hΩ.tri _ _ _ (hf.ne h1) (hf.ne h2) (hf.ne h3)

/-- A permutation that carries clusters to clusters commutes with `D`. -/
theorem commute_clusterSum_perm {P : Equiv.Perm ι →* R} (hP : Equivariant P Ω) {π : Equiv.Perm ι}
    (hπ : ∀ x y, b (π x) = b (π y) ↔ b x = b y) : Commute (P π) (clusterSum b Ω) := by
  show P π * clusterSum b Ω = clusterSum b Ω * P π
  unfold clusterSum
  conv_rhs => rw [← Equiv.sum_comp π]
  simp only [Finset.mul_sum, Finset.sum_mul]
  refine Finset.sum_congr rfl fun x _ => ?_
  conv_rhs => rw [← Equiv.sum_comp π]
  refine Finset.sum_congr rfl fun y _ => ?_
  simp only [hπ, ne_eq, π.injective.eq_iff]
  split_ifs
  · exact hP.comm π x y
  · simp

variable {m bl : ℕ} {Ω : Fin m × Fin bl → Fin m × Fin bl → R}

/-- The residue between two different blocks commutes with `D`. -/
theorem commute_clusterSum_blockSum (hΩ : PairFourT Ω) {P Q : Fin m} (hPQ : P ≠ Q) :
    Commute (clusterSum Prod.fst Ω) (blockSum Ω P Q) := by
  have key : ∀ (P Q : Fin m), P ≠ Q → ∀ (s t : Fin bl), s ≠ t → ∀ j,
      Commute (Ω (P, s) (P, t)) (∑ i, Ω (P, i) (Q, j)) := fun P Q hPQ s t hst j => by
    refine commute_sum_pair hst ?_ fun i hi hi' => ?_
    · exact hΩ.tri _ _ _ (by simp [hst]) (by simp [hPQ]) (by simp [hPQ])
    · exact hΩ.disj _ _ _ _ (by simp [Ne.symm hi]) (by simp [hPQ]) (by simp [Ne.symm hi'])
        (by simp [hPQ])
  refine Commute.sum_left _ _ _ fun x _ => Commute.sum_left _ _ _ fun y _ => ?_
  obtain ⟨R₁, s⟩ := x
  obtain ⟨R₂, t⟩ := y
  split_ifs with h
  · obtain ⟨h1, h2⟩ := h
    obtain rfl : R₁ = R₂ := h1
    have hst : s ≠ t := fun e => h2 (by rw [e])
    unfold blockSum
    by_cases hP : R₁ = P
    · subst hP
      rw [Finset.sum_comm]
      exact Commute.sum_right _ _ _ fun j _ => key _ _ hPQ s t hst j
    by_cases hQ : R₁ = Q
    · subst hQ
      refine Commute.sum_right _ _ _ fun i _ => ?_
      simp only [hΩ.symm (P, i)]
      exact key _ _ (Ne.symm hPQ) s t hst i
    · exact Commute.sum_right _ _ _ fun i _ => Commute.sum_right _ _ _ fun j _ =>
        hΩ.disj _ _ _ _ (by simp [hP]) (by simp [hQ]) (by simp [hP]) (by simp [hQ])
  · exact Commute.zero_left _

end KZHolonomy.General
