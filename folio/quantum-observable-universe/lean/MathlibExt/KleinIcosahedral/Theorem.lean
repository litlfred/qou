/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.

# Klein's theorem on the icosahedral group

`klein_icosahedral` collects the results of this directory in one statement: the faithful action
of `A₅` on the projective line, the quotient map, and the stabilisers of orders 5, 3 and 2.
It also records that the exchange `[x : y] ↦ [y : x]` is not one of the sixty maps
(`exchange_ne_act`): composed with `U` it would be a map of order two fixing `[1 : 0]`, whose
stabiliser has order five.

Source: F. Klein, *Lectures on the Icosahedron* (1884), [klein1888].
-/
import MathlibExt.KleinIcosahedral.Stabilisers

namespace KleinIcosahedral

variable {K : Type*} [Field K] {z : K} (h2 : (2 : K) ≠ 0) (h3 : (3 : K) ≠ 0)

include h2 h3 in
/-- The exchange `[x : y] ↦ [y : x]` is not an icosahedral rotation. -/
theorem exchange_ne_act (hz : IsPrimitiveRoot z 5) (g : A5) :
    act hz g ≠ mob 0 1 1 0 (by simp) := by
  intro e
  have hf : ∀ x y hv, act hz (g * aU) (pt x y hv) = pt x (-y) (by simpa using hv) := by
    intro x y hv
    obtain ⟨h1, e1⟩ := rU_pt x y hv
    rw [map_mul, (act_word hz 1).2.2, Equiv.Perm.mul_apply, e1, e, mob_pt]
    exact pt_congr (by ring)
  have hsq : (g * aU) ^ 2 = 1 := by
    apply act_injective hz
    rw [map_pow, map_one, pow_two]
    refine Equiv.ext (Line.ind fun x y hv => ?_)
    rw [Equiv.Perm.mul_apply, hf, hf, Equiv.Perm.one_apply]
    exact pt_congr (by ring)
  have hne : g * aU ≠ 1 := by
    intro h1
    have := hf 1 1 (by simp)
    rw [h1, map_one, Equiv.Perm.one_apply, pt_eq_iff] at this
    exact h2 (by linear_combination -this)
  haveI : Fact (Nat.Prime 2) := ⟨by decide⟩
  have ho : orderOf (g * aU) = 2 := orderOf_eq_prime hsq hne
  have hmem : g * aU ∈ stab hz (ptV K) := by
    show act hz (g * aU) (pt 1 0 _) = pt 1 0 _
    rw [hf]; exact pt_congr (by ring)
  have hc : Nat.card (stab hz (ptV K)) = 5 :=
    card_stab5 h2 h3 hz _ ((quot_eq_ptV h2 h3 (five_ne hz) _).mpr (by simp [vtx]))
  have hd := orderOf_dvd_natCard (⟨g * aU, hmem⟩ : stab hz (ptV K))
  rw [Subgroup.orderOf_mk, ho, hc] at hd
  exact absurd hd (by decide)

/-- **Klein's theorem on the icosahedral group.** Let `K` be a field with a primitive fifth root
of unity `z`, in which 2 and 3 are not zero, and let `t = z + z⁴`.

* `A₅` acts faithfully on the projective line by Möbius maps, and three of its elements act as
  `[x : y] ↦ [zx : y]`, `[tx + y : x - ty]` and `[-y : x]`.
* The exchange `[x : y] ↦ [y : x]` is not one of the sixty maps.
* The map `[x : y] ↦ [face³ : 1728 vtx⁵]` takes equal values exactly on orbits.
* The stabiliser of a point has order 5, 3 or 2 over `[1 : 0]`, `[0 : 1]`, `[1 : 1]`, and is
  trivial over every other point.
* Over an algebraically closed field the map is onto. -/
theorem klein_icosahedral (hz : IsPrimitiveRoot z 5) :
    (Function.Injective (act hz) ∧ (∀ g, act hz g ∈ mobius K) ∧
      act hz aS = rS hz ∧ act hz aT = rT hz ∧ act hz aU = rU K) ∧
    (∀ g, act hz g ≠ mob 0 1 1 0 (by simp)) ∧
    (∀ p q, quot h2 h3 (five_ne hz) p = quot h2 h3 (five_ne hz) q ↔ ∃ g, act hz g p = q) ∧
    ((∀ p, quot h2 h3 (five_ne hz) p = ptV K → Nat.card (stab hz p) = 5) ∧
      (∀ p, quot h2 h3 (five_ne hz) p = ptF K → Nat.card (stab hz p) = 3) ∧
      (∀ p, quot h2 h3 (five_ne hz) p = ptE K → Nat.card (stab hz p) = 2) ∧
      (∀ p, quot h2 h3 (five_ne hz) p ≠ ptV K → quot h2 h3 (five_ne hz) p ≠ ptF K →
        quot h2 h3 (five_ne hz) p ≠ ptE K → Nat.card (stab hz p) = 1)) ∧
    (IsAlgClosed K → Function.Surjective (quot h2 h3 (five_ne hz))) :=
  ⟨⟨act_injective hz, act_mem_mobius hz, homOfRel_s _, homOfRel_t _, homOfRel_u _⟩,
    exchange_ne_act h2 h3 hz, quot_eq_iff h2 h3 hz,
    ⟨card_stab5 h2 h3 hz, card_stab3 h2 h3 hz, card_stab2 h2 h3 hz, card_stab1 h2 h3 hz⟩,
    fun _ => quot_surjective h2 h3 (five_ne hz)⟩

end KleinIcosahedral
