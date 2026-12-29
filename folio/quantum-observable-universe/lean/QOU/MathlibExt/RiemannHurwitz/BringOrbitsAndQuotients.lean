/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.MathlibExt.RiemannHurwitz.BringOrbits
import QOU.MathlibExt.RiemannHurwitz.BringQuotients
import QOU.MathlibExt.RiemannHurwitz.CyclicStabilizer

set_option autoImplicit false

/-!
# The orbits and quotients of Bring's curve, for a field with homogeneous coordinates

`IsBring.orbits` and `IsBring.quotient_table` need a chosen coordinate of the function field. Here the statement has none, so that it
can be used for the field of meromorphic functions on a Riemann surface. `IsBring.fixed_points_and_quotients` also names the fixed points
by their stabilisers.

-- Ref: [braden-disney-hogg-2022] Braden, Disney-Hogg, Bring's curve: old and new, Propositions 3.1 and 4.1.
-/

set_option synthInstance.maxHeartbeats 400000

open RiemannRoch MulAction Equiv Polynomial

namespace RiemannRoch

section instances

variable {k : Type*} [Field k] [IsAlgClosed k] [CharZero k] {E : Type*} [Field E] [Algebra k E] {z : Fin 5 → E}

/-- `IsBring.orbits` and `IsBring.quotient_table` with no choice of a coordinate in the statement. -/
theorem IsBring.orbits_and_quotients (hz : IsBring k z) :
    (Nat.card (E ≃ₐ[k] E) = 120 ∧
      (∀ ν : curvePoints k E, (orbit (E ≃ₐ[k] E) ν).ncard ∈ ({24, 30, 60, 120} : Finset ℕ)) ∧
        ∀ n ∈ ({24, 30, 60} : Finset ℕ), ∃ ν : curvePoints k E, (orbit (E ≃ₐ[k] E) ν).ncard = n ∧
          ∀ ν' : curvePoints k E, (orbit (E ≃ₐ[k] E) ν').ncard = n → ν' ∈ orbit (E ≃ₐ[k] E) ν) ∧
    ∃ φ : Perm (Fin 5) ≃* (E ≃ₐ[k] E), (∀ π i j, φ π (z i / z j) = z (π i) / z (π j)) ∧
      ∀ π, ∀ r ∈ ([({2}, 6, 1), ({3}, 0, 2), ({2, 2}, 2, 2), ({4}, 2, 1), ({3, 2}, 0, 1),
          ({5}, 4, 0)] : List (Multiset ℕ × ℕ × ℕ)), π.cycleType = r.1 →
        fixCount (φ π) = r.2.1 ∧ IsQuotientGenus k (Subgroup.zpowers (φ π)) 4 r.2.2 := by
  have h2 : (2 : k) ≠ 0 := two_ne_zero
  have h5 : (5 : k) ≠ 0 := by norm_num
  haveI : NeZero ((5 : ℕ) : k) := ⟨by exact_mod_cast h5⟩
  obtain ⟨ζ, hζ⟩ : ∃ ζ : k, IsPrimitiveRoot ζ 5 := by
    obtain ⟨ζ, hr⟩ := IsAlgClosed.exists_root (Polynomial.cyclotomic 5 k) (by rw [Polynomial.degree_cyclotomic]; decide)
    exact ⟨ζ, Polynomial.isRoot_cyclotomic_iff.1 hr⟩
  obtain ⟨x, t, hm, -⟩ := hz.exists_model hζ h2 h5
  obtain ⟨_, _, _, _, _, _, _, rfl, hg, -⟩ := hm.exists_functionField hζ h2 h5
  refine ⟨hz.orbits, ?_⟩
  have := hz.quotient_table
  rwa [hg] at this

/-- What the squares and powers of the permutations of five letters are. -/
theorem cycleTypes_five_roots :
    (∀ ρ : Perm (Fin 5), ρ.cycleType = {4} → ∀ i : Fin 4, (ρ ^ (i : ℕ)).cycleType ≠ {2}) ∧
      ∀ π : Perm (Fin 5), π.cycleType = {2, 2} → ∃ ρ : Perm (Fin 5), ρ.cycleType = {4} ∧ ρ ^ 2 = π := by
  decide +kernel

