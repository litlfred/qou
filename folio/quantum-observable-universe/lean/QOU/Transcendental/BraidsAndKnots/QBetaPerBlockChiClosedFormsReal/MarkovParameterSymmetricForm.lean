import QOU.Transcendental.BraidsAndKnots.QBetaPerBlockChiClosedFormsReal.DeltaTauMSurrogateTaylorCoeff3

/-!
# `QBetaPerBlockChiClosedFormsReal`, step 10 of 14: `markov_parameter_symmetric_form`

Split from `QOU.Transcendental.BraidsAndKnots.QBetaPerBlockChiClosedFormsReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `QBetaPerBlockChiClosedFormsReal.lean`.

Archimedean step: T3 markov_parameter_symmetric_form
-/

namespace QOU.BraidKnot
open Topology

/-! ### Orders 4–7 Taylor coefficients — formalized via an iterated-Leibniz recurrence

The order-3 explicit-closed-form template does not extend (order-4 would need the
degree-≈57 third-derivative closed form). Instead we build a general **iterated
Leibniz** lemma (`iteratedDeriv_mul_eq_sum`, missing from Mathlib v4.24) and apply
the recurrence on the polynomial identity `f·D = N`
(`f = delta_tau_M_surrogate`, `D = 4q⁸(q²+q+1)`, `N` the numerator):

  `Σ_{k=0}^{n} C(n,k)·f⁽ᵏ⁾(1)·D⁽ⁿ⁻ᵏ⁾(1) = N⁽ⁿ⁾(1)`,

solving the `k=n` term against `D(1)=12` to recover `f⁽ⁿ⁾(1)` from the lower
derivatives. This yields `c₄ = 77/18`, `c₅ = 1349/108`, `c₆ = -191/4`,
`c₇ = 26285/162`, sorry-free.

These are the **canonical (borromean)** coefficients. They agree exactly with
`qbeta-c3-multiblock-recursion-attack.witness.json`, regenerated 2026-09-07 in
the same frame by an independent route — `sp.series` on the closed form, where
the proofs below go through `iteratedDeriv` and the Leibniz recurrence. That
witness also carries the superseded grouped-frame values under
`grouped_frame_superseded` (`c₃ = -41/9`, `c₄ = 149/18`, `c₅ = -1729/108`,
`c₆ = 111/4`, `c₇ = -3665/81`) and asserts what this migration turns on:
`c₀…c₂` are frame-independent, `c₃` is not.

The five private helpers below are general (monomial iterated derivative, a
`ContDiffAt`-local iterated Leibniz, a Pascal reindex, and a polynomial
iterated-derivative-at-1 evaluator); they could be upstreamed. -/
section QBetaTaylorOrders47
open Finset

end QBetaTaylorOrders47

/-! ### Extension #4 — canonical √q-bearing Δτ_M (conditional on
class axiomatisation of canonical Wenzl–Markov weights)

**Sibling on main (2026-06-03)**: `QOU.QBeta.OverE0ClassicalVanishing`
proves `S(q) = Q_β(q) / E_0(q)` vanishes at `q = 1`. That is a
DIFFERENT object: `S` is the SDP-constraint scalar (post-Markov-trace,
post-E_0-normalisation), whereas `delta_tau_M_canonical` below is the
PRE-archimedean Markov-trace level object. Both vanish at the
classical point but for distinct structural reasons (S's vanishing
is residue-alignment of `Q_β`'s `(q-1)` zero with `E_0`'s `1/(q-1)`
pole; Δτ_M's vanishing is the `(q²−1)` factor in each per-block
`chi_block_λ`). -/

/-- The Markov parameter `z(q) = √q / (1 + q)`. Pure archimedean
construction — depends on `Real.sqrt`. Source: Wenzl.

**CONVENTION C, deliberately, and this is the declaration that says so.**
`√q / (1 + q)` is exactly `z_C`; canonical is convention D,
`z_D = q³ / (q² + 1)` (owner ruling 2026-08-15). Two reasons this site is
not migrated:

* Its only consumer, `QBetaCanonicalMarkovWeightsInstance`, exists to prove
  `CanonicalMarkovWeightsH3` INHABITABLE — so that the §3b-cond conditional
  theorems are non-vacuous — and says in its own header that it is "NOT a
  claim that this is THE canonical Wenzl–Markov instance". Inhabitation does
  not need the canonical `z`.
* `markov_parameter_symmetric_form` below proves
  `√q / (1 + q) = 1 / (√q + 1 / √q)`, which is a TRUE identity about `z_C`.
  Substituting `z_D` would falsify a sorry-free theorem, not migrate it.

Re-deriving the C-frame objects under D is a separate tranche (bean
`qou-cds1`); per `QOU.QBeta.decayLadder_zC_threeRow_ne_zero` a plain
`z_C → z_D` substitution is not a valid move there either. Until this
docstring existed the site was the ONE `actionable` (undeclared) Lean
convention-C definition in the corpus — see `scripts/lean-markov-convention-audit.py`. -/
noncomputable def markov_parameter (q : ℝ) : ℝ :=
  Real.sqrt q / (1 + q)

/-- **Theorem (symmetric form of the Markov parameter).** For `q > 0`,
`z(q) = 1 / (√q + 1/√q)`.

This is the alternative defining form used in the canonical Wenzl
construction. Proof outline: clear denominators on both sides,
multiply through by `(1 + q) · √q`, and use `Real.mul_self_sqrt :
√q · √q = q` for `q ≥ 0` to identify the cross-terms.

**Status**: sorry-free. Cross-multiply, use `Real.mul_self_sqrt :
√q · √q = q` for `q ≥ 0`, finish with `field_simp; linarith`. -/
theorem markov_parameter_symmetric_form (q : ℝ) (hq : 0 < q) :
    markov_parameter q = 1 / (Real.sqrt q + 1 / Real.sqrt q) := by
  unfold markov_parameter
  have hsq_pos : 0 < Real.sqrt q := Real.sqrt_pos.mpr hq
  have hsq_ne : Real.sqrt q ≠ 0 := ne_of_gt hsq_pos
  have hsq_sq : Real.sqrt q * Real.sqrt q = q := Real.mul_self_sqrt hq.le
  have h1q_ne : (1 : ℝ) + q ≠ 0 := by linarith
  field_simp
  linarith [hsq_sq]

end QOU.BraidKnot
