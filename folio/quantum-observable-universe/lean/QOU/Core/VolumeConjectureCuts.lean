import QOU.Core.PolynomialCut
import QOU.Core.AlgebraicRootCut
import QOU.Core.ExpStep
import QOU.Core.PeriodTranscendenceCuts
import Mathlib.RingTheory.Polynomial.Chebyshev

/-!
# QOU.Core.VolumeConjectureCuts — the 4₁ volume conjecture, stated on cuts

**Owner rulings, 2026-12-04**: conjectures are stated on cuts, primary form
(21:01Z, "Adopt all families as drafted"); algebraic quantities stay algebraic
and reach the real place by root isolation (21:56Z, "Cuts and or solutions to
algebraic eqns?"). Bean `qou-tnz2`. Family: Periods.

The pieces, all over `ℚ`:
* `c_N = cos(2π/N)` is the largest root of `cosRootPoly N` (Chebyshev `U` for
  even `N`, the fourth-kind `U_m + U_{m−1}` for odd `N = 2m+1`); its cut
  `cosCut N` is the root-isolation cut on `[1 − 25/N², 1]`.
* `J_N(4₁) = Σ_{k<N} ∏_{j=1}^{k} (2 − 2T_j(c_N))` (the level product of
  `QOU.Core.KashaevLevelProduct`) is the integer polynomial `kashaevPoly N`
  applied to `cosCut N`: `kashaevCut N`.
* `Vol(4₁) = √3·S` and `π` are the period cuts already defined.

**The statement** (`VolumeConjectureFourOneCut`): for rationals `0 < a < b`
with `2πa < Vol(4₁) < 2πb` (witnessed by positivity of `3S² − 4a²π²` and
`4b²π² − 3S²` on probe boxes), eventually `exp(N a) < J_N < exp(N b)`, compared
by rational probes. This is `(2π/N) log J_N → Vol(4₁)` with no `log`, `√` or
`ℝ`. It is a theorem: `volumeConjectureFourOneCut` in
`QOU/Transcendental/Bridges/Periods/VolumeConjectureFourOne.lean` derives it from the
real form (`tendsto_log_kashaev_vol`), with `realise (cosCut N) = cos(2π/N)` for
`N ≥ 4` (`Bridges/Exponential/CosRootOfUnity.lean`).

No `sorry`, no axiom, no `[Coev]`, no empirical input.
-/

namespace QOU.Core.VolumeConjectureCuts

open QOU.Core.LawvereCut QOU.Core.ArchimedeanStep QOU.Core.ConjectureCutForms
open QOU.Core.PolynomialCut QOU.Core.AlgebraicRootCut QOU.Core.ExpStep
open QOU.Core.PeriodConjectureCuts QOU.Core.PeriodTranscendenceCuts Polynomial

/-- The polynomial whose largest root is `cos(2π/N)`. -/
noncomputable def cosRootPoly (N : ℕ) : ℚ[X] :=
  if N % 2 = 0 then Chebyshev.U ℚ ((N / 2 : ℕ) - 1 : ℤ)
  else Chebyshev.U ℚ ((N / 2 : ℕ) : ℤ) + Chebyshev.U ℚ ((N / 2 : ℕ) - 1 : ℤ)

/-- The left end `1 − 25/N²` of the isolating interval. -/
def cosLeft (N : ℕ) : ℚ := 1 - 25 / (N : ℚ) ^ 2

theorem cosLeft_le_one (N : ℕ) : cosLeft N ≤ 1 := by
  unfold cosLeft
  have : (0 : ℚ) ≤ 25 / (N : ℚ) ^ 2 := by positivity
  linarith

/-- The root-isolation cut of `cos(2π/N)`. -/
noncomputable def cosCut (N : ℕ) : Cut ℚ := rootCut (cosRootPoly N) (cosLeft_le_one N)

/-- `J_N(4₁)` as an integer polynomial in `c = cos(2π/N)`. -/
noncomputable def kashaevPoly (N : ℕ) : ℚ[X] :=
  ∑ k ∈ Finset.range N, ∏ j ∈ Finset.Icc 1 k, (2 - 2 * Chebyshev.T ℚ (j : ℤ))

/-- The cut of `J_N(4₁)`: an algebraic number, reached by root isolation. -/
noncomputable def kashaevCut (N : ℕ) : Cut ℚ := polyCut (kashaevPoly N) (cosCut N)

theorem kashaevCut_located (N : ℕ) : (kashaevCut N).Located :=
  polyCut_located _ (rootCut_located _ _)

/-- Strict order of cuts, witnessed by rational probes. -/
def CutLt (c d : Cut ℚ) : Prop := ∃ q r, c.upper q ∧ d.lower r ∧ q < r

/-- A polynomial is positive at a tuple of cuts, witnessed on a probe box. -/
def PolyPos {n : ℕ} (P : MvPolynomial (Fin n) ℚ) (c : Fin n → Cut ℚ) : Prop :=
  ∃ δ : ℚ, 0 < δ ∧ ∃ a b : Fin n → ℚ, ProbeBox c a b ∧
    ∀ y : Fin n → ℚ, (∀ i, a i ≤ y i ∧ y i ≤ b i) → δ ≤ MvPolynomial.eval y P

/-- `3X₁² − 4t²X₀²` at `(π, S)`: positive iff `2πt < √3·S = Vol(4₁)` (for `t ≥ 0`). -/
noncomputable def volAbove (t : ℚ) : MvPolynomial (Fin 2) ℚ :=
  MvPolynomial.C 3 * MvPolynomial.X (1 : Fin 2) ^ 2 -
    MvPolynomial.C (4 * t ^ 2) * MvPolynomial.X (0 : Fin 2) ^ 2

/-- **The 4₁ volume conjecture on cuts.** For rationals `0 < a`, `0 < b` with
`2πa < Vol(4₁) < 2πb`, eventually `exp(N a) < J_N(4₁) < exp(N b)`. -/
def VolumeConjectureFourOneCut : Prop :=
  ∀ a b : ℚ, 0 < a → 0 < b →
    PolyPos (volAbove a) ![piCut, clausenThirdCut] →
    PolyPos (-volAbove b) ![piCut, clausenThirdCut] →
    ∃ N₀ : ℕ, ∀ N, N₀ ≤ N →
      CutLt (expStep ((N : ℚ) * a)).realCut (kashaevCut N) ∧
      CutLt (kashaevCut N) (expStep ((N : ℚ) * b)).realCut

end QOU.Core.VolumeConjectureCuts
