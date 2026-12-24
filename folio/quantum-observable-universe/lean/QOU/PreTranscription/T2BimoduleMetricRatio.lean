import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

set_option autoImplicit false

/-!
# N28: bimodule (central) bicovariant metrics on Woronowicz's 4D calculus fix the ratio

Setting (cited, not formalised here). Heckenberger–Schmüdgen, "Levi-Civita connections on the
quantum groups SL_q(N), O_q(N) and Sp_q(N)", q-alg/9512001 (Comm. Math. Phys. 185 (1997)),
Lemma `l-invmetrika`: the invariant metrics on the bicovariant calculus `Γ_{±,z}` on
`O(SL_q(N))` are exactly
`g(η_ij ⊗ η_kl) = q^{2j} α δ_il δ_jk + β δ_ij δ_kl`, nondegenerate iff `α ≠ 0`, `α + sβ ≠ 0`,
with `s = Σ_i q^{-2i}` (for `N = 2`: `s = q⁻² + q⁻⁴`). HS's metrics are only left `A`-linear.
Corollary `f-symmmetrik`: every invariant metric is symmetric, `g ∘ σ = g`, so the
braided symmetry condition does not cut the family.

Computed (sympy, exact in `q`, scripts listed in the README): imposing in addition that `g` is a
bimodule map (right `A`-linear too: what Beggs–Majid require of a metric) gives nine polynomial
conditions in `(α, β)`; every one of them is `(q² − 1)(α q⁴ + β)` times a unit for transcendental
`q`. The simplest is `α q⁶ − α q⁴ + β q² − β = 0`.

This file proves, ring-first:
* `bimodule_condition_factor`, `bimodule_forces_ratio`: that condition forces `β = −q⁴ α`
  whenever `q² − 1` is not a zero divisor.
* `bimodule_metric_trace_scale`: for that ratio, `q⁴ (α + s β) = −q⁶ α` (with `s q⁴ = q² + 1`),
  so the central metric is nondegenerate iff `α ≠ 0`, and its scale on the trace direction
  has the opposite sign to `α` (relative sign `−q²`).
* `classical_form_is_minus_two_det`, `classical_form_minkowski`: at `q = 1` the ratio is `−1`, and
  the form is `tr(XY) − tr X tr Y`, which on `2×2` matrices is `−2 det` (polarised). On a
  Hermitian matrix with entries `t ± z`, `x ± i y` this is `−2 (t² − x² − y² − z²)`: Minkowski.
-/

namespace QOU.PreTranscription.T2BimoduleMetricRatio

variable {R : Type*} [CommRing R]

/-- The simplest right-linearity condition on the HS family factors through `α q⁴ + β`. -/
theorem bimodule_condition_factor (q α β : R) :
    α * q ^ 6 - α * q ^ 4 + β * q ^ 2 - β = (q ^ 2 - 1) * (α * q ^ 4 + β) := by
  ring

/-- Bimodule (central) + bicovariant forces `β = −q⁴ α`, once `q² − 1` is not a zero divisor. -/
theorem bimodule_forces_ratio [NoZeroDivisors R] (q α β : R) (hq : q ^ 2 - 1 ≠ 0)
    (h : α * q ^ 6 - α * q ^ 4 + β * q ^ 2 - β = 0) : β = -(q ^ 4 * α) := by
  have h' : (q ^ 2 - 1) * (α * q ^ 4 + β) = 0 := by
    rw [← bimodule_condition_factor]; exact h
  rcases mul_eq_zero.mp h' with h1 | h2
  · exact absurd h1 hq
  · linear_combination h2

/-- With `s·q⁴ = q² + 1` (i.e. `s = q⁻² + q⁻⁴`) and `β = −q⁴ α`: `q⁴(α + sβ) = −q⁶ α`. -/
theorem bimodule_metric_trace_scale (q α β s : R) (hs : s * q ^ 4 = q ^ 2 + 1)
    (hβ : β = -(q ^ 4 * α)) : q ^ 4 * (α + s * β) = -(q ^ 6 * α) := by
  subst hβ
  linear_combination (-(q ^ 4 * α)) * hs

/-- For a `2×2` matrix `[[a,b],[c,d]]`: `tr(X²) − (tr X)² = −2 det X`. -/
theorem classical_form_is_minus_two_det (a b c d : R) :
    (a * a + b * c + c * b + d * d) - (a + d) * (a + d) = -2 * (a * d - b * c) := by
  ring

