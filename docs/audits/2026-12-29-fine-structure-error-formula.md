# The exact error of the corrections to the electric strength, after n orders (2026-12-29)

**Question** (owner, 2026-12-29 21:32Z): "exact formula for error bound?" Follows [PR 21611](https://github.com/litlfred/qou/pull/21611), which holds the bounds themselves.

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

`dP/dt = -(⟨a²Q⟩ - ⟨a²⟩⟨Q⟩)` (Lean: `response_deriv`). Repeating this (by hand), the `n`th derivative is `(-1)^n κ_t(a²; Q, …, Q)`, the joint cumulant with `n` copies of `Q`, for the weights `c_j exp(-tQ_j)/Z(t)`. So

    P(t) - Σ_{m<n} p_m t^m = ((-t)^n / (n-1)!) ∫₀¹ (1-u)^(n-1) κ_{ut}(a²; Q, …, Q) du.
