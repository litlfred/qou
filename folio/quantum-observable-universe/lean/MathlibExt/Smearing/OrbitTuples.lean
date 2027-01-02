/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import MathlibExt.SingularSubdivision
import Mathlib.GroupTheory.GroupAction.Quotient
import Mathlib.Algebra.BigOperators.Finprod

/-!
# Chains on the orbits of tuples of group elements

Let `Γ` be a group acting on the tuples `Γⁿ⁺¹` by left multiplication. Dropping the `i`-th entry
passes to orbits (`face`). The action is free, so the orbits over the orbit of an `n`-tuple `η` are
the orbits of the tuples `η` with one more entry `h` at place `i`, once for each `h ∈ Γ`. Hence
pushing a finitely supported function `c` on the orbits of `(n+2)`-tuples along `face i` sums `c`
over the inserted entry (`mapDomain_face`).

A family of simplices `T γ` indexed by tuples, unchanged under `Γ` and compatible with faces, sends
such functions to chains, and the boundary becomes the alternating sum of the maps `face i`
(`sbd_chain`). So a function all of whose sums over one entry vanish gives a cycle
(`sbd_chain_eq_zero`). This holds over any commutative ring; it is the algebraic half of Thurston's
smearing construction, where the function comes from Haar measure.
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.Smearing

open Finsupp MathlibExt.SingularSubdivision

variable {Γ : Type*} [Group Γ]

variable (Γ) in
/-- The orbits of `(n+1)`-tuples under left multiplication. -/
abbrev Orb (n : ℕ) : Type _ := MulAction.orbitRel.Quotient Γ (Fin (n + 1) → Γ)

/-- The orbit of a tuple. -/
def orb {n : ℕ} (γ : Fin (n + 1) → Γ) : Orb Γ n := Quotient.mk'' γ

theorem orb_eq_iff {n : ℕ} {γ δ : Fin (n + 1) → Γ} : orb γ = orb δ ↔ ∃ h : Γ, h • δ = γ :=
  Quotient.eq''

theorem orb_smul {n : ℕ} (h : Γ) (γ : Fin (n + 1) → Γ) : orb (h • γ) = orb γ :=
  orb_eq_iff.2 ⟨h, rfl⟩

theorem orb_surjective {n : ℕ} : Function.Surjective (orb (Γ := Γ) (n := n)) :=
  Quotient.mk''_surjective

/-- A function on tuples unchanged under `Γ`, as a function on orbits. -/
def Orb.lift {n : ℕ} {S : Type*} (f : (Fin (n + 1) → Γ) → S) (hf : ∀ (h : Γ) γ, f (h • γ) = f γ) :
    Orb Γ n → S :=
  Quotient.lift f (by rintro _ _ ⟨h, rfl⟩; exact hf h _)

@[simp] theorem Orb.lift_orb {n : ℕ} {S : Type*} (f : (Fin (n + 1) → Γ) → S)
    (hf : ∀ (h : Γ) γ, f (h • γ) = f γ) (γ : Fin (n + 1) → Γ) : Orb.lift f hf (orb γ) = f γ := rfl

/-- Dropping the `i`-th entry. -/
def face {n : ℕ} (i : Fin (n + 2)) : Orb Γ (n + 1) → Orb Γ n :=
  Orb.lift (fun γ => orb (γ ∘ i.succAbove)) fun h γ => orb_smul h (γ ∘ i.succAbove)

@[simp] theorem face_orb {n : ℕ} (i : Fin (n + 2)) (γ : Fin (n + 2) → Γ) :
    face i (orb γ) = orb (γ ∘ i.succAbove) := rfl

/-- Tuples with different entries inserted at `i` lie in different orbits: the action is free. -/
theorem orb_insertNth_injective {n : ℕ} (i : Fin (n + 2)) (η : Fin (n + 1) → Γ) :
    Function.Injective fun h : Γ => orb (i.insertNth (α := fun _ => Γ) h η) := by
  intro a b hab
  obtain ⟨g, hg⟩ := orb_eq_iff.1 hab
  have h1 : g = 1 := by
    have := congrFun hg (i.succAbove 0)
    simpa using this
  have := congrFun hg i
  simpa [h1] using this.symm

