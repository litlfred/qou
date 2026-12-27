/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import MathlibExt.CasimirRoots.RootVectors
import MathlibExt.CasimirRoots.KohnoLemma
import Mathlib.Data.Set.Finite.Lattice
import Mathlib.Algebra.Algebra.Basic

/-!
# The Casimir connection of a root system is flat

`nabla_commute`: for root vectors in a ring of operators over a commutative ring `S` of functions, the operators
`∇ᵢ = dᵢ - h ∑ (∂ᵢ α / α) (x α x (-α) + x (-α) x α)` commute with each other. The terms of first order cancel because the forms `dα / α`
are closed, the terms of second order by Kohno's lemma. The roots are in a module over a domain `k`, and no field is needed.

-- Ref: [toledano-laredo2000] Toledano Laredo, arXiv math/0009181, Theorem 2.2.
-/

set_option autoImplicit false

open Finset

namespace CasimirRoots

attribute [local instance 100] LieRing.ofAssociativeRing LieAlgebra.ofAssociativeAlgebra

variable {k V S E ι : Type*} [CommRing k] [IsDomain k] [AddCommGroup V] [Module k V] [DecidableEq V]
  [CommRing S] [Algebra k S] [Ring E]

/-- The Casimir element of the root `α`. -/
def casimirRoot (x : V → E) (α : V) : E := x α * x (-α) + x (-α) * x α

/-- **A set of positive roots.** Every root is `α` or `-α` for exactly one `α` in `P`, and two different elements of `P` are linearly
independent. -/
structure IsPositive (k : Type*) {V : Type*} [CommRing k] [AddCommGroup V] [Module k V] (Φ P : Finset V) : Prop where
  subset : P ⊆ Φ
  mem_or : ∀ α ∈ Φ, α ∈ P ∨ -α ∈ P
  neg_notMem : ∀ α ∈ P, -α ∉ P
  indep : ∀ α ∈ P, ∀ β ∈ P, α ≠ β → ∀ m n : k, m • α + n • β = 0 → m = 0 ∧ n = 0

