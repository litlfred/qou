import QOU.MassTheory.WhiteheadBlochClass

/-!
# The Bloch class of an ideal triangulation, and its invariance under the 2–3 move

Bean `qou-qcip` (item 4 of epic `qou-dk7p`: hyperbolic volume via a Bloch-group class
instead of real integrals).

An ideal triangulation of a cusped hyperbolic 3-manifold with tetrahedron shapes
`z : ι → F` defines the class `∑ᵢ [zᵢ]` in the pre-Bloch group `P(F)`. Its volume is
the image of that class under a regulator. This file states the algebraic half of that
recipe over an arbitrary commutative ring (shapes with `z` and `1 − z` units, Suslin's ring
form; division is `Ring.inverse`) and an arbitrary additive target, with no analysis:

* `shapeClass z = ∑ᵢ [zᵢ] ∈ P(F)`.
* `shapeClass_pachner23`: replacing the three tetrahedra of shapes
  `x, y/x, (1 − x)/(1 − y)` by the two of shapes `y, (1 − x⁻¹)/(1 − y⁻¹)`, the shape
  change of a 2–3 Pachner move in Suslin's orientation, leaves the class unchanged.
  This is exactly Suslin's five-term relation, read as a statement about
  triangulations.
* `regVolume reg z := reg (shapeClass z)` for any additive map `reg : P(F) →+ M`, and
  `regVolume_pachner23`: every such "volume" is invariant under the 2–3 move. No
  property of `reg` beyond additivity is used, so the invariance is algebraic; the
  analytic input is entirely in the choice of `reg`.
* `shapeClass_fig8` / `shapeClass_whitehead`: the two-tetrahedron triangulation of
  `S³ ∖ 4₁` (shapes `ζ, ζ`, `ζ² − ζ + 1 = 0`) and the four-tetrahedron triangulation of
  the Whitehead link complement (shapes `i, i, i, i`, `i² = −1`) have classes
  `fig8Class ζ` and `whiteheadClass i`, both in `B(F)` (proved in
  `PreArchimedeanBloch` and `WhiteheadBlochClass`).

## Where the transcendental enters

Only through `reg`. The Bloch–Wigner regulator `D : P(ℂ) →+ ℝ` is
`QOU.Archimedean.NahmRegulator.regulator`, behind `QOU/Transcendental/`, and there
`regulator_fig8Class` gives `D(2[e^{iπ/3}]) = 2·Cl₂(π/3)`. Nothing in this file imports
it. Outside the boundary a volume is therefore the pair (class in `B(F)`, symbol for
its regulator value), in the pattern of `QOU.Core.MassInRing`.

## Geometry

* **The figure-eight.** `figureEight_complement` proves that the complement of the knot is glued from two regular ideal tetrahedra, and
  `figureEight_blochClass` proves that any two ideal tetrahedra which form this complete manifold have the class `fig8Class ζ`. Over a commutative ring,
  `shapeClass_figGluing` derives the class from the gluing equations.
* **The 2–3 move.** Take five points of the projective line over a commutative ring. `ShapedPachnerMove.five_shapes` (`QOU/BraidsAndKnots/PachnerShapes.lean`) proves that
  the shapes of the five tetrahedra on them are the five shapes of `shapeClass_pachner23`, and `shapeClass_five_points` that the two sides have the same class. The move
  does not change the glued space (`Glue.IsMove.exists_homeomorph`).
* **The Whitehead link.** `whitehead_blochClass` proves that the complement of the link is glued from four ideal tetrahedra, and that every complete hyperbolic structure
  formed by them has the class `whiteheadClass i`. Over a commutative ring, `shapeClass_whGluing` derives the class from the gluing equations.

-- Ref: [suslin1991] Suslin, K_3 of a field, and the Bloch group, Trudy Mat. Inst. Steklova 183 (1991) 217-239.
-- Ref: [neumann-zagier1985] Neumann, Zagier, Volumes of hyperbolic three-manifolds, Topology 24 (1985) 307-332.
-- Ref: [thurston1978] Thurston, The Geometry and Topology of Three-Manifolds, ch. 4.
-/

namespace QOU.Archimedean.TriangulationBlochClass

open QOU.Archimedean.PreArchimedeanBloch QOU.Archimedean.WhiteheadBloch

set_option linter.unusedSectionVars false

noncomputable section

variable {F : Type*} [CommRing F] [Nontrivial F] [DecidableEq F]

/-- The class `[z] ∈ P(F)` of one tetrahedron of shape `z`. -/
abbrev cls (z : F) : PreBloch F := (QuotientAddGroup.mk (gen z) : PreBloch F)

/-- **The Bloch class of a shape family** `∑ᵢ [zᵢ] ∈ P(F)`. -/
def shapeClass {ι : Type*} [Fintype ι] (z : ι → F) : PreBloch F :=
  ∑ i, cls (z i)

theorem shapeClass_sum {ι κ : Type*} [Fintype ι] [Fintype κ] (z : ι → F) (w : κ → F) :
    shapeClass (Sum.elim z w) = shapeClass z + shapeClass w := by
  simp [shapeClass, Fintype.sum_sum_type]

