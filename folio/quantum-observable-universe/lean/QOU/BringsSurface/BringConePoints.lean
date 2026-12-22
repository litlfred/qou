import MathlibExt.CosetConeCount
import QOU.BringsSurface.BringRegularMap

/-!
# The cone points of `B/H`, for every subgroup `H` of `S₅`

The darts of Bring's map are the elements of `S₅`.  Its vertices, edges and faces
are the cosets of `⟨S⟩` (order 4), `⟨A⟩` (order 2) and `⟨A S⟩` (order 5), and `S₅`
acts from the left.  So a subgroup `H` acts on the cells, and a cell whose
stabiliser in `H` has order `d > 1` gives a cone point of order `d` of `B/H`.

`cone_points` counts the cone points of every order for every `H` at once, from
the numbers of transpositions, double transpositions, 4-cycles and 5-cycles in
`H`.  No list of subgroups enters.
-/

namespace QOU.Brings.ConePoints

open Equiv Equiv.Perm Subgroup QOU.BringRegularMap

/-- The vertices, edges and faces of Bring's map. -/
abbrev Vtx := Perm (Fin 5) ⧸ zpowers S
/-- The edges. -/
abbrev Edge := Perm (Fin 5) ⧸ zpowers A
/-- The faces. -/
abbrev Face := Perm (Fin 5) ⧸ zpowers (A * S)

/-- The number of elements of `H` of a given cycle type. -/
noncomputable def count (H : Subgroup (Perm (Fin 5))) (m : Multiset ℕ) : ℕ :=
  Nat.card {h : H // (h : Perm (Fin 5)).cycleType = m}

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

end QOU.Brings.ConePoints
