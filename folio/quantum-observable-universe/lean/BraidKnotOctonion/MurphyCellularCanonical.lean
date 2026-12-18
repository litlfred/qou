import BraidKnotOctonion.MurphyCellular
import BraidKnotOctonion.MurphyBasisCanonical

/-!
# The cellular structure on the canonical Hecke presentations A and C

`MurphyCellular` proves the cellular rule for the Murphy basis of the `Fin n` Iwahori
presentation `QOU.Hecke.IwahoriHecke K Q n`. This file carries it along any `K`-algebra
isomorphism `e : B ≃ₐ[K] IwahoriHecke K Q n`, and then specialises to the two canonical
presentations of the 2026-12-07 owner ruling:

* **C**, `QOU.SchurWeyl.Hecke K q qi n` with `q · qi = 1`, along
  `Sl3AltIwahori.toIwahoriSq` (`σ_i ↦ −q · T_i`, at `Q = qi²`);
* **A**, `IwahoriHeckeOfSn K q (n + 1)` (presentation A at `strandMatrix (n + 1)`), along
  `BraidKnot.Hecke.algEquiv` (`T_i ↦ T_i`, at the same `q`).

These are the isomorphisms along which `MurphyBasisCanonical` carries the Murphy basis, so the
transported Murphy elements below are exactly the vectors of `MurphyBasisCanonical.murphyBasis`
and `MurphyBasisCanonical.murphyBasisT`.

An algebra isomorphism carries products, sums and scalar multiples, so the cellular rule and the
description of the ideal above a shape hold verbatim on `B`: nothing new is proved here; the
content is the transport (bean `qou-img9`, plan §7 step 1).

Ring-first: any commutative ring, `q` a unit, no division.

-- Ref: [mathas1999] Mathas (1999), Theorem 3.20, p. 35; Graham–Lehrer, Invent. Math. 123 (1996)
-/

namespace QOU.BraidKnot.MurphyCellularCanonical

open QOU.BraidKnot.RowStandardTableau
open QOU.BraidKnot.PartitionLexWellFounded (PartOf lexGtOn)
open QOU.BraidKnot.MurphySpanning (mStar idealAbove)
open QOU.BraidKnot.MurphyCellular (shapeOf cellular_left cellular_right idealAbove_eq_span_image)

variable {n : ℕ} (K : Type*) [CommRing K]

/-! ### 1. Transport along any algebra isomorphism -/

section Transport

variable (Q : K) {B : Type*} [Ring B] [Algebra K B]
  (e : B ≃ₐ[K] QOU.Hecke.IwahoriHecke K Q n)

/-- **The Murphy element `m_{st}` on `B`**: the image of `m_{st}` under `e⁻¹`. -/
noncomputable def mStarT (μ : PartOf (n + 1)) (s t : Specht.Tableau μ.1) : B :=
  e.symm (mStar K Q μ.1 μ.2 s t)

/-- **The ideal above `λ` on `B`**: the preimage of `H^{>λ}` under `e`. -/
noncomputable def idealAboveT (μ : PartOf (n + 1)) : Submodule K B :=
  (idealAbove K Q μ).comap e.toLinearMap

theorem mem_idealAboveT {μ : PartOf (n + 1)} {y : B} :
    y ∈ idealAboveT K Q e μ ↔ e y ∈ idealAbove K Q μ := Iff.rfl

variable [Invertible Q]

