# The exact error of the corrections to the electric strength, after n orders (2026-12-29)

**Question** (owner, 2026-12-29 21:32Z): "exact formula for error bound?" Follows [PR 21611](https://github.com/litlfred/qou/pull/21611), which holds the bounds themselves.

**Where the Lean is.** General lemmas: `MathlibContrib` in litlfred/mathlib4 (`Algebra.BigOperators.SeriesRatioError`, `Analysis.SpecialFunctions.ExpSumError`, `Analysis.SpecialFunctions.CosAverageBounds`, `Analysis.Convex.ReferenceJensen`). Statements about the response: `QOU.StandardModel.UniformLoopBound`.

## Setting

A finite lattice gives the averaged vacuum weight as a sum over currents `j`, with weights `c_j` of either sign and damping `Q_j ≥ 0`:

    Z(t) = Σ_j c_j exp(-t Q_j),    K(t) = Σ_j c_j a_j² exp(-t Q_j),    P(t) = K(t)/Z(t).

`P` is the response to a background, `a_j` the flux of the background through the current, and `t = 4πα`. For spin 1/2 the sums are finite. `Z(t) > 0`, since it is an average of positive determinants.

## 1. The averaged weight (Lean: `order_n_error_exact`)

    E_n[Z](t) = ((-t)^n / (n-1)!) ∫₀¹ (1-u)^(n-1) Σ_j c_j Q_j^n exp(-u t Q_j) du,   n ≥ 1.

It holds for `K` too, with `c_j a_j²` in place of `c_j`.

## 2. The response (Lean: `ratio_error`)

Let `k_m`, `z_m` be the coefficients of `K`, `Z`, and let `p_m` be those of the response, fixed by `Σ_{i ≤ m} p_i z_{m-i} = k_m`. Then exactly

    P(t) - Σ_{m<n} p_m t^m = ( E_n[K](t) - Σ_{m<n} p_m t^m E_{n-m}[Z](t) ) / Z(t).

Every term on the right is given by section 1. The shift of the inverse strength is `P/(1 - tP) = K/(Z - tK)`, again a ratio of two sums, so the same formula applies with `Z - tK` in place of `Z`.

## 3. The response, in a form without the volume in it

Write `M_n = ⟨a² Q^n⟩` and `z_n = ⟨Q^n⟩` for the averages with weights `c_j exp(-tQ_j)/Z(t)`, and take off every split into two separate averages:

    κ_n = M_n - Σ_{m<n} binom(n,m) κ_m z_{n-m}.

This is the joint cumulant of `a²` with `n` copies of `Q`. Then `dκ_n/dt = -κ_{n+1}` (Lean: `kap_deriv`), and as long as `Z` does not vanish on `[0,t]` (Lean: `response_error_exact`)

    P(t) - Σ_{m<n} p_m t^m = ((-t)^n / (n-1)!) ∫₀¹ (1-u)^(n-1) κ_{ut}(a²; Q, …, Q) du.

The coefficients are `p_m = (-1)^m κ_m(0)/m!`. Both statements hold for every `n`.

## 4. Volume

- **The averaged weight:** no. `Q_j^n` grows like a power of the volume, and so does the error.
- **The ratio formula:** the exact right side is as uniform as the response itself, but taking absolute values term by term is not. For `N` independent copies of the 3x3 lattice, with the background in one of them, the response does not change, while the size bound (n = 2, t = 0.1, relative to P(0)) grows: 2.29e-3, 2.95e-3, 3.63e-3 for N = 1, 2, 3.
- **The cumulant formula:** independent parts drop out exactly, at every order (Lean: `kap_independent`). This is the form in which to look for a uniform bound.
- **What is proved.** For n = 1 and spinless strands, with one-loop value `X`: `-X ≤ P - X ≤ 0` in every volume (upper side in Lean, PR 21611).
- **n = 2** is settled in `2026-12-29-fine-structure-uniform-bound.md`: a bound uniform in the volume, for `t` below an explicit threshold. For n ≥ 3 it is open.

## 5. Test on exactly solved lattices

Rules: `computations/probes/fine_structure_bound/error-formula-rules.md`, written before the run. Spin 1/2, 3x3 square and 2x2x2 cube, t = 0.1, 1, 5, n = 1 to 5: 30 cases.

- Double precision (`error_formula_check.py`): 29 of 30 pass the 1e-9 rule. **One misses:** the cube at t = 0.1, n = 5, relative difference 4e-8. The error there is 7e-9 of P(0), so the difference is about 3e-16 of P(0), the rounding level of the subtraction.
- Checked afterwards with 50 digits and the same weights (`error_formula_highprec.py`, ratio formula only): all 30 agree, the worst relative difference being below 1e-42.
- The cumulant formula was compared for n = 1, 2, 3 in double precision and passes in all 18 cases.

At t = 5 the error after n orders is as large as the response or larger, for n = 2 to 5 on both lattices: more orders do not help there.

## 6. Limits

Finite lattices, bare gap fixed, one charged strand, a Gaussian photon added. No measured value enters, and nothing here is a statement about the value of α.
