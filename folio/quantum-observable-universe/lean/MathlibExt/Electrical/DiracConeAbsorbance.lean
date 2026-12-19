import Mathlib.Algebra.Field.Basic
import Mathlib.Tactic.FieldSimp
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
* `absorbance_eq_pi_alpha`: under `DiracConeKubo`, `σ₀ / (ε₀ c) = π * α`.
-/

namespace MathlibExt.Electrical.Honeycomb

/-- Fine-structure constant `α = e² / (4 π ε₀ ħ c)` with `π` a given constant. -/
def alphaOf {K : Type*} [Field K] (π e ε₀ ħ c : K) : K := e ^ 2 / (4 * π * ε₀ * ħ * c)

/-- Conjectural carrier: the Kubo conductivity of the gapless Dirac cone is `e² / (4 ħ)`,
independent of frequency and of the cone velocity. -/
class DiracConeKubo {K : Type*} [Field K] (σ₀ e ħ : K) : Prop where
  universal : σ₀ = e ^ 2 / (4 * ħ)

/-- Conditional on `DiracConeKubo`, the absorbance `σ₀ / (ε₀ c)` equals `π α`. -/
theorem absorbance_eq_pi_alpha {K : Type*} [Field K] (π e ε₀ ħ c σ₀ : K)
    [DiracConeKubo σ₀ e ħ] (hπ : π ≠ 0) (hε : ε₀ ≠ 0) (hħ : ħ ≠ 0) (hc : c ≠ 0) :
    σ₀ / (ε₀ * c) = π * alphaOf π e ε₀ ħ c := by
  rw [DiracConeKubo.universal (σ₀ := σ₀) (e := e) (ħ := ħ)]
  unfold alphaOf
  field_simp

end MathlibExt.Electrical.Honeycomb
