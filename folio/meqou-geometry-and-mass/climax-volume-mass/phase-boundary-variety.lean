import Mathlib.Data.Set.Basic
import Mathlib.Algebra.Group.Basic
import Mathlib.Algebra.Ring.Defs
import Mathlib.Algebra.Polynomial.Roots
import Mathlib.MeasureTheory.Measure.Lebesgue.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.LinearCombination


/-!
# QOU.BraidKnot.PhaseBoundaryVariety — the phase-boundary variety

Real realisation.  Shadow prices are real rational functions
`y_λ = P_λ / D_λ` over a finite index set `Λ`, with denominators nonzero on
`Q`.  The pairwise loci `|y_{λ₁}| = |y_{λ₂}|` for `y_{λ₁}² ≢ y_{λ₂}²`
(`tieDiff ≠ 0`) and the zero loci of `u_λ ≢ 0` (`P_λ ≠ 0`) are root sets of
nonzero polynomials, so their union `ℬ` is finite and Lebesgue-null
(`PhaseBoundaryVariety`).

LaTeX: `\label{prop:phase-boundary-variety}`
-/

namespace QOU.BraidKnot

universe u

/-- The pairwise-equality locus
    `ℬ_{λ₁,λ₂} = {q : y_{λ₁}²(q) = y_{λ₂}²(q)}` is cut out by the
    single polynomial equation `y_{λ₁}²(q) - y_{λ₂}²(q) = 0`, hence it
    equals the zero-set of `y_{λ₁}² - y_{λ₂}²` — the algebraic content
    of "Zariski-closed of codimension ≥ 1".

    (The downstream measure-zero claim for the finite union `ℬ`
    additionally requires the variety / measure API for `Q`; it is
    recorded as `phaseBoundary_measure_zero` below.) -/
-- Ref: [leitner2026] climax-volume-mass/local-shadow-ordering
theorem phaseBoundaryLocus_eq_zeroSet {R : Type u} [CommRing R]
    (y₁ y₂ : R → R) :
    {q : R | (y₁ q) ^ 2 = (y₂ q) ^ 2}
      = {q : R | (y₁ q) ^ 2 - (y₂ q) ^ 2 = 0} := by
  ext q
  simp [sub_eq_zero]

/-- A single pairwise locus is the zero set of one function. -/
-- Ref: [leitner2026] climax-volume-mass/local-shadow-ordering
theorem phaseBoundaryLocus_is_zeroSet {R : Type u} [CommRing R]
    (B : Set R) (hB : ∃ (y₁ y₂ : R → R), B = {q : R | (y₁ q) ^ 2 = (y₂ q) ^ 2}) :
    ∃ (f : R → R), B = {q : R | f q = 0} := by
  obtain ⟨y₁, y₂, rfl⟩ := hB
  exact ⟨fun q => (y₁ q) ^ 2 - (y₂ q) ^ 2, by
    ext q; simp [sub_eq_zero]⟩


open Polynomial MeasureTheory

/-- The shadow price `y_λ = P_λ / D_λ` evaluated at `q`. -/
noncomputable def shadowPriceAt (P D : ℝ[X]) (q : ℝ) : ℝ := P.eval q / D.eval q

/-- The cross polynomial `(P₁ D₂)² − (P₂ D₁)²`, whose zero set (where the
    denominators do not vanish) is `{|y₁| = |y₂|}`; it is the zero polynomial
    exactly when `y₁² ≡ y₂²` as rational functions. -/
noncomputable def tieDiff (P₁ D₁ P₂ D₂ : ℝ[X]) : ℝ[X] := (P₁ * D₂) ^ 2 - (P₂ * D₁) ^ 2

/-- The phase-boundary variety in `Q` for shadow prices `y_l = P l / D l`. -/
def phaseBoundary {ι : Type*} (P D : ι → ℝ[X]) (Q : Set ℝ) : Set ℝ :=
  {q | q ∈ Q ∧ ∃ l m, l ≠ m ∧ tieDiff (P l) (D l) (P m) (D m) ≠ 0 ∧
      |shadowPriceAt (P l) (D l) q| = |shadowPriceAt (P m) (D m) q|} ∪
  {q | q ∈ Q ∧ ∃ l, P l ≠ 0 ∧ shadowPriceAt (P l) (D l) q = 0}