/-- **The cellular rule on `B`, left action.** -/
theorem cellular_left_transport (μ : PartOf (n + 1)) (X : B) (s : Specht.Tableau μ.1) :
    ∃ r : {u : Specht.Tableau μ.1 // IsStandard u} → K, ∀ t : Specht.Tableau μ.1,
      X * mStarT K Q e μ s t - ∑ u, r u • mStarT K Q e μ u.1 t ∈ idealAboveT K Q e μ := by
  obtain ⟨r, hr⟩ := cellular_left K Q μ (e X) s
  refine ⟨r, fun t => ?_⟩
  rw [mem_idealAboveT]
  simpa [mStarT, map_sub, map_mul, map_sum, map_smul] using hr t

/-- **The cellular rule on `B`, right action.** -/
theorem cellular_right_transport (μ : PartOf (n + 1)) (X : B) (t : Specht.Tableau μ.1) :
    ∃ r : {u : Specht.Tableau μ.1 // IsStandard u} → K, ∀ s : Specht.Tableau μ.1,
      mStarT K Q e μ s t * X - ∑ u, r u • mStarT K Q e μ s u.1 ∈ idealAboveT K Q e μ := by
  obtain ⟨r, hr⟩ := cellular_right K Q μ (e X) t
  refine ⟨r, fun s => ?_⟩
  rw [mem_idealAboveT]
  simpa [mStarT, map_sub, map_mul, map_sum, map_smul] using hr s

/-- **The ideal above `λ` on `B` is spanned by the transported Murphy basis vectors of the
shapes `>_lex λ`.** -/
theorem idealAboveT_eq_span_image (μ : PartOf (n + 1)) :
    idealAboveT K Q e μ
      = Submodule.span K
          ((QOU.BraidKnot.MurphyBasis.murphyBasis (n := n) K Q).map e.symm.toLinearEquiv ''
            {x | lexGtOn (n + 1) (shapeOf x) μ}) := by
  rw [idealAboveT, idealAbove_eq_span_image]
  have h : (Submodule.span K (QOU.BraidKnot.MurphyBasis.murphyBasis (n := n) K Q ''
        {x | lexGtOn (n + 1) (shapeOf x) μ})).comap e.toLinearMap
      = (Submodule.span K (QOU.BraidKnot.MurphyBasis.murphyBasis (n := n) K Q ''
        {x | lexGtOn (n + 1) (shapeOf x) μ})).map e.symm.toLinearEquiv.toLinearMap := by
    ext y
    constructor
    · intro hy
      exact ⟨e y, hy, by simp⟩
    · rintro ⟨z, hz, rfl⟩
      simpa [Submodule.mem_comap] using hz
  rw [h, Submodule.map_span, ← Set.image_comp]
  congr 1

end Transport

/-! ### 2. Presentation C: `SchurWeyl.Hecke K q qi n` -/

section C

variable {q qi : K} (hqi : q * qi = 1)

/-- **The cellular rule on presentation C** (`σ`-form, `q · qi = 1`), for the Murphy elements
carried along `toIwahoriSq` at `Q = qi²`. -/
theorem cellular_left_C (μ : PartOf (n + 1)) (X : QOU.SchurWeyl.Hecke K q qi n)
    (s : Specht.Tableau μ.1) :
    ∃ r : {u : Specht.Tableau μ.1 // IsStandard u} → K, ∀ t : Specht.Tableau μ.1,
      X * mStarT K (qi ^ 2) (QOU.BraidKnot.Sl3AltIwahori.toIwahoriSq K n hqi) μ s t
        - ∑ u, r u • mStarT K (qi ^ 2) (QOU.BraidKnot.Sl3AltIwahori.toIwahoriSq K n hqi) μ u.1 t
        ∈ idealAboveT K (qi ^ 2) (QOU.BraidKnot.Sl3AltIwahori.toIwahoriSq K n hqi) μ := by
  letI := QOU.BraidKnot.MurphyBasisCanonical.invertibleSq K hqi
  exact cellular_left_transport K (qi ^ 2) _ μ X s

/-- **On presentation C the ideal above `λ` is spanned by the C-side Murphy basis vectors**
(`MurphyBasisCanonical.murphyBasis`) of the shapes `>_lex λ`. -/
theorem idealAboveC_eq_span_image (μ : PartOf (n + 1)) :
    idealAboveT K (qi ^ 2) (QOU.BraidKnot.Sl3AltIwahori.toIwahoriSq K n hqi) μ
      = Submodule.span K (QOU.BraidKnot.MurphyBasisCanonical.murphyBasis K hqi ''
          {x | lexGtOn (n + 1) (shapeOf x) μ}) := by
  letI := QOU.BraidKnot.MurphyBasisCanonical.invertibleSq K hqi
  rw [idealAboveT_eq_span_image]
  rfl

end C

/-! ### 3. Presentation A: `IwahoriHeckeOfSn K q (n + 1)` -/

section A

variable (q : K) [Invertible q]

/-- **The cellular rule on presentation A** (T-form at `strandMatrix (n + 1)`), for the Murphy
elements carried along `BraidKnot.Hecke.algEquiv`. -/
theorem cellular_left_A (μ : PartOf (n + 1))
    (X : QOU.IwahoriHecke.TypeA.IwahoriHeckeOfSn K q (n + 1)) (s : Specht.Tableau μ.1) :
    ∃ r : {u : Specht.Tableau μ.1 // IsStandard u} → K, ∀ t : Specht.Tableau μ.1,
      X * mStarT K q (QOU.BraidKnot.Hecke.algEquiv K q n) μ s t
        - ∑ u, r u • mStarT K q (QOU.BraidKnot.Hecke.algEquiv K q n) μ u.1 t
        ∈ idealAboveT K q (QOU.BraidKnot.Hecke.algEquiv K q n) μ :=
  cellular_left_transport K q _ μ X s

/-- **On presentation A the ideal above `λ` is spanned by the A-side Murphy basis vectors**
(`MurphyBasisCanonical.murphyBasisT`) of the shapes `>_lex λ`. -/
theorem idealAboveA_eq_span_image (μ : PartOf (n + 1)) :
    idealAboveT K q (QOU.BraidKnot.Hecke.algEquiv K q n) μ
      = Submodule.span K (QOU.BraidKnot.MurphyBasisCanonical.murphyBasisT (n := n) K q ''
          {x | lexGtOn (n + 1) (shapeOf x) μ}) := by
  rw [idealAboveT_eq_span_image]
  rfl

end A

end QOU.BraidKnot.MurphyCellularCanonical
