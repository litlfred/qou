import Mathlib.Tactic

/-!
# Conductor-7 modular data: a complex 3-dimensional representation of `PSL(2,7)`

N = 3 front (`qou-dm8q`), level selection. The flavour lead (#11307,
`FiniteFlavourCandidates.complex_three_iff`) forces level `p = 7` *once* flavour sits in a
`PSL(2,p)` quotient of `B₃`. The native route proposed by the degree-five thread (#11360) is
the congruence property of modular categories (Ng–Schauenburg 2010, cited): the
`SL(2,ℤ)` action, through which `B₃` acts (`σ₁ ↦ T`, `σ₂ ↦ S T⁻¹ S⁻¹` up to normalisation),
factors through `SL(2, ℤ/N)` with `N` the order of the twist `T`.

This file supplies the explicit data at conductor `N = 7`, over any commutative ring `R` with an
element `ζ` satisfying `hΦ : 1 + ζ + ⋯ + ζ⁶ = 0` (ring-first, no field, no coordinates type):
operators are maps `(Fin 3 → R) → (Fin 3 → R)` composed in the monoid `Function.End`.

* `T = diag(ζ², ζ, ζ⁴)` and `√-7 · S = (ζ^(3ab) − ζ^(−3ab))_{a,b ∈ {1,2,3}}` (the odd part of
  the Weil representation of `SL(2, 𝔽₇)`).
* `psl27_relations`: `S² = 1`, `T⁷ = 1`, `(ST)³ = 1`, `(ST⁴)⁴ = 1` with `S = ε (√-7 S)`,
  `δ = 1 + 2(ζ + ζ² + ζ⁴)`, `δ² = -7`, and `ε` a named inverse of `δ` (`δ ε = 1`). These are the defining relations of `PSL(2,7)`
  (Coxeter–Moser, *Generators and Relations* §7.5, cited), so `S, T` generate a 3-dimensional
  representation of a quotient of `PSL(2,7)`, which is simple, hence of `PSL(2,7)` itself once
  the image is nontrivial (`T ≠ 1`).
* `trace_T_sub_trace_T_inv_sq`: the eigenvalue sums of `T` and `T⁻¹` differ by a square root
  of `−7`, so when `7 ≠ 0` they differ: the representation is **not self-dual** at the
  `⟨T⟩`-character level. This is the complex 3 of `FiniteFlavourCandidates`.
* `braid_rep_level_seven`: `σ₁ ↦ T`, `σ₂ ↦ S T S` satisfies the braid relation, `σ₁⁷ ↦ 1`.
* `commutant_scalar` (over a domain): a linear map commuting with `S` and `T` is a scalar.

Identification of this data with the rank-3 modular category `SO(3)₅` / `(A₁,5)½`
(Rowell–Stong–Wang 2009) is cited, not formalised. Tier: proved (relations, non-self-duality);
cited (presentation of `PSL(2,7)`, the congruence property, the category identification).
No measured input.
-/

set_option maxHeartbeats 4000000
set_option linter.unusedSimpArgs false
set_option linter.unnecessarySeqFocus false
set_option linter.unusedTactic false
set_option linter.unusedVariables false

namespace QOU.EightfoldWay.ConductorSevenModular

section Defs
variable {R : Type*} [CommRing R]

/-- The scaled modular `S` (`√-7 · S`) at conductor 7: odd part of the Weil representation of `SL(2, 𝔽₇)`. -/
def opS (ζ : R) : Function.End (Fin 3 → R) := fun v => ![(-ζ^4 + ζ^3) * v 0 + (ζ^6 - ζ) * v 1 + (-ζ^5 + ζ^2) * v 2, (ζ^6 - ζ) * v 0 + (ζ^5 - ζ^2) * v 1 + (ζ^4 - ζ^3) * v 2, (-ζ^5 + ζ^2) * v 0 + (ζ^4 - ζ^3) * v 1 + (ζ^6 - ζ) * v 2]

/-- The modular `T`: twists `ζ^(2a²)`, `a = 1, 2, 3`. -/
def opT (ζ : R) : Function.End (Fin 3 → R) := fun v => ![(ζ^2) * v 0, (ζ) * v 1, (ζ^4) * v 2]

/-- Reduced composite `opS ∘ opS`. -/
def opS2 (ζ : R) : Function.End (Fin 3 → R) := fun v => ![(-7) * v 0, (-7) * v 1, (-7) * v 2]

/-- Reduced composite `opT ∘ opT`. -/
def opT2 (ζ : R) : Function.End (Fin 3 → R) := fun v => ![(ζ^4) * v 0, (ζ^2) * v 1, (ζ) * v 2]

/-- Reduced composite `opT2 ∘ opT2`. -/
def opT4 (ζ : R) : Function.End (Fin 3 → R) := fun v => ![(ζ) * v 0, (ζ^4) * v 1, (ζ^2) * v 2]

/-- Reduced composite `opT4 ∘ opT2`. -/
def opT6 (ζ : R) : Function.End (Fin 3 → R) := fun v => ![(ζ^5) * v 0, (-ζ^5 - ζ^4 - ζ^3 - ζ^2 - ζ - 1) * v 1, (ζ^3) * v 2]

/-- Reduced composite `opT6 ∘ opT`. -/
def opT7 (ζ : R) : Function.End (Fin 3 → R) := fun v => ![(1) * v 0, (1) * v 1, (1) * v 2]

/-- Reduced composite `opS ∘ opT`. -/
def opA (ζ : R) : Function.End (Fin 3 → R) := fun v => ![(2*ζ^5 + ζ^4 + ζ^3 + ζ^2 + ζ + 1) * v 0 + (1 - ζ^2) * v 1 + (-ζ^5 - ζ^4 - ζ^3 - 2*ζ^2 - ζ - 1) * v 2, (-ζ^3 + ζ) * v 0 + (-ζ^5 - ζ^4 - 2*ζ^3 - ζ^2 - ζ - 1) * v 1 + (ζ - 1) * v 2, (ζ^4 - 1) * v 0 + (ζ^5 - ζ^4) * v 1 + (-ζ^5 + ζ^3) * v 2]

/-- Reduced composite `opA ∘ opA`. -/
def opA2 (ζ : R) : Function.End (Fin 3 → R) := fun v => ![(4*ζ^5 + 2*ζ^3 + 3*ζ^2 + 3*ζ + 2) * v 0 + (ζ^5 - 3*ζ^3 - ζ^2 - ζ - 3) * v 1 + (-2*ζ^5 - ζ^3 + 2*ζ^2 + 2*ζ - 1) * v 2, (-ζ^5 - 4*ζ^4 - 2*ζ^3 - 2*ζ^2 - 4*ζ - 1) * v 0 + (-2*ζ^5 - ζ^4 - 4*ζ^3 - 4*ζ^2 - ζ - 2) * v 1 + (4*ζ^5 + 2*ζ^4 + ζ^3 + ζ^2 + 2*ζ + 4) * v 2, (-3*ζ^5 - 2*ζ^4 - 4*ζ^3 - 2*ζ^2 - 3*ζ) * v 0 + (ζ^5 + 3*ζ^4 - ζ^3 + 3*ζ^2 + ζ) * v 1 + (-2*ζ^5 + ζ^4 + 2*ζ^3 + ζ^2 - 2*ζ) * v 2]

/-- Reduced composite `opA2 ∘ opA`. -/
def opA3 (ζ : R) : Function.End (Fin 3 → R) := fun v => ![(-14*ζ^4 - 14*ζ^2 - 14*ζ - 7) * v 0, (-14*ζ^4 - 14*ζ^2 - 14*ζ - 7) * v 1, (-14*ζ^4 - 14*ζ^2 - 14*ζ - 7) * v 2]

/-- Reduced composite `opS ∘ opT4`. -/
def opB (ζ : R) : Function.End (Fin 3 → R) := fun v => ![(-ζ^5 + ζ^4) * v 0 + (-ζ^5 + ζ^3) * v 1 + (ζ^4 - 1) * v 2, (1 - ζ^2) * v 0 + (ζ^5 + ζ^4 + ζ^3 + 2*ζ^2 + ζ + 1) * v 1 + (-2*ζ^5 - ζ^4 - ζ^3 - ζ^2 - ζ - 1) * v 2, (ζ^5 + ζ^4 + 2*ζ^3 + ζ^2 + ζ + 1) * v 0 + (ζ - 1) * v 1 + (-ζ^3 + ζ) * v 2]

/-- Reduced composite `opB ∘ opB`. -/
def opB2 (ζ : R) : Function.End (Fin 3 → R) := fun v => ![(-3*ζ^5 - ζ^4 - ζ^3 - 3*ζ^2 + 1) * v 0 + (2*ζ^5 + ζ^3 - 2*ζ^2 - 2*ζ + 1) * v 1 + (2*ζ^5 - 2*ζ^4 + 2*ζ^3 - ζ - 1) * v 2, (3*ζ^4 + 2*ζ^3 + 4*ζ^2 + 2*ζ + 3) * v 0 + (2*ζ^5 + 3*ζ^4 + 3*ζ^3 + 2*ζ^2 + 4) * v 1 + (ζ^5 + 4*ζ^4 + 2*ζ^3 + 2*ζ^2 + 4*ζ + 1) * v 2, (ζ^5 + 3*ζ^4 - ζ^3 + 3*ζ^2 + ζ) * v 0 + (-2*ζ^5 - 2*ζ^4 - 3*ζ^2 - 4*ζ - 3) * v 1 + (ζ^5 - 2*ζ^4 - 2*ζ^3 + ζ^2 + 2) * v 2]

/-- Reduced composite `opB2 ∘ opB2`. -/
def opB4 (ζ : R) : Function.End (Fin 3 → R) := fun v => ![(49) * v 0, (49) * v 1, (49) * v 2]


end Defs

variable {R : Type*} [CommRing R] (ζ : R)

/-- `(√-7 S)² = -7`. -/
theorem opSS_eq (hΦ : 1 + ζ + ζ^2 + ζ^3 + ζ^4 + ζ^5 + ζ^6 = 0) :
    opS ζ * opS ζ = opS2 ζ := by
  funext v; funext i; show (opS ζ (opS ζ v)) i = _
  fin_cases i
  · simp [opS, opS, opS2] <;> linear_combination (v 0*ζ^6 - v 0*ζ^5 + v 0*ζ^4 - v 0*ζ^3 + v 0*ζ^2 - 7*v 0*ζ + 7*v 0 + v 1*ζ^5 - 2*v 1*ζ^4 + v 1*ζ^3 - v 2*ζ^5 + 2*v 2*ζ^4 - v 2*ζ^3) * hΦ
  · simp [opS, opS, opS2] <;> linear_combination (v 0*ζ^5 - 2*v 0*ζ^4 + v 0*ζ^3 + v 1*ζ^6 - v 1*ζ^5 + v 1*ζ^4 - v 1*ζ^3 + v 1*ζ^2 - 7*v 1*ζ + 7*v 1 - v 2*ζ^5 + 2*v 2*ζ^4 - v 2*ζ^3) * hΦ
  · simp [opS, opS, opS2] <;> linear_combination (-v 0*ζ^5 + 2*v 0*ζ^4 - v 0*ζ^3 - v 1*ζ^5 + 2*v 1*ζ^4 - v 1*ζ^3 + v 2*ζ^6 - v 2*ζ^5 + v 2*ζ^4 - v 2*ζ^3 + v 2*ζ^2 - 7*v 2*ζ + 7*v 2) * hΦ

/-- `T²`. -/
theorem opTT_eq (hΦ : 1 + ζ + ζ^2 + ζ^3 + ζ^4 + ζ^5 + ζ^6 = 0) :
    opT ζ * opT ζ = opT2 ζ := by
  funext v; funext i; show (opT ζ (opT ζ v)) i = _
  fin_cases i
  · simp [opT, opT, opT2] <;> ring
  · simp [opT, opT, opT2] <;> ring
  · simp [opT, opT, opT2] <;> linear_combination (v 2*ζ^2 - v 2*ζ) * hΦ

/-- `T⁴`. -/
theorem opT4_eq (hΦ : 1 + ζ + ζ^2 + ζ^3 + ζ^4 + ζ^5 + ζ^6 = 0) :
    opT2 ζ * opT2 ζ = opT4 ζ := by
  funext v; funext i; show (opT2 ζ (opT2 ζ v)) i = _
  fin_cases i
  · simp [opT2, opT2, opT4] <;> linear_combination (v 0*ζ^2 - v 0*ζ) * hΦ
  · simp [opT2, opT2, opT4] <;> ring
  · simp [opT2, opT2, opT4] <;> ring

/-- `T⁶`. -/
theorem opT6_eq (hΦ : 1 + ζ + ζ^2 + ζ^3 + ζ^4 + ζ^5 + ζ^6 = 0) :
    opT4 ζ * opT2 ζ = opT6 ζ := by
  funext v; funext i; show (opT4 ζ (opT2 ζ v)) i = _
  fin_cases i
  · simp [opT4, opT2, opT6] <;> ring
  · simp [opT4, opT2, opT6] <;> linear_combination (v 1) * hΦ
  · simp [opT4, opT2, opT6] <;> ring

/-- `T⁷ = 1`. -/
theorem opT7_eq (hΦ : 1 + ζ + ζ^2 + ζ^3 + ζ^4 + ζ^5 + ζ^6 = 0) :
    opT6 ζ * opT ζ = opT7 ζ := by
  funext v; funext i; show (opT6 ζ (opT ζ v)) i = _
  fin_cases i
  · simp [opT6, opT, opT7] <;> linear_combination (v 0*ζ - v 0) * hΦ
  · simp [opT6, opT, opT7] <;> linear_combination (-v 1) * hΦ
  · simp [opT6, opT, opT7] <;> linear_combination (v 2*ζ - v 2) * hΦ

/-- `A = (√-7 S) T`. -/
theorem opST_eq (hΦ : 1 + ζ + ζ^2 + ζ^3 + ζ^4 + ζ^5 + ζ^6 = 0) :
    opS ζ * opT ζ = opA ζ := by
  funext v; funext i; show (opS ζ (opT ζ v)) i = _
  fin_cases i
  · simp [opS, opT, opA] <;> linear_combination (-v 0 + v 1*ζ - v 1 - v 2*ζ^3 + v 2*ζ^2 + v 2) * hΦ
  · simp [opS, opT, opA] <;> linear_combination (v 0*ζ^2 - v 0*ζ + v 1 + v 2*ζ^2 - 2*v 2*ζ + v 2) * hΦ
  · simp [opS, opT, opA] <;> linear_combination (-v 0*ζ + v 0 + v 2*ζ^4 - v 2*ζ^3) * hΦ

/-- `A²`. -/
theorem opA2_eq (hΦ : 1 + ζ + ζ^2 + ζ^3 + ζ^4 + ζ^5 + ζ^6 = 0) :
    opA ζ * opA ζ = opA2 ζ := by
  funext v; funext i; show (opA ζ (opA ζ v)) i = _
  fin_cases i
  · simp [opA, opA, opA2] <;> linear_combination (4*v 0*ζ^4 - v 0*ζ^3 + v 0*ζ^2 + v 0*ζ - v 1*ζ^4 + v 1*ζ^3 - 2*v 1*ζ + 3*v 1 - v 2*ζ^4 - v 2*ζ^3 - 2*v 2*ζ^2 - 2*v 2*ζ - v 2) * hΦ
  · simp [opA, opA, opA2] <;> linear_combination (-v 0*ζ^2 + v 0*ζ + 2*v 0 + v 1*ζ^4 + v 1*ζ^3 + 3*v 1*ζ^2 + v 1*ζ + 3*v 1 + v 2*ζ^2 - 3*v 2) * hΦ
  · simp [opA, opA, opA2] <;> linear_combination (v 0*ζ^3 - v 0*ζ^2 + 3*v 0*ζ - v 0 - 2*v 1*ζ^4 + 3*v 1*ζ^3 - v 1*ζ^2 - v 1 + v 2*ζ^4 - 2*v 2*ζ^3 - 2*v 2*ζ^2 + 2*v 2*ζ + v 2) * hΦ

/-- `A³ = (√-7)³`. -/
theorem opA3_eq (hΦ : 1 + ζ + ζ^2 + ζ^3 + ζ^4 + ζ^5 + ζ^6 = 0) :
    opA2 ζ * opA ζ = opA3 ζ := by
  funext v; funext i; show (opA2 ζ (opA ζ v)) i = _
  fin_cases i
  · simp [opA2, opA, opA3] <;> linear_combination (8*v 0*ζ^4 - 6*v 0*ζ^3 + 5*v 0*ζ^2 + 4*v 0*ζ + 10*v 0 - 3*v 1*ζ^4 + 4*v 1*ζ^3 - v 1*ζ^2 + 2*v 1*ζ + 5*v 1 - 2*v 2*ζ^4 - 2*v 2*ζ^3 - 3*v 2*ζ^2 - 8*v 2*ζ + v 2) * hΦ
  · simp [opA2, opA, opA3] <;> linear_combination (-2*v 0*ζ^4 - 3*v 0*ζ^3 - 4*v 0*ζ - 5*v 0 + 6*v 1*ζ^4 - 5*v 1*ζ^3 + 7*v 1*ζ^2 + 5*v 1*ζ + 8*v 1 - 3*v 2*ζ^4 + 6*v 2*ζ^3 + 7*v 2*ζ^2 + v 2*ζ + 3*v 2) * hΦ
  · simp [opA2, opA, opA3] <;> linear_combination (-6*v 0*ζ^4 - 3*v 0*ζ^3 - 4*v 0*ζ^2 - v 0*ζ - 3*v 1*ζ^4 + 2*v 1*ζ^3 - 2*v 1*ζ^2 - 4*v 1*ζ + 5*v 2*ζ^4 - v 2*ζ^3 + v 2*ζ^2 + 9*v 2*ζ + 7*v 2) * hΦ

/-- `B = (√-7 S) T⁴`. -/
theorem opSB_eq (hΦ : 1 + ζ + ζ^2 + ζ^3 + ζ^4 + ζ^5 + ζ^6 = 0) :
    opS ζ * opT4 ζ = opB ζ := by
  funext v; funext i; show (opS ζ (opT4 ζ v)) i = _
  fin_cases i
  · simp [opS, opT4, opB] <;> linear_combination (v 1*ζ^4 - v 1*ζ^3 - v 2*ζ + v 2) * hΦ
  · simp [opS, opT4, opB] <;> linear_combination (v 0*ζ - v 0 + v 1*ζ^3 - v 1*ζ^2 - v 1 + v 2) * hΦ
  · simp [opS, opT4, opB] <;> linear_combination (-v 0 + v 1*ζ^2 - 2*v 1*ζ + v 1 + v 2*ζ^2 - v 2*ζ) * hΦ

/-- `B²`. -/
theorem opB2_eq (hΦ : 1 + ζ + ζ^2 + ζ^3 + ζ^4 + ζ^5 + ζ^6 = 0) :
    opB ζ * opB ζ = opB2 ζ := by
  funext v; funext i; show (opB ζ (opB ζ v)) i = _
  fin_cases i
  · simp [opB, opB, opB2] <;> linear_combination (v 0*ζ^4 - 2*v 0*ζ^3 + 3*v 0*ζ^2 + v 0*ζ - 2*v 0 - 2*v 1*ζ^3 + v 1*ζ^2 + v 1*ζ + 2*v 2*ζ^4 - 2*v 2*ζ^3 - v 2*ζ + v 2) * hΦ
  · simp [opB, opB, opB2] <;> linear_combination (-2*v 0*ζ^4 - v 0*ζ^3 - 3*v 0*ζ^2 - 3*v 0 + v 1*ζ^4 + v 1*ζ^3 + v 1*ζ^2 + 4*v 1*ζ - 2*v 1 - 2*v 2*ζ^4 - v 2*ζ^3 + v 2*ζ^2 - 4*v 2*ζ - 3*v 2) * hΦ
  · simp [opB, opB, opB2] <;> linear_combination (-v 0*ζ^4 + v 0*ζ^3 - 2*v 0*ζ^2 + 2*v 0*ζ - v 0 - v 1*ζ^4 + v 1*ζ + 2*v 1 + v 2*ζ^3 + v 2*ζ - 2*v 2) * hΦ

/-- `B⁴ = 49`. -/
theorem opB4_eq (hΦ : 1 + ζ + ζ^2 + ζ^3 + ζ^4 + ζ^5 + ζ^6 = 0) :
    opB2 ζ * opB2 ζ = opB4 ζ := by
  funext v; funext i; show (opB2 ζ (opB2 ζ v)) i = _
  fin_cases i
  · simp [opB2, opB2, opB4] <;> linear_combination (11*v 0*ζ^4 + 5*v 0*ζ^3 - 11*v 0*ζ^2 + 40*v 0*ζ - 45*v 0 - 6*v 1*ζ^4 + 10*v 1*ζ^3 - v 1*ζ^2 - 11*v 1*ζ + 8*v 1 - 2*v 2*ζ^4 + 8*v 2*ζ^3 - 5*v 2*ζ^2 + v 2*ζ - 2*v 2) * hΦ
  · simp [opB2, opB2, opB4] <;> linear_combination (v 0*ζ^4 + 3*v 0*ζ^3 + 13*v 0*ζ^2 - 4*v 0*ζ + 15*v 0 + 2*v 1*ζ^4 + 6*v 1*ζ^3 + 5*v 1*ζ^2 + 13*v 1*ζ - 33*v 1 + 3*v 2*ζ^4 + 16*v 2*ζ^3 - 10*v 2*ζ^2 + 16*v 2*ζ + 3*v 2) * hΦ
  · simp [opB2, opB2, opB4] <;> linear_combination (-2*v 0*ζ^4 - 13*v 0*ζ^3 - 5*v 0*ζ^2 - 6*v 0*ζ - 9*v 0 - 4*v 1*ζ^4 + 2*v 1*ζ^3 - 3*v 1*ζ^2 - 5*v 1*ζ - 18*v 1 + v 2*ζ^4 - 11*v 2*ζ^3 - 8*v 2*ζ^2 + 31*v 2*ζ - 48*v 2) * hΦ

/-! ## Relations -/

@[simp] theorem end_mul_apply (f g : Function.End (Fin 3 → R)) (v : Fin 3 → R) :
    (f * g) v = f (g v) := rfl

@[simp] theorem end_one_apply (v : Fin 3 → R) : (1 : Function.End (Fin 3 → R)) v = v := rfl

/-- The scalar map `v ↦ c • v`. -/
def sc (c : R) : Function.End (Fin 3 → R) := fun v => c • v

theorem sc_mul (a b : R) : sc a * sc b = sc (a * b) := by
  funext v; show a • b • v = (a * b) • v; rw [smul_smul]

theorem sc_one : sc (1 : R) = 1 := by
  funext v; show (1 : R) • v = v; rw [one_smul]

theorem sc_pow (a : R) (n : ℕ) : sc a ^ n = sc (a ^ n) := by
  induction n with
  | zero => rw [pow_zero, pow_zero]; funext v; show v = (1 : R) • v; rw [one_smul]
  | succ n ih => rw [pow_succ, ih, sc_mul, pow_succ]

theorem opS_smul (c : R) (v : Fin 3 → R) : opS ζ (c • v) = c • opS ζ v := by
  funext i; fin_cases i <;> simp [opS] <;> ring

theorem opT_smul (c : R) (v : Fin 3 → R) : opT ζ (c • v) = c • opT ζ v := by
  funext i; fin_cases i <;> simp [opT] <;> ring

theorem commute_sc_opS (c : R) : Commute (sc c) (opS ζ) := by
  funext v; show c • opS ζ v = opS ζ (c • v); rw [opS_smul]

theorem commute_sc_opT (c : R) : Commute (sc c) (opT ζ) := by
  funext v; show c • opT ζ v = opT ζ (c • v); rw [opT_smul]

/-- `δ = 1 + 2(ζ + ζ² + ζ⁴)` squares to `-7`. -/
theorem delta_sq (hΦ : 1 + ζ + ζ^2 + ζ^3 + ζ^4 + ζ^5 + ζ^6 = 0) :
    (1 + 2 * (ζ + ζ^2 + ζ^4)) ^ 2 = (-7 : R) := by
  linear_combination (4*ζ^2 - 4*ζ + 8) * hΦ

theorem opT_pow_two (hΦ : 1 + ζ + ζ^2 + ζ^3 + ζ^4 + ζ^5 + ζ^6 = 0) :
    opT ζ ^ 2 = opT2 ζ := by rw [sq, opTT_eq ζ hΦ]

theorem opT_pow_four (hΦ : 1 + ζ + ζ^2 + ζ^3 + ζ^4 + ζ^5 + ζ^6 = 0) :
    opT ζ ^ 4 = opT4 ζ := by
  rw [show (4 : ℕ) = 2 * 2 from rfl, pow_mul, opT_pow_two ζ hΦ, sq, opT4_eq ζ hΦ]

/-- **The defining relations of `PSL(2,7)`, ring-first.** With `δ = 1 + 2(ζ + ζ² + ζ⁴)` and a
named inverse `ε` (`δ ε = 1`), `S = ε (√-7 S)` and `T` satisfy `S² = T⁷ = (ST)³ = (ST⁴)⁴ = 1`. -/
theorem psl27_relations (hΦ : 1 + ζ + ζ^2 + ζ^3 + ζ^4 + ζ^5 + ζ^6 = 0) (ε : R)
    (hε : (1 + 2 * (ζ + ζ^2 + ζ^4)) * ε = 1) :
    (sc ε * opS ζ) * (sc ε * opS ζ) = 1 ∧ opT ζ ^ 7 = 1 ∧
      ((sc ε * opS ζ) * opT ζ) ^ 3 = 1 ∧ ((sc ε * opS ζ) * opT ζ ^ 4) ^ 4 = 1 := by
  set δ : R := 1 + 2 * (ζ + ζ^2 + ζ^4) with hδdef
  have hδ2 : δ ^ 2 = -7 := delta_sq ζ hΦ
  refine ⟨?_, ?_, ?_, ?_⟩
  · rw [show sc ε * opS ζ * (sc ε * opS ζ) = sc ε * sc ε * (opS ζ * opS ζ) by
        rw [mul_assoc, ← mul_assoc (opS ζ), ← (commute_sc_opS ζ ε).eq]; simp only [mul_assoc],
      sc_mul, opSS_eq ζ hΦ,
      show opS2 ζ = sc (-7) by funext v i; fin_cases i <;> simp [opS2, sc],
      sc_mul, show ε * ε * (-7) = 1 by linear_combination (-ε^2) * hδ2 + (ε*δ + 1) * hε, sc_one]
  · rw [show (7 : ℕ) = 4 + 2 + 1 from rfl, pow_add, pow_add, pow_one, opT_pow_four ζ hΦ,
      opT_pow_two ζ hΦ, opT6_eq ζ hΦ, opT7_eq ζ hΦ]
    funext v i; fin_cases i <;> simp [opT7]
  · have hc : Commute (sc ε) (opS ζ * opT ζ) :=
      (commute_sc_opS ζ ε).mul_right (commute_sc_opT ζ ε)
    rw [mul_assoc, hc.mul_pow, sc_pow, opST_eq ζ hΦ,
      show opA ζ ^ 3 = opA ζ * opA ζ * opA ζ by rw [pow_succ, sq],
      opA2_eq ζ hΦ, opA3_eq ζ hΦ,
      show opA3 ζ = sc (-14*ζ^4 - 14*ζ^2 - 14*ζ - 7) by funext v i; fin_cases i <;> simp [opA3, sc],
      sc_mul, show ε ^ 3 * (-14*ζ^4 - 14*ζ^2 - 14*ζ - 7) = 1 by
        linear_combination (δ^2*ε^2 + δ*ε + 1) * hε - δ * ε^3 * hδ2 + 7 * ε^3 * hδdef,
      sc_one]
  · have hc : Commute (sc ε) (opS ζ * opT ζ ^ 4) :=
      (commute_sc_opS ζ ε).mul_right ((commute_sc_opT ζ ε).pow_right 4)
    rw [mul_assoc, hc.mul_pow, sc_pow, opT_pow_four ζ hΦ, opSB_eq ζ hΦ,
      show opB ζ ^ 4 = (opB ζ * opB ζ) * (opB ζ * opB ζ) by
        rw [show (4 : ℕ) = 2 * 2 from rfl, pow_mul, sq, sq],
      opB2_eq ζ hΦ, opB4_eq ζ hΦ,
      show opB4 ζ = sc 49 by funext v i; fin_cases i <;> simp [opB4, sc],
      sc_mul, show ε ^ 4 * 49 = 1 by
        linear_combination (δ*ε + 1) * (δ^2*ε^2 + 1) * hε - ε^4 * (δ^2 - 7) * hδ2,
      sc_one]

/-- **Non-self-duality.** The eigenvalue sum of `T` is `ζ² + ζ + ζ⁴`, that of `T⁻¹ = T⁶` is
`ζ⁵ + ζ⁶ + ζ³`; their difference squares to `−7`. -/
theorem trace_T_sub_trace_T_inv_sq (hΦ : 1 + ζ + ζ^2 + ζ^3 + ζ^4 + ζ^5 + ζ^6 = 0) :
    ((ζ^2 + ζ + ζ^4) - (ζ^5 + ζ^6 + ζ^3)) ^ 2 = (-7 : R) := by
  linear_combination (ζ^6 + ζ^5 - 3*ζ^4 + ζ^3 + ζ^2 - 7*ζ + 7) * hΦ

theorem trace_T_ne_trace_T_inv (hΦ : 1 + ζ + ζ^2 + ζ^3 + ζ^4 + ζ^5 + ζ^6 = 0)
    (h7 : (7 : R) ≠ 0) : ζ^2 + ζ + ζ^4 ≠ ζ^5 + ζ^6 + ζ^3 := by
  intro h
  have := trace_T_sub_trace_T_inv_sq ζ hΦ
  rw [h, sub_self] at this
  exact h7 (by linear_combination this)

/-! ## The braid group acts: `σ₁ ↦ T`, `σ₂ ↦ S T S` -/

/-- Braid relation from `S² = 1` and `(ST)³ = 1`, in any monoid. -/
theorem braid_of_modular {M : Type*} [Monoid M] (S T : M) (hSS : S * S = 1)
    (hST : (S * T) ^ 3 = 1) :
    T * (S * T * S) * T = (S * T * S) * T * (S * T * S) := by
  have h6 : S * T * S * T * S * T = 1 := by
    rw [← hST, pow_succ, sq]; simp only [mul_assoc]
  calc T * (S * T * S) * T = S * S * (T * S * T * S * T) := by rw [hSS, one_mul]; simp only [mul_assoc]
    _ = S * (S * T * S * T * S * T) := by simp only [mul_assoc]
    _ = S := by rw [h6, mul_one]
    _ = (S * T * S * T * S * T) * S := by rw [h6, one_mul]
    _ = (S * T * S) * T * (S * T * S) := by simp only [mul_assoc]

/-- **`B₃` acts on the conductor-7 three-dimensional space**, `σ₁⁷ ↦ 1`. -/
theorem braid_rep_level_seven (hΦ : 1 + ζ + ζ^2 + ζ^3 + ζ^4 + ζ^5 + ζ^6 = 0) (ε : R)
    (hε : (1 + 2 * (ζ + ζ^2 + ζ^4)) * ε = 1) :
    opT ζ * ((sc ε * opS ζ) * opT ζ * (sc ε * opS ζ)) * opT ζ
      = ((sc ε * opS ζ) * opT ζ * (sc ε * opS ζ)) * opT ζ * ((sc ε * opS ζ) * opT ζ * (sc ε * opS ζ))
      ∧ opT ζ ^ 7 = 1 := by
  obtain ⟨h1, h2, h3, -⟩ := psl27_relations ζ hΦ ε hε
  exact ⟨braid_of_modular _ _ h1 h3, h2⟩

/-! ## Irreducibility: the commutant of `⟨S, T⟩` is the scalars (over a domain) -/

theorem zeta_pow_seven (hΦ : 1 + ζ + ζ^2 + ζ^3 + ζ^4 + ζ^5 + ζ^6 = 0) : ζ ^ 7 = 1 := by
  linear_combination (ζ - 1) * hΦ

theorem zeta_ne_one (hΦ : 1 + ζ + ζ^2 + ζ^3 + ζ^4 + ζ^5 + ζ^6 = 0) (h7 : (7 : R) ≠ 0) :
    ζ ≠ 1 := by
  intro h; rw [h] at hΦ; exact h7 (by linear_combination hΦ)

theorem zeta_sq_ne_one (hΦ : 1 + ζ + ζ^2 + ζ^3 + ζ^4 + ζ^5 + ζ^6 = 0) (h7 : (7 : R) ≠ 0) :
    ζ ^ 2 ≠ 1 := by
  intro h; apply zeta_ne_one ζ hΦ h7
  linear_combination zeta_pow_seven ζ hΦ - ζ * (ζ^4 + ζ^2 + 1) * h

theorem zeta_cube_ne_one (hΦ : 1 + ζ + ζ^2 + ζ^3 + ζ^4 + ζ^5 + ζ^6 = 0) (h7 : (7 : R) ≠ 0) :
    ζ ^ 3 ≠ 1 := by
  intro h; apply zeta_ne_one ζ hΦ h7
  linear_combination zeta_pow_seven ζ hΦ - ζ * (ζ^3 + 1) * h

theorem zeta_pow_five_ne_one (hΦ : 1 + ζ + ζ^2 + ζ^3 + ζ^4 + ζ^5 + ζ^6 = 0)
    (h7 : (7 : R) ≠ 0) : ζ ^ 5 ≠ 1 := by
  intro h; apply zeta_sq_ne_one ζ hΦ h7
  linear_combination zeta_pow_seven ζ hΦ - ζ^2 * h

theorem zeta_ne_zero (hΦ : 1 + ζ + ζ^2 + ζ^3 + ζ^4 + ζ^5 + ζ^6 = 0) [Nontrivial R] :
    ζ ≠ 0 := by
  intro h; have := zeta_pow_seven ζ hΦ; rw [h] at this; norm_num at this

/-- **Schur: a linear map commuting with `S` and `T` is a scalar** (over a domain with
`7 ≠ 0`). Linearity is two hypotheses on a plain map, so no module structure is used. -/
theorem commutant_scalar [IsDomain R] (hΦ : 1 + ζ + ζ^2 + ζ^3 + ζ^4 + ζ^5 + ζ^6 = 0)
    (h7 : (7 : R) ≠ 0) (M : (Fin 3 → R) → (Fin 3 → R))
    (hadd : ∀ v w, M (v + w) = M v + M w) (hsmul : ∀ (c : R) v, M (c • v) = c • M v)
    (hT : ∀ v, M (opT ζ v) = opT ζ (M v)) (hS : ∀ v, M (opS ζ v) = opS ζ (M v)) :
    ∃ c : R, ∀ v, M v = c • v := by
  have hz := zeta_ne_zero ζ hΦ
  set e : Fin 3 → Fin 3 → R := fun j => Pi.single j 1 with he
  have hdec : ∀ v : Fin 3 → R, v = v 0 • e 0 + v 1 • e 1 + v 2 • e 2 := by
    intro v; funext i; fin_cases i <;> simp [he]
  have hMv : ∀ v : Fin 3 → R, M v = v 0 • M (e 0) + v 1 • M (e 1) + v 2 • M (e 2) := by
    intro v; conv_lhs => rw [hdec v]
    rw [hadd, hadd, hsmul, hsmul, hsmul]
  set m : Fin 3 → Fin 3 → R := fun i j => M (e j) i with hm
  have key : ∀ (a b x : R), a * x = b * x → a ≠ b → x = 0 := by
    intro a b x h hab
    have : (a - b) * x = 0 := by linear_combination h
    exact (mul_eq_zero.mp this).resolve_left (sub_ne_zero.mpr hab)
  have d01 : ζ^2 ≠ ζ := by
    intro h; apply zeta_ne_one ζ hΦ h7
    exact (mul_left_cancel₀ hz (by linear_combination h : ζ * ζ = ζ * 1))
  have d02 : ζ^2 ≠ ζ^4 := by
    intro h; apply zeta_sq_ne_one ζ hΦ h7
    exact (mul_left_cancel₀ (pow_ne_zero 2 hz) (by linear_combination -h : ζ^2 * ζ^2 = ζ^2 * 1))
  have d12 : ζ ≠ ζ^4 := by
    intro h; apply zeta_cube_ne_one ζ hΦ h7
    exact (mul_left_cancel₀ hz (by linear_combination -h : ζ * ζ^3 = ζ * 1))
  -- `T` is diagonal on the basis.
  have Te0 : opT ζ (e 0) = ζ^2 • e 0 := by funext i; fin_cases i <;> simp [opT, he]
  have Te1 : opT ζ (e 1) = ζ • e 1 := by funext i; fin_cases i <;> simp [opT, he]
  have Te2 : opT ζ (e 2) = ζ^4 • e 2 := by funext i; fin_cases i <;> simp [opT, he]
  have A0 := hT (e 0); rw [Te0, hsmul] at A0
  have A1 := hT (e 1); rw [Te1, hsmul] at A1
  have A2 := hT (e 2); rw [Te2, hsmul] at A2
  have m10 : M (e 0) 1 = 0 :=
    key _ _ _ (show ζ^2 * M (e 0) 1 = ζ * M (e 0) 1 from congrFun A0 1) d01
  have m20 : M (e 0) 2 = 0 :=
    key _ _ _ (show ζ^2 * M (e 0) 2 = ζ^4 * M (e 0) 2 from congrFun A0 2) d02
  have m01 : M (e 1) 0 = 0 :=
    key _ _ _ (show ζ * M (e 1) 0 = ζ^2 * M (e 1) 0 from congrFun A1 0) (Ne.symm d01)
  have m21 : M (e 1) 2 = 0 :=
    key _ _ _ (show ζ * M (e 1) 2 = ζ^4 * M (e 1) 2 from congrFun A1 2) d12
  have m02 : M (e 2) 0 = 0 :=
    key _ _ _ (show ζ^4 * M (e 2) 0 = ζ^2 * M (e 2) 0 from congrFun A2 0) (Ne.symm d02)
  have m12 : M (e 2) 1 = 0 :=
    key _ _ _ (show ζ^4 * M (e 2) 1 = ζ * M (e 2) 1 from congrFun A2 1) (Ne.symm d12)
  -- `S` links the diagonal entries.
  have s01 : ζ^6 - ζ ≠ 0 := by
    rw [show ζ^6 - ζ = ζ * (ζ^5 - 1) by ring]
    exact mul_ne_zero hz (sub_ne_zero.mpr (zeta_pow_five_ne_one ζ hΦ h7))
  have s12 : ζ^4 - ζ^3 ≠ 0 := by
    rw [show ζ^4 - ζ^3 = ζ^3 * (ζ - 1) by ring]
    exact mul_ne_zero (pow_ne_zero _ hz) (sub_ne_zero.mpr (zeta_ne_one ζ hΦ h7))
  have col1 : opS ζ (e 1) = (ζ^6 - ζ) • e 0 + (ζ^5 - ζ^2) • e 1 + (ζ^4 - ζ^3) • e 2 := by
    funext i; fin_cases i <;> simp [opS, he]
  have col2 : opS ζ (e 2) = (-ζ^5 + ζ^2) • e 0 + (ζ^4 - ζ^3) • e 1 + (ζ^6 - ζ) • e 2 := by
    funext i; fin_cases i <;> simp [opS, he]
  have B1 := hS (e 1); rw [col1, hadd, hadd, hsmul, hsmul, hsmul] at B1
  have B2 := hS (e 2); rw [col2, hadd, hadd, hsmul, hsmul, hsmul] at B2
  have b1 : (ζ^6 - ζ) * M (e 0) 0 + (ζ^5 - ζ^2) * M (e 1) 0 + (ζ^4 - ζ^3) * M (e 2) 0
      = (-ζ^4 + ζ^3) * M (e 1) 0 + (ζ^6 - ζ) * M (e 1) 1 + (-ζ^5 + ζ^2) * M (e 1) 2 :=
    congrFun B1 0
  have b2 : (-ζ^5 + ζ^2) * M (e 0) 1 + (ζ^4 - ζ^3) * M (e 1) 1 + (ζ^6 - ζ) * M (e 2) 1
      = (ζ^6 - ζ) * M (e 2) 0 + (ζ^5 - ζ^2) * M (e 2) 1 + (ζ^4 - ζ^3) * M (e 2) 2 :=
    congrFun B2 1
  rw [m01, m02, m21] at b1
  rw [m10, m12, m02] at b2
  have a01 : M (e 0) 0 = M (e 1) 1 := by
    have h : (ζ^6 - ζ) * (M (e 0) 0 - M (e 1) 1) = 0 := by linear_combination b1
    exact sub_eq_zero.mp ((mul_eq_zero.mp h).resolve_left s01)
  have a12 : M (e 1) 1 = M (e 2) 2 := by
    have h : (ζ^4 - ζ^3) * (M (e 1) 1 - M (e 2) 2) = 0 := by linear_combination b2
    exact sub_eq_zero.mp ((mul_eq_zero.mp h).resolve_left s12)
  refine ⟨M (e 0) 0, fun v => ?_⟩
  rw [hMv v]
  funext i; fin_cases i
  · show v 0 * M (e 0) 0 + v 1 * M (e 1) 0 + v 2 * M (e 2) 0 = M (e 0) 0 * v 0
    rw [m01, m02]; ring
  · show v 0 * M (e 0) 1 + v 1 * M (e 1) 1 + v 2 * M (e 2) 1 = M (e 0) 0 * v 1
    rw [m10, m12, ← a01]; ring
  · show v 0 * M (e 0) 2 + v 1 * M (e 1) 2 + v 2 * M (e 2) 2 = M (e 0) 0 * v 2
    rw [m20, m21, ← a12, ← a01]; ring

end QOU.EightfoldWay.ConductorSevenModular