/-- The stabiliser of a point in the group of all automorphisms is cyclic, if this group is finite. -/
theorem isCyclic_stabilizer_aut [Algebra k[X] E]
    [Algebra (RatFunc k) E] [IsScalarTower k[X] (RatFunc k) E] [IsScalarTower k k[X] E]
    [IsScalarTower k (RatFunc k) E] [FiniteDimensional (RatFunc k) E]
    [Algebra.IsSeparable (RatFunc k) E] [Finite (E ≃ₐ[k] E)] (ν : curvePoints k E) : IsCyclic (stabilizer (E ≃ₐ[k] E) ν) := by
  haveI := isCyclic_stabilizer (⊤ : Subgroup (E ≃ₐ[k] E)) ν
  refine isCyclic_of_surjective (((⊤ : Subgroup (E ≃ₐ[k] E)).subtype.comp
    (stabilizer (⊤ : Subgroup (E ≃ₐ[k] E)) ν).subtype).codRestrict (stabilizer (E ≃ₐ[k] E) ν) fun s => s.2) fun s => ?_
  exact ⟨⟨⟨s.1, Subgroup.mem_top _⟩, s.2⟩, rfl⟩

omit [IsAlgClosed k] [CharZero k] in
/-- **The fixed points of the automorphisms of Bring's curve, by their stabilisers.** A fixed point of an automorphism of the type
(12), (12)(34), (1234) or (12345) has a stabiliser of order 2, 4, 4 or 5. -/
theorem stabilizer_table {φ : Perm (Fin 5) ≃* (E ≃ₐ[k] E)} (hc : ∀ ν : curvePoints k E, IsCyclic (stabilizer (E ≃ₐ[k] E) ν))
    (hs : ∀ ν : curvePoints k E, Nat.card (stabilizer (E ≃ₐ[k] E) ν) ∈ ({1, 2, 4, 5} : Finset ℕ))
    (h2 : ∀ π : Perm (Fin 5), π.cycleType = {2, 2} → fixCount (φ π) = 2) (h4 : ∀ π : Perm (Fin 5), π.cycleType = {4} → fixCount (φ π) = 2)
    (π : Perm (Fin 5)) (ν : curvePoints k E) (hν : φ π • ν = ν) :
    (π.cycleType = {2} → Nat.card (stabilizer (E ≃ₐ[k] E) ν) = 2) ∧ (π.cycleType = {2, 2} → Nat.card (stabilizer (E ≃ₐ[k] E) ν) = 4) ∧
      (π.cycleType = {4} → Nat.card (stabilizer (E ≃ₐ[k] E) ν) = 4) ∧ (π.cycleType = {5} → Nat.card (stabilizer (E ≃ₐ[k] E) ν) = 5) := by
  have ho : ∀ ρ : Perm (Fin 5), orderOf (φ ρ) = ρ.cycleType.lcm := fun ρ => by rw [φ.orderOf_eq, Perm.lcm_cycleType]
  have hd : ∀ ρ : Perm (Fin 5), φ ρ • ν = ν → ρ.cycleType.lcm ∣ Nat.card (stabilizer (E ≃ₐ[k] E) ν) := fun ρ h => by
    rw [← ho, ← Subgroup.orderOf_mk (φ ρ) (mem_stabilizer_iff.2 h)]
    exact orderOf_dvd_natCard _
  have hs := hs ν
  simp only [Finset.mem_insert, Finset.mem_singleton] at hs
  have four : ∀ ρ : Perm (Fin 5), ρ.cycleType = {4} → φ ρ • ν = ν → Nat.card (stabilizer (E ≃ₐ[k] E) ν) = 4 := fun ρ hρ h => by
    have := hd ρ h
    rw [hρ, Multiset.lcm_singleton, normalize_eq] at this
    omega
  refine ⟨fun h => ?_, fun h => ?_, fun h => four π h hν, fun h => ?_⟩
  · have := hd π hν
    rw [h, Multiset.lcm_singleton, normalize_eq] at this
    rcases hs with e | e | e | e
    · omega
    · exact e
    · exfalso
      haveI := hc ν
      obtain ⟨s, hs⟩ := IsCyclic.exists_generator (α := stabilizer (E ≃ₐ[k] E) ν)
      have h5 : orderOf s = 4 := (orderOf_eq_card_of_forall_mem_zpowers hs).trans e
      obtain ⟨ρ, hρ⟩ := φ.surjective s.1
      have h6 : ρ.cycleType = {4} := ((cycleTypes_five.1 ρ).2.2.1).1 (by rw [← ho, hρ, Subgroup.orderOf_coe, h5])
      haveI : Finite (stabilizer (E ≃ₐ[k] E) ν) := Nat.finite_of_card_ne_zero (by omega)
      obtain ⟨n, h7⟩ := mem_powers_iff_mem_zpowers.2 (hs ⟨φ π, mem_stabilizer_iff.2 hν⟩)
      have h7 : s ^ n = ⟨φ π, mem_stabilizer_iff.2 hν⟩ := h7
      rw [← pow_mod_orderOf, h5] at h7
      refine cycleTypes_five_roots.1 ρ h6 ⟨n % 4, Nat.mod_lt _ (by norm_num)⟩ ?_
      have h8 : φ (ρ ^ (n % 4)) = φ π := by rw [map_pow, hρ]; exact congrArg Subtype.val h7
      rw [φ.injective h8, h]
    · omega
  · obtain ⟨ρ, hρ, hρπ⟩ := cycleTypes_five_roots.2 π h
    refine four ρ hρ ?_
    have h5 : fixedBy (curvePoints k E) (φ ρ) ⊆ fixedBy (curvePoints k E) (φ π) := by
      rw [← hρπ, map_pow]; exact fixedBy_subset_pow _ 2
    have h6 := h2 π h
    have h7 := h4 ρ hρ
    have h8 := Set.eq_of_subset_of_ncard_le h5 (by rw [fixCount] at h6 h7; omega) (Set.finite_of_ncard_ne_zero (by rw [fixCount] at h6; omega))
    exact (h8 ▸ (show ν ∈ fixedBy (curvePoints k E) (φ π) from hν) : ν ∈ fixedBy (curvePoints k E) (φ ρ))
  · have := hd π hν
    rw [h, Multiset.lcm_singleton, normalize_eq] at this
    omega

