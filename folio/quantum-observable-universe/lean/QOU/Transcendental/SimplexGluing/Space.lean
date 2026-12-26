import QOU.Core.SimplexGluing
import Mathlib.Topology.Algebra.Order.Group
import Mathlib.Topology.Constructions

/-!
# SimplexGluing: the glued space

`Space G R c`: simplices glued along faces (`QOU.Core.SimplexGluing`), with coordinates in `R`, as a
topological space: the quotient of the disjoint union of the simplices, each with the topology of its
coordinates and with only the points that have at least `c` nonzero coordinates.

* `Glue.isOpen_nbhdSet`: the image of a small neighbourhood of a class is open.

`R` is any ordered commutative ring with its order topology; `R = ℝ` gives the usual glued space.

Archimedean step: T3 `Glue.isOpen_nbhdSet`
-/

set_option autoImplicit false

namespace QOU.Core.SimplexGluing

variable {T I : Type*} [Fintype I] [DecidableEq I]

instance {R : Type*} [CommRing R] [LinearOrder R] [TopologicalSpace R] {c : ℕ} :
    TopologicalSpace (Point I R c) := .induced Point.coord inferInstance

/-- The points of all simplices, as a disjoint union. -/
abbrev Total (T I R : Type*) [Fintype I] [DecidableEq I] [CommRing R] [LinearOrder R] (c : ℕ) :=
  Σ _ : T, Point I R c

namespace Glue

/-- **The glued space.** -/
def Space (G : Glue T I) (R : Type*) [CommRing R] [LinearOrder R] (c : ℕ) : Type _ :=
  Quot fun a b : Total T I R c => Rel G (a.1, a.2) (b.1, b.2)

variable {R : Type*} [CommRing R] [LinearOrder R] {c : ℕ} {G : Glue T I}

instance [TopologicalSpace R] : TopologicalSpace (Space G R c) :=
  inferInstanceAs (TopologicalSpace (Quot _))

/-- The point of the glued space at a point of a simplex. -/
def pt (G : Glue T I) (t : T) (p : Point I R c) : Space G R c := Quot.mk _ ⟨t, p⟩

/-- The points of the glued space near a class. -/
def nbhdSet (G : Glue T I) (ε : R) (t : T) (p : Point I R c) : Set (Space G R c) :=
  {y | ∃ s q, (s, q) ∈ nbhd G ε (t, p) ∧ pt G s q = y}

/-- **Small neighbourhoods are open**, contain their centre, and a point lies in one exactly when its
representatives do. Two points are equal exactly when they are glued. -/
theorem isOpen_nbhdSet [IsStrictOrderedRing R] [TopologicalSpace R] [OrderTopology R] :
    (∀ (s t : T) (q p : Point I R c), pt G s q = pt G t p ↔ Rel G (s, q) (t, p)) ∧
    ∀ (ε : R) (t : T) (p : Point I R c), 0 < ε → Small ε p →
      IsOpen (nbhdSet G ε t p) ∧ pt G t p ∈ nbhdSet G ε t p ∧
      ∀ s q, pt G s q ∈ nbhdSet G ε t p ↔ (s, q) ∈ nbhd G ε (t, p) := by
  have heq : ∀ (s t : T) (q p : Point I R c), pt G s q = pt G t p ↔ Rel G (s, q) (t, p) := by
    intro s t q p
    refine ⟨fun h => ?_, fun h => Quot.sound h⟩
    have e : Equivalence fun a b : Total T I R c => Rel G (a.1, a.2) (b.1, b.2) :=
      ⟨fun a => Rel.refl _, Rel.symm, Rel.trans⟩
    exact e.eqvGen_iff.1 (Quot.eqvGen_exact h)
  refine ⟨heq, fun ε t p hε hs => ?_⟩
  have hmem : ∀ s q, pt G s q ∈ nbhdSet G ε t p ↔ (s, q) ∈ nbhd G ε (t, p) := by
    refine fun s q => ⟨?_, fun h => ⟨s, q, h, rfl⟩⟩
    rintro ⟨s', q', h, e⟩
    exact (near_mem_of_rel hs ((heq _ _ _ _).1 e)).1 h
  refine ⟨?_, ⟨t, p, mem_nbhd hε _, rfl⟩, hmem⟩
  change IsOpen (Quot.mk _ ⁻¹' nbhdSet G ε t p)
  refine isOpen_sigma_iff.2 fun s => ?_
  have h : Sigma.mk s ⁻¹' (Quot.mk _ ⁻¹' nbhdSet G ε t p) =
      ⋃ p' : {p' : Point I R c // Rel G (t, p) (s, p')},
        ⋂ i, {q : Point I R c | |p'.1.coord i - q.coord i| < ε} := by
    ext q
    rw [Set.mem_iUnion]
    refine (hmem s q).trans ⟨?_, ?_⟩
    · rintro ⟨p', h, hn⟩
      exact ⟨⟨p', h⟩, Set.mem_iInter.2 hn⟩
    · rintro ⟨⟨p', h⟩, hn⟩
      exact ⟨p', h, fun i => Set.mem_iInter.1 hn i⟩
  rw [h]
  refine isOpen_iUnion fun p' => isOpen_iInter_of_finite fun i => ?_
  have hc : Continuous fun q : Point I R c => q.coord i :=
    (continuous_apply i).comp continuous_induced_dom
  exact isOpen_lt (continuous_const.sub hc).abs continuous_const

end Glue

end QOU.Core.SimplexGluing
