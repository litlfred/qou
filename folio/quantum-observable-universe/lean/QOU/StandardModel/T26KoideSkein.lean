import Mathlib.Tactic.Ring
import Mathlib.Tactic.FinCases
import QOU.StandardModel.NeutrinoKnotWordRingMass

/-!
# Koide §5 for the ruled τ word `σ₀⁶σ₁⁻¹` (closure `T(2,6)`)

Draft analogue of `KoideSingletDoubletEquipartition` §5, which is about the excluded Whitehead
word `C0`. Words: `e = σ₀σ₁σ₀`, `μ = σ₀⁴σ₁⁻¹`, `τ = σ₀⁶σ₁⁻¹` (writhe 5, linking number 3).

**In words.**
1. The `N = 2` ring mass of `τ` (`def:mass-identity`, writhe framing `w = 5`) is
   `m_τ(q) = (q² + 1)(q⁴ + 1)(q⁸ − q² + 1)/q¹⁸` (`massWord_tau6`). It is stated over a
   commutative ring with `qi` a two-sided inverse of `q`, using the denominator-cleared mass
   `NeutrinoKnotWordRingMass.massWord`, so `1/q¹⁸` reads `qi¹⁸`.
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

/-- The scaled doublet projector `3 P₂ = 3 I − J` of the source module applied to `v ∈ R³`:
`(3 P₂ v)ᵢ = 3 vᵢ − (v₀ + v₁ + v₂)`. -/
def threeDoubletVec (v : Fin 3 → R) : Fin 3 → R := fun i => 3 * v i - (v 0 + v 1 + v 2)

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
      simp [threeDoubletVec, q12MassE, q12MassMu, q18MassTau] <;> ring

open QOU.StandardModel.NeutrinoKnotWordRingMass

/-- **The ring mass of `τ = σ₀⁶σ₁⁻¹`** under `def:mass-identity` (writhe `5`), with `qi` a
two-sided inverse of `q` (`q * qi = 1`): `m_τ = (q² + 1)(q⁴ + 1)(q⁸ − q² + 1) qi¹⁸`. The
`(2,1)`-block image is `ρ(σ₀)⁶ ρ(σ₁)⁻¹ = sA⁶ · sBi`. -/
theorem massWord_tau6 (q qi : R) (hq : q * qi = 1) :
    massWord q qi 5 (mul2 (mul2 (mul2 (mul2 (mul2 (mul2 (sA q qi) (sA q qi)) (sA q qi))
      (sA q qi)) (sA q qi)) (sA q qi)) (sBi q qi)) =
      (q ^ 2 + 1) * (q ^ 4 + 1) * (q ^ 8 - q ^ 2 + 1) * qi ^ 18 := by
  simp only [massWord, sA, sBi, mul2_mk2, tr2_mk2]
  linear_combination (-qi ^ 13 * (q ^ 2 + 1) * (q ^ 11 * qi ^ 4 + q ^ 10 * qi ^ 3 +
    q ^ 9 * qi ^ 2 + q ^ 8 * qi + q ^ 7 * qi ^ 4 + q ^ 7 + q ^ 6 * qi ^ 3 - q ^ 5 * qi ^ 4 +
    q ^ 5 * qi ^ 2 + q ^ 5 - q ^ 4 * qi ^ 3 + q ^ 3 * qi ^ 4 - q * qi ^ 6 - qi ^ 5)) * hq

/-- The cleared `τ` mass `q18MassTau` is the ring mass times `q¹⁸`. -/
theorem q18MassTau_eq_massWord_tau6 (q qi : R) (hq : q * qi = 1) :
    q ^ 18 * massWord q qi 5 (mul2 (mul2 (mul2 (mul2 (mul2 (mul2 (sA q qi) (sA q qi))
      (sA q qi)) (sA q qi)) (sA q qi)) (sA q qi)) (sBi q qi)) = q18MassTau q := by
  rw [massWord_tau6 q qi hq, q18MassTau]
  have h18 : q ^ 18 * qi ^ 18 = 1 := by rw [← mul_pow, hq, one_pow]
  linear_combination ((q ^ 2 + 1) * (q ^ 4 + 1) * (q ^ 8 - q ^ 2 + 1)) * h18

end CommRingPart

end QOU.StandardModel.T26.KoideSkein
