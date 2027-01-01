/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import MathlibExt.LocalRingPerturbation
import QOU.Observations.ConjectureAuditChunkS
import QOU.Observations.SurrealRelaxations

/-!
# An infinitesimal error does not weaken an axiom

`infinitesimal_relaxations_collapse` states every item of `prop:infinitesimal-relaxations-collapse`. The finite surreals form a
local ring (`isLocalRing_finite`) whose maximal ideal consists of the infinitesimals (`mem_maximalIdeal_iff`), so item 1 is the
perturbation lemma of `MathlibExt/LocalRingPerturbation.lean` for this ring.
-/

set_option autoImplicit false

namespace QOU.AppendixSurreals.RelaxationsCollapse

universe u v

open SurrealField

variable {K : Type u} [SurrealBase K]

/-- A finite surreal that is not infinitesimal is a unit of the ring of finite surreals. -/
theorem isUnit_of_not_isInfinitesimal {x : finiteSubring (K := K)} (h : ¬ IsInfinitesimal (x : K)) : IsUnit x := by
  unfold IsInfinitesimal at h
  push_neg at h
  obtain ⟨ε, hε, hx⟩ := h
  have he : (0 : K) < ofReal (K := K) ε := by simpa using ofReal_strictMono (K := K) hε
  have h0 : (x : K) ≠ 0 := abs_pos.1 (he.trans_le hx)
  obtain ⟨n, hn⟩ := ofReal_isFinite (K := K) ε⁻¹
  have hf : IsFinite (x : K)⁻¹ := ⟨n, by
    rw [abs_inv]
    refine (inv_anti₀ he hx).trans ?_
    rw [← map_inv₀]
    exact (le_abs_self _).trans hn⟩
  exact isUnit_iff_exists_inv.2 ⟨⟨(x : K)⁻¹, hf⟩, Subtype.ext (mul_inv_cancel₀ h0)⟩

/-- An infinitesimal is not a unit of the ring of finite surreals. -/
theorem not_isUnit_of_isInfinitesimal {x : finiteSubring (K := K)} (h : IsInfinitesimal (x : K)) : ¬ IsUnit x := fun hu => by
  have h1 := hu.map (standardPartRingHom (K := K))
  have h2 : standardPartRingHom (K := K) x = 0 := standardPart_of_infinitesimal h
  rw [h2] at h1
  exact not_isUnit_zero h1

/-- The finite surreals form a local ring. -/
theorem isLocalRing_finite : IsLocalRing (finiteSubring (K := K)) := by
  refine IsLocalRing.of_isUnit_or_isUnit_one_sub_self fun x => ?_
  by_cases h : IsInfinitesimal (x : K)
  · refine Or.inr (isUnit_of_not_isInfinitesimal fun h' => ?_)
    have h1 : IsInfinitesimal (1 : K) := by simpa using h.add h'
    exact one_ne_zero ((standardPart_one (K := K)).symm.trans (standardPart_of_infinitesimal h1))
  · exact Or.inl (isUnit_of_not_isInfinitesimal h)

/-- The maximal ideal of the finite surreals consists of the infinitesimals. -/
theorem mem_maximalIdeal_iff (x : finiteSubring (K := K)) :
    letI := isLocalRing_finite (K := K)
    x ∈ IsLocalRing.maximalIdeal (finiteSubring (K := K)) ↔ IsInfinitesimal (x : K) := by
  letI := isLocalRing_finite (K := K)
  rw [IsLocalRing.mem_maximalIdeal, mem_nonunits_iff]
  exact ⟨fun h => by_contra fun h' => h (isUnit_of_not_isInfinitesimal h'), not_isUnit_of_isInfinitesimal⟩

/-- **An infinitesimal error does not weaken an axiom**, every item of `prop:infinitesimal-relaxations-collapse`. `K` is a field of
surreal numbers, and `O` is its ring of finite elements. (1) `O` is local, its maximal ideal `m` consists of the infinitesimals,
and `1 + φ` is invertible for an endomorphism `φ` of a finitely generated module with image in `m M`. (2) A natural number below
some `ε < 1` is `0`, and a size that scales by `|c|` and is below `1` everywhere is `0` everywhere. (3) A real number `r` is `0`
if `r + δ` is infinitesimal for some infinitesimal `δ`. (4) The cells of `H₁` are the classes of an equivalence relation on the
symmetric group on one letter. There is one class, so the classes are not in bijection with a set of `p ≥ 2` elements. -/
theorem infinitesimal_relaxations_collapse :
    (letI := isLocalRing_finite (K := K);
      (∀ x : finiteSubring (K := K), x ∈ IsLocalRing.maximalIdeal (finiteSubring (K := K)) ↔ IsInfinitesimal (x : K)) ∧
      ∀ (M : Type v) [AddCommGroup M] [Module (finiteSubring (K := K)) M] [Module.Finite (finiteSubring (K := K)) M]
        (φ : Module.End (finiteSubring (K := K)) M),
        (∀ x, φ x ∈ IsLocalRing.maximalIdeal (finiteSubring (K := K)) • (⊤ : Submodule (finiteSubring (K := K)) M)) →
          IsUnit (1 + φ)) ∧
    ((∀ (n : ℕ) (ε : K), (n : K) ≤ ε → ε < 1 → n = 0) ∧
      ∀ (V : Type v) [AddCommGroup V] [Module K V] (size : V → K), (∀ x, 0 ≤ size x) →
        (∀ (c : K) (x : V), size (c • x) = |c| * size x) → (∀ x, size x < 1) → ∀ x, size x = 0) ∧
    (∀ (r : ℝ) (δ : K), IsInfinitesimal δ → IsInfinitesimal (ofReal (K := K) r + δ) → r = 0) ∧
    ∀ (p : ℕ), 2 ≤ p → ∀ (cells : Setoid (Equiv.Perm (Fin 1))) (S : Type v), Nat.card S = p →
      Nat.card (Quotient cells) = 1 ∧ IsEmpty (Quotient cells ≃ S) := by
  refine ⟨?_, ⟨fun n ε h1 h2 => ConjectureAudit.ChunkS.natCast_le_infinitesimal_eq_zero n ε h1 h2,
    fun V _ _ size h0 hs hb x => ?_⟩, fun r δ h1 h2 => ConjectureAudit.ChunkS.realShift_infinitesimal_eq_zero r δ h1 h2,
    fun p hp cells S hS => ?_⟩
  · letI := isLocalRing_finite (K := K)
    exact ⟨mem_maximalIdeal_iff, fun M _ _ _ φ h => IsLocalRing.isUnit_one_add_of_range_le h⟩
  · by_contra hx
    exact Observations.SurrealRelaxations.not_isUnit_size_of_bounded size hs h0 hb x (isUnit_iff_ne_zero.2 hx)
  · have h1 : Nat.card (Quotient cells) = 1 := by
      haveI : Subsingleton (Quotient cells) := Quotient.instSubsingletonQuotient cells
      exact Nat.card_of_subsingleton (Quotient.mk cells 1)
    refine ⟨h1, ⟨fun e => ?_⟩⟩
    have := Nat.card_congr e
    omega

end QOU.AppendixSurreals.RelaxationsCollapse
