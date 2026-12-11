import QOU.Observations.RingMassLinkingThreeStrand
import QOU.Nuclear.E0WeightCandidates
import Mathlib.Tactic
import Mathlib.Data.Real.Basic
/-
# The jet is the derivative: `U(1) = 3·lk` for every three-strand word

Analytic half of `QOU.Observations.RingMassLinkingThreeStrand`. For the convention-D Hecke matrices
`r21a`, `r21b` and their inverses `inv21` (`QOU.QBeta.E0WeightCandidates`), the real matrix
function `q ↦ ρ_q(w)` has value `P w` and entrywise derivative `Q w` at `q = 1`
(`hasDerivAt_rhoR`). The ring mass
`m_q(w) = [2]³ q^{−2·wr} ((1 − 2/[2]²) q^{wr} + (1/[2]²) tr ρ_q(w))`
then has value `m0 w = 2^c` and derivative `m1 w` at `q = 1` (`hasDerivAt_massR`). With
`two_mul_m1` this gives `uAtOne_eq`: `U(1) = −m′(1)/m(1) = (3/2)·linkSum w = 3·lk`.
-/

/-!
# RingMassLinkingThreeStrand

**Algebraic part, moved out of `QOU.Transcendental.MassTheory.RingMassLinkingThreeStrand`** (per-theorem strangler,
`skills/local/qou-lean-rules.md` §7e). Every declaration keeps its old name and namespace.
-/
namespace QOU.Transcendental.MassTheory.RingMassLinkingThreeStrand

open QOU.Observations.RingMassLinkingThreeStrand QOU.QBeta.WeightSpaceMarkov
  QOU.QBeta.E0WeightCandidates Matrix

/-- The Hecke matrix of a letter at real `q`. -/
noncomputable def genR (q : ℝ) (l : Letter) : Matrix (Fin 2) (Fin 2) ℝ :=
  if l.first then (if l.pos then r21a q else inv21 q (r21a q))
  else (if l.pos then r21b q else inv21 q (r21b q))

/-- `ρ_q(w)`. -/
noncomputable def rhoR (q : ℝ) : List Letter → Matrix (Fin 2) (Fin 2) ℝ
  | [] => 1
  | l :: w => genR q l * rhoR q w

/-- Integer matrices as real ones. -/
abbrev toR (M : Mat) : Matrix (Fin 2) (Fin 2) ℝ := M.map (Int.cast)

theorem genR_one (l : Letter) : genR 1 l = toR (rho l.gen) := by
  ext i j
  rcases l with ⟨_ | _, _ | _⟩ <;> fin_cases i <;> fin_cases j <;>
    simp [genR, Letter.gen, rho, r21a, r21b, inv21]

theorem rhoR_one (w : List Letter) : rhoR 1 w = toR (P w) := by
  induction w with
  | nil => ext i j; simp [rhoR, P, Matrix.one_apply]
  | cons l w ih =>
    rw [rhoR, P, ih, genR_one]
    ext i j; simp [toR, Matrix.mul_apply, Fin.sum_univ_two]

/-- The ring mass of `w` at real `q`. -/
noncomputable def massR (w : List Letter) (q : ℝ) : ℝ :=
  (q + q⁻¹) ^ 3 * q ^ (-2 * writhe w) *
    ((1 - 2 / (q + q⁻¹) ^ 2) * q ^ writhe w + 1 / (q + q⁻¹) ^ 2 * (rhoR q w).trace)

theorem massR_one (w : List Letter) : massR w 1 = m0 w := by
  unfold massR m0
  rw [rhoR_one]
  simp [toR, Matrix.trace_fin_two]
  norm_num
  ring

end QOU.Transcendental.MassTheory.RingMassLinkingThreeStrand
