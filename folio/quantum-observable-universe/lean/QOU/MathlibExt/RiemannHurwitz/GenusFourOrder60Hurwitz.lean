import QOU.MathlibExt.RiemannHurwitz.QuotientByGroup
import QOU.MathlibExt.RiemannHurwitz.GenusFourOrder60Group

/-!
# Genus 4, a group of order 60 with stabilisers of orders 2 and 5: a quotient of genus 1

`E` is the function field of a curve of genus 4 over an algebraically closed field of
characteristic zero, and `G` a group of 60 automorphisms in which every stabiliser has order 1, 2
or 5, with 30 points of stabiliser of order 2.

* `hurwitz_eq`: for a subgroup `K` of order prime to 5 with quotient of genus `g'`,
  `6 = |K| (2 g' - 2) + #{ν : |G_ν| = 2, G_ν ≤ K}`.
* `exists_quotient_genus_one`: **some subgroup `H` of order 12 has a quotient of genus 1**, and
  misses the stabiliser of a point.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
set_option synthInstance.maxHeartbeats 400000

open Polynomial MulAction Subgroup

namespace RiemannRoch.Order60

variable {k : Type*} [Field k] {E : Type*} [Field E] [Algebra k E]

/-- The stabiliser in the image of `K ≤ G` is the stabiliser in `K`. -/
theorem card_stabilizer_map (G : Subgroup (E ≃ₐ[k] E)) (K : Subgroup G) (ν : curvePoints k E) :
    Nat.card (stabilizer (K.map G.subtype) ν) = Nat.card ↥(K ⊓ stabilizer G ν) := by
  refine Nat.card_congr
    { toFun := fun σ => ⟨⟨σ.1.1, ?_⟩, ?_, ?_⟩
      invFun := fun τ => ⟨⟨τ.1.1, mem_map_of_mem G.subtype τ.2.1⟩, τ.2.2⟩
      left_inv := fun _ => rfl
      right_inv := fun _ => rfl }
  · obtain ⟨x, -, hx⟩ := mem_map.1 σ.1.2
    exact hx ▸ x.2
  · obtain ⟨x, hxK, hx⟩ := mem_map.1 σ.1.2
    have : (⟨σ.1.1, hx ▸ x.2⟩ : G) = x := Subtype.ext hx.symm
    rw [this]
    exact hxK
  · exact σ.2

variable [IsAlgClosed k] [CharZero k] [Algebra k[X] E]
  [Algebra (RatFunc k) E] [IsScalarTower k[X] (RatFunc k) E] [IsScalarTower k k[X] E]
  [IsScalarTower k (RatFunc k) E] [FiniteDimensional (RatFunc k) E]
  [Algebra.IsSeparable (RatFunc k) E]
variable {G : Subgroup (E ≃ₐ[k] E)} [Finite G]