theorem tie_isRoot (P₁ D₁ P₂ D₂ : ℝ[X]) (q : ℝ) (h₁ : D₁.eval q ≠ 0) (h₂ : D₂.eval q ≠ 0)
    (h : |shadowPriceAt P₁ D₁ q| = |shadowPriceAt P₂ D₂ q|) :
    (tieDiff P₁ D₁ P₂ D₂).IsRoot q := by
  have hsq : (P₁.eval q / D₁.eval q) ^ 2 = (P₂.eval q / D₂.eval q) ^ 2 :=
    (sq_eq_sq_iff_abs_eq_abs _ _).mpr h
  simp only [IsRoot, tieDiff, eval_sub, eval_pow, eval_mul]
  field_simp at hsq
  linear_combination hsq

/-- A pair with `tieDiff = 0` (`y₁² ≡ y₂²`) is tied at every point of `Q`,
    which is why such pairs are left out of the phase-boundary variety. -/
theorem tied_of_tieDiff_eq_zero (P₁ D₁ P₂ D₂ : ℝ[X]) (h0 : tieDiff P₁ D₁ P₂ D₂ = 0) (q : ℝ)
    (h₁ : D₁.eval q ≠ 0) (h₂ : D₂.eval q ≠ 0) :
    |shadowPriceAt P₁ D₁ q| = |shadowPriceAt P₂ D₂ q| := by
  have he := congrArg (Polynomial.eval q) h0
  simp only [tieDiff, eval_sub, eval_pow, eval_mul, eval_zero] at he
  apply (sq_eq_sq_iff_abs_eq_abs _ _).mp
  unfold shadowPriceAt
  rw [div_pow, div_pow, div_eq_div_iff (pow_ne_zero 2 h₁) (pow_ne_zero 2 h₂)]
  linear_combination he

/-- Roots of a polynomial, when it is nonzero, form a finite set. -/
theorem finite_roots_of_ne (p : ℝ[X]) : {q : ℝ | p ≠ 0 ∧ p.IsRoot q}.Finite := by
  by_cases h : p = 0
  · simp [h]
  · exact (Polynomial.finite_setOf_isRoot h).subset (fun q hq => hq.2)

/-- **The phase-boundary variety is finite** ([`prop:phase-boundary-variety`]),
    hence Lebesgue-null.  `Λ = ι` finite, `y_l = P l / D l`, and `D l` has no
    zero on `Q` (`hD`). -/
-- Ref: [leitner2026] climax-volume-mass/phase-boundary-variety
theorem PhaseBoundaryVariety {ι : Type*} [Fintype ι] (P D : ι → ℝ[X]) (Q : Set ℝ)
    (hD : ∀ l, ∀ q ∈ Q, (D l).eval q ≠ 0) :
    (phaseBoundary P D Q).Finite ∧ volume (phaseBoundary P D Q) = 0 := by
  have hfin : (phaseBoundary P D Q).Finite := by
    apply Set.Finite.union
    · apply Set.Finite.subset (Set.finite_iUnion fun l : ι => Set.finite_iUnion fun m : ι =>
        finite_roots_of_ne (tieDiff (P l) (D l) (P m) (D m)))
      rintro q ⟨hq, l, m, -, hne, habs⟩
      simp only [Set.mem_iUnion]
      exact ⟨l, m, hne, tie_isRoot _ _ _ _ q (hD l q hq) (hD m q hq) habs⟩
    · apply Set.Finite.subset (Set.finite_iUnion fun l : ι => finite_roots_of_ne (P l))
      rintro q ⟨hq, l, hne, hz⟩
      simp only [Set.mem_iUnion]
      refine ⟨l, hne, ?_⟩
      unfold shadowPriceAt at hz
      rcases div_eq_zero_iff.mp hz with h | h
      · exact h
      · exact absurd h (hD l q hq)
  exact ⟨hfin, hfin.measure_zero volume⟩

end QOU.BraidKnot
