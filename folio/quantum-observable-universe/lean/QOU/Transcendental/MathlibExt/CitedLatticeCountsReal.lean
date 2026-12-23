import MathlibExt.CitedLatticeCounts
import Mathlib.Analysis.Convex.Hull
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.MeasureTheory.Integral.Bochner.Basic
import Mathlib.MeasureTheory.Constructions.Pi

/-!
# QOU.Transcendental.MathlibExt.CitedLatticeCountsReal — Real Ehrhart Hypotheses & Watson FCC Integral

Real-convex-hull Ehrhart hypothesis statements (`EhrhartTheorem`, `EhrhartMacdonaldReciprocity`)
and Watson's transcendental FCC Green integral (`WatsonFCC`) behind `QOU/Transcendental/`
(`qou-dk7p`); all combinatorial and `Polynomial ℚ` / `[CommRing R]` lattice counts live in
`MathlibExt/CitedLatticeCounts.lean`.

-- Ref: [beck-robins2015] M. Beck, S. Robins, Computing the Continuous Discretely, 2nd ed. (2015).
-- Ref: [guttmann2010] A. J. Guttmann, J. Phys. A 43 (2010) 305205, §1.1, p. 4 (corrected).
-/

namespace MathlibExt.CitedLattice

open Finset
open scoped Pointwise

/-- Lattice points of the dilate `t • P` of the convex hull of a finite set `S ⊆ ℤᵈ`. -/
def latticePointsDilate {d : ℕ} (S : Finset (Fin d → ℤ)) (t : ℕ) : Set (Fin d → ℤ) :=
  {z | (fun i => (z i : ℝ)) ∈ (t : ℝ) • convexHull ℝ ((fun v : Fin d → ℤ => fun i => (v i : ℝ)) '' S)}

/-- Lattice points of the interior of the dilate. -/
def interiorLatticePointsDilate {d : ℕ} (S : Finset (Fin d → ℤ)) (t : ℕ) : Set (Fin d → ℤ) :=
  {z | (fun i => (z i : ℝ)) ∈
    interior ((t : ℝ) • convexHull ℝ ((fun v : Fin d → ℤ => fun i => (v i : ℝ)) '' S))}

/-- **Ehrhart's theorem** (Beck–Robins Thm. 3.8, p. 84): for an integral convex polytope `P = conv S`
of full dimension `d`, `t ↦ #(tP ∩ ℤᵈ)` is a polynomial of degree `d` on `t ≥ 1`.
Proved in `QOU/MathlibExt/EhrhartTheorem.lean` (`MathlibExt.Ehrhart.ehrhartTheorem`).
Ref: [beck-robins2015] Theorem 3.8. Cited result: beck-robins2015#theorem:3.8 -/
def EhrhartTheorem (d : ℕ) : Prop :=
  ∀ S : Finset (Fin d → ℤ),
    (interior (convexHull ℝ ((fun v : Fin d → ℤ => fun i => (v i : ℝ)) '' S))).Nonempty →
    ∃ p : Polynomial ℚ, p.natDegree = d ∧
      ∀ t : ℕ, 1 ≤ t → ((latticePointsDilate S t).ncard : ℚ) = p.eval (t : ℚ)

/-- **Ehrhart–Macdonald reciprocity** (Beck–Robins Thm. 4.1, p. 106), integral full-dimensional case.
Proved in `QOU/MathlibExt/EhrhartTheorem.lean` (`MathlibExt.Ehrhart.ehrhartMacdonaldReciprocity`).
Ref: [beck-robins2015] Theorem 4.1. Cited result: beck-robins2015#theorem:4.1 -/
def EhrhartMacdonaldReciprocity (d : ℕ) : Prop :=
  ∀ (S : Finset (Fin d → ℤ)) (p : Polynomial ℚ),
    (interior (convexHull ℝ ((fun v : Fin d → ℤ => fun i => (v i : ℝ)) '' S))).Nonempty →
    (∀ t : ℕ, 1 ≤ t → ((latticePointsDilate S t).ncard : ℚ) = p.eval (t : ℚ)) →
    ∀ t : ℕ, 1 ≤ t →
      p.eval (-(t : ℚ)) = (-1) ^ d * ((interiorLatticePointsDilate S t).ncard : ℚ)

/-- FCC structure function `λ(k) = (cos k₁ cos k₂ + cos k₂ cos k₃ + cos k₁ cos k₃)/3`. -/
noncomputable def fccLambda (k : Fin 3 → ℝ) : ℝ :=
  (Real.cos (k 0) * Real.cos (k 1) + Real.cos (k 1) * Real.cos (k 2)
    + Real.cos (k 0) * Real.cos (k 2)) / 3

/-- **Watson's FCC integral**, in the corrected form:
`(2π)⁻³ ∫_{[−π,π]³} dk / (1 − λ(k)) = 9 Γ(1/3)⁶ / (2^{14/3} π⁴) ≈ 1.344661`.
Ref: [guttmann2010] §1.1, p. 4 (corrected). Cited result: arxiv-1004.1435v1#display:p4-watson.
Proved: `MathlibExt.WatsonFCC.watsonFCC` (`QOU/Transcendental/MathlibExt/WatsonFCC.lean`). -/
def WatsonFCC : Prop :=
  (2 * Real.pi)⁻¹ ^ 3 * ∫ k in Set.pi Set.univ (fun _ : Fin 3 => Set.Icc (-Real.pi) Real.pi),
      1 / (1 - fccLambda k)
    = 9 * Real.Gamma (1 / 3) ^ 6 / ((2 : ℝ) ^ ((14 : ℝ) / 3) * Real.pi ^ 4)

end MathlibExt.CitedLattice
