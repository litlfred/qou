/-
  Multi-tetrahedron total volume: strict concavity on the coupled angle-structure
  polytope, and the unique maximiser.  Bean `qou-7425` — the REACHABLE completion
  of `qou-krvm` (ii) for the multi-tetrahedron case.

  WHAT WAS ALREADY DONE (on `main`), AND WHAT THIS ADDS.

  * `QOU.Archimedean.tetVol_strictConcaveOn` (bean `qou-idvt` T3-plumbing): the
    Lobachevsky volume `tetVol` of a SINGLE ideal tetrahedron is strictly concave
    on the open angle simplex `tetSimplex ⊆ ℝ × ℝ`.
  * `QOU.Knot.AngleStructureUniqueness.strictConcaveOn_maximizer_unique` /
    `…strictConcave_symmetric_maximizer_unique` (bean `qou-krvm` (ii), analytic
    half): a strictly concave objective on a convex set has at most one maximiser,
    and — when invariant under a symmetry acting on a stable set — that unique
    maximiser is symmetric.  Instantiated there for the single tetrahedron
    (`tetVol_maximizer_unique`).
  * This file lifts both to the MULTI-tetrahedron coupled polytope: for a finite
    family of tetrahedra whose angle variables live on a convex, coupled domain
    in `ι → ℝ × ℝ` (each block landing in `tetSimplex`), the total volume
    `totalVol x = Σ_i tetVol (x i)` is strictly concave, hence has a unique
    (and, when a symmetry is supplied, symmetric) maximiser.

  THE ARGUMENT for strict concavity of the sum.  A block-separated sum of
  strictly concave functions is strictly concave: for two distinct points `x ≠ y`
  they differ in at least one block `i₀` (`Function.ne_iff`), where the single-tet
  strict concavity `tetVol_strictConcaveOn.2` gives a STRICT inequality, while
  every other block gives `≤` (the concave companion `.concaveOn.2`, valid even
  where the two blocks agree).  `Finset.sum_lt_sum` (all `≤`, one `<`) then makes
  the whole sum strict.  No new analysis is needed — only the block structure of
  the Pi type and the two inequalities already proved for one tetrahedron.

  WHAT IS PROVED, AND WHAT IS NOT.

  * PROVED, sorry-free, GENERIC in the number of tetrahedra:
    `totalVol_strictConcaveOn`, `totalVol_maximizer_unique`,
    `totalVol_symmetric_maximizer_unique`.  These are the multi-tetrahedron
    analytic discharge of `qou-krvm` (ii): the coupled polytope has a unique
    volume maximiser, by strict concavity of the total volume — the correct route,
    since the fixed-locus-is-a-point route is FALSE for m004 (its fixed locus is a
    line; see bean `qou-krvm` and `M004AngleStructure.fixed_iff_line`).

  * PROVED, sorry-free, CONCRETE for m004 (figure-eight = 2 ideal tetrahedra):
    `convex_m004Polytope` and `m004Vol_maximizer_unique`.  The m004 coupled
    polytope is transcribed into `Fin 2 → ℝ × ℝ` (radians) directly from the
    on-`main` SnapPy gluing data (`M004AngleStructure.GA`): its two edge equations,
    after eliminating the third angle `γ = π − α − β` per tetrahedron, reduce to
    the single homogeneous linear constraint `2α₁ + β₁ − α₂ − 2β₂ = 0` (edge₂ is
    the negation of edge₁, matching the rank-3 count).  Homogeneity makes it
    identical in π-units and radians.  Convexity is the intersection of the two
    block simplices with this hyperplane; uniqueness of the volume maximiser is
    then the generic lemma.  `m004_regular_mem` records that the regular ideal
    point `(π/3, π/3)²` is feasible (the on-`main` `GA_regular` / `Positive_regular`
    in radians).

  * NOT PROVED, and NOT claimed (honest gaps, no faked `sorry`):
    1. **The geometric identification (T2).**  That `tetVol = Λ(α)+Λ(β)+Λ(γ)` IS
       the hyperbolic volume of the ideal simplex is a Mostow/Thurston geometric
       fact Mathlib lacks (beans `qou-7y3g`, `qou-idvt` T2).  Everything here is a
       statement about the analytic functional `totalVol`, correct on its own
       terms; nothing supplies the geometric meaning of the maximiser.
    2. **L6a4 / Borromean concrete wiring.**  The generic lemmas apply verbatim to
       any `Fintype ι` (so to the octahedral decomposition), but the concrete
       L6a4 gluing constraints — currently `L6a4AngleStructure.GA` on `Nat → ℝ` in
       π-units — are NOT transcribed into a `Set (ι → ℝ × ℝ)` radian polytope here.
       That transcription (and the proof that each block lands in `tetSimplex`) is
       the remaining wiring; it is mechanical, not open mathematics.
    3. **The symmetry representation.**  `totalVol_symmetric_maximizer_unique` is
       stated for an arbitrary supplied `Representation`; building the concrete
       order-4 m004 symmetry (or the L6a4 group) as a `Representation ℝ G
       (ι → ℝ × ℝ)` is not done here.  It is not needed for m004 uniqueness — the
       strict concavity alone pins the maximiser, without invoking the symmetry.

  Archimedean (ℝ): `tetVol`, the simplex ordering, and Jensen/strict concavity
  live over `ℝ` (§7c) — angles are real.

  -- Ref: [rivin2003] arXiv:math/9907032, Thm 1.4 (uniqueness of the structure
  --      with prescribed dihedral angles — multi-tetrahedron triangulations)
  -- Ref: [rivin1994] https://doi.org/10.2307/2118572 (strict concavity of the
  --      hyperbolic volume on the angle-structure polytope)
  -- Ref: [leitner2026] beans qou-7425, qou-krvm (ii); QOU/Knot/M004AngleStructure.lean
  --      (SnapPy m004 gluing data), QOU/Knot/AngleStructureUniqueness.lean
