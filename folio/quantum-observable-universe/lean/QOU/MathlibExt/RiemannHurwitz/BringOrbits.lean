import QOU.MathlibExt.RiemannHurwitz.FiniteAutomorphisms
import QOU.MathlibExt.BringGenus.AutomorphismGroupAnyField
import QOU.MathlibExt.BringGenus.WeierstrassTransitive

/-!
# The short orbits of the automorphisms of Bring's curve

`IsBring.orbits`: the automorphism group of Bring's curve, of order 120, has exactly three orbits
of fewer than 120 points, one of each of the sizes 24, 30 and 60.

-- Ref: [braden-disney-hogg-2022] Braden, Disney-Hogg, Bring's curve: old and new, Proposition 3.1.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
set_option synthInstance.maxHeartbeats 400000

open Polynomial IsDedekindDomain MulAction

namespace RiemannRoch

variable {k : Type*} [Field k] {E : Type*} [Field E] [Algebra k E]
  [IsAlgClosed k] [CharZero k] [Algebra k[X] E]
  [Algebra (RatFunc k) E] [IsScalarTower k[X] (RatFunc k) E] [IsScalarTower k k[X] E]
  [IsScalarTower k (RatFunc k) E] [FiniteDimensional (RatFunc k) E]
  [Algebra.IsSeparable (RatFunc k) E]

