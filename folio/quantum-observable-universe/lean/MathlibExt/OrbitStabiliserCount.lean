import Mathlib.GroupTheory.GroupAction.Quotient
import Mathlib.GroupTheory.Index
import Mathlib.Algebra.BigOperators.Ring.Finset

/-!
# Cone points of a quotient by a finite group: orbit–stabiliser and Burnside counts

Bean `qou-a56g`, item (b). `QOU/BringsSurface/BringOrbifoldSignatures.lean` turns fixed-cell
counts into cone points of `B/H`: if `n_d` cells have an `H`-stabiliser of order `d`, they form
`d n_d / |H|` cone points of order `d`, and `n_d` is a sum of fixed-point counts over the
elements of `H`. That file cites Burnside's lemma and orbit–stabiliser for this step. Here are the
two general facts, for any finite group `G` acting on a finite set `X`:

* `mul_card_stabilizer_eq`: `d · n_d = |G| · c_d`, where `c_d` is the number of orbits whose
  points have stabiliser of order `d` (orbit–stabiliser, summed over orbits).
* `sum_card_fixed_eq_sum_card_stabFin`: `Σ_g |Fix g| = Σ_x |Stab x|` (Burnside double count).
* `sum_card_fixed_ne_one`: if every stabiliser has order `1` or `p`, then
  `Σ_{g ≠ 1} |Fix g| = (p − 1) · n_p`. This is the edge (`p = 2`) and face (`p = 5`) formula of
  `cellCounts`.
* `card_orbits_prime_stabilizer`: the two together, `p · Σ_{g ≠ 1} |Fix g| = (p − 1) · |G| · c_p`.

Everything is over `ℕ`; no division. No `sorry`, no axiom, no `native_decide`.
-/

set_option autoImplicit false

namespace OrbitCount

variable (G : Type*) {X : Type*} [Group G] [MulAction G X] [Fintype G] [DecidableEq X]

/-- The orbit of `x` as a finset. -/
def orbitFin (x : X) : Finset X := Finset.univ.image fun g : G => g • x

variable {G}

theorem mem_orbitFin {x y : X} : y ∈ orbitFin G x ↔ y ∈ MulAction.orbit G x := by
  simp [orbitFin, MulAction.mem_orbit_iff]

theorem orbitFin_eq_iff {x y : X} : orbitFin G x = orbitFin G y ↔ x ∈ orbitFin G y := by
  constructor
  · intro h; rw [← h, mem_orbitFin]; exact MulAction.mem_orbit_self x
  · intro h
    ext z
    rw [mem_orbitFin, mem_orbitFin]
    rw [mem_orbitFin] at h
    rw [MulAction.orbit_eq_iff.2 h]

theorem card_orbitFin (x : X) : (orbitFin G x).card = Nat.card (MulAction.orbit G x) := by
  rw [← Nat.card_eq_finsetCard]
  exact Nat.card_congr (Equiv.subtypeEquivRight fun _ => mem_orbitFin)

/-- Orbit–stabiliser: `|orbit x| · |Stab x| = |G|`. -/
theorem card_orbitFin_mul_card_stabilizer (x : X) :
    (orbitFin G x).card * Nat.card (MulAction.stabilizer G x) = Fintype.card G := by
  rw [card_orbitFin, ← Nat.card_eq_fintype_card, Nat.card_coe_set_eq,
    ← MulAction.index_stabilizer, Subgroup.index_mul_card]

variable [Fintype X]

/-- The orbits, as finsets. -/
def orbits : Finset (Finset X) := Finset.univ.image (orbitFin G)

/-- **Cone-point count.** If `n_d` points have a stabiliser of order `d` and they fall into
`c_d` orbits, then `d · n_d = |G| · c_d`.
    TODO upstream: `Mathlib.GroupTheory.GroupAction.Quotient`. -/
