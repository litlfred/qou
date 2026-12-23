import Mathlib.GroupTheory.Perm.Basic
import Mathlib.Logic.Equiv.Fin.Basic
import Mathlib.Algebra.BigOperators.GroupWithZero.Finset
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Data.Fin.VecNotation
import Mathlib.Data.Fintype.Perm
import Mathlib.Data.Fintype.Sum
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring
import MathlibExt.Cluster.SeedMutation

/-!
# The spider move and the dimer partition function (Goncharov–Kenyon, Theorem 4.7)

A spider move replaces a quadrilateral face of a bipartite graph `Γ` on a surface by another one.
The four external vertices of the face stay, and the two inner vertices and the edge weights
change. `K : Fin 2 → Fin 4 → R` lists the six edge weights of the inside, before (`before`) and
after (`after`) the move, and `L` the edge weights of the rest of the graph, which is arbitrary.

* `modified_partition_eq`: if the face weights change by (39), the modified partition function
  `P_Γ / M_α` is the same before and after the move, for every outside graph;
* `faceMutation_of_modified_partition_eq`: (39) is the only change of the face weights with this
  property;
* `exists_after`: such edge weights exist when `1 + W` is a unit;
* `faceMutation_of_isMutX`: (39) is the cluster Poisson mutation (40) at the central face
  (Lemma 4.8).

The weights are units of a commutative ring `R`. For the group ring of `H₁(S, ℤ)` the theorem holds
in each homology class. The four external vertices are distinct black vertices.

## Method

The partition function depends on the inside only through the weights `pairWeight K i j` of the
matchings that use the external vertices `i` and `j` (`partition_eq_mul`). These six numbers are a
point in projective 5-space, (43) and (44), and (39) says that the two points are equal
(`faceMutation_iff`).

## References

* A. B. Goncharov, R. Kenyon, *Dimers and cluster integrable systems*, Ann. Sci. Éc. Norm.
  Supér. 46 (2013), Theorem 4.7, Lemma 4.8, (39)–(44). [goncharov-kenyon2013]
-/

namespace MathlibExt.Cluster.SpiderMove

open Finset

variable {R : Type*} [CommRing R]

/-! ## Partition functions -/

section Dimer

variable {O B : Type*} [Fintype O] [DecidableEq O] [Fintype B] [DecidableEq B]

/-- The dimer partition function of a bipartite graph with white vertices `Fin 2 ⊕ O` and black
vertices `B`: the sum over perfect matchings of the product of the edge weights. The two white
vertices `Fin 2` have edge weights `K`, the others have edge weights `L`; an absent edge has weight
`0`, and parallel edges have their weights added. -/
def partition (K : Fin 2 → B → R) (L : O → B → R) : R :=
  ∑ σ : Fin 2 ⊕ O ≃ B, (K 0 (σ (.inl 0)) * K 1 (σ (.inl 1))) * ∏ o, L o (σ (.inr o))

/-- The weight of the perfect matchings of the inside graph that use the black vertices `i, j`. -/
def pairWeight (K : Fin 2 → B → R) (i j : B) : R := K 0 i * K 1 j + K 0 j * K 1 i

omit [Fintype B] [DecidableEq B] in
theorem pairWeight_comm (K : Fin 2 → B → R) (i j : B) : pairWeight K i j = pairWeight K j i := by
  unfold pairWeight; ring