/-- **Fixed points and quotients of the automorphisms of Bring's curve.** An automorphism is a permutation `π` of the coordinates.
For the type (12), (123), (12)(34), (1234), (123)(45) or (12345) it has 6, 0, 2, 2, 0 or 4 fixed points. All of them have a stabiliser
of order 2, –, 4, 4, –, 5: they are midpoints of edges, vertices, vertices and centres of faces. The field of the functions that `π`
leaves invariant has the genus 1, 2, 2, 1, 1 or 0 (`IsQuotientGenus`). -/
theorem IsBring.fixed_points_and_quotients {z : Fin 5 → E} (hz : IsBring k z) :
    ∃ φ : Perm (Fin 5) ≃* (E ≃ₐ[k] E), (∀ π i j, φ π (z i / z j) = z (π i) / z (π j)) ∧
      ∀ π, ∀ r ∈ ([({2}, 6, 2, 1), ({3}, 0, 0, 2), ({2, 2}, 2, 4, 2), ({4}, 2, 4, 1), ({3, 2}, 0, 0, 1),
          ({5}, 4, 5, 0)] : List (Multiset ℕ × ℕ × ℕ × ℕ)), π.cycleType = r.1 →
        (fixedBy (curvePoints k E) (φ π)).Finite ∧ fixCount (φ π) = r.2.1 ∧
        (∀ ν : curvePoints k E, φ π • ν = ν → Nat.card (stabilizer (E ≃ₐ[k] E) ν) = r.2.2.1) ∧
        IsQuotientGenus k (Subgroup.zpowers (φ π)) 4 r.2.2.2 := by
  obtain ⟨⟨h120, horb, -⟩, φ, h1, hr⟩ := hz.orbits_and_quotients
  have h2 : (2 : k) ≠ 0 := two_ne_zero
  have h5 : (5 : k) ≠ 0 := by norm_num
  haveI : NeZero ((5 : ℕ) : k) := ⟨by exact_mod_cast h5⟩
  obtain ⟨ζ, hζ⟩ : ∃ ζ : k, IsPrimitiveRoot ζ 5 := by
    obtain ⟨ζ, hr⟩ := IsAlgClosed.exists_root (Polynomial.cyclotomic 5 k) (by rw [Polynomial.degree_cyclotomic]; decide)
    exact ⟨ζ, Polynomial.isRoot_cyclotomic_iff.1 hr⟩
  obtain ⟨x, t, hm, -⟩ := hz.exists_model hζ h2 h5
  obtain ⟨_, _, _, _, _, _, _, rfl, hg, -⟩ := hm.exists_functionField hζ h2 h5
  haveI : Finite (E ≃ₐ[k] E) := Nat.finite_of_card_ne_zero (by omega)
  have hst : ∀ ν : curvePoints k E, Nat.card (stabilizer (E ≃ₐ[k] E) ν) ∈ ({1, 2, 4, 5} : Finset ℕ) := fun ν => by
    have e : Nat.card (stabilizer (E ≃ₐ[k] E) ν) * (orbit (E ≃ₐ[k] E) ν).ncard = 120 := by
      rw [← h120, ← index_stabilizer]; exact Subgroup.card_mul_index _
    have := horb ν
    simp only [Finset.mem_insert, Finset.mem_singleton] at this ⊢
    rcases this with h | h | h | h <;> rw [h] at e <;> omega
  have hfin : ∀ (π : Perm (Fin 5)) (g' : ℕ), IsQuotientGenus k (Subgroup.zpowers (φ π)) 4 g' → φ π ≠ 1 →
      (fixedBy (curvePoints k E) (φ π)).Finite := fun π g' hq hne => by
    obtain ⟨T, hT, -⟩ := hq.hurwitz
    refine T.finite_toSet.subset fun ν hν => ?_
    by_contra hn
    have h3 : (⟨φ π, Subgroup.mem_zpowers _⟩ : Subgroup.zpowers (φ π)) ∈ stabilizer (Subgroup.zpowers (φ π)) ν := hν
    rw [hT ν hn, Subgroup.mem_bot] at h3
    exact hne (congrArg Subtype.val h3)
  have tab := stabilizer_table (φ := φ) isCyclic_stabilizer_aut hst (fun π h => (hr π ({2, 2}, 2, 2) (by simp) h).1)
    (fun π h => (hr π ({4}, 2, 1) (by simp) h).1)
  have key : ∀ (π : Perm (Fin 5)) (c : Multiset ℕ) (n s g' : ℕ), (c, n, g') ∈ ([({2}, 6, 1), ({3}, 0, 2), ({2, 2}, 2, 2), ({4}, 2, 1), ({3, 2}, 0, 1),
          ({5}, 4, 0)] : List (Multiset ℕ × ℕ × ℕ)) → c ≠ 0 → π.cycleType = c →
      (n = 0 ∨ ∀ ν : curvePoints k E, φ π • ν = ν → Nat.card (stabilizer (E ≃ₐ[k] E) ν) = s) →
      (fixedBy (curvePoints k E) (φ π)).Finite ∧ fixCount (φ π) = n ∧
        (∀ ν : curvePoints k E, φ π • ν = ν → Nat.card (stabilizer (E ≃ₐ[k] E) ν) = s) ∧
        IsQuotientGenus k (Subgroup.zpowers (φ π)) 4 g' := fun π c n s g' hm hc0 hπ hs => by
    obtain ⟨h3, h4⟩ := hr π _ hm hπ
    have hf := hfin π g' h4 fun e => hc0 (by
      rw [← hπ, φ.map_eq_one_iff.1 e, Perm.cycleType_one])
    refine ⟨hf, h3, hs.elim (fun h0 ν hν => ?_) id, h4⟩
    have h6 : (fixedBy (curvePoints k E) (φ π)).ncard = 0 := h3.trans h0
    rw [Set.ncard_eq_zero hf] at h6
    exact absurd (show ν ∈ fixedBy (curvePoints k E) (φ π) from hν) (h6 ▸ Set.notMem_empty ν)
  refine ⟨φ, h1, fun π r hr' hπ => ?_⟩
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hr'
  rcases hr' with rfl | rfl | rfl | rfl | rfl | rfl
  · exact key π _ _ _ _ (by simp) (by decide) hπ (.inr fun ν hν => (tab π ν hν).1 hπ)
  · exact key π _ _ _ _ (by simp) (by decide) hπ (.inl rfl)
  · exact key π _ _ _ _ (by simp) (by decide) hπ (.inr fun ν hν => (tab π ν hν).2.1 hπ)
  · exact key π _ _ _ _ (by simp) (by decide) hπ (.inr fun ν hν => (tab π ν hν).2.2.1 hπ)
  · exact key π _ _ _ _ (by simp) (by decide) hπ (.inl rfl)
  · exact key π _ _ _ _ (by simp) (by decide) hπ (.inr fun ν hν => (tab π ν hν).2.2.2 hπ)

end instances

end RiemannRoch