theorem mul_card_stabilizer_eq (d : ℕ) :
    d * (Finset.univ.filter fun x : X => Nat.card (MulAction.stabilizer G x) = d).card =
      Fintype.card G *
        ((orbits (G := G) (X := X)).filter fun o => o.card * d = Fintype.card G).card := by
  have hP : ∀ x : X, Nat.card (MulAction.stabilizer G x) = d ↔
      (orbitFin G x).card * d = Fintype.card G := by
    intro x
    have h := card_orbitFin_mul_card_stabilizer (G := G) x
    have hpos : 0 < (orbitFin G x).card :=
      Finset.card_pos.2 ⟨x, mem_orbitFin.2 (MulAction.mem_orbit_self x)⟩
    constructor
    · rintro rfl; exact h
    · intro h'; rw [← h'] at h; exact (Nat.eq_of_mul_eq_mul_left hpos h)
  rw [Finset.card_eq_sum_card_fiberwise (f := orbitFin G)
    (t := (orbits (G := G) (X := X)).filter fun o => o.card * d = Fintype.card G)]
  · rw [Finset.mul_sum, Finset.card_eq_sum_ones (s := Finset.filter _ _), Finset.mul_sum]
    refine Finset.sum_congr rfl fun o ho => ?_
    simp only [Finset.mem_filter, orbits, Finset.mem_image, Finset.mem_univ, true_and] at ho
    obtain ⟨⟨y, rfl⟩, hy⟩ := ho
    have hfib : (Finset.univ.filter fun x : X => Nat.card (MulAction.stabilizer G x) = d).filter
        (fun x => orbitFin G x = orbitFin G y) = orbitFin G y := by
      ext z
      simp only [Finset.mem_filter, Finset.mem_univ, true_and]
      rw [orbitFin_eq_iff]
      constructor
      · exact fun h => h.2
      · intro hz
        refine ⟨(hP z).2 ?_, hz⟩
        rw [orbitFin_eq_iff.2 hz]; exact hy
    rw [hfib, mul_one, mul_comm]; exact hy
  · intro x hx
    simp only [Finset.coe_filter, Set.mem_setOf_eq, Finset.mem_univ, true_and] at hx
    rw [Finset.mem_coe, Finset.mem_filter, orbits, Finset.mem_image]
    exact ⟨⟨x, Finset.mem_univ _, rfl⟩, (hP x).1 hx⟩

/-- The stabiliser of `x` as a finset. -/
def stabFin (x : X) : Finset G := Finset.univ.filter fun g : G => g • x = x

omit [Fintype X] in
theorem card_stabFin (x : X) : (stabFin (G := G) x).card = Nat.card (MulAction.stabilizer G x) := by
  rw [← Nat.card_eq_finsetCard]
  exact Nat.card_congr (Equiv.subtypeEquivRight fun g => by simp [stabFin])

/-- **Burnside double count**: `Σ_g |Fix g| = Σ_x |Stab x|`.
    TODO upstream: `Mathlib.GroupTheory.GroupAction.Quotient`. -/
theorem sum_card_fixed_eq_sum_card_stabFin :
    ∑ g : G, (Finset.univ.filter fun x : X => g • x = x).card =
      ∑ x : X, (stabFin (G := G) x).card := by
  simp only [stabFin, Finset.card_filter]
  exact Finset.sum_comm

/-- **Prime stabilisers.** If every stabiliser has order `1` or `p`, the non-identity fixed-point
counts add up to `(p − 1) · n_p`, where `n_p` is the number of points with stabiliser of order
`p`. -/
theorem sum_card_fixed_ne_one [DecidableEq G] {p : ℕ}
    (hst : ∀ x : X, Nat.card (MulAction.stabilizer G x) = 1 ∨
      Nat.card (MulAction.stabilizer G x) = p) :
    ∑ g ∈ Finset.univ.erase (1 : G), (Finset.univ.filter fun x : X => g • x = x).card =
      (p - 1) * (Finset.univ.filter fun x : X => Nat.card (MulAction.stabilizer G x) = p).card := by
  have hone : (Finset.univ.filter fun x : X => (1 : G) • x = x).card = Fintype.card X := by
    simp
  have htot := sum_card_fixed_eq_sum_card_stabFin (G := G) (X := X)
  rw [← Finset.add_sum_erase _ _ (Finset.mem_univ (1 : G)), hone] at htot
  have hx : ∀ x : X, (stabFin (G := G) x).card =
      1 + if Nat.card (MulAction.stabilizer G x) = p then p - 1 else 0 := by
    intro x
    rw [card_stabFin]
    have hpos : 0 < Nat.card (MulAction.stabilizer G x) := Nat.card_pos
    rcases hst x with h | h <;> split_ifs <;> omega
  simp only [hx, Finset.sum_add_distrib, Finset.sum_const, Finset.card_univ, smul_eq_mul,
    mul_one, Finset.sum_ite] at htot
  rw [Finset.card_filter] at *
  simp only [Finset.sum_boole] at *
  rw [Nat.mul_comm (p - 1)]
  omega

/-- **Cone points from fixed points, prime stabilisers.** If every stabiliser has order `1` or
`p`, then `p · Σ_{g ≠ 1} |Fix g| = (p − 1) · |G| · c_p`, where `c_p` counts the orbits with
stabiliser of order `p`. -/
theorem card_orbits_prime_stabilizer [DecidableEq G] {p : ℕ}
    (hst : ∀ x : X, Nat.card (MulAction.stabilizer G x) = 1 ∨
      Nat.card (MulAction.stabilizer G x) = p) :
    p * ∑ g ∈ Finset.univ.erase (1 : G), (Finset.univ.filter fun x : X => g • x = x).card =
      (p - 1) * (Fintype.card G *
        ((orbits (G := G) (X := X)).filter fun o => o.card * p = Fintype.card G).card) := by
  rw [sum_card_fixed_ne_one hst, ← mul_card_stabilizer_eq, Nat.mul_left_comm]

end OrbitCount
