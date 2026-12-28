import QOU.Core.PolygonMoves.Check

/-!
# Two polygons that agree after moves and an affine map

* `SameEdges`: two lists have the same edges, up to the directions.
* `act`: the affine map with integer rows, on points and on edges.
* `cycle`: the edges of the closed polygon with a list of vertices.
* `Agree`: a certificate that two polygons are related. The first one is multiplied by a number and directed as a cycle, then moves are applied. The same is done
  with the second one. The results agree after an affine map. All of this can be decided by integer arithmetic.
-/

set_option autoImplicit false

namespace QOU.Core.PolygonMoves

/-- The same edges, up to the directions. -/
def SameEdges (S T : List Edge) : Prop := (∀ s ∈ S, s ∈ T ∨ (s.2, s.1) ∈ T) ∧ ∀ s ∈ T, s ∈ S ∨ (s.2, s.1) ∈ S

instance (S T : List Edge) : Decidable (SameEdges S T) :=
  have a (S T : List Edge) : Decidable (∀ s ∈ S, s ∈ T ∨ (s.2, s.1) ∈ T) := inferInstance
  haveI := a S T
  haveI := a T S
  instDecidableAnd

/-- An affine map with integer coefficients: three rows and a translation. -/
structure Affine where
  /-- The first row. -/
  r₁ : Pt
  /-- The second row. -/
  r₂ : Pt
  /-- The third row. -/
  r₃ : Pt
  /-- The translation. -/
  t : Pt

/-- The determinant. -/
def Affine.det (A : Affine) : ℤ := dot A.r₁ (cross A.r₂ A.r₃)

/-- The affine map on points. -/
def Affine.act (A : Affine) (p : Pt) : Pt := (dot A.r₁ p + A.t.1, dot A.r₂ p + A.t.2.1, dot A.r₃ p + A.t.2.2)

/-- The affine map on edges. -/
def Affine.map (A : Affine) (S : List Edge) : List Edge := S.map fun s => (A.act s.1, A.act s.2)

/-- The multiplication by a number. -/
def Affine.scale (c : ℤ) : Affine := ⟨(c, 0, 0), (0, c, 0), (0, 0, c), (0, 0, 0)⟩

/-- **The edges of a closed polygon.** -/
def cycle (l : List Pt) : List Edge := l.zip (l.tail ++ l.head?.toList)

/-- **A certificate that two polygons agree after moves and affine maps.** -/
def Agree (P Q : List Edge) (c : ℤ) (p q : List Pt) (ms ns : List Move) (A : Affine) : Prop :=
  c ≠ 0 ∧ A.det ≠ 0 ∧ SameEdges ((Affine.scale c).map P) (cycle p) ∧ SameEdges Q (cycle q) ∧
    ∃ S ∈ run (cycle p) ms, ∃ T ∈ run (cycle q) ns, SameEdges S (A.map T)

instance (P Q : List Edge) (c : ℤ) (p q : List Pt) (ms ns : List Move) (A : Affine) : Decidable (Agree P Q c p q ms ns A) :=
  inferInstanceAs (Decidable (_ ∧ _ ∧ _ ∧ _ ∧ _))

end QOU.Core.PolygonMoves
