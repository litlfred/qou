import Mathlib.Algebra.Ring.Defs
import Mathlib.Algebra.GroupWithZero.Basic
import Mathlib.Algebra.Ring.Basic
import Mathlib.Tactic.LinearCombination

/-!
# Dirac-cone optical conductivity and the absorbance `π α`

Single-layer graphene absorbs a fraction `A = σ / (ε₀ c)` of normally incident light (suspended sheet,
`A ≪ 1`, to first order). If the optical sheet conductivity is the frequency-independent value
`σ = e² / (4 ħ)` (the Kubo response of the gapless Dirac cone of `HoneycombGapless`, in which the cone
velocity cancels), then `A = e² / (4 ħ ε₀ c) = π α` for `α = e² / (4 π ε₀ ħ c)`.

The cone is the zero-mode locus of the Bloch-twisted odd Dirac operator `[[0, B], [Bᵀ, 0]]` of the
honeycomb cell complex (`CellDiracBridge`, `oddDirac_block`; its square is the twisted vertex
Laplacian, whose symbol on the two sublattices is `f · f̄ = band_sq`). Wiring the class below to that
operator, not just to its symbol, is the open step.

The Kubo integral that gives `σ = e² / (4 ħ)` from the cone is NOT proved here: it is the content of
the class `DiracConeKubo` (a conjecture carrier; no instance). The theorem below is the exact algebra
from that hypothesis to `A = π α`. No measured value enters.

## Results

* `DiracConeKubo`: the hypothesis `σ₀ = e² / (4 ħ)`.
* `absorbance_eq_pi_alpha`: under `DiracConeKubo`, `σ₀ = ε₀ c · π α`, i.e. `σ₀ / (ε₀ c) = π α`.
-/

namespace MathlibExt.Electrical.Honeycomb

/-- Fine-structure relation, division-free: `4 π ε₀ ħ c α = e²`. -/
def IsAlpha {R : Type*} [CommRing R] (π e ε₀ ħ c α : R) : Prop := 4 * π * ε₀ * ħ * c * α = e ^ 2

/-- Conjectural carrier: the Kubo conductivity of the gapless Dirac cone satisfies `4 ħ σ₀ = e²`,
independent of frequency and of the cone velocity. -/
class DiracConeKubo {R : Type*} [CommRing R] (σ₀ e ħ : R) : Prop where
  universal : 4 * ħ * σ₀ = e ^ 2

/-- Conditional on `DiracConeKubo`, the absorbance numerator is `σ₀ = ε₀ c · π α`
(that is, `σ₀ / (ε₀ c) = π α`), for `ħ` and `4` non-zero-divisors. -/
theorem absorbance_eq_pi_alpha {R : Type*} [CommRing R] [IsDomain R] (π e ε₀ ħ c σ₀ α : R)
    [DiracConeKubo σ₀ e ħ] (hα : IsAlpha π e ε₀ ħ c α) (hħ : ħ ≠ 0) (h4ne : (4 : R) ≠ 0) :
    σ₀ = ε₀ * c * (π * α) := by
  have h1 := DiracConeKubo.universal (σ₀ := σ₀) (e := e) (ħ := ħ)
  unfold IsAlpha at hα
  have : ħ * (4 * σ₀ - 4 * (ε₀ * c * (π * α))) = 0 := by linear_combination h1 - hα
  have h4 : (4 : R) * (σ₀ - ε₀ * c * (π * α)) = 0 := by
    rcases mul_eq_zero.mp this with h | h
    · exact absurd h hħ
    · linear_combination h
  have h5 : σ₀ - ε₀ * c * (π * α) = 0 := (mul_eq_zero.mp h4).resolve_left h4ne
  linear_combination h5

end MathlibExt.Electrical.Honeycomb