-/

import Mathlib.Data.Fin.VecNotation
import QOU.Transcendental.BraidKnotOctonion.AngleStructureUniquenessTetVol

namespace QOU.Knot.MultiTetVolumeConcave

open QOU.Archimedean _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller
open QOU.Knot.AngleStructureUniqueness

set_option linter.unusedVariables false

/-! ## The total volume of a coupled family of tetrahedra 

Archimedean step: T3 `totalVol_strictConcaveOn`. The remaining 5 statement(s) of this file are one per module in the `MultiTetVolumeConcave/` chain; import `QOU.Transcendental.BraidKnotOctonion.MultiTetVolumeConcave.M004VolConcaveOn` for all of them.

-/

/-- **Total volume** of a finite family of ideal tetrahedra indexed by `ι`, with
angle coordinates `x i ∈ ℝ × ℝ` (third angle `π − (x i).1 − (x i).2` implicit):
`totalVol x = Σ_i tetVol (x i)`. -/
noncomputable def totalVol {ι : Type*} [Fintype ι] (x : ι → ℝ × ℝ) : ℝ :=
  ∑ i, tetVol (x i)

/-! ## Strict concavity of the total volume on any coupled polytope -/

/-- **The total volume is strictly concave on any convex, block-in-simplex
coupled polytope.**

For a convex feasible set `K ⊆ ι → ℝ × ℝ` on which every tetrahedron's angle
block lands in `tetSimplex`, `totalVol` is `StrictConcaveOn ℝ K`.  This is the key
new lemma of bean `qou-7425`: a block-separated sum of strictly concave functions
is strictly concave.  Two distinct feasible points differ in some block `i₀`,
where single-tet strict concavity gives a strict inequality; every other block
contributes `≤`; `Finset.sum_lt_sum` makes the total strict.

Generic in the number of tetrahedra — no assumption on `ι` beyond finiteness, and
no assumption on `K` beyond convexity and block-membership, so the coupling among
tetrahedra (the edge equations) is carried entirely by `K`. -/
theorem totalVol_strictConcaveOn {ι : Type*} [Fintype ι]
    {K : Set (ι → ℝ × ℝ)} (hK : Convex ℝ K)
    (hmem : ∀ x ∈ K, ∀ i, x i ∈ tetSimplex) :
    StrictConcaveOn ℝ K totalVol := by
  refine ⟨hK, ?_⟩
  intro x hx y hy hxy a b ha hb hab
  obtain ⟨i₀, hi₀⟩ := Function.ne_iff.mp hxy
  simp only [totalVol]
  rw [Finset.smul_sum, Finset.smul_sum, ← Finset.sum_add_distrib]
  apply Finset.sum_lt_sum
  · -- every block: concavity gives `≤`
    intro i _
    have hxi := hmem x hx i
    have hyi := hmem y hy i
    have hcc := (tetVol_strictConcaveOn.concaveOn).2 hxi hyi ha.le hb.le hab
    have hpt : (a • x + b • y) i = a • x i + b • y i := by
      simp only [Pi.add_apply, Pi.smul_apply]
    rw [hpt]; exact hcc
  · -- the differing block `i₀`: strict concavity gives `<`
    refine ⟨i₀, Finset.mem_univ i₀, ?_⟩
    have hxi := hmem x hx i₀
    have hyi := hmem y hy i₀
    have hstrict := tetVol_strictConcaveOn.2 hxi hyi hi₀ ha hb hab
    have hpt : (a • x + b • y) i₀ = a • x i₀ + b • y i₀ := by
      simp only [Pi.add_apply, Pi.smul_apply]
    rw [hpt]; exact hstrict

/-! ## Unique maximiser of the coupled total volume -/

/-- The m004 coupled angle polytope (open, radians): both tetrahedron blocks in
the open simplex, cut by the single reduced edge equation. -/
def m004Polytope : Set (Fin 2 → ℝ × ℝ) :=
  {x | (∀ i, x i ∈ tetSimplex) ∧
        2 * (x 0).1 + (x 0).2 - (x 1).1 - 2 * (x 1).2 = 0}

/-- The regular ideal tetrahedron block `(π/3, π/3)` (third angle `π/3`) lies in
the open angle simplex. -/
theorem regTet_mem : ((Real.pi / 3, Real.pi / 3) : ℝ × ℝ) ∈ tetSimplex :=
  ⟨by positivity, by positivity, by linarith [Real.pi_pos]⟩

/-- **The regular ideal point is feasible for m004** — two regular ideal
tetrahedra `(π/3, π/3)²`, the radian image of the on-`main` `GA_regular` /
`Positive_regular`.  A concrete sanity anchor that `m004Polytope` is nonempty and
faithfully transcribes the gluing data. -/
theorem m004_regular_mem :
    (![(Real.pi / 3, Real.pi / 3), (Real.pi / 3, Real.pi / 3)] : Fin 2 → ℝ × ℝ)
      ∈ m004Polytope := by
  refine ⟨fun i => ?_, ?_⟩
  · fin_cases i <;> simpa using regTet_mem
  · simp only [Matrix.cons_val_zero, Matrix.cons_val_one]
    ring


end QOU.Knot.MultiTetVolumeConcave
