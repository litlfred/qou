import QOU.Core.PolynomialCut
import QOU.Transcendental.Realisation.CutArithmeticRealisation
import Mathlib.Topology.Algebra.Polynomial

/-!
# QOU.Transcendental.Realisation.PolynomialCutRealisation — `P(c)` realises to `P(x)`

Bean `qou-tnz2`. The real point of `polyCut P c` is `P` evaluated at the real
point of `c` (`realise_polyCut`), by continuity of polynomials and density of `ℚ`.

Archimedean step: T2 realise_polyCut

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.Transcendental.Realisation.PolynomialCutRealisation

open QOU.Core.LawvereCut QOU.Core.PolynomialCut Polynomial
open QOU.Transcendental.Realisation.CutRealisation
open QOU.Transcendental.Realisation.CutArithmeticRealisation

/-- A rational point of `[a, b]` within `η` of `x ∈ [a, b]`. -/
theorem exists_rat_near {a b : ℚ} {x η : ℝ} (ha : (a : ℝ) ≤ x) (hb : x ≤ b) (hη : 0 < η) :
    ∃ y : ℚ, a ≤ y ∧ y ≤ b ∧ |(y : ℝ) - x| < η := by
  obtain ⟨r, hr1, hr2⟩ := exists_rat_btwn (show x - η < x + η by linarith)
  refine ⟨max a (min b r), le_max_left _ _, max_le (by exact_mod_cast ha.trans hb) (min_le_left _ _), ?_⟩
  push_cast
  have hrx : |(r : ℝ) - x| < η := abs_sub_lt_iff.mpr ⟨by linarith, by linarith⟩
  refine lt_of_le_of_lt ?_ hrx
  rcases le_total (r : ℝ) b with h1 | h1
  · rw [min_eq_right h1]
    rcases le_total (a : ℝ) r with h2 | h2
    · rw [max_eq_right h2]
    · rw [max_eq_left h2, abs_of_nonpos (by linarith), abs_of_nonpos (by linarith)]; linarith
  · rw [min_eq_left h1, max_eq_right (ha.trans hb), abs_of_nonneg (by linarith),
      abs_of_nonneg (by linarith)]; linarith

theorem realise_polyCut (P : ℚ[X]) (c : Cut ℚ) (hc : c.Located) :
    realise (polyCut P c) (polyCut_located P hc) =
      (P.map (algebraMap ℚ ℝ)).eval (realise c hc) := by
  apply realise_eq_of_realPoint
  set Q := P.map (algebraMap ℚ ℝ)
  set x := realise c hc
  have sc := realise_spec c hc
  have key : ∀ q : ℚ, Q.eval (q : ℝ) = ((P.eval q : ℚ) : ℝ) := fun q => by
    simp only [Q, eval_map]
    exact Polynomial.eval₂_at_apply (algebraMap ℚ ℝ) q
  have hcont := Q.continuous.continuousAt (x := x)
  rw [Metric.continuousAt_iff] at hcont
  constructor
  · rintro r ⟨a, b, ha, hb, hr⟩
    by_contra hlt
    push_neg at hlt
    obtain ⟨η, hη, hη'⟩ := hcont ((r : ℝ) - Q.eval x) (by linarith)
    obtain ⟨y, hy1, hy2, hy⟩ := exists_rat_near (sc.1 a ha) (sc.2 b hb) hη
    have h1 := hη' (by rw [Real.dist_eq]; exact hy)
    rw [Real.dist_eq, key] at h1
    have h2 : (r : ℝ) ≤ ((P.eval y : ℚ) : ℝ) := by exact_mod_cast hr y hy1 hy2
    have := (abs_lt.mp h1).2
    linarith
  · rintro s ⟨a, b, ha, hb, hs⟩
    by_contra hlt
    push_neg at hlt
    obtain ⟨η, hη, hη'⟩ := hcont (Q.eval x - (s : ℝ)) (by linarith)
    obtain ⟨y, hy1, hy2, hy⟩ := exists_rat_near (sc.1 a ha) (sc.2 b hb) hη
    have h1 := hη' (by rw [Real.dist_eq]; exact hy)
    rw [Real.dist_eq, key] at h1
    have h2 : ((P.eval y : ℚ) : ℝ) ≤ (s : ℝ) := by exact_mod_cast hs y hy1 hy2
    have := (abs_lt.mp h1).1
    linarith

end QOU.Transcendental.Realisation.PolynomialCutRealisation
