import QOU.Transcendental.BraidKnotOctonion.EulerMaclaurinFirst.CellDefectBracket
import Mathlib.Analysis.Calculus.MeanValue
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import QOU.Core.KashaevLevelProduct

/-!
# `EulerMaclaurinFirst`, step 4 of 5: `grid_defect_bracket`

Split from `QOU.Transcendental.BraidKnotOctonion.EulerMaclaurinFirst` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 grid_defect_bracket
-/


namespace QOU.Knot

open Real MeasureTheory


/-- **First Euler–Maclaurin correction on a uniform grid.**  For `f` with
    antitone derivative on `[0, nh]`, the right-endpoint Riemann defect is
    bracketed by `h²/2` times the two endpoint Riemann sums of `f′`:

        (h²/2)·Σ_{i<n} f′(x_{i+1})  ≤  Σ_{i<n} ∫_{cell_i} (f(x_{i+1}) − f(u)) du
                                    ≤  (h²/2)·Σ_{i<n} f′(x_i).

    Both envelopes are `(h/2)` times a Riemann sum of `f′` over `[0, nh]`, so
    both converge to `(h/2)·(f(nh) − f(0))` — the first Euler–Maclaurin term. -/
theorem grid_defect_bracket {f f' : ℝ → ℝ} {h : ℝ} (hh : 0 < h) {n : ℕ}
    (hderiv : ∀ x ∈ Set.Icc (0 : ℝ) ((n : ℝ) * h), HasDerivAt f (f' x) x)
    (hanti : AntitoneOn f' (Set.Icc (0 : ℝ) ((n : ℝ) * h))) :
    h ^ 2 / 2 * (∑ i ∈ Finset.range n, f' (((i : ℝ) + 1) * h))
        ≤ ∑ i ∈ Finset.range n,
            ∫ u in ((i : ℝ) * h)..(((i : ℝ) + 1) * h),
              (f (((i : ℝ) + 1) * h) - f u)
      ∧ (∑ i ∈ Finset.range n,
            ∫ u in ((i : ℝ) * h)..(((i : ℝ) + 1) * h),
              (f (((i : ℝ) + 1) * h) - f u))
        ≤ h ^ 2 / 2 * (∑ i ∈ Finset.range n, f' ((i : ℝ) * h)) := by
  have hcell : ∀ i ∈ Finset.range n,
      h ^ 2 / 2 * f' (((i : ℝ) + 1) * h)
          ≤ (∫ u in ((i : ℝ) * h)..(((i : ℝ) + 1) * h),
              (f (((i : ℝ) + 1) * h) - f u))
        ∧ (∫ u in ((i : ℝ) * h)..(((i : ℝ) + 1) * h),
              (f (((i : ℝ) + 1) * h) - f u))
          ≤ h ^ 2 / 2 * f' ((i : ℝ) * h) := by
    intro i hi
    have hi' := Finset.mem_range.mp hi
    have hsub : Set.Icc ((i : ℝ) * h) ((i : ℝ) * h + h)
        ⊆ Set.Icc (0 : ℝ) ((n : ℝ) * h) := by
      refine Set.Icc_subset_Icc (by positivity) ?_
      have hin : ((i : ℝ) + 1) ≤ (n : ℝ) := by exact_mod_cast hi'
      nlinarith
    have heq : (i : ℝ) * h + h = ((i : ℝ) + 1) * h := by ring
    have hres := cell_defect_bracket (f := f) (f' := f') (a := (i : ℝ) * h) hh
      (fun x hx => hderiv x (hsub hx)) (hanti.mono hsub)
    rw [heq] at hres
    exact hres
  constructor
  · rw [Finset.mul_sum]
    exact Finset.sum_le_sum fun i hi => (hcell i hi).1
  · rw [Finset.mul_sum]
    exact Finset.sum_le_sum fun i hi => (hcell i hi).2


end QOU.Knot