/-- A five-term relation vanishes in `P(F)`. -/
theorem fiveRel_mk_eq_zero {x y : F} (h : Admissible x y) :
    (QuotientAddGroup.mk (fiveRel x y) : PreBloch F) = 0 :=
  (QuotientAddGroup.eq_zero_iff _).2 (AddSubgroup.subset_closure ⟨x, y, h, rfl⟩)

/-- **The five-term relation as a 3 ↔ 2 exchange of tetrahedra.** -/
theorem three_eq_two {x y : F} (h : Admissible x y) :
    cls x + cls (y * Ring.inverse x) + cls ((1 - x) * Ring.inverse (1 - y))
      = cls y + cls ((1 - Ring.inverse x) * Ring.inverse (1 - Ring.inverse y)) := by
  have h5 := fiveRel_mk_eq_zero (F := F) h
  simp only [fiveRel, QuotientAddGroup.mk_add, QuotientAddGroup.mk_sub] at h5
  rw [← sub_eq_zero, ← h5]
  abel

/-- **2–3 Pachner invariance of the shape class.** For any shape family `z` of the
untouched tetrahedra, the three-tetrahedron side and the two-tetrahedron side of the move
have the same class in `P(F)`. -/
theorem shapeClass_pachner23 {ι : Type*} [Fintype ι] (z : ι → F) {x y : F}
    (h : Admissible x y) :
    shapeClass (Sum.elim z ![x, y * Ring.inverse x, (1 - x) * Ring.inverse (1 - y)])
      = shapeClass (Sum.elim z ![y, (1 - Ring.inverse x) * Ring.inverse (1 - Ring.inverse y)]) := by
  rw [shapeClass_sum, shapeClass_sum]
  congr 1
  simp only [shapeClass, Fin.sum_univ_three, Fin.sum_univ_two, Matrix.cons_val_zero,
    Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons]
  exact three_eq_two h

/-- The volume of a shape family under a regulator `reg : P(F) →+ M`. -/
def regVolume {M : Type*} [AddCommGroup M] (reg : PreBloch F →+ M)
    {ι : Type*} [Fintype ι] (z : ι → F) : M :=
  reg (shapeClass z)

/-- **Every regulator volume is a 2–3 Pachner invariant.** Only additivity of `reg` is
used. -/
theorem regVolume_pachner23 {M : Type*} [AddCommGroup M] (reg : PreBloch F →+ M)
    {ι : Type*} [Fintype ι] (z : ι → F) {x y : F} (h : Admissible x y) :
    regVolume reg (Sum.elim z ![x, y * Ring.inverse x, (1 - x) * Ring.inverse (1 - y)])
      = regVolume reg (Sum.elim z ![y, (1 - Ring.inverse x) * Ring.inverse (1 - Ring.inverse y)]) := by
  rw [regVolume, regVolume, shapeClass_pachner23 z h]

/-- **Regulator volume is additive** over disjoint unions of tetrahedra. -/
theorem regVolume_sum {M : Type*} [AddCommGroup M] (reg : PreBloch F →+ M)
    {ι κ : Type*} [Fintype ι] [Fintype κ] (z : ι → F) (w : κ → F) :
    regVolume reg (Sum.elim z w) = regVolume reg z + regVolume reg w := by
  rw [regVolume, shapeClass_sum, map_add]; rfl

/-- **The figure-eight triangulation** (two tetrahedra of shape `ζ`) has class
`fig8Class ζ`. -/
theorem shapeClass_fig8 (ζ : F) : shapeClass ![ζ, ζ] = fig8Class ζ := by
  simp [shapeClass, fig8Class, Fin.sum_univ_two, two_nsmul]

theorem shapeClass_fig8_mem_blochGroup {ζ : F} (h : ζ ^ 2 - ζ + 1 = 0) :
    shapeClass ![ζ, ζ] ∈ BlochGroup F := by
  rw [shapeClass_fig8]; exact fig8Class_mem_blochGroup h

/-- **The Whitehead triangulation** (four tetrahedra of shape `i`) has class
`whiteheadClass i`. -/
theorem shapeClass_whitehead (i : F) : shapeClass ![i, i, i, i] = whiteheadClass i := by
  simp only [shapeClass, whiteheadClass, Fin.sum_univ_four, Matrix.cons_val_zero,
    Matrix.cons_val_one, Matrix.cons_val_two, Matrix.cons_val_three, Matrix.head_cons,
    Matrix.tail_cons]
  rw [show (4 : ℕ) = 1 + 1 + 1 + 1 from rfl, add_nsmul, add_nsmul, add_nsmul, one_nsmul]

theorem shapeClass_whitehead_mem_blochGroup {i : F} (h : i ^ 2 = -1) (h2 : IsUnit (2 : F)) :
    shapeClass ![i, i, i, i] ∈ BlochGroup F := by
  rw [shapeClass_whitehead]; exact whiteheadClass_mem_blochGroup h h2

end

end QOU.Archimedean.TriangulationBlochClass