/-- The orbits over the orbit of `η` are those of `η` with an entry inserted. -/
theorem face_eq_iff {n : ℕ} (i : Fin (n + 2)) (η : Fin (n + 1) → Γ) (x : Orb Γ (n + 1)) :
    face i x = orb η ↔ ∃ h : Γ, orb (i.insertNth (α := fun _ => Γ) h η) = x := by
  constructor
  · obtain ⟨γ, rfl⟩ := orb_surjective x
    intro hx
    obtain ⟨g, hg⟩ := orb_eq_iff.1 (hx : orb (γ ∘ i.succAbove) = orb η)
    refine ⟨g⁻¹ * γ i, orb_eq_iff.2 ⟨g⁻¹, ?_⟩⟩
    funext j
    rcases Fin.eq_self_or_eq_succAbove i j with rfl | ⟨a, rfl⟩
    · simp
    · have := congrFun hg a
      simp only [Pi.smul_apply, smul_eq_mul, Function.comp_apply] at this
      simp [← this]
  · rintro ⟨h, rfl⟩
    rw [face_orb]
    congr 1
    funext a
    simp

variable {k : Type*} [AddCommMonoid k]

/-- **Pushing forward along a face sums over the dropped entry.** -/
theorem mapDomain_face {n : ℕ} (i : Fin (n + 2)) (c : Orb Γ (n + 1) →₀ k) (η : Fin (n + 1) → Γ) :
    mapDomain (face i) c (orb η) = ∑ᶠ h : Γ, c (orb (i.insertNth (α := fun _ => Γ) h η)) := by
  have hfin : ∀ c : Orb Γ (n + 1) →₀ k, (Function.support fun h : Γ =>
      c (orb (i.insertNth (α := fun _ => Γ) h η))).Finite := fun c =>
    c.hasFiniteSupport.preimage (orb_insertNth_injective i η).injOn
  induction c using Finsupp.induction_linear with
  | zero => simp
  | add c d hc hd =>
    simp only [mapDomain_add, Finsupp.add_apply, hc, hd]
    exact (finsum_add_distrib (hfin c) (hfin d)).symm
  | single x r =>
    rw [mapDomain_single]
    by_cases hx : face i x = orb η
    · obtain ⟨h, rfl⟩ := (face_eq_iff i η x).1 hx
      rw [hx, single_eq_same, finsum_eq_single _ h, single_eq_same]
      exact fun a ha => single_eq_of_ne ((orb_insertNth_injective i η).ne ha)
    · rw [single_eq_of_ne (Ne.symm hx), finsum_eq_zero_of_forall_eq_zero]
      exact fun a => single_eq_of_ne fun h => hx ((face_eq_iff i η x).2 ⟨a, h⟩)

section chain

variable {k : Type*} [CommRing k] {A : AffineSimplicial}

/-- Simplices of `A` indexed by the orbits of tuples, compatible with faces. -/
structure Family (Γ : Type*) [Group Γ] (A : AffineSimplicial) where
  /-- The simplex of an orbit. -/
  T : ∀ n : ℕ, Orb Γ n → A.S n
  act_fv : ∀ (n : ℕ) (i : Fin (n + 2)) (x : Orb Γ (n + 1)), A.act (fv n i) (T (n + 1) x) = T n (face i x)

variable (F : Family Γ A)

/-- The chain of a finitely supported function on orbits. -/
def Family.chain (n : ℕ) : (Orb Γ n →₀ k) →ₗ[k] SC A k n := lmapDomain k k (F.T n)

/-- **The boundary is the alternating sum over the faces.** -/
theorem Family.sbd_chain (n : ℕ) (c : Orb Γ (n + 1) →₀ k) :
    sbd n (F.chain (n + 1) c) =
      ∑ i : Fin (n + 2), (-1 : k) ^ (i : ℕ) • F.chain n (mapDomain (face i) c) := by
  induction c using Finsupp.induction_linear with
  | zero => simp
  | add c d hc hd =>
    simp only [map_add, mapDomain_add, hc, hd, smul_add, Finset.sum_add_distrib]
  | single x r =>
    rw [← smul_single_one, map_smul, map_smul]
    simp only [mapDomain_smul, map_smul, mapDomain_single]
    simp only [chain, lmapDomain_apply, mapDomain_single, sbd_single, F.act_fv, Finset.smul_sum]
    exact Finset.sum_congr rfl fun i _ => smul_comm _ _ _

/-- **A function whose sums over any one entry vanish gives a cycle.** -/
theorem Family.sbd_chain_eq_zero (n : ℕ) {c : Orb Γ (n + 1) →₀ k}
    (h : ∀ i, mapDomain (face i) c = 0) : sbd n (F.chain (n + 1) c) = 0 := by
  rw [F.sbd_chain]
  exact Finset.sum_eq_zero fun i _ => by rw [h i, map_zero, smul_zero]

end chain

end MathlibExt.Smearing