/-- The sum over the positive roots of a plane is the Casimir element of the rank 2 subsystem. -/
theorem commute_plane {Φ P Q : Finset V} {x t : V → E} {N : V → V → E} (h : RootVectors Φ x t N) (hP : IsPositive k Φ P) {α β : V}
    (hQ : ∀ γ, γ ∈ Q ↔ γ ∈ P ∧ InPlane k α β γ) {γ : V} (hγ : γ ∈ Q) :
    Commute (casimirRoot x γ) (∑ δ ∈ Q, casimirRoot x δ) := by
  let Ψ := Q ∪ Q.image Neg.neg
  have hneg : ∀ {δ}, InPlane k α β δ → InPlane k α β (-δ) := fun ⟨r, p, q, hr, e⟩ => ⟨r, -p, -q, hr, by rw [smul_neg, e]; module⟩
  have hmem : ∀ δ, δ ∈ Ψ ↔ δ ∈ Φ ∧ InPlane k α β δ := fun δ => by
    rw [mem_union, mem_image, hQ]
    constructor
    · rintro (⟨h1, h2⟩ | ⟨ε, h1, rfl⟩)
      · exact ⟨hP.subset h1, h2⟩
      · obtain ⟨h1, h2⟩ := (hQ ε).1 h1
        exact ⟨h.neg_mem _ (hP.subset h1), hneg h2⟩
    · rintro ⟨h1, h2⟩
      refine (hP.mem_or δ h1).imp (fun h3 => ⟨h3, h2⟩) fun h3 => ⟨-δ, (hQ _).2 ⟨h3, hneg h2⟩, neg_neg δ⟩
  have hadd : ∀ {δ ε}, InPlane k α β δ → InPlane k α β ε → InPlane k α β (δ + ε) := fun {δ ε} ⟨r, p, q, hr, e⟩ ⟨r', p', q', hr', e'⟩ =>
    ⟨r * r', r' * p + r * p', r' * q + r * q', mul_ne_zero hr hr', by
      calc (r * r') • (δ + ε) = r' • (r • δ) + r • (r' • ε) := by module
        _ = _ := by rw [e, e']; module⟩
  have hsum : ∑ δ ∈ Q, casimirRoot x δ = ∑ δ ∈ Ψ, x δ * x (-δ) := by
    rw [sum_union, sum_image fun _ _ _ _ e => neg_injective e, ← sum_add_distrib]
    · exact sum_congr rfl fun δ _ => by rw [neg_neg]; rfl
    · refine disjoint_left.2 fun δ h1 h2 => ?_
      obtain ⟨ε, h3, rfl⟩ := mem_image.1 h2
      exact hP.neg_notMem ε ((hQ ε).1 h3).1 ((hQ _).1 h1).1
  have hc : ∀ δ ∈ Ψ, -δ ∈ Ψ → Commute (x δ * x (-δ)) (∑ δ ∈ Ψ, x δ * x (-δ)) := fun δ h1 h2 =>
    h.commute_sum (fun ε hε => ((hmem ε).1 hε).1) h1 h2 (fun ε h3 h4 => (hmem _).2 ⟨h4, hadd ((hmem δ).1 h1).2 ((hmem ε).1 h3).2⟩)
      fun ε h3 h4 => (hmem _).2 ⟨h4, by rw [sub_eq_add_neg]; exact hadd ((hmem ε).1 h3).2 ((hmem _).1 h2).2⟩
  have h1 : γ ∈ Ψ := mem_union_left _ hγ
  have h2 : -γ ∈ Ψ := mem_union_right _ (mem_image_of_mem _ hγ)
  rw [hsum]
  refine (hc γ h1 h2).add_left ?_
  have := hc (-γ) h2 (by rwa [neg_neg])
  rwa [neg_neg] at this

/-- **The Casimir connection of a root system** in a ring of operators `E`: `∇ᵢ = dᵢ - h ∑ (∂ᵢ α / α) K_α`, the sum over the positive
roots. Here `z α` is the root `α` as a function, `u α` is its inverse, and `D i` are the derivations. -/
def nabla (σ : S →+* E) (P : Finset V) (d : ι → E) (D : ι → Derivation k S S) (z : V →ₗ[k] S) (u : V → S) (x : V → E) (h : E)
    (i : ι) : E :=
  d i - h * ∑ α ∈ P, σ (D i (z α) * u α) * casimirRoot x α

/-- **The Casimir connection is flat, for every root system.** -/
theorem nabla_commute {Φ P : Finset V} {x t : V → E} {N : V → V → E} (hx : RootVectors Φ x t N) (hP : IsPositive k Φ P)
    {σ : S →+* E} {d : ι → E} {D : ι → Derivation k S S} {z : V →ₗ[k] S} {u : V → S} {h : E}
    (hS : ∀ (r : k) (s : S), r ≠ 0 → r • s = 0 → s = 0) (hu : ∀ α ∈ P, u α * z α = 1)
    (hDD : ∀ i j s, D i (D j s) = D j (D i s))
    (hdσ : ∀ i s, d i * σ s = σ s * d i + σ (D i s)) (hdd : ∀ i j, Commute (d i) (d j))
    (hσx : ∀ s α, Commute (σ s) (x α)) (hdx : ∀ i α, Commute (d i) (x α))
    (hhd : ∀ i, Commute h (d i)) (hhσ : ∀ s, Commute h (σ s)) (hhx : ∀ α, Commute h (x α)) (i j : ι) :
    Commute (nabla σ P d D z u x h i) (nabla σ P d D z u x h j) := by
  have hcK : ∀ {a : E}, (∀ α, Commute a (x α)) → ∀ α, Commute a (casimirRoot x α) := fun ha α =>
    ((ha α).mul_right (ha (-α))).add_right ((ha (-α)).mul_right (ha α))
  set A : ι → E := fun i => ∑ α ∈ P, σ (D i (z α) * u α) * casimirRoot x α with hA
  have hhA : ∀ i, Commute h (A i) := fun i => Commute.sum_right _ _ _ fun α _ => (hhσ _).mul_right (hcK hhx α)
  -- the terms of second order
  have h2 : Commute (A i) (A j) := by
    have hfin : ∀ α β, {γ | γ ∈ P ∧ InPlane k α β γ}.Finite := fun α β => P.finite_toSet.subset fun _ h => h.1
    have hmem : ∀ α β γ, γ ∈ (hfin α β).toFinset ↔ γ ∈ P ∧ InPlane k α β γ := fun α β γ => (hfin α β).mem_toFinset
    refine commute_sums (pl := fun α β => (hfin α β).toFinset) (fun s α _ => hcK (hσx s) α) (fun α hα β hβ hne => ⟨fun γ hγ => ((hmem _ _ _).1 hγ).1,
      (hmem _ _ _).2 ⟨hα, 1, 1, 0, one_ne_zero, by module⟩, (hmem _ _ _).2 ⟨hβ, 1, 0, 1, one_ne_zero, by module⟩, fun γ hγ δ hδ hne' => ext fun ε => ?_⟩) ?_
      fun α hα β hβ hne γ hγ => commute_plane hx hP (hmem α β) hγ
    · obtain ⟨a1, a2⟩ := (hmem _ _ _).1 hγ
      obtain ⟨a3, a4⟩ := (hmem _ _ _).1 hδ
      rw [hmem, hmem, inPlane_iff_of_mem a2 a4 (hP.indep γ a1 δ a3 hne')]
    · intro α hα β hβ hne γ hγ δ hδ
      have key : ∀ γ ∈ (hfin α β).toFinset, ∃ (r q : k), r ≠ 0 ∧ ∀ i, r • (D i (z γ) * u γ - D i (z α) * u α) =
          u γ * (q • (D i (z β) - z β * (D i (z α) * u α))) := fun γ hγ => by
        obtain ⟨a1, r, p, q, hr, e⟩ := (hmem _ _ _).1 hγ
        refine ⟨r, q, hr, fun i => ?_⟩
        have e1 : algebraMap k S r * z γ = algebraMap k S p * z α + algebraMap k S q * z β := by
          simpa only [map_add, map_smul, Algebra.smul_def] using congrArg z e
        have e2 : algebraMap k S r * D i (z γ) = algebraMap k S p * D i (z α) + algebraMap k S q * D i (z β) := by
          have := congrArg (fun v => D i (z v)) e
          simp only [map_add, map_smul, fun (r : k) s => (D i).map_smul r s] at this
          simpa only [Algebra.smul_def] using this
        rw [Algebra.smul_def, Algebra.smul_def]
        linear_combination u γ * e2 - u γ * (D i (z α) * u α) * e1 + algebraMap k S r * (D i (z α) * u α) * hu γ a1 -
          u γ * algebraMap k S p * D i (z α) * hu α hα
      obtain ⟨r, q, hr, e1⟩ := key γ hγ
      obtain ⟨s, q', hs, e2⟩ := key δ hδ
      refine sub_eq_zero.1 (hS (r * s) _ (mul_ne_zero hr hs) ?_)
      have f1 := e1 i; have f2 := e1 j; have f3 := e2 i; have f4 := e2 j
      simp only [Algebra.smul_def, map_mul] at f1 f2 f3 f4 ⊢
      set a := D i (z γ) * u γ - D i (z α) * u α
      set b := D j (z γ) * u γ - D j (z α) * u α
      set a' := D i (z δ) * u δ - D i (z α) * u α
      set b' := D j (z δ) * u δ - D j (z α) * u α
      linear_combination (algebraMap k S s * b') * f1 + u γ * (algebraMap k S q * (D i (z β) - z β * (D i (z α) * u α))) * f4 -
        (algebraMap k S s * a') * f2 - u γ * (algebraMap k S q * (D j (z β) - z β * (D j (z α) * u α))) * f3
  -- the terms of first order
  have h1 : ∀ i j, ⁅d i, A j⁆ = ∑ α ∈ P, σ (D i (D j (z α) * u α)) * casimirRoot x α := fun i j => by
    rw [hA, lie_sum]
    refine sum_congr rfl fun α _ => ?_
    rw [Ring.lie_def, mul_assoc, ← (hcK (hdx i) α).eq, ← mul_assoc, ← mul_assoc, hdσ, add_mul, add_sub_cancel_left]
  have h3 : ⁅d i, A j⁆ = ⁅d j, A i⁆ := by
    rw [h1, h1]
    refine sum_congr rfl fun α hα => ?_
    have hDu : ∀ i, D i (u α) = -(u α * u α * D i (z α)) := fun i => by
      have e := congrArg (D i) (hu α hα)
      rw [Derivation.leibniz, Derivation.map_one_eq_zero, smul_eq_mul, smul_eq_mul] at e
      linear_combination u α * e - D i (u α) * hu α hα
    rw [Derivation.leibniz, Derivation.leibniz, hDu, hDu, hDD i j]
    simp only [smul_eq_mul]
    congr 2; ring
  have e1 : ∀ i j, ⁅d i, h * A j⁆ = h * ⁅d i, A j⁆ := fun i j => by
    rw [Ring.lie_def, Ring.lie_def, mul_sub, ← mul_assoc, ← (hhd i).eq]; noncomm_ring
  have e2 : ⁅h * A i, h * A j⁆ = 0 := (((Commute.refl h).mul_left (hhA i).symm).mul_right ((hhA j).symm.symm.mul_left h2 |>.symm.symm)).lie_eq
  change Commute (d i - h * A i) (d j - h * A j)
  rw [commute_iff_lie_eq, sub_lie, lie_sub, lie_sub, (hdd i j).lie_eq, e1, e2, ← lie_skew (h * A i), e1, h3]
  abel

end CasimirRoots