/-- Hermitian parametrisation `a = t + z`, `d = t − z`, `b c = x² + y²`: the classical central
metric is `−2 (t² − x² − y² − z²)`, Lorentzian with the trace (`θ`) direction `t` set apart. -/
theorem classical_form_minkowski (t x y z b c : R) (hbc : b * c = x ^ 2 + y ^ 2) :
    ((t + z) * (t + z) + b * c + c * b + (t - z) * (t - z)) - ((t + z) + (t - z)) * ((t + z) + (t - z))
      = -2 * (t ^ 2 - x ^ 2 - y ^ 2 - z ^ 2) := by
  linear_combination 2 * hbc

/-! ### Woronowicz braiding: spectral idempotents (lift of `Ω²`)

`σ` on left-invariant `Ω¹ ⊗ Ω¹` satisfies `(σ − 1)(σ + q²)(σ + q⁻²) = 0` (HS q-alg/9512001, §2,
and Mukhopadhyay 2003.14196 Prop. `26thjan20201`, eigenspace dimensions 10, 3, 3). Cleared of
denominators: `(s − 1)(s + q²)(q² s + 1) = 0`. The unnormalised spectral idempotents are
`e₁ = (s + q²)(q² s + 1)`, `eₐ = (s − 1)(q² s + 1)`, `e_b = (s − 1)(s + q²)`. They are orthogonal,
square to scalar multiples of themselves, and add up (with weights) to a unit. The lift
`i : Ω² → Ω¹ ⊗ Ω¹` used in the README is `eₐ/cₐ + e_b/c_b` composed with `(∧|)⁻¹`; these identities
are what make `i ∘ ∧` idempotent with kernel `ker(σ − 1)`. -/

section Spectral
variable (q s : R) (hcub : (s - 1) * (s + q ^ 2) * (q ^ 2 * s + 1) = 0)
include hcub

theorem e1_sq : ((s + q ^ 2) * (q ^ 2 * s + 1)) ^ 2
    = (q ^ 2 + 1) ^ 2 * ((s + q ^ 2) * (q ^ 2 * s + 1)) := by
  linear_combination (q ^ 4 + q ^ 2 * s + q ^ 2 + 1) * hcub

theorem ea_sq : ((s - 1) * (q ^ 2 * s + 1)) ^ 2
    = (q ^ 2 - 1) * (q ^ 2 + 1) ^ 2 * ((s - 1) * (q ^ 2 * s + 1)) := by
  linear_combination (-q ^ 4 + q ^ 2 * s - q ^ 2 + 1) * hcub

theorem eb_sq : q ^ 4 * ((s - 1) * (s + q ^ 2)) ^ 2
    = -((q ^ 2 - 1) * (q ^ 2 + 1) ^ 2) * ((s - 1) * (s + q ^ 2)) := by
  linear_combination (q ^ 4 + q ^ 2 * s - q ^ 2 - 1) * hcub

theorem e1_ea : ((s + q ^ 2) * (q ^ 2 * s + 1)) * ((s - 1) * (q ^ 2 * s + 1)) = 0 := by
  linear_combination (q ^ 2 * s + 1) * hcub

theorem e1_eb : ((s + q ^ 2) * (q ^ 2 * s + 1)) * ((s - 1) * (s + q ^ 2)) = 0 := by
  linear_combination (q ^ 2 + s) * hcub

theorem ea_eb : ((s - 1) * (q ^ 2 * s + 1)) * ((s - 1) * (s + q ^ 2)) = 0 := by
  linear_combination (s - 1) * hcub

end Spectral

/-- Weighted partition of unity (Lagrange interpolation; no cubic needed). -/
theorem spectral_partition (q s : R) :
    (q ^ 2 - 1) * ((s + q ^ 2) * (q ^ 2 * s + 1)) + (s - 1) * (q ^ 2 * s + 1)
      - q ^ 4 * ((s - 1) * (s + q ^ 2)) = (q ^ 2 + 1) ^ 2 * (q ^ 2 - 1) := by
  ring

end QOU.PreTranscription.T2BimoduleMetricRatio

#print axioms QOU.PreTranscription.T2BimoduleMetricRatio.bimodule_forces_ratio
#print axioms QOU.PreTranscription.T2BimoduleMetricRatio.bimodule_metric_trace_scale
#print axioms QOU.PreTranscription.T2BimoduleMetricRatio.classical_form_minkowski
#print axioms QOU.PreTranscription.T2BimoduleMetricRatio.eb_sq
#print axioms QOU.PreTranscription.T2BimoduleMetricRatio.spectral_partition