/-- Two insides whose pair weights are proportional have proportional partition functions, for
every outside graph. -/
theorem partition_eq_mul {K K' : Fin 2 → B → R} {c : R}
    (h : ∀ i j, i ≠ j → pairWeight K i j = c * pairWeight K' i j) (L : O → B → R) :
    partition K L = c * partition K' L := by
  rw [← sub_eq_zero, partition, partition, mul_sum, ← sum_sub_distrib]
  let s : (Fin 2 ⊕ O) ≃ (Fin 2 ⊕ O) := Equiv.swap (.inl 0) (.inl 1)
  have h0 : ∀ σ : Fin 2 ⊕ O ≃ B, (s.trans σ) (.inl 0) = σ (.inl 1) := fun σ => by simp [s]
  have h1 : ∀ σ : Fin 2 ⊕ O ≃ B, (s.trans σ) (.inl 1) = σ (.inl 0) := fun σ => by simp [s]
  have hr : ∀ (σ : Fin 2 ⊕ O ≃ B) o, (s.trans σ) (.inr o) = σ (.inr o) := fun σ o => by
    simp [s, Equiv.swap_apply_of_ne_of_ne]
  refine sum_involution (fun σ _ => s.trans σ) (fun σ _ => ?_) (fun σ _ _ he => ?_)
    (fun _ _ => mem_univ _) (fun σ _ => ?_)
  · have hne : σ (.inl 0) ≠ σ (.inl 1) := fun e => by simpa using σ.injective e
    have := h _ _ hne
    simp only [h0, h1, hr]
    unfold pairWeight at this
    linear_combination (∏ o, L o (σ (.inr o))) * this
  · have e := congrArg (fun τ : Fin 2 ⊕ O ≃ B => τ (.inl 0)) he
    simp only [h0] at e
    simpa using σ.injective e
  · ext x
    simp [s, Equiv.trans_apply]

/-- The outside graph that joins each outside white vertex to one black vertex picks out one pair
weight. -/
theorem partition_single (K : Fin 2 → B → R) (τ : Fin 2 ⊕ O ≃ B) :
    partition K (fun o b => if b = τ (.inr o) then 1 else 0)
      = pairWeight K (τ (.inl 0)) (τ (.inl 1)) := by
  let s : (Fin 2 ⊕ O) ≃ (Fin 2 ⊕ O) := Equiv.swap (.inl 0) (.inl 1)
  have hs : ∀ o : O, s (.inr o) = .inr o := fun o => by simp [s, Equiv.swap_apply_of_ne_of_ne]
  have hne : τ ≠ s.trans τ := fun h => by
    have := congrArg (fun σ : Fin 2 ⊕ O ≃ B => σ (.inl 0)) h
    simp only [Equiv.trans_apply] at this
    simpa [s] using τ.injective this
  rw [partition, ← sum_subset (subset_univ {τ, s.trans τ}), sum_pair hne]
  · simp [pairWeight, s, Equiv.swap_apply_of_ne_of_ne]
  · intro σ _ hσ
    rw [mem_insert, mem_singleton, not_or] at hσ
    suffices h : ∃ o, σ (.inr o) ≠ τ (.inr o) by
      obtain ⟨o, ho⟩ := h
      rw [prod_eq_zero (mem_univ o) (by rw [if_neg ho]), mul_zero]
    by_contra hall
    push_neg at hall
    -- a matching that agrees with `τ` outside is `τ` or its swap
    have hin : ∀ i : Fin 2, ∃ j : Fin 2, σ (.inl i) = τ (.inl j) := by
      intro i
      obtain ⟨x, hx⟩ := τ.surjective (σ (.inl i))
      rcases x with j | o
      · exact ⟨j, hx.symm⟩
      · rw [← hall o] at hx; simpa using σ.injective hx
    obtain ⟨i, hi⟩ := hin 0
    obtain ⟨j, hj⟩ := hin 1
    have hij : i ≠ j := fun h => by
      rw [h, ← hj] at hi; simpa using σ.injective hi
    fin_cases i <;> fin_cases j
    · exact hij rfl
    · refine hσ.1 (Equiv.ext fun x => ?_)
      rcases x with x | o
      · fin_cases x
        exacts [hi, hj]
      · exact hall o
    · refine hσ.2 (Equiv.ext fun x => ?_)
      rcases x with x | o
      · fin_cases x
        · simpa [s] using hi
        · simpa [s] using hj
      · rw [Equiv.trans_apply, hs]; exact hall o
    · exact hij rfl

end Dimer

/-! ## The two inside graphs -/

/-- Edge weights of the inside graph before the move: the white vertices `u`, `v` are joined to the
external black vertices by `u-1: a`, `u-2: c`, `u-4: b` and `v-2: e`, `v-3: f`, `v-4: d`. The other
black vertices are not joined to `u`, `v`. (Figure 22, left; `ι` places the external vertices.) -/
def before (a b c d e f : R) : Fin 2 → Fin 4 → R :=
  ![![a, c, 0, b], ![0, e, f, d]]

/-- Edge weights after the move: `u'-1: B`, `u'-2: E`, `u'-3: C` and `v'-1: A`, `v'-3: D`,
`v'-4: F`. (Figure 22, right.) -/
def after (A B C D E F : R) : Fin 2 → Fin 4 → R :=
  ![![B, E, C, 0], ![A, 0, D, F]]

/-- The six coordinates (43). -/
theorem pairWeight_before (a b c d e f : R) :
    pairWeight (before a b c d e f) 0 1 = a * e ∧ pairWeight (before a b c d e f) 0 2 = a * f ∧
    pairWeight (before a b c d e f) 0 3 = a * d ∧ pairWeight (before a b c d e f) 1 2 = c * f ∧
    pairWeight (before a b c d e f) 1 3 = b * e + d * c ∧
    pairWeight (before a b c d e f) 2 3 = b * f := by
  simp [pairWeight, before]; ring

/-- The six coordinates (44). -/
theorem pairWeight_after (A B C D E F : R) :
    pairWeight (after A B C D E F) 0 1 = A * E ∧
    pairWeight (after A B C D E F) 0 2 = A * C + B * D ∧
    pairWeight (after A B C D E F) 0 3 = B * F ∧ pairWeight (after A B C D E F) 1 2 = D * E ∧
    pairWeight (after A B C D E F) 1 3 = E * F ∧ pairWeight (after A B C D E F) 2 3 = C * F := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [pairWeight, after] <;> ring

/-- Proportionality of the two points of projective 5-space, equation (42). -/
def Proportional (a b c d e f A B C D E F : R) (k : R) : Prop :=
  b * f = k * (C * F) ∧ b * e + d * c = k * (E * F) ∧ c * f = k * (D * E) ∧
    a * d = k * (B * F) ∧ a * f = k * (A * C + B * D) ∧ a * e = k * (A * E)

theorem proportional_iff (a b c d e f A B C D E F k : R) :
    Proportional a b c d e f A B C D E F k ↔ ∀ i j, i ≠ j →
      pairWeight (before a b c d e f) i j = k * pairWeight (after A B C D E F) i j := by
  obtain ⟨p1, p2, p3, p4, p5, p6⟩ := pairWeight_before a b c d e f
  obtain ⟨q1, q2, q3, q4, q5, q6⟩ := pairWeight_after A B C D E F
  constructor
  · rintro ⟨h1, h2, h3, h4, h5, h6⟩
    have key : ∀ i j : Fin 4, i < j →
        pairWeight (before a b c d e f) i j = k * pairWeight (after A B C D E F) i j := by
      intro i j hij
      fin_cases i <;> fin_cases j <;> first | exact absurd hij (by decide) | skip
      · exact p1.trans (h6.trans (by rw [← q1]; rfl))
      · exact p2.trans (h5.trans (by rw [← q2]; rfl))
      · exact p3.trans (h4.trans (by rw [← q3]; rfl))
      · exact p4.trans (h3.trans (by rw [← q4]; rfl))
      · exact p5.trans (h2.trans (by rw [← q5]; rfl))
      · exact p6.trans (h1.trans (by rw [← q6]; rfl))
    intro i j hij
    rcases lt_or_gt_of_ne hij with h | h
    · exact key i j h
    · rw [pairWeight_comm, pairWeight_comm (after A B C D E F)]; exact key j i h
  · intro h
    refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
    · rw [← p6, ← q6]; exact h _ _ (by decide)
    · rw [← p5, ← q5]; exact h _ _ (by decide)
    · rw [← p4, ← q4]; exact h _ _ (by decide)
    · rw [← p3, ← q3]; exact h _ _ (by decide)
    · rw [← p2, ← q2]; exact h _ _ (by decide)
    · rw [← p1, ← q1]; exact h _ _ (by decide)

/-! ## Face weights -/

/-- The transformation (39) of the face weights, with the denominators cleared: `W W' = 1`,
`Wᵢ' = Wᵢ (1 + W)` for `i = 1, 3` and `Wⱼ' (1 + W⁻¹) = Wⱼ` for `j = 2, 4`. -/
structure FaceMutation (W W₁ W₂ W₃ W₄ W' W₁' W₂' W₃' W₄' : Rˣ) : Prop where
  centre : W * W' = 1
  one : (W₁' : R) = W₁ * (1 + W)
  two : (W₂' : R) * (1 + (W⁻¹ : Rˣ)) = W₂
  three : (W₃' : R) = W₃ * (1 + W)
  four : (W₄' : R) * (1 + (W⁻¹ : Rˣ)) = W₄

/-- (39) preserves the product of the face weights. -/
theorem FaceMutation.prod_eq {W W₁ W₂ W₃ W₄ W' W₁' W₂' W₃' W₄' : Rˣ}
    (h : FaceMutation W W₁ W₂ W₃ W₄ W' W₁' W₂' W₃' W₄') :
    W' * W₁' * W₂' * W₃' * W₄' = W * W₁ * W₂ * W₃ * W₄ := by
  have hw : (W : R) * ((W⁻¹ : Rˣ) : R) = 1 := W.mul_inv
  have hw' : (W : R) * W' = 1 := by rw [← Units.val_mul, h.centre, Units.val_one]
  have e : (W : R) * (1 + ((W⁻¹ : Rˣ) : R)) = 1 + W := by linear_combination hw
  ext
  push_cast
  apply W.isUnit.mul_left_cancel
  rw [← h.two, ← h.four, h.one, h.three, ← e]
  linear_combination ((W : R) ^ 2 * (1 + ((W⁻¹ : Rˣ) : R)) ^ 2 * W₁ * W₃ * W₂' * W₄') * hw'

/-- The face weights before the move in terms of the edge weights, and the factors `s₁, …, s₄` of
the outside graph, are related by (39) to those after the move exactly when the two points (43) and
(44) of projective 5-space are the same. -/
theorem faceMutation_iff (a b c d e f A B C D E F s₁ s₂ s₃ s₄ : Rˣ) :
    FaceMutation (d * c * (b * e)⁻¹) (b * a⁻¹ * s₁) (a * c⁻¹ * s₂) (e * f⁻¹ * s₃) (f * d⁻¹ * s₄)
        (A * C * (B * D)⁻¹) (F * A⁻¹ * s₁) (B * E⁻¹ * s₂) (E * C⁻¹ * s₃) (D * F⁻¹ * s₄) ↔
      ∃ k : Rˣ, Proportional (a : R) b c d e f A B C D E F k := by
  -- every relation is cleared of inverses with the help of `clr`
  have clr : ∀ {x y : R} (u : Rˣ), (u : R) * x = u * y ↔ x = y := fun u => u.isUnit.mul_right_inj
  have iv : ∀ u : Rˣ, (u : R) * ((u⁻¹ : Rˣ) : R) = 1 := fun u => u.mul_inv
  have h0 : d * c * (b * e)⁻¹ * (A * C * (B * D)⁻¹) = 1 ↔
      (d : R) * c * (A * C) = b * e * (B * D) := by
    rw [show d * c * (b * e)⁻¹ * (A * C * (B * D)⁻¹) = d * c * (A * C) * (b * e * (B * D))⁻¹ by
      rw [mul_inv (b * e)]; exact mul_mul_mul_comm _ _ _ _, mul_inv_eq_one, Units.ext_iff]
    push_cast; rfl
  have h1 : ((F * A⁻¹ * s₁ : Rˣ) : R) = ((b * a⁻¹ * s₁ : Rˣ) : R) * (1 + (d * c * (b * e)⁻¹ : Rˣ))
      ↔ (F : R) * a * e = A * (b * e + d * c) := by
    rw [← clr (A * a * e)]
    push_cast [mul_inv]
    rw [show (A : R) * a * e * (F * (A⁻¹ : Rˣ) * s₁) = s₁ * (F * a * e) by
        linear_combination (a * e * F * s₁ : R) * iv A,
      show (A : R) * a * e * (b * (a⁻¹ : Rˣ) * s₁ * (1 + d * c * ((b⁻¹ : Rˣ) * (e⁻¹ : Rˣ))))
          = s₁ * (A * (b * e + d * c)) by
        linear_combination (A * b * s₁ * e * (1 + d * c * ((b⁻¹ : Rˣ) * (e⁻¹ : Rˣ))) : R) * iv a
          + (A * s₁ * d * c * e * (e⁻¹ : Rˣ) : R) * iv b + (A * s₁ * d * c : R) * iv e]
    exact clr s₁
  have h3 : ((E * C⁻¹ * s₃ : Rˣ) : R) = ((e * f⁻¹ * s₃ : Rˣ) : R) * (1 + (d * c * (b * e)⁻¹ : Rˣ))
      ↔ (E : R) * f * b = C * (b * e + d * c) := by
    rw [← clr (C * f * b)]
    push_cast [mul_inv]
    rw [show (C : R) * f * b * (E * (C⁻¹ : Rˣ) * s₃) = s₃ * (E * f * b) by
        linear_combination (f * b * E * s₃ : R) * iv C,
      show (C : R) * f * b * (e * (f⁻¹ : Rˣ) * s₃ * (1 + d * c * ((b⁻¹ : Rˣ) * (e⁻¹ : Rˣ))))
          = s₃ * (C * (b * e + d * c)) by
        linear_combination (C * b * s₃ * e * (1 + d * c * ((b⁻¹ : Rˣ) * (e⁻¹ : Rˣ))) : R) * iv f
          + (C * s₃ * d * c * e * (e⁻¹ : Rˣ) : R) * iv b + (C * s₃ * d * c : R) * iv e]
    exact clr s₃
  have h2 : ((B * E⁻¹ * s₂ : Rˣ) : R) * (1 + ((d * c * (b * e)⁻¹)⁻¹ : Rˣ)) = (a * c⁻¹ * s₂ : Rˣ)
      ↔ (B : R) * (b * e + d * c) = a * d * E := by
    rw [← clr (E * d * c)]
    push_cast [mul_inv, inv_inv]
    rw [show (E : R) * d * c * (B * (E⁻¹ : Rˣ) * s₂ * (1 + (d⁻¹ : Rˣ) * (c⁻¹ : Rˣ) * (b * e)))
          = s₂ * (B * (b * e + d * c)) by
        linear_combination (d * c * B * s₂ * (1 + (d⁻¹ : Rˣ) * (c⁻¹ : Rˣ) * (b * e)) : R) * iv E
          + (B * s₂ * b * e * c * (c⁻¹ : Rˣ) : R) * iv d + (B * s₂ * b * e : R) * iv c,
      show (E : R) * d * c * (a * (c⁻¹ : Rˣ) * s₂) = s₂ * (a * d * E) by
        linear_combination (E * d * a * s₂ : R) * iv c]
    exact clr s₂
  have h4 : ((D * F⁻¹ * s₄ : Rˣ) : R) * (1 + ((d * c * (b * e)⁻¹)⁻¹ : Rˣ)) = (f * d⁻¹ * s₄ : Rˣ)
      ↔ (D : R) * (b * e + d * c) = f * c * F := by
    rw [← clr (F * d * c)]
    push_cast [mul_inv, inv_inv]
    rw [show (F : R) * d * c * (D * (F⁻¹ : Rˣ) * s₄ * (1 + (d⁻¹ : Rˣ) * (c⁻¹ : Rˣ) * (b * e)))
          = s₄ * (D * (b * e + d * c)) by
        linear_combination (d * c * D * s₄ * (1 + (d⁻¹ : Rˣ) * (c⁻¹ : Rˣ) * (b * e)) : R) * iv F
          + (D * s₄ * b * e * c * (c⁻¹ : Rˣ) : R) * iv d + (D * s₄ * b * e : R) * iv c,
      show (F : R) * d * c * (f * (d⁻¹ : Rˣ) * s₄) = s₄ * (f * c * F) by
        linear_combination (F * c * f * s₄ : R) * iv d]
    exact clr s₄
  constructor
  · rintro ⟨m0, m1, m2, m3, m4⟩
    rw [h0] at m0; rw [h1] at m1; rw [h2] at m2; rw [h3] at m3; rw [h4] at m4
    refine ⟨a * e * (A * E)⁻¹, ?_⟩
    have hk : ((a * e * (A * E)⁻¹ : Rˣ) : R) * (A * E) = a * e := by
      rw [← Units.val_mul, ← Units.val_mul, inv_mul_cancel_right, Units.val_mul]
    generalize ((a * e * (A * E)⁻¹ : Rˣ) : R) = k at hk
    have hA := A.isUnit
    have hs : IsUnit ((b : R) * e + d * c) := by
      have : IsUnit ((A : R) * (b * e + d * c)) := by
        rw [← m1]; exact (F * a * e).isUnit
      exact isUnit_of_mul_isUnit_right this
    refine ⟨?_, ?_, ?_, ?_, ?_, hk.symm⟩
    · -- `b f = k C F`
      apply (A * E).isUnit.mul_left_cancel
      push_cast
      apply hs.mul_left_cancel
      linear_combination (A * (b * e + d * c) : R) * m3 - (C * (b * e + d * c) : R) * m1
        - (C * F * (b * e + d * c) : R) * hk
    · apply (A * E).isUnit.mul_left_cancel
      push_cast
      linear_combination -(E : R) * m1 - (E * F : R) * hk
    · apply (A * E).isUnit.mul_left_cancel
      push_cast
      apply hs.mul_left_cancel
      linear_combination -(E * c * f : R) * m1 - (a * e * E : R) * m4
        - (D * E * (b * e + d * c) : R) * hk
    · apply (A * E).isUnit.mul_left_cancel
      push_cast
      apply hs.mul_left_cancel
      linear_combination -(E * a * d : R) * m1 - (a * e * F : R) * m2
        - (B * F * (b * e + d * c) : R) * hk
    · apply (A * E).isUnit.mul_left_cancel
      push_cast
      apply (b * e).isUnit.mul_left_cancel
      push_cast
      linear_combination (a * e * A : R) * m3 + (a * e : R) * m0
        - (b * e * (A * C + B * D) : R) * hk
    
  · rintro ⟨k, r1, r2, r3, r4, r5, r6⟩
    refine ⟨h0.mpr ?_, h1.mpr ?_, h2.mpr ?_, h3.mpr ?_, h4.mpr ?_⟩
    · apply (k * k * E * F).isUnit.mul_left_cancel
      push_cast
      linear_combination -(d * c : R) * (k * A * E * r1 + b * f * r6)
        + (b * e : R) * (k * B * F * r3 + c * f * r4)
    · apply (k * E).isUnit.mul_left_cancel
      push_cast
      linear_combination -(a * e : R) * r2 + (b * e + d * c : R) * r6
    · apply (k * F).isUnit.mul_left_cancel
      push_cast
      linear_combination -(b * e + d * c : R) * r4 + (a * d : R) * r2
    · apply (k * F).isUnit.mul_left_cancel
      push_cast
      linear_combination -(f * b : R) * r2 + (b * e + d * c : R) * r1
    · apply (k * E).isUnit.mul_left_cancel
      push_cast
      linear_combination -(b * e + d * c : R) * r3 + (f * c : R) * r2

/-! ## The modified partition function and the theorem -/

/-- Extension of the inside weights to all black vertices, `ι` being the position of the four
external vertices. -/
noncomputable def extend {B' : Type*} (ι : Fin 4 → B') (K : Fin 2 → Fin 4 → R) :
    Fin 2 → B' → R := fun i => Function.extend ι (K i) 0

theorem pairWeight_extend {B' : Type*} {ι : Fin 4 → B'} (hι : Function.Injective ι)
    {K K' : Fin 2 → Fin 4 → R} {k : R}
    (h : ∀ i j, i ≠ j → pairWeight K i j = k * pairWeight K' i j) (x y : B') (hxy : x ≠ y) :
    pairWeight (extend ι K) x y = k * pairWeight (extend ι K') x y := by
  by_cases hx : ∃ i, ι i = x
  · by_cases hy : ∃ j, ι j = y
    · obtain ⟨i, rfl⟩ := hx
      obtain ⟨j, rfl⟩ := hy
      simpa [pairWeight, extend, hι.extend_apply] using h i j fun e => hxy (by rw [e])
    · simp [pairWeight, extend, Function.extend_apply' _ _ _ hy]
  · simp [pairWeight, extend, Function.extend_apply' _ _ _ hx]

/-- The monomial `M_α` of the inside graph, in the form used by the source:
`(p₁₄)^q₁ (p₁₂)^q₂ (p₂₃)^q₃ (p₃₄)^q₄` with `q₁ + q₂ + q₃ + q₄ = 1`. The powers with real exponents
are described by four endomorphisms `χᵢ : x ↦ x^qᵢ` of the group in which the weights lie. -/
def monomial (χ : Fin 4 → Rˣ →* Rˣ) (p₁₄ p₁₂ p₂₃ p₃₄ : Rˣ) : Rˣ :=
  χ 0 p₁₄ * χ 1 p₁₂ * χ 2 p₂₃ * χ 3 p₃₄

theorem monomial_smul {χ : Fin 4 → Rˣ →* Rˣ} (hχ : ∀ x, χ 0 x * χ 1 x * χ 2 x * χ 3 x = x)
    (k x y z w : Rˣ) :
    monomial χ (k * x) (k * y) (k * z) (k * w) = k * monomial χ x y z w := by
  unfold monomial
  simp only [map_mul]
  conv_rhs => rw [← hχ k]
  simp only [mul_comm, mul_left_comm]

/-- **Goncharov–Kenyon, Theorem 4.7: the modified partition function is preserved.** If the face
weights change by (39), then `P_Γ / M_α = P_Γ' / M'_α` for every outside graph (with white vertices
`O`, black vertices `B'` and any edge weights `L`) and every position `ι` of the four external
vertices. The factor of `M_α` from the outside graph is the same on both sides and is left out.
`R` may be the group ring of `H₁(S, ℤ)`, so the identity holds in each homology class.
Ref: [goncharov-kenyon2013] Theorem 4.7, eq. (39), (41). Cited result:
arxiv-1107.5588v2#theorem:4.7 -/
theorem modified_partition_eq {O B' : Type*} [Fintype O] [DecidableEq O] [Fintype B']
    [DecidableEq B'] {ι : Fin 4 → B'} (hι : Function.Injective ι) (L : O → B' → R)
    {χ : Fin 4 → Rˣ →* Rˣ} (hχ : ∀ x, χ 0 x * χ 1 x * χ 2 x * χ 3 x = x)
    {a b c d e f A B C D E F s₁ s₂ s₃ s₄ : Rˣ}
    (h : FaceMutation (d * c * (b * e)⁻¹) (b * a⁻¹ * s₁) (a * c⁻¹ * s₂) (e * f⁻¹ * s₃)
      (f * d⁻¹ * s₄) (A * C * (B * D)⁻¹) (F * A⁻¹ * s₁) (B * E⁻¹ * s₂) (E * C⁻¹ * s₃)
      (D * F⁻¹ * s₄)) :
    partition (extend ι (before (a : R) b c d e f)) L
        * ((monomial χ (c * f) (b * f) (a * d) (a * e))⁻¹ : Rˣ)
      = partition (extend ι (after (A : R) B C D E F)) L
        * ((monomial χ (D * E) (C * F) (B * F) (A * E))⁻¹ : Rˣ) := by
  obtain ⟨k, hk⟩ := (faceMutation_iff a b c d e f A B C D E F s₁ s₂ s₃ s₄).mp h
  have hp := partition_eq_mul (pairWeight_extend hι ((proportional_iff _ _ _ _ _ _ _ _ _ _ _ _ _).mp
    hk)) L
  obtain ⟨r1, -, r3, r4, -, r6⟩ := hk
  have hm : monomial χ (c * f) (b * f) (a * d) (a * e)
      = k * monomial χ (D * E) (C * F) (B * F) (A * E) := by
    rw [← monomial_smul hχ]
    congr 1 <;> · ext; push_cast; assumption
  rw [hp, hm, mul_inv, Units.val_mul]
  linear_combination (partition (extend ι (after (A : R) B C D E F)) L
    * ((monomial χ (D * E) (C * F) (B * F) (A * E))⁻¹ : Rˣ)) * k.mul_inv

/-- **Goncharov–Kenyon, Theorem 4.7: uniqueness.** If the modified partition functions agree for
the outside graphs with two white vertices, the face weights change by (39).
Ref: [goncharov-kenyon2013] Theorem 4.7. Cited result: arxiv-1107.5588v2#theorem:4.7 -/
theorem faceMutation_of_modified_partition_eq {χ : Fin 4 → Rˣ →* Rˣ}
    {a b c d e f A B C D E F : Rˣ}
    (h : ∀ L : Fin 2 → Fin 4 → R, partition (before (a : R) b c d e f) L
        * ((monomial χ (c * f) (b * f) (a * d) (a * e))⁻¹ : Rˣ)
      = partition (after (A : R) B C D E F) L
        * ((monomial χ (D * E) (C * F) (B * F) (A * E))⁻¹ : Rˣ)) (s₁ s₂ s₃ s₄ : Rˣ) :
    FaceMutation (d * c * (b * e)⁻¹) (b * a⁻¹ * s₁) (a * c⁻¹ * s₂) (e * f⁻¹ * s₃) (f * d⁻¹ * s₄)
      (A * C * (B * D)⁻¹) (F * A⁻¹ * s₁) (B * E⁻¹ * s₂) (E * C⁻¹ * s₃) (D * F⁻¹ * s₄) := by
  rw [faceMutation_iff]
  generalize monomial χ (c * f) (b * f) (a * d) (a * e) = m at h
  generalize monomial χ (D * E) (C * F) (B * F) (A * E) = m' at h
  refine ⟨m * m'⁻¹, (proportional_iff _ _ _ _ _ _ _ _ _ _ _ _ _).mpr fun i j hij => ?_⟩
  -- a perfect matching whose inside part uses `i` and `j`
  have : ∃ τ : Fin 2 ⊕ Fin 2 ≃ Fin 4, τ (.inl 0) = i ∧ τ (.inl 1) = j := by
    let τ₀ : Fin 2 ⊕ Fin 2 ≃ Fin 4 := finSumFinEquiv
    let σ := Equiv.swap (τ₀ (.inl 0)) i
    refine ⟨(τ₀.trans σ).trans (Equiv.swap (σ (τ₀ (.inl 1))) j), ?_, ?_⟩
    · have h1 : σ (τ₀ (.inl 0)) = i := Equiv.swap_apply_left _ _
      have h2 : i ≠ σ (τ₀ (.inl 1)) := fun e => by
        rw [← h1] at e; simpa using τ₀.injective (σ.injective e)
      rw [Equiv.trans_apply, Equiv.trans_apply, h1, Equiv.swap_apply_of_ne_of_ne h2 hij]
    · exact Equiv.swap_apply_left _ _
  obtain ⟨τ, rfl, rfl⟩ := this
  have := h fun o b => if b = τ (.inr o) then 1 else 0
  rw [partition_single, partition_single] at this
  have e : pairWeight (before (a : R) b c d e f) (τ (.inl 0)) (τ (.inl 1)) * (m⁻¹ : Rˣ) * m
      = pairWeight (after (A : R) B C D E F) (τ (.inl 0)) (τ (.inl 1)) * (m'⁻¹ : Rˣ) * m := by
    rw [this]
  rw [Units.inv_mul_cancel_right] at e
  rw [e]; push_cast; ring

/-- The move exists: whenever `b e + d c` is a unit (that is, `1 + W` is), there are edge weights
after the move for which the face weights change by (39). -/
theorem exists_after (a b c d e f : Rˣ) (hs : IsUnit ((b : R) * e + d * c)) (s₁ s₂ s₃ s₄ : Rˣ) :
    ∃ A B C D E F : Rˣ, FaceMutation (d * c * (b * e)⁻¹) (b * a⁻¹ * s₁) (a * c⁻¹ * s₂)
      (e * f⁻¹ * s₃) (f * d⁻¹ * s₄) (A * C * (B * D)⁻¹) (F * A⁻¹ * s₁) (B * E⁻¹ * s₂)
      (E * C⁻¹ * s₃) (D * F⁻¹ * s₄) := by
  obtain ⟨s, hs⟩ := hs
  refine ⟨a * e * s⁻¹, a * d, b * f, c * f * s⁻¹, s, 1,
    (faceMutation_iff _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _).mpr ⟨1, ?_⟩⟩
  have hi : (s : R) * (s⁻¹ : Rˣ) = 1 := s.mul_inv
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> push_cast
  · ring
  · rw [hs]; ring
  · linear_combination -(c * f : R) * hi
  · ring
  · linear_combination -(a * f : R) * hi + (a * f * (s⁻¹ : Rˣ) : R) * hs
  · linear_combination -(a * e : R) * hi

/-! ## The cluster Poisson mutation (Lemma 4.8) -/

/-- **Goncharov–Kenyon, Lemma 4.8.** Let the central face `k` meet the faces `f₁, f₃` with
`(eᵢ, e_k) = -1` and the faces `f₂, f₄` with `(eⱼ, e_k) = 1`. Then (39) is the mutation (40) at `k`.
All faces that do not meet `k` keep their weight (`IsMutX.zero`).
Ref: [goncharov-kenyon2013] Lemma 4.8. -/
theorem faceMutation_of_isMutX {I : Type*} {ε : I → I → ℤ} {k f₁ f₂ f₃ f₄ : I} {X X' : I → Rˣ}
    (h : Seed.IsMutX ε k X X') (hk : ε k k = 0) (h₁ : ε f₁ k = -1) (h₂ : ε f₂ k = 1)
    (h₃ : ε f₃ k = -1) (h₄ : ε f₄ k = 1) :
    FaceMutation (X k) (X f₁) (X f₂) (X f₃) (X f₄) (X' k) (X' f₁) (X' f₂) (X' f₃) (X' f₄) := by
  have hne : ∀ f, ε f k ≠ 0 → f ≠ k := fun f hf e => hf (by rw [e, hk])
  have hn : ∀ f, ε f k = -1 → (X' f : R) = X f * (1 + X k) := fun f hf => by
    have h0 : ε f k ≠ 0 := by rw [hf]; decide
    obtain ⟨u, hu, e⟩ := h.other f (hne f h0) h0
    rw [hf] at hu e
    rw [e, neg_neg, zpow_one, Units.val_mul, hu]
    simp
  have hp : ∀ f, ε f k = 1 → (X' f : R) * (1 + ((X k)⁻¹ : Rˣ)) = X f := fun f hf => by
    have h0 : ε f k ≠ 0 := by rw [hf]; decide
    obtain ⟨u, hu, e⟩ := h.other f (hne f h0) h0
    rw [hf] at hu e
    rw [Int.sign_one, zpow_neg_one] at hu
    rw [← hu, e, zpow_neg_one, ← Units.val_mul, inv_mul_cancel_right]
  exact ⟨by rw [h.centre, mul_inv_cancel], hn _ h₁, hp _ h₂, hn _ h₃, hp _ h₄⟩

end MathlibExt.Cluster.SpiderMove
