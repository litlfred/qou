import QOU.Nuclear.StraightContactsFCC
import Mathlib.Algebra.Group.Equiv.Basic

/-!
# The point reflection of the Borromean rings, and the FCC lattice

Three equal ellipses, one in each coordinate plane, with the long axis moving on cyclically, are the
usual symmetric form of the Borromean rings (a standard fact, not proved here). A point of ring `i`
is given by a point `(c, s)` of the unit circle, and its direction of travel by `(-s, c)`.

`point_reflection` proves three things.

1. The reflection `p ↦ -p` takes each ring to itself and keeps its direction. The half turn about a
   coordinate axis also takes each ring to itself, but reverses two of them. The third turn about the
   diagonal moves the rings on cyclically.
2. Put a copy of the rings at every point of a packing, turned in space in any way. If the reflection
   of each copy keeps the contacts of its point, then the points are on the FCC lattice.
3. The FCC lattice has this property, however the copies are turned.

That the contacts of a nucleon respect this reflection is a premise (named choice N48), not a result.
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Nuclear.BorromeanPointReflection

open StraightContactsFCC

section Rings

variable {R : Type*} [CommRing R]

/-- Ring `i` with half-axes `a`, `b`, at the point `(c, s)` of the circle. -/
def ring (a b : R) (i : Fin 3) (c s : R) : R × R × R :=
  match i with
  | 0 => (0, a * c, b * s)
  | 1 => (b * s, 0, a * c)
  | 2 => (a * c, b * s, 0)

/-- All points of ring `i`. -/
def ellipse (a b : R) (i : Fin 3) : Set (R × R × R) :=
  {p | ∃ c s : R, c * c + s * s = 1 ∧ p = ring a b i c s}

/-- The half turn about the first axis. -/
def half (p : R × R × R) : R × R × R := (p.1, -p.2.1, -p.2.2)

/-- The third turn about the diagonal. -/
def third (p : R × R × R) : R × R × R := (p.2.1, p.2.2, p.1)

theorem neg_ring (a b : R) (i : Fin 3) (c s : R) : -ring a b i c s = ring a b i (-c) (-s) := by
  fin_cases i <;> simp [ring]

/-- The reflection takes each ring onto itself. -/
theorem neg_ellipse (a b : R) (i : Fin 3) : (fun p => -p) '' ellipse a b i = ellipse a b i := by
  ext p
  constructor
  · rintro ⟨_, ⟨c, s, h, rfl⟩, rfl⟩
    exact ⟨-c, -s, by rw [← h]; exact congrArg₂ _ (neg_mul_neg c c) (neg_mul_neg s s),
      neg_ring a b i c s⟩
  · rintro ⟨c, s, h, rfl⟩
    exact ⟨ring a b i (-c) (-s),
      ⟨-c, -s, by rw [← h]; exact congrArg₂ _ (neg_mul_neg c c) (neg_mul_neg s s), rfl⟩, by
      simp [neg_ring]⟩

end Rings

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- The contacts of `u` are kept by the reflection of the copy of the rings turned by `A`: turn
back, reflect, turn again. -/
def Kept (S : Set (R × R × R)) (A : (R × R × R) ≃+ (R × R × R)) (u : R × R × R) : Prop :=
  ∀ v ∈ S, StraightContactsFCC.sq (u - v) = 2 → u + A (-A.symm (v - u)) ∈ S

omit [LinearOrder R] [IsStrictOrderedRing R] in
/-- How the copy is turned does not matter. -/
theorem turned_away (A : (R × R × R) ≃+ (R × R × R)) (u v : R × R × R) :
    u + A (-A.symm (v - u)) = u + (u - v) := by
  rw [map_neg, AddEquiv.apply_symm_apply, neg_sub]

/-- **The point reflection of the Borromean rings and the FCC lattice.** -/
theorem point_reflection :
    (∀ (a b : R) (i : Fin 3),
      ((fun p => -p) '' ellipse a b i = ellipse a b i ∧
        ∀ c s, -ring a b i c s = ring a b i (-c) (-s) ∧
          -ring a b i (-s) c = ring a b i (-(-s)) (-c)) ∧
      ∀ c s, (half (ring a b 0 c s) = ring a b 0 (-c) (-s) ∧
          half (ring a b 1 c s) = ring a b 1 (-c) s ∧
          half (ring a b 2 c s) = ring a b 2 c (-s)) ∧
        third (ring a b 0 c s) = ring a b 2 c s ∧
        third (ring a b 1 c s) = ring a b 0 c s ∧
        third (ring a b 2 c s) = ring a b 1 c s) ∧
    (∀ (S : Set (R × R × R)) (A : R × R × R → (R × R × R) ≃+ (R × R × R)),
      (∀ u ∈ S, ∀ v ∈ S, u ≠ v → 2 ≤ StraightContactsFCC.sq (u - v)) → (∀ u ∈ S, Kept S (A u) u) →
      (∀ s ∈ S, Relation.ReflTransGen (Touch S) (0, 0, 0) s) → Tet S 0 0 0 → S ⊆ fcc) ∧
    ∀ (A : (R × R × R) ≃+ (R × R × R)), ∀ u ∈ (fcc : Set (R × R × R)), Kept fcc A u := by
  refine ⟨fun a b i => ⟨⟨neg_ellipse a b i, fun c s => ⟨neg_ring a b i c s, neg_ring a b i (-s) c⟩⟩,
    fun c s => ?_⟩, fun S A ap k j t => ?_, fun A u hu v hv d => ?_⟩
  · simp [ring, half, third]
  · refine on_fcc ⟨ap, fun u hu v hv d => ?_⟩ t j
    rw [← turned_away (A u) u v]
    exact k u hu v hv d
  · rw [turned_away]
    exact fcc_packing.straight u hu v hv d

end QOU.Nuclear.BorromeanPointReflection
