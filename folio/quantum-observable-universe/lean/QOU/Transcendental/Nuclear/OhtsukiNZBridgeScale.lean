import QOU.Nuclear.ObservableComplexVolumeVsFullPotential
import QOU.Transcendental.Nuclear.OhtsukiKappaVsCkSign

set_option autoImplicit false

/-!
# QOU.QBeta.OhtsukiNZBridgeScale — the order-b² match locks bridge scale to the A-binary (B1)

The B1 consistency-forcing search (bean `qou-uxwc`, 2026-08-15 attack-options
ledger): hunt the sorry-free assets for an independent pin of the order-`u²`
Im normalization. Finding: the corpus carries TWO exact order-b² expansions
of the 4₁ complex volume —

* the **Ohtsuki tower** `𝔙_b = 𝔙₀ + κ₁·(2πb²) + O(b⁴)` with the DERIVED
  real rung `κ₁ = 11√3π/108 > 0` (`OhtsukiKappaVsCkSign.kappa1`,
  PSLQ-exact, Lean-pinned);
* the **NZ geometric deformation** `𝔙(u) = 𝔙₀ + i·κ_A·u² + O(u⁴)` with
  `κ_A ∈ {κ_pot, κ_shape}` — the open A-binary (`TauNormalizationChoice`).

**Conditional on a linear bridge `u = c·b` identifying the two deformation
directions** (the quantum fluctuation `b` with the geometric meridian `u` —
this identification is exactly the open fibre→observable functor content and
is NOT asserted here), matching the order-`b²` terms forces

    i·κ_A·c² = 2π·κ₁      ⇒      c² = −i·(2πκ₁/κ_A).

Consequences, each proved below from that single matching hypothesis:

1. `c²` is **purely imaginary** (`bridge_sq_re_zero`) — the bridge ratio
   lies at `arg c ∈ {−π/4, 3π/4}`, reproducing the diagonal-ray geometry
   (`ModularRayDiagonalPrune`) as a CONSEQUENCE of the match rather than an
   input;
2. the **scale is locked to the A-binary**: `‖c‖² = 2πκ₁/κ_A`
   (`bridge_normSq`), so the two conventions demand bridge scales differing
   by exactly 2 (`conventions_scale_ratio_two`) — any independent pin of
   the bridge scale `‖c‖` decides the A-binary, and conversely.

**B1 verdict encoded here: at order b² the binary is genuinely undetermined
by the current sorry-free assets** — each convention is consistent with the
match under its own bridge scale; no asset independently pins `‖c‖`. The
search either ends at an independent `‖c‖` pin (decides A) or this
double-consistency stands (proved undetermined at this order).

## Honesty (§3b-cond; anti-laundering)

The matching hypothesis (`hmatch`) is explicit and conditional — the
deformation-identification bridge is open conjecture territory
(`conj:stokes-dt-bps-bridge` adjacent); nothing here asserts it holds.
No numerical `S`, no `c_k`, no instance wired.

## References

- [neumann-zagier1985] Neumann & Zagier, Topology 24 (1985). https://doi.org/10.1016/0040-9383(85)90004-7
- [andersen-hansen2006] https://doi.org/10.1142/S0218216506004555 (the κ-tower)
- [leitner2026] docs/coordination/2026-08-02-c3-odd-aomega-unification.md (the single open question).

Archimedean step: T3 `bridge_sq_mul`. The remaining 4 statement(s) of this file are one per module in the `OhtsukiNZBridgeScale/` chain; import `QOU.Transcendental.Nuclear.OhtsukiNZBridgeScale.OrderTwoMatchNeg` for all of them.

-/

namespace QOU.QBeta.OhtsukiNZBridgeScale

open QOU.QBeta.ObservableComplexVolumeVsFullPotential
open QOU.QBeta.OhtsukiKappaVsCkSign

/-- The order-b² matching condition: under a linear bridge `u = c·b`, the NZ
term `i·κ_A·(c·b)² ` equals the Ohtsuki term `κ₁·2π·b²` for all `b` iff the
coefficients match. We take the coefficient identity as the hypothesis. -/
def OrderTwoMatch (κA : ℝ) (c : ℂ) : Prop :=
  Complex.I * (κA : ℂ) * c ^ 2 = ((2 * Real.pi * kappa1 : ℝ) : ℂ)

/-- Under the match, `κ_A·c² = −(i·2πκ₁)` (division-free form). -/
theorem bridge_sq_mul {κA : ℝ} {c : ℂ} (h : OrderTwoMatch κA c) :
    (κA : ℂ) * c ^ 2 = -(Complex.I * ((2 * Real.pi * kappa1 : ℝ) : ℂ)) := by
  have h' := congrArg (fun z => Complex.I * z) h
  simp only at h'
  rw [show Complex.I * (Complex.I * (κA : ℂ) * c ^ 2)
        = Complex.I * Complex.I * ((κA : ℂ) * c ^ 2) by ring,
      Complex.I_mul_I, neg_one_mul] at h'
  exact neg_eq_iff_eq_neg.mp h'


end QOU.QBeta.OhtsukiNZBridgeScale
