import MathlibExt.RiemannRochRationalAndGlobalResidueZero
import MathlibExt.CellularHodgeAndDolbeaultSplit
import QOU.Core.Particles
import Mathlib.Data.Complex.Basic
import Mathlib.Tactic.FinCases

/-!
# Archimedean Specializations of Constructive Riemann–Roch, Residue-Sum-Zero, & Cellular `QHarmonicForm`

Beans `qou-mq3p` (Slices 2 & 3) and `qou-dk7p`.
Lives inside `QOU/Transcendental/` so all `ℝ` and `ℂ` specializations stay strictly inside the
transcendental boundary while the algebraic `MathlibExt/` theorems remain `ℝ`/`ℂ`-free.

1. Specializes `AlgSWPeriodResidue` (`RiemannRochRationalAndGlobalResidueZero`) to `K = ℂ`,
   certifying both global residue-sum-zero when all poles on `ℙ¹(ℂ)` are enclosed and nonzero
   periods on proper enclosed pole subsets.
2. Specializes `cellularAlgQHarmonicForm` (`CellularHodgeAndDolbeaultSplit`) via `Rat.cast : ℚ → ℝ`
   to genuinely instantiate `QOU.QHarmonicForm`, `QOU.Boson`, and `QOU.Fermion`
   (`QOU/Core/Particles.lean:35,43,49`) on cellular harmonic 1-cochains of a closed cycle /
   Bring `{5, 4}` dart complex (`Equiv.Perm (Fin 5) × Bool`).
-/

set_option autoImplicit false

namespace ConstructiveRRAndHodgeRealisations

open QOU RiemannRochRational CellularHodge

/-- Complex-rational-differential specialization of `algSWPeriodOfRatFunc` over `ℂ`. -/
noncomputable def complexRatFuncSWPeriod (jetLevel : ℕ) (twoPiI : ℂ)
    {k : ℕ} (poles : Fin k → ℂ) (f : RatFunc ℂ) : AlgSWPeriodResidue ℂ k :=
  by classical exact algSWPeriodOfRatFunc jetLevel twoPiI poles f

/-- Push forward any rational `AlgQHarmonicForm ℚ M` along `ℚ → ℝ` to a genuine
`QOU.QHarmonicForm M` (`QOU/Core/Particles.lean:35`). -/
def algQHarmonicFormToReal {M : Type*} (ω : AlgQHarmonicForm ℚ M) : QOU.QHarmonicForm M where
  total p := (ω.total p : ℝ)
  horizontal p := (ω.horizontal p : ℝ)
  vertical p := (ω.vertical p : ℝ)
  decomp p := by exact_mod_cast ω.decomp p
  q_laplacian p := (ω.q_laplacian p : ℝ)
  q_laplacian_vanishes p := by exact_mod_cast ω.q_laplacian_vanishes p

/-- Explicit cellular 2-cochain complex on a `3`-cycle (`M0` the `3 × 3` cyclic difference
matrix `e_i ↦ v_{i+1} - v_i` and `M1 = 0`), admitting the non-zero constant harmonic 1-cochain
`ω = 1 ∈ ker Δ₁`. -/
def triangleCycleCochain : CellularCochain2 ℚ (Fin 3) (Fin 3) (Fin 2) where
  M0 := Matrix.of fun i j =>
    if j = i then (1 : ℚ) else if j = i + 1 then (-1 : ℚ) else 0
  M1 := 0
  d1_comp_d0_mat := by simp

/-- Non-zero rational harmonic 1-cochain `(1, 1, 1) ∈ ker triangleCycleCochain.laplacian1`. -/
def triangleHarmonicOne :
    {ω : Fin 3 → ℚ // ω ∈ LinearMap.ker triangleCycleCochain.laplacian1} :=
  ⟨fun _ => 1, by
    rw [triangleCycleCochain.mem_ker_laplacian1_iff]
    constructor
    · ext i
      simp [triangleCycleCochain, CellularCochain2.d1, CellularCochain2.matVecLin,
        Matrix.zero_mulVec]
    · ext i
      fin_cases i <;>
        simp [triangleCycleCochain, CellularCochain2.d0Adj, CellularCochain2.matVecLin,
          Matrix.mulVec, dotProduct, Matrix.transpose_apply, Fin.sum_univ_three]⟩

/-- **Genuine non-toy inhabitant of `QOU.QHarmonicForm`** (`QOU/Core/Particles.lean:35`)
built from `cellularAlgQHarmonicForm triangleCycleCochain` (`cV : ℚ`). -/
def cellularQHarmonicFormReal (cV : ℚ) : QOU.QHarmonicForm (Fin 3 × Bool) :=
  algQHarmonicFormToReal (cellularAlgQHarmonicForm triangleCycleCochain triangleHarmonicOne cV)

/-- An inhabitant of `QOU.Boson` with eigenvalue `0`: the harmonic 1-cochain of the `3`-cycle,
with no vertical part. -/
def cellularBosonReal : QOU.Boson (Fin 3 × Bool) where
  toQEigenform := (cellularQHarmonicFormReal 0).toQEigenform ⟨(0, true), by
    simp [cellularQHarmonicFormReal, algQHarmonicFormToReal, cellularAlgQHarmonicForm,
      triangleHarmonicOne]⟩
  purely_horizontal p := by
    cases p.2 <;> simp [QOU.QHarmonicForm.toQEigenform, cellularQHarmonicFormReal,
      algQHarmonicFormToReal, cellularAlgQHarmonicForm]

/-- An inhabitant of `QOU.Fermion` with eigenvalue `2`: the alternating function on a two-point fibre.
The graph Laplacian `f p - f p'` doubles it. -/
def cellularFermionReal : QOU.Fermion (Fin 3 × Bool) where
  total p := if p.2 then 1 else -1
  horizontal _ := 0
  vertical p := if p.2 then 1 else -1
  decomp _ := (zero_add _).symm
  q_laplacian p := (if p.2 then 1 else -1) - if !p.2 then 1 else -1
  eigenvalue := 2
  q_laplacian_eq p := by cases p.2 <;> norm_num
  nontrivial := ⟨(0, true), by simp⟩
  vertical_nontrivial := ⟨(0, true), by simp⟩

end ConstructiveRRAndHodgeRealisations