/-- The orbits of a group of type `(2, 4, 5)` and order 120. -/
theorem IsTransitiveType.orbits {G : Subgroup (E ≃ₐ[k] E)} [Finite G]
    (h : IsTransitiveType G (genus k E) 2 [2, 4, 5]) (hG : Nat.card G = 120) :
    (∀ ν : curvePoints k E, (orbit G ν).ncard ∈ ({24, 30, 60, 120} : Finset ℕ)) ∧
      ∀ n ∈ ({24, 30, 60} : Finset ℕ), ∃ ν : curvePoints k E, (orbit G ν).ncard = n ∧
        ∀ ν' : curvePoints k E, (orbit G ν').ncard = n → ν' ∈ orbit G ν := by
  have hmul : ∀ ν : curvePoints k E, Nat.card (stabilizer G ν) * (orbit G ν).ncard = 120 :=
    fun ν => by rw [← hG, ← index_stabilizer]; exact Subgroup.card_mul_index _
  have hst : ∀ ν : curvePoints k E, Nat.card (stabilizer G ν) = 1 ∨
      Nat.card (stabilizer G ν) = 2 ∨ Nat.card (stabilizer G ν) = 4 ∨
      Nat.card (stabilizer G ν) = 5 := fun ν => by simpa using h.mem ν
  have key : ∀ a n : ℕ, a ∈ [2, 4, 5] → a * n = 120 → ∃ ν : curvePoints k E,
      (orbit G ν).ncard = n ∧ ∀ ν' : curvePoints k E, (orbit G ν').ncard = n → ν' ∈ orbit G ν := by
    intro a n ha han
    have ha0 : 2 ≤ a := by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at ha; omega
    have hc := h.count a ha0
    have hc1 : List.count a [2, 4, 5] = 1 := by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at ha
      rcases ha with rfl | rfl | rfl <;> decide
    rw [hc1, one_mul, hG, ← han, mul_comm] at hc
    have hS : {ν : curvePoints k E | Nat.card (stabilizer G ν) = a}.ncard = n :=
      Nat.eq_of_mul_eq_mul_left (by omega) hc
    have hn : 0 < n := Nat.pos_of_ne_zero fun h0 => by rw [h0] at han; omega
    have hiff : ∀ ν : curvePoints k E, (orbit G ν).ncard = n ↔ Nat.card (stabilizer G ν) = a :=
      fun ν => by
        have h1 := hmul ν
        rw [← han] at h1
        constructor
        · intro h2; rw [h2] at h1; exact Nat.eq_of_mul_eq_mul_right hn h1
        · intro h2; rw [h2] at h1; exact Nat.eq_of_mul_eq_mul_left (by omega) h1
    obtain ⟨ν, hν⟩ : {ν : curvePoints k E | Nat.card (stabilizer G ν) = a}.Nonempty :=
      Set.nonempty_of_ncard_ne_zero (by omega)
    have hνn := (hiff ν).2 hν
    refine ⟨ν, hνn, fun ν' hν' => ?_⟩
    have horb : orbit G ν = {ν : curvePoints k E | Nat.card (stabilizer G ν) = a} := by
      refine Set.eq_of_subset_of_ncard_le ?_ (by rw [hS, hνn])
        (Set.finite_of_ncard_ne_zero (by omega))
      intro μ hμ
      rw [Set.mem_setOf_eq, ← hiff, orbit_eq_iff.2 hμ, hνn]
    rw [horb]
    exact (hiff ν').1 hν'
  refine ⟨fun ν => ?_, fun n hn => ?_⟩
  · have h1 := hmul ν
    simp only [Finset.mem_insert, Finset.mem_singleton]
    rcases hst ν with h2 | h2 | h2 | h2 <;> rw [h2] at h1 <;> omega
  · simp only [Finset.mem_insert, Finset.mem_singleton] at hn
    rcases hn with rfl | rfl | rfl
    · exact key 5 24 (by simp) rfl
    · exact key 4 30 (by simp) rfl
    · exact key 2 60 (by simp) rfl

/-- The cubic of the Weierstrass points has roots. -/
theorem exists_isRoots : ∃ α β γ : k, BringWeierstrassPoints.IsRoots 1 α β γ := by
  have h1 : ∃ α : k, α ^ 3 + 2 * α ^ 2 + 3 * α + 4 = 0 := by
    obtain ⟨α, h⟩ := IsAlgClosed.exists_root (X ^ 3 + 2 * X ^ 2 + 3 * X + 4 : k[X])
      (by rw [show (X ^ 3 + 2 * X ^ 2 + 3 * X + 4 : k[X]).degree = 3 by compute_degree!]; decide)
    exact ⟨α, by simpa [IsRoot] using h⟩
  obtain ⟨α, hα⟩ := h1
  obtain ⟨d, hd⟩ := IsAlgClosed.exists_pow_nat_eq
    ((2 + α) ^ 2 - 4 * (α ^ 2 + 2 * α + 3)) (show 0 < 2 by norm_num)
  refine ⟨α, (-(2 + α) + d) / 2, (-(2 + α) - d) / 2, ?_, ?_, ?_⟩
  · ring
  · field_simp; linear_combination -hd
  · field_simp; linear_combination 4 * hα - α * hd

section bring

variable {z : Fin 5 → E} (hz : IsBring k z)
include hz

/-- The automorphisms of Bring's curve have the type `(2, 4, 5)`. -/
theorem IsBring.isTransitiveType : genus k E = 4 ∧
    (weierstrassSet k E (genus k E)).ncard = genus k E ^ 3 - genus k E ∧
    Finite (E ≃ₐ[k] E) ∧ Nat.card (⊤ : Subgroup (E ≃ₐ[k] E)) = 120 ∧
      IsTransitiveType (⊤ : Subgroup (E ≃ₐ[k] E)) (genus k E) 2 [2, 4, 5] := by
  have h30 : (30 : k) ≠ 0 := by norm_num
  have hg : genus k E = 4 := (hz.genus_eq (by norm_num) (by norm_num)).1
  obtain ⟨α, β, γ, hR⟩ := exists_isRoots (k := k)
  have hW : (weierstrassSet k E (genus k E)).ncard = genus k E ^ 3 - genus k E := by
    rw [hg]
    exact (hz.weierstrass_points h30 hR).2.2
  obtain ⟨φ, -⟩ := Hyperelliptic.IsBring.autEquivPerm' hz h30
  haveI : Finite (E ≃ₐ[k] E) := Finite.of_equiv _ φ.toEquiv
  have hG : Nat.card (⊤ : Subgroup (E ≃ₐ[k] E)) = 120 := by
    rw [Subgroup.card_top, ← Nat.card_congr φ.toEquiv, Nat.card_eq_fintype_card, Fintype.card_perm]
    rfl
  refine ⟨hg, hW, this, hG, ?_⟩
  obtain ⟨e, m, h⟩ := exists_type (by omega) hW (⊤ : Subgroup (E ≃ₐ[k] E))
    fun ν hν ν' hν' => by
      rw [hg] at hν hν'
      obtain ⟨σ, h⟩ := hz.weierstrass_transitive h30 hR hν.1 hν'.1 hν.2 hν'.2
      exact ⟨σ, Subgroup.mem_top σ, h⟩
  have hc := h.card
  rw [hG, hg] at hc
  have he : e = 2 := by omega
  rcases h.cases₁ with ⟨h1, h2, h3⟩ | ⟨h1, h2, h3⟩ | ⟨h1, h2, h3⟩ | ⟨h1, h2, h3⟩ | ⟨h1, h2, h3⟩
  · omega
  · omega
  · omega
  · subst h2 h3; exact h
  · omega

/-- **The short orbits of Bring's curve.** The automorphism group has order 120, and it has
exactly three orbits of fewer than 120 points. They have 24, 30 and 60 points.

Cited result: s40879-023-00706-0#proposition:3.1 (part; missing: that the meromorphic functions on
the Riemann surface of Bring's curve are this function field) -/
theorem IsBring.orbits : Nat.card (E ≃ₐ[k] E) = 120 ∧
    (∀ ν : curvePoints k E, (orbit (E ≃ₐ[k] E) ν).ncard ∈ ({24, 30, 60, 120} : Finset ℕ)) ∧
      ∀ n ∈ ({24, 30, 60} : Finset ℕ), ∃ ν : curvePoints k E, (orbit (E ≃ₐ[k] E) ν).ncard = n ∧
        ∀ ν' : curvePoints k E, (orbit (E ≃ₐ[k] E) ν').ncard = n → ν' ∈ orbit (E ≃ₐ[k] E) ν := by
  obtain ⟨-, -, hfin, hG, h⟩ := hz.isTransitiveType
  have e : ∀ ν : curvePoints k E, orbit (⊤ : Subgroup (E ≃ₐ[k] E)) ν = orbit (E ≃ₐ[k] E) ν :=
    fun ν => Set.ext fun μ => ⟨fun ⟨σ, hσ⟩ => ⟨σ.1, hσ⟩, fun ⟨σ, hσ⟩ => ⟨⟨σ, Subgroup.mem_top σ⟩, hσ⟩⟩
  have h1 := h.orbits hG
  simp only [e] at h1
  exact ⟨by rwa [Subgroup.card_top] at hG, h1⟩

end bring

end RiemannRoch
