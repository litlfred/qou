import MathlibExt.CosetConeCount
import MathlibExt.SubgroupsS5
import QOU.BringsSurface.BringRegularMap
import Mathlib.Tactic.LinearCombination

/-!
# The cone points of `B/H`, for every subgroup `H` of `S₅`

The darts of Bring's map are the elements of `S₅`.  Its vertices, edges and faces
are the cosets of `⟨S⟩` (order 4), `⟨A⟩` (order 2) and `⟨A S⟩` (order 5), and `S₅`
acts from the left.  So a subgroup `H` acts on the cells, and a cell whose
stabiliser in `H` has order `d > 1` gives a cone point of order `d` of `B/H`.

`cone_points` counts the cone points of every order for every `H` at once, from
the numbers of transpositions, double transpositions, 4-cycles and 5-cycles in
`H`.  `orbifold_euler` is the orbifold Euler characteristic `-6/|H|` of `B/H`,
again for every `H`.  No list of subgroups enters.
-/

namespace QOU.Brings.ConePoints

open Equiv Equiv.Perm Subgroup QOU.BringRegularMap
open SubgroupsS5 (count)

/-- The vertices, edges and faces of Bring's map. -/
abbrev Vtx := Perm (Fin 5) ⧸ zpowers S
/-- The edges. -/
abbrev Edge := Perm (Fin 5) ⧸ zpowers A
/-- The faces. -/
abbrev Face := Perm (Fin 5) ⧸ zpowers (A * S)

/-- The number of cone points of order `d` that the cells `X` contribute to the
quotient by `H`: the orbits of `H` on `X` whose points have a stabiliser of order `d`. -/
def cones (H : Subgroup (Perm (Fin 5))) [Fintype H] (X : Type) [MulAction H X] [Fintype X]
    [DecidableEq X] (d : ℕ) : ℕ :=
  ((OrbitCount.orbits (G := H) (X := X)).filter fun o => o.card * d = Fintype.card H).card

theorem orderOf_S : orderOf S = 4 := by
  rw [orderOf_eq_iff (by norm_num)]; decide +kernel

theorem orderOf_A : orderOf A = 2 := by
  rw [orderOf_eq_iff (by norm_num)]; decide +kernel

theorem orderOf_AS : orderOf (A * S) = 5 := by
  rw [orderOf_eq_iff (by norm_num)]; decide +kernel

theorem card_centralizer {c : Perm (Fin 5)} {n : ℕ}
    (h : (Finset.univ.filter fun g : Perm (Fin 5) => g * c = c * g).card = n) :
    Nat.card (centralizer {c}) = n := by
  rw [← h, ← Nat.card_eq_finsetCard]
  exact Nat.card_congr (Equiv.subtypeEquivRight fun g => by
    rw [mem_centralizer_singleton_iff]; simp)

theorem centralizer_S : Nat.card (centralizer {S}) = 4 := card_centralizer (by decide +kernel)
theorem centralizer_S2 : Nat.card (centralizer {S ^ 2}) = 8 := card_centralizer (by decide +kernel)
theorem centralizer_A : Nat.card (centralizer {A}) = 12 := card_centralizer (by decide +kernel)
theorem centralizer_AS : Nat.card (centralizer {A * S}) = 5 := card_centralizer (by decide +kernel)

