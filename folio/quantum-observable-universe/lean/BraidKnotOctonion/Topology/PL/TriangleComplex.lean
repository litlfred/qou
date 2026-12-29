-- mathlib-contrib candidate
/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.LinearAlgebra.CrossProduct
import Mathlib.Data.Real.Basic
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FinCases
import Mathlib.Algebra.NoZeroSMulDivisors.Basic

set_option autoImplicit false
set_option linter.unusedSectionVars false

/-!
# Finite triangle complexes and their embeddings

A finite triangle complex is a finite vertex set with a finite family of three-element vertex
sets, the triangles. A map `f` from the vertices to a real vector space realizes each triangle as
the convex hull of its three image points. A point of the realization is named by barycentric
weights `t : V → ℝ`, non-negative, summing to `1`, and supported in one triangle.

The realization is **embedded** when distinct weights give distinct points. Then the union of the
triangles is a copy of the abstract complex: two triangles meet exactly in the realization of their
common face. This is the standard notion of a simplicial embedding.

## Proving an embedding

Embeddedness is a statement about pairs of triangles (`embedded_of_meetsProperly`). For a pair, the
tool is a **separating affine function** (`meetsProperly_of_sep`): if `ℓ ≤ c` on one vertex set and
`ℓ ≥ c` on the other, a common point lies on the wall `ℓ = c`, so both weights are supported on the
vertices on the wall, and the question passes to the wall. Repeating this ends at a set of vertices
in general position (`meetsProperly_of_affInd`), where weights are determined by the point. In
`ℝ³` two points are in general position when distinct, three when the cross product of their edge
vectors is nonzero (`affInd_pair`, `affInd_triple`).

## What is a DEFINITION here

* `IsBaryOn A t` — `t` is a barycentric weight supported in `A`.
* `realize f t` — the point `∑ v, t v • f v`.
* `MeetsProperly f A B` — weights on `A` and on `B` with the same point are equal.
* `AffIndOn f S` — `f` is affinely independent on `S`.
* `TriComplex V`, `TriComplex.Embedded`.

## What is a THEOREM here

* `meetsProperly_of_sep` — reduction to the wall.
* `meetsProperly_of_affInd` — the base case.
* `embedded_of_meetsProperly` — pairwise proper meeting gives an embedding.
-/

namespace QOU.MathlibExt.PL

open Finset

variable {E : Type*} [AddCommGroup E] [Module ℝ E]
variable {V : Type*} [Fintype V] [DecidableEq V]

/-- `t` is a barycentric weight supported in `A`. -/
def IsBaryOn (A : Finset V) (t : V → ℝ) : Prop :=
  (∀ v, 0 ≤ t v) ∧ ∑ v, t v = 1 ∧ ∀ v, v ∉ A → t v = 0

/-- The point with barycentric weights `t`. -/
def realize (f : V → E) (t : V → ℝ) : E := ∑ v, t v • f v

/-- Weights on `A` and weights on `B` that give the same point are equal. -/
def MeetsProperly (f : V → E) (A B : Finset V) : Prop :=
  ∀ t t', IsBaryOn A t → IsBaryOn B t' → realize f t = realize f t' → t = t'

/-- `f` is affinely independent on `S`: a weight supported in `S` with total `0` and
`∑ w v • f v = 0` vanishes. -/
def AffIndOn (f : V → E) (S : Finset V) : Prop :=
  ∀ w : V → ℝ, (∀ v, v ∉ S → w v = 0) → ∑ v, w v = 0 → ∑ v, w v • f v = 0 → w = 0

variable {f : V → E}

lemma IsBaryOn.mono {A A' : Finset V} {t : V → ℝ} (h : IsBaryOn A t) (hA : A ⊆ A') :
    IsBaryOn A' t :=
  ⟨h.1, h.2.1, fun v hv => h.2.2 v (fun h' => hv (hA h'))⟩

