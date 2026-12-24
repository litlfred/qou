import HeckeTemperleyLieb.HeckeH3AlgebraInstance
import Mathlib.Tactic.FinCases

/-!
# Partial backing for `prop:knot-operator-transition`

**Partial: the dominant-normal-form part only.** In `H₃(q)` (the normal-form
algebra `H3A`, coordinates on `1, σ₀, σ₁, σ₁σ₀ = L₋, σ₀σ₁ = L₊, σ₀σ₁σ₀ = e⁻`,
`h = q − q⁻¹`, `σ₁⁻¹ = σ₁ − h`), with a p-n shift `σ − c·h` for an arbitrary
`c ∈ R` (`c = 1/2` is the `δ = 0` convention, `c = 1/2 − δ/4` the colour-tube
one), the five addition operators expand as below. In each, the dominant
coordinate is exactly `1` and every other coordinate is a multiple of `h`.

NOT proved: the knot types (that the closures of `σ₀ ∈ B₂`, `L₋ ∈ B₃` are the
unknot and of `e⁻ ∈ B₃` the Hopf link); there is no braid-closure / link-isotopy
infrastructure in Mathlib.
-/

namespace QOU.MassTheory.Backing.KnotOperatorTransition

open QOU.Machinery.H3

variable {R : Type*} [CommRing R]

@[simp] theorem sub_v' {h : R} (x y : H3A R h) : (x - y).v = x.v - y.v := rfl

/-- Normal-form element with coordinates `v`. -/
def nf (h : R) (v : Fin 6 → R) : H3A R h := ⟨v⟩

/-- `σ₀`, `σ₁`, `σ₁⁻¹ = σ₁ − h` and the identity in `H₃(q)`. -/
def s0 (h : R) : H3A R h := ⟨![0, 1, 0, 0, 0, 0]⟩
def s1 (h : R) : H3A R h := ⟨![0, 0, 1, 0, 0, 0]⟩
def s1inv (h : R) : H3A R h := ⟨![-h, 0, 1, 0, 0, 0]⟩
def e (h : R) : H3A R h := ⟨![1, 0, 0, 0, 0, 0]⟩

theorem s1_mul_s1inv (h : R) : s1 h * s1inv h = 1 := by
  ext i; fin_cases i <;> simp [s1, s1inv, mulNF, mulσ₀, mulσ₁, unitNF]

/-- **Partial `prop:knot-operator-transition`**: normal-form expansions of the five
nucleon-addition operators, for any shift `c`. Dominant terms: `σ₀`, `L₋`, `L₋`,
`e⁻`, `e⁻`, each with coefficient `1`; all other coefficients lie in `hR`. -/
-- Ref: [leitner2026] quantum-observable-universe/mass-archimedean-realisation/knot-operator-transition.md
theorem knot_operator_nf (h c : R) :
    s0 h * s1 h = nf h ![0, 0, 0, 0, 1, 0] ∧
    s0 h - (c * h) • e h = nf h ![-(c * h), 1, 0, 0, 0, 0] ∧
    s1inv h * (s0 h - (c * h) • e h) = nf h ![c * h ^ 2, -h, -(c * h), 1, 0, 0] ∧
    (s1 h - (c * h) • e h) * s0 h = nf h ![0, -(c * h), 0, 1, 0, 0] ∧
    (s0 h - (c * h) • e h) * (s1 h - (c * h) • e h) * s0 h
      = nf h ![-(c * h), c ^ 2 * h ^ 2 - c * h ^ 2, 0, -(c * h), 0, 1] ∧
    (s0 h - (c * h) • e h) * s1inv h * (s0 h - (c * h) • e h)
      = nf h ![-(c ^ 2 * h ^ 3) - h, 2 * c * h ^ 2 - h ^ 2, c ^ 2 * h ^ 2, -(c * h), -(c * h), 1] := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;>
  · ext i
    fin_cases i <;>
      simp [nf, s0, s1, s1inv, e, mulNF, mulσ₀, mulσ₁] <;> ring

end QOU.MassTheory.Backing.KnotOperatorTransition