theorem card_conj (H : Subgroup (Perm (Fin 5))) {c : Perm (Fin 5)} {m : Multiset ℕ}
    (h : c.cycleType = m) : Nat.card {x : H // IsConj c x} = count H m :=
  Nat.card_congr (Equiv.subtypeEquivRight fun x => by rw [isConj_iff_cycleType_eq, h, eq_comm])

theorem cycleType_S : S.cycleType = {4} := by decide +kernel
theorem cycleType_S2 : (S ^ 2).cycleType = {2, 2} := by decide +kernel
theorem cycleType_A : A.cycleType = {2} := by decide +kernel
theorem cycleType_AS : (A * S).cycleType = {5} := by decide +kernel

theorem mul_cones (H : Subgroup (Perm (Fin 5))) [Fintype H] (X : Type) [MulAction H X] [Fintype X]
    [DecidableEq X] (d : ℕ) :
    Nat.card H * cones H X d = d * Nat.card {x : X // Nat.card (MulAction.stabilizer H x) = d} := by
  rw [cones, Nat.card_eq_fintype_card (α := H), ← OrbitCount.mul_card_stabilizer_eq,
    Nat.card_eq_fintype_card, Fintype.card_subtype]

/-- **The cone points of `B/H`, for every subgroup `H` of `S₅`.**  With `count H`
the number of elements of a cycle type:

* vertices give `4 k(4) / |H|` cone points of order 4 and `(4 k(2,2) - 2 k(4)) / |H|` of order 2;
* edges give `12 k(2) / |H|` of order 2;
* faces give `5 k(5) / |H|` of order 5;
* no other stabiliser is nontrivial. -/
theorem cone_points (H : Subgroup (Perm (Fin 5))) [Fintype H] [Fintype Vtx] [DecidableEq Vtx]
    [Fintype Edge] [DecidableEq Edge] [Fintype Face] [DecidableEq Face] :
    Nat.card H * cones H Vtx 4 = 4 * count H {4} ∧
    Nat.card H * cones H Vtx 2 + 2 * count H {4} = 4 * count H {2, 2} ∧
    Nat.card H * cones H Edge 2 = 12 * count H {2} ∧
    Nat.card H * cones H Face 5 = 5 * count H {5} ∧
    (∀ x : Vtx, Nat.card (MulAction.stabilizer H x) ∈ ({1, 2, 4} : Finset ℕ)) ∧
    (∀ x : Edge, Nat.card (MulAction.stabilizer H x) ∈ ({1, 2} : Finset ℕ)) ∧
    ∀ x : Face, Nat.card (MulAction.stabilizer H x) ∈ ({1, 5} : Finset ℕ) := by
  have v4 := CosetCone.card_stabilizer_full H S
  have v2 := CosetCone.card_stabilizer_four H orderOf_S
  have e2 := CosetCone.card_stabilizer_full H A
  have f5 := CosetCone.card_stabilizer_full H (A * S)
  rw [orderOf_S, centralizer_S, card_conj H cycleType_S] at v4
  rw [centralizer_S, centralizer_S2, card_conj H cycleType_S, card_conj H cycleType_S2] at v2
  rw [orderOf_A, centralizer_A, card_conj H cycleType_A] at e2
  rw [orderOf_AS, centralizer_AS, card_conj H cycleType_AS] at f5
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · rw [mul_cones]; exact v4
  · rw [mul_cones]
    have h : ∀ n a b : ℕ, 4 * n + 4 * a = 8 * b → 2 * n + 2 * a = 4 * b := by omega
    exact h _ _ _ v2
  · rw [mul_cones]; exact e2
  · rw [mul_cones]; exact f5
  · intro x
    obtain ⟨g, rfl⟩ := QuotientGroup.mk_surjective x
    rw [CosetCone.card_stabilizer]
    have h := CosetCone.card_part_dvd H S g
    rw [orderOf_S] at h
    have e : Nat.divisors 4 = {1, 2, 4} := by decide
    exact e ▸ Nat.mem_divisors.2 ⟨h, by norm_num⟩
  · intro x
    obtain ⟨g, rfl⟩ := QuotientGroup.mk_surjective x
    rw [CosetCone.card_stabilizer]
    have h := CosetCone.card_part_dvd H A g
    rw [orderOf_A] at h
    simpa using (Nat.dvd_prime Nat.prime_two).1 h
  · intro x
    obtain ⟨g, rfl⟩ := QuotientGroup.mk_surjective x
    rw [CosetCone.card_stabilizer]
    have h := CosetCone.card_part_dvd H (A * S) g
    rw [orderOf_AS] at h
    simpa using (Nat.dvd_prime Nat.prime_five).1 h

/-! ## The Euler characteristic of `B/H` -/

/-- The number of `H`-orbits on the cells `X`. -/
def orb (H : Subgroup (Perm (Fin 5))) [Fintype H] (X : Type) [MulAction H X] [Fintype X]
    [DecidableEq X] : ℕ :=
  (OrbitCount.orbits (G := H) (X := X)).card

/-- The Euler characteristic of the quotient `B/H`: orbits of vertices, edges and faces. An edge
that an element of `H` reverses is folded at its midpoint, which becomes a further vertex; these
midpoints are the cone points on edges. -/
def chi (H : Subgroup (Perm (Fin 5))) [Fintype H] [Fintype Vtx] [DecidableEq Vtx]
    [Fintype Edge] [DecidableEq Edge] [Fintype Face] [DecidableEq Face] : ℤ :=
  orb H Vtx + cones H Edge 2 - orb H Edge + orb H Face

/-- `|H|` times the number of orbits is the sum of the orders of the stabilisers. -/
theorem mul_orb (H : Subgroup (Perm (Fin 5))) [Fintype H] (X : Type) [MulAction H X] [Fintype X]
    [DecidableEq X] :
    Nat.card H * orb H X = ∑ x : X, Nat.card (MulAction.stabilizer H x) := by
  have hmap : ∀ x ∈ (Finset.univ : Finset X),
      OrbitCount.orbitFin H x ∈ OrbitCount.orbits (G := H) (X := X) := fun x _ =>
    Finset.mem_image.2 ⟨x, Finset.mem_univ _, rfl⟩
  rw [← Finset.sum_fiberwise_of_maps_to hmap, orb, Finset.card_eq_sum_ones, Finset.mul_sum]
  refine Finset.sum_congr rfl fun o ho => ?_
  obtain ⟨y, -, rfl⟩ := Finset.mem_image.1 ho
  have hfib : (Finset.univ.filter fun x : X => OrbitCount.orbitFin H x = OrbitCount.orbitFin H y) =
      OrbitCount.orbitFin H y := by
    ext z
    rw [Finset.mem_filter, OrbitCount.orbitFin_eq_iff]
    exact ⟨fun h => h.2, fun h => ⟨Finset.mem_univ _, h⟩⟩
  rw [hfib, mul_one, Nat.card_eq_fintype_card,
    ← OrbitCount.card_orbitFin_mul_card_stabilizer (G := H) y, ← smul_eq_mul, ← Finset.sum_const]
  refine Finset.sum_congr rfl fun z hz => ?_
  have h1 := OrbitCount.card_orbitFin_mul_card_stabilizer (G := H) y
  have h2 := OrbitCount.card_orbitFin_mul_card_stabilizer (G := H) z
  rw [OrbitCount.orbitFin_eq_iff.2 hz, ← h1] at h2
  exact (Nat.eq_of_mul_eq_mul_left
    (Finset.card_pos.2 ⟨y, OrbitCount.mem_orbitFin.2 (MulAction.mem_orbit_self y)⟩) h2).symm

/-- A sum of stabiliser orders, one order at a time. -/
theorem sum_stab (H : Subgroup (Perm (Fin 5))) [Fintype H] (X : Type) [MulAction H X] [Fintype X]
    [DecidableEq X] (D : Finset ℕ)
    (hD : ∀ x : X, Nat.card (MulAction.stabilizer H x) ∈ insert 1 D) (h1 : 1 ∉ D) :
    ∑ x : X, Nat.card (MulAction.stabilizer H x) =
      Nat.card X + ∑ d ∈ D, (d - 1) *
        Nat.card {x : X // Nat.card (MulAction.stabilizer H x) = d} := by
  have hx : ∀ x : X, Nat.card (MulAction.stabilizer H x) =
      1 + ∑ d ∈ D, if Nat.card (MulAction.stabilizer H x) = d then d - 1 else 0 := by
    intro x
    have hpos : 0 < Nat.card (MulAction.stabilizer H x) := Nat.card_pos
    rw [Finset.sum_ite_eq]
    rcases Finset.mem_insert.1 (hD x) with h | h
    · rw [h, if_neg h1, add_zero]
    · rw [if_pos h]; omega
  rw [Finset.sum_congr rfl fun x _ => hx x, Finset.sum_add_distrib, Finset.sum_comm,
    Finset.sum_const, Finset.card_univ, smul_eq_mul, mul_one, Nat.card_eq_fintype_card (α := X)]
  congr 1
  refine Finset.sum_congr rfl fun d _ => ?_
  rw [← Finset.sum_filter, Finset.sum_const, smul_eq_mul, mul_comm, Nat.card_eq_fintype_card,
    Fintype.card_subtype]

theorem card_cells {c : Perm (Fin 5)} {n m : ℕ} (hc : orderOf c = n) (h : m * n = 120)
    (hn : 0 < n) : Nat.card (Perm (Fin 5) ⧸ zpowers c) = m := by
  have h1 := Subgroup.card_eq_card_quotient_mul_card_subgroup (zpowers c)
  rw [Nat.card_zpowers, hc, Nat.card_eq_fintype_card, Fintype.card_perm, Fintype.card_fin] at h1
  exact Nat.eq_of_mul_eq_mul_right hn (h1.symm.trans h.symm)

/-- **The orbifold Euler characteristic of `B/H`, for every subgroup `H` of `S₅`.** Each cone
point of order `d` removes `1 - 1/d` (times 20 to stay in the integers), and the total is
`χ(B)/|H| = -6/|H|`. -/
theorem orbifold_euler (H : Subgroup (Perm (Fin 5))) [Fintype H] [Fintype Vtx] [DecidableEq Vtx]
    [Fintype Edge] [DecidableEq Edge] [Fintype Face] [DecidableEq Face] :
    (Nat.card H : ℤ) * (20 * chi H - 15 * cones H Vtx 4 - 10 * (cones H Vtx 2 + cones H Edge 2) -
      16 * cones H Face 5) = -120 := by
  obtain ⟨-, -, -, -, hv, he, hf⟩ := cone_points H
  have v := (mul_orb H Vtx).trans (sum_stab H Vtx {2, 4} hv (by decide))
  have e := (mul_orb H Edge).trans (sum_stab H Edge {2} he (by decide))
  have f := (mul_orb H Face).trans (sum_stab H Face {5} hf (by decide))
  rw [card_cells orderOf_S (m := 30) rfl (by norm_num), Finset.sum_pair (by decide)] at v
  rw [card_cells orderOf_A (m := 60) rfl (by norm_num), Finset.sum_singleton] at e
  rw [card_cells orderOf_AS (m := 24) rfl (by norm_num), Finset.sum_singleton] at f
  have c4 := mul_cones H Vtx 4
  have c2 := mul_cones H Vtx 2
  have d2 := mul_cones H Edge 2
  have d5 := mul_cones H Face 5
  rw [chi]
  zify at v e f c4 c2 d2 d5
  push_cast at v e f c4 c2 d2 d5
  linear_combination 20 * v - 20 * e + 20 * f - 15 * c4 - 10 * c2 + 10 * d2 - 16 * d5

end QOU.Brings.ConePoints