lemma MeetsProperly.mono {A A' B B' : Finset V} (h : MeetsProperly f A' B') (hA : A ⊆ A')
    (hB : B ⊆ B') : MeetsProperly f A B :=
  fun t t' ht ht' he => h t t' (ht.mono hA) (ht'.mono hB) he

lemma MeetsProperly.symm {A B : Finset V} (h : MeetsProperly f A B) : MeetsProperly f B A :=
  fun t t' ht ht' he => (h t' t ht' ht he.symm).symm

/-- **The base case**: on a set where `f` is affinely independent, the point determines the
weights. -/
theorem meetsProperly_of_affInd {A B S : Finset V} (hS : AffIndOn f S) (hA : A ⊆ S)
    (hB : B ⊆ S) : MeetsProperly f A B := by
  intro t t' ht ht' he
  have h0 := hS (t - t') (fun v hv => by
      simp [ht.2.2 v (fun h => hv (hA h)), ht'.2.2 v (fun h => hv (hB h))])
    (by simp [Finset.sum_sub_distrib, ht.2.1, ht'.2.1])
    (by
      simp only [Pi.sub_apply, sub_smul, Finset.sum_sub_distrib]
      exact sub_eq_zero.mpr he)
  exact sub_eq_zero.mp h0

/-- Barycentric weights pass through affine functions. -/
lemma linear_realize (ℓ : E →ₗ[ℝ] ℝ) (t : V → ℝ) :
    ℓ (realize f t) = ∑ v, t v * ℓ (f v) := by
  simp [realize, map_sum, map_smul, smul_eq_mul]

/-- If `ℓ ≤ c` on `A`, a weight on `A` whose point has `ℓ = c` is supported on the wall. -/
lemma support_wall (ℓ : E →ₗ[ℝ] ℝ) (c : ℝ) {A : Finset V} {t : V → ℝ} (ht : IsBaryOn A t)
    (hA : ∀ v ∈ A, ℓ (f v) ≤ c) (hpt : ℓ (realize f t) = c) :
    IsBaryOn (A.filter fun v => ℓ (f v) = c) t := by
  refine ⟨ht.1, ht.2.1, fun v hv => ?_⟩
  by_cases hvA : v ∈ A
  · have hne : ℓ (f v) ≠ c := fun h => hv (Finset.mem_filter.mpr ⟨hvA, h⟩)
    have hterm : ∀ u ∈ (Finset.univ : Finset V), 0 ≤ t u * (c - ℓ (f u)) := by
      intro u _
      by_cases huA : u ∈ A
      · exact mul_nonneg (ht.1 u) (by linarith [hA u huA])
      · simp [ht.2.2 u huA]
    have hsum : ∑ u, t u * (c - ℓ (f u)) = 0 := by
      have : ∑ u, t u * (c - ℓ (f u)) = c * ∑ u, t u - ∑ u, t u * ℓ (f u) := by
        rw [Finset.mul_sum, ← Finset.sum_sub_distrib]; congr 1; ext u; ring
      rw [this, ht.2.1, ← linear_realize, hpt]; ring
    have := (Finset.sum_eq_zero_iff_of_nonneg hterm).mp hsum v (Finset.mem_univ v)
    have hlt : ℓ (f v) < c := lt_of_le_of_ne (hA v hvA) hne
    rcases mul_eq_zero.mp this with h | h
    · exact h
    · exact absurd h (by linarith)
  · exact ht.2.2 v hvA

/-- **Reduction to the wall.** If `ℓ ≤ c` on `A` and `ℓ ≥ c` on `B`, then `A` and `B` meet
properly as soon as their vertices on the wall `ℓ = c` do. -/
theorem meetsProperly_of_sep (ℓ : E →ₗ[ℝ] ℝ) (c : ℝ) {A B : Finset V}
    (hA : ∀ v ∈ A, ℓ (f v) ≤ c) (hB : ∀ v ∈ B, c ≤ ℓ (f v))
    (h : MeetsProperly f (A.filter fun v => ℓ (f v) = c) (B.filter fun v => ℓ (f v) = c)) :
    MeetsProperly f A B := by
  intro t t' ht ht' he
  have h1 : ℓ (realize f t) ≤ c := by
    rw [linear_realize]
    calc ∑ v, t v * ℓ (f v) ≤ ∑ v, t v * c := Finset.sum_le_sum fun v _ => by
            by_cases hv : v ∈ A
            · exact mul_le_mul_of_nonneg_left (hA v hv) (ht.1 v)
            · simp [ht.2.2 v hv]
      _ = c := by rw [← Finset.sum_mul, ht.2.1, one_mul]
  have h2 : c ≤ ℓ (realize f t') := by
    rw [linear_realize]
    calc c = ∑ v, t' v * c := by rw [← Finset.sum_mul, ht'.2.1, one_mul]
      _ ≤ ∑ v, t' v * ℓ (f v) := Finset.sum_le_sum fun v _ => by
            by_cases hv : v ∈ B
            · exact mul_le_mul_of_nonneg_left (hB v hv) (ht'.1 v)
            · simp [ht'.2.2 v hv]
  have hc : ℓ (realize f t) = c := le_antisymm h1 (he ▸ h2)
  have hc' : ℓ (realize f t') = c := he ▸ hc
  have hB' : ∀ v ∈ B, -ℓ (f v) ≤ -c := fun v hv => by linarith [hB v hv]
  have ht'w := support_wall (-ℓ) (-c) ht' hB' (by simp [hc'])
  have hfilt : (B.filter fun v => (-ℓ) (f v) = -c) = B.filter fun v => ℓ (f v) = c := by
    ext v; simp
  rw [hfilt] at ht'w
  exact h t t' (support_wall ℓ c ht hA hc) ht'w he

/-! ## General position in `ℝ³` -/

lemma affInd_empty : AffIndOn f ∅ := fun w hw _ _ => funext fun v => hw v (by simp)

lemma affInd_single (a : V) : AffIndOn f {a} := by
  intro w hw hs _
  have hsum : ∑ v, w v = w a := Finset.sum_eq_single a (fun b _ hb => hw b (by simpa using hb))
      (by simp)
  funext v
  by_cases hv : v = a
  · subst hv; simpa [hsum] using hs
  · exact hw v (by simpa using hv)

/-- Two distinct points are in general position. -/
lemma affInd_pair {a b : V} (hab : a ≠ b) (hf : f a ≠ f b) : AffIndOn f {a, b} := by
  intro w hw hs hp
  have hsupp : ∀ v, v ≠ a → v ≠ b → w v = 0 := fun v h1 h2 => hw v (by simp [h1, h2])
  have hsum : ∀ g : V → E, ∑ v, w v • g v = w a • g a + w b • g b := by
    intro g
    rw [← Finset.sum_subset (Finset.subset_univ {a, b}) (fun v _ hv => by
      simp only [Finset.mem_insert, Finset.mem_singleton, not_or] at hv
      simp [hsupp v hv.1 hv.2]), Finset.sum_pair hab]
  have hsumR : ∑ v, w v = w a + w b := by
    have := hsum (fun _ => (1 : ℝ) • (0 : E))
    rw [← Finset.sum_subset (Finset.subset_univ {a, b}) (fun v _ hv => by
      simp only [Finset.mem_insert, Finset.mem_singleton, not_or] at hv
      simp [hsupp v hv.1 hv.2]), Finset.sum_pair hab]
  rw [hsumR] at hs
  rw [hsum] at hp
  have hb : w b = - w a := by linarith
  rw [hb, neg_smul] at hp
  have hp2 : w a • (f a - f b) = 0 := by rw [smul_sub]; simpa [sub_eq_add_neg] using hp
  have ha : w a = 0 := by
    rcases eq_zero_or_eq_zero_of_smul_eq_zero hp2 with h | h
    · exact h
    · exact absurd (sub_eq_zero.mp h) hf
  funext v
  by_cases h1 : v = a
  · subst h1; exact ha
  · by_cases h2 : v = b
    · subst h2; simp [hb, ha]
    · exact hsupp v h1 h2

/-- Three points of `ℝ³` whose edge vectors have nonzero cross product are in general
position. -/
lemma affInd_triple {f : V → Fin 3 → ℝ} {a b c : V} (hab : a ≠ b) (hac : a ≠ c) (hbc : b ≠ c)
    (hx : crossProduct (f b - f a) (f c - f a) ≠ 0) : AffIndOn f {a, b, c} := by
  intro w hw hs hp
  have hsupp : ∀ v, v ≠ a → v ≠ b → v ≠ c → w v = 0 := fun v h1 h2 h3 =>
    hw v (by simp [h1, h2, h3])
  have hsub : ∀ g : V → (Fin 3 → ℝ), ∑ v, w v • g v = w a • g a + w b • g b + w c • g c := by
    intro g
    rw [← Finset.sum_subset (Finset.subset_univ {a, b, c}) (fun v _ hv => by
      simp only [Finset.mem_insert, Finset.mem_singleton, not_or] at hv
      simp [hsupp v hv.1 hv.2.1 hv.2.2])]
    rw [Finset.sum_insert (by simp [hab, hac]), Finset.sum_pair hbc, add_assoc]
  have hsR : ∑ v, w v = w a + w b + w c := by
    rw [← Finset.sum_subset (Finset.subset_univ {a, b, c}) (fun v _ hv => by
      simp only [Finset.mem_insert, Finset.mem_singleton, not_or] at hv
      simp [hsupp v hv.1 hv.2.1 hv.2.2])]
    rw [Finset.sum_insert (by simp [hab, hac]), Finset.sum_pair hbc, add_assoc]
  rw [hsR] at hs
  rw [hsub] at hp
  have hwa : w a = -w b - w c := by linarith
  rw [hwa] at hp
  have hp' : w b • (f b - f a) + w c • (f c - f a) = 0 := by
    rw [← hp]; simp only [smul_sub, sub_smul, neg_smul]; abel
  set u := f b - f a
  set z := f c - f a
  have h1 : w b • crossProduct u z = 0 := by
    have := congrArg (fun x => crossProduct x z) hp'
    simpa [map_add, map_smul, cross_self] using this
  have h2 : w c • crossProduct u z = 0 := by
    have := congrArg (fun x => crossProduct u x) hp'
    simpa [map_add, map_smul, cross_self] using this
  have hb : w b = 0 := (eq_zero_or_eq_zero_of_smul_eq_zero h1).resolve_right hx
  have hc : w c = 0 := (eq_zero_or_eq_zero_of_smul_eq_zero h2).resolve_right hx
  funext v
  by_cases e1 : v = a
  · subst e1; simp [hwa, hb, hc]
  · by_cases e2 : v = b
    · subst e2; exact hb
    · by_cases e3 : v = c
      · subst e3; exact hc
      · exact hsupp v e1 e2 e3

/-! ## Triangle complexes -/

/-- A **finite triangle complex** on the vertex type `V`: a finite family of three-element
vertex sets. -/
structure TriComplex (V : Type*) where
  /-- The number of triangles. -/
  F : ℕ
  /-- The triangles. -/
  tri : Fin F → Finset V
  card_tri : ∀ j, (tri j).card = 3

namespace TriComplex

variable (K : TriComplex V)

/-- A point of the complex: a barycentric weight supported in one triangle. -/
def IsBary (t : V → ℝ) : Prop := ∃ j, IsBaryOn (K.tri j) t

/-- The realization of `K` under `f` is **embedded**: distinct points of the complex have
distinct images. -/
def Embedded (f : V → E) : Prop := Set.InjOn (realize f) {t | K.IsBary t}

/-- The point set of the realization. -/
def carrier (f : V → E) : Set E := realize f '' {t | K.IsBary t}

/-- **Pairwise proper meeting gives an embedding.** -/
theorem embedded_of_meetsProperly {f : V → E}
    (h : ∀ j j', MeetsProperly f (K.tri j) (K.tri j')) : K.Embedded f := by
  rintro t ⟨j, ht⟩ t' ⟨j', ht'⟩ he
  exact h j j' t t' ht ht' he

end TriComplex

end QOU.MathlibExt.PL
