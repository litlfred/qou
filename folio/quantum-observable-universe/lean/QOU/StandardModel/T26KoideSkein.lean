import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FinCases
import QOU.Observations.MassReadingForced

/-!
# Koide §5 for the ruled τ word `σ₀⁶σ₁⁻¹` (closure `T(2,6)`)

Draft analogue of `KoideSingletDoubletEquipartition` §5, which is about the excluded Whitehead
word `C0`. Words: `e = σ₀σ₁σ₀`, `μ = σ₀⁴σ₁⁻¹`, `τ = σ₀⁶σ₁⁻¹` (writhe 5, linking number 3).

**In words.**
1. The `N = 2` ring mass of `τ` (`def:mass-identity`, writhe framing `w = 5`) is
   `m_τ(q) = (q² + 1)(q⁴ + 1)(q⁸ − q² + 1)/q¹⁸` (`massWord_tau6`).
2. Cleared of denominators, the two ladder steps are
   `q¹²(m_e − m_μ) = (q⁶ − 1)(q⁶ + 1)` and `q¹⁸(m_μ − m_τ) = (q⁶ − 1)(q¹⁰ + 1)`.
   Both carry the factor `q⁶ − 1`; the second factor is `q^{4k+2} + 1` at step `k = 1, 2`.
   The `C0` relation `m_C0 − m_e = q⁴(m_e − m_μ)` has no analogue of that monomial shape for `τ`:
   `(m_τ − m_μ)/(m_μ − m_e) = (q¹⁰ + 1)/(q⁶(q⁶ + 1))`, not a power of `q`.
3. At `q = 1` all three cleared masses equal `4` (two components each), so the `S₃` doublet
   part of `(m_e, m_μ, m_τ)` vanishes and the bare `q → 1` Koide ratio is `1/3`, as for `C0`.
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.StandardModel.T26.KoideSkein

section CommRingPart

variable {R : Type*} [CommRing R]

/-- `q¹² m_e`, `q¹² m_μ` (as in `KoideSingletDoubletEquipartition`) and `q¹⁸ m_τ`. -/
def q12MassE (q : R) : R := q ^ 6 * (q ^ 2 + 1) * (q ^ 4 + 1)
def q12MassMu (q : R) : R := (q ^ 2 + 1) * (q ^ 8 + q ^ 4 - q ^ 2 + 1)
def q18MassTau (q : R) : R := (q ^ 2 + 1) * (q ^ 4 + 1) * (q ^ 8 - q ^ 2 + 1)

/-- Scaled doublet projector `3 P₂ = 3 I − J` on `R³` (copied from the source module). -/
def threeProjDoublet3 (R : Type*) [CommRing R] : Matrix (Fin 3) (Fin 3) R :=
  fun i j => (if i = j then 3 else 0) - 1

def threeDoubletVec (v : Fin 3 → R) : Fin 3 → R := (threeProjDoublet3 R).mulVec v

/-- **Ladder steps and the `q = 1` singlet collapse for `(e, μ, τ)`.** -/
theorem tau6_skein_steps_and_singlet_collapse (q : R) :
    q12MassE q = q12MassMu q + (q ^ 6 - 1) * (q ^ 6 + 1) ∧
      q ^ 6 * q12MassMu q = q18MassTau q + (q ^ 6 - 1) * (q ^ 10 + 1) ∧
      q ^ 6 * (q ^ 6 + 1) * (q ^ 6 * q12MassMu q - q18MassTau q) =
        (q ^ 10 + 1) * (q ^ 6 * (q12MassE q - q12MassMu q)) ∧
      q18MassTau (1 : R) = 4 ∧
      threeDoubletVec ![q12MassE (1 : R), q12MassMu (1 : R), q18MassTau (1 : R)] = 0 := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · unfold q12MassE q12MassMu; ring
  · unfold q12MassMu q18MassTau; ring
  · unfold q12MassE q12MassMu q18MassTau; ring
  · unfold q18MassTau; ring
  · ext i; fin_cases i <;>
      simp [threeDoubletVec, threeProjDoublet3, q12MassE, q12MassMu, q18MassTau,
        Matrix.mulVec, dotProduct, Fin.sum_univ_three] <;> ring

end CommRingPart

section FieldPart

open QOU.QBeta.WeightSpaceMarkov QOU.Observations QOU.Observations.MassReadingForced

variable {F : Type*} [Field F]

/-- **The ring mass of `τ = σ₀⁶σ₁⁻¹`** under `def:mass-identity` (writhe `5`), in the
module's own setting (`[Field F]`, `q ≠ 0`, `q² + 1 ≠ 0`). -/
theorem massWord_tau6 (q : F) (hq : q ≠ 0) (h2 : q ^ 2 + 1 ≠ 0) :
    massWord q 5 (r21a q * r21a q * r21a q * r21a q * r21a q * r21a q * r21bInv q) =
      (q ^ 2 + 1) * (q ^ 4 + 1) * (q ^ 8 - q ^ 2 + 1) / q ^ 18 := by
  simp [massWord, MassReadingForced.y3, MassReadingForced.y21, r21a, r21bInv_eq, Matrix.trace_fin_two]
  field_simp
  ring

end FieldPart

end QOU.StandardModel.T26.KoideSkein