/-- **The Riemann–Hurwitz formula for a subgroup of order prime to 5.** -/
theorem hurwitz_eq (hg : genus k E = 4)
    (hmem : ∀ ν : curvePoints k E, Nat.card (stabilizer G ν) = 1 ∨
      Nat.card (stabilizer G ν) = 2 ∨ Nat.card (stabilizer G ν) = 5)
    (h2 : (twoPts G (curvePoints k E)).ncard = 30)
    (K : Subgroup G) (hK : ¬ 5 ∣ Nat.card K) (g' : ℕ)
    (hq : IsQuotientGenus k (K.map G.subtype) (genus k E) g') :
    (6 : ℤ) = Nat.card K * (2 * g' - 2) + (below (curvePoints k E) K).ncard := by
  obtain ⟨T, hT, hRH⟩ := hq.hurwitz
  rw [hg, card_map_of_injective G.subtype_injective] at hRH
  have hfin : (below (curvePoints k E) K).Finite :=
    (Set.finite_of_ncard_ne_zero (s := twoPts G (curvePoints k E)) (by rw [h2]; omega)).subset
      fun _ hy => hy.1
  -- each term is `1` on the points below `K` and `0` elsewhere
  have hcard : ∀ ν : curvePoints k E,
      (ν ∈ below (curvePoints k E) K → Nat.card (stabilizer (K.map G.subtype) ν) - 1 = 1) ∧
      (ν ∉ below (curvePoints k E) K → Nat.card (stabilizer (K.map G.subtype) ν) - 1 = 0) := by
    intro ν
    rw [card_stabilizer_map]
    have hd1 : Nat.card ↥(K ⊓ stabilizer G ν) ∣ Nat.card (stabilizer G ν) :=
      card_dvd_of_le inf_le_right
    have hd2 : Nat.card ↥(K ⊓ stabilizer G ν) ∣ Nat.card K := card_dvd_of_le inf_le_left
    refine ⟨fun hb => ?_, fun hb => ?_⟩
    · have : K ⊓ stabilizer G ν = stabilizer G ν := inf_eq_right.2 hb.2
      rw [this, hb.1]
    rcases hmem ν with h1 | h1 | h1
    · rw [h1] at hd1
      rw [Nat.eq_one_of_dvd_one hd1]
    · rw [h1] at hd1
      rcases (Nat.dvd_prime Nat.prime_two).1 hd1 with h3 | h3
      · rw [h3]
      · exfalso
        refine hb ⟨h1, ?_⟩
        have : K ⊓ stabilizer G ν = stabilizer G ν :=
          eq_of_le_of_card_ge inf_le_right (by rw [h3, h1])
        rw [← this]
        exact inf_le_left
    · rw [h1] at hd1
      rcases (Nat.dvd_prime (by norm_num : Nat.Prime 5)).1 hd1 with h3 | h3
      · rw [h3]
      · exact absurd (h3 ▸ hd2) hK
  have hsub : hfin.toFinset ⊆ T := by
    intro ν hν
    rw [Set.Finite.mem_toFinset] at hν
    by_contra hνT
    have h1 := (hcard ν).1 hν
    rw [hT ν hνT] at h1
    simp at h1
  have hsum : ∑ ν ∈ T, (Nat.card (stabilizer (K.map G.subtype) ν) - 1 : ℕ) =
      (below (curvePoints k E) K).ncard := by
    rw [Set.ncard_eq_toFinset_card _ hfin, Finset.card_eq_sum_ones]
    refine (Finset.sum_subset hsub fun ν _ hν => ?_).symm.trans
      (Finset.sum_congr rfl fun ν hν => ?_)
    · exact (hcard ν).2 fun h => hν ((Set.Finite.mem_toFinset hfin).2 h)
    · exact (hcard ν).1 ((Set.Finite.mem_toFinset hfin).1 hν)
  rw [hsum] at hRH
  push_cast at hRH
  linarith

/-- The data of the group-theoretic part. -/
theorem isHurwitzData (hg : genus k E = 4) (hG : Nat.card G = 60)
    (hmem : ∀ ν : curvePoints k E, Nat.card (stabilizer G ν) = 1 ∨
      Nat.card (stabilizer G ν) = 2 ∨ Nat.card (stabilizer G ν) = 5)
    (h2 : (twoPts G (curvePoints k E)).ncard = 30) :
    IsHurwitzData G (curvePoints k E) where
  card := hG
  two := h2
  hurwitz K hK := by
    haveI : Finite (K.map G.subtype) :=
      Finite.of_equiv K (K.equivMapOfInjective _ G.subtype_injective).toEquiv
    obtain ⟨g', hq⟩ := exists_quotient (k := k) (E := E) (K.map G.subtype)
    exact ⟨g', hurwitz_eq hg hmem h2 K hK g' hq⟩

/-- **A quotient of genus 1.** Some subgroup `H` of order 12 misses the stabiliser of a point, and
every quotient genus of `H` is 1. -/
theorem exists_quotient_genus_one (hg : genus k E = 4) (hG : Nat.card G = 60)
    (hmem : ∀ ν : curvePoints k E, Nat.card (stabilizer G ν) = 1 ∨
      Nat.card (stabilizer G ν) = 2 ∨ Nat.card (stabilizer G ν) = 5)
    (h2 : (twoPts G (curvePoints k E)).ncard = 30) :
    ∃ H : Subgroup G, Nat.card H = 12 ∧
      (∃ ν ∈ twoPts G (curvePoints k E), ¬ stabilizer G ν ≤ H) ∧
      ∀ g', IsQuotientGenus k (H.map G.subtype) (genus k E) g' → g' = 1 := by
  have hD := isHurwitzData hg hG hmem h2
  obtain ⟨H, hH, ν, hν, hnot⟩ := hD.exists_subgroup_twelve
  refine ⟨H, hH, ⟨ν, hν, hnot⟩, fun g' hq => ?_⟩
  have h1 := hurwitz_eq hg hmem h2 H (by rw [hH]; norm_num) g' hq
  have hlt : (below (curvePoints k E) H).ncard < 30 := by
    rw [← h2]
    refine Set.ncard_lt_ncard ⟨fun _ hy => hy.1, fun hsub => hnot (hsub hν).2⟩
      (Set.finite_of_ncard_ne_zero (s := twoPts G (curvePoints k E)) (by rw [h2]; omega))
  rw [hH] at h1
  push_cast at h1
  omega

end RiemannRoch.Order60
