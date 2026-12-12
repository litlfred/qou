# Preregistration, part 3: the second-order budget of the cell, and the tower placement as a theorem (2026-12-08)

Owner 00:35Z: *"Derive what you can"*. Follows parts 1–2 (PR #13224). Nothing wired. CODATA values are comparison targets only and enter no Lean.

## Claims to check

Write `h = q − q⁻¹`, `[3] = q² + 1 + q⁻²`, `ℓ = ln q`.

* **B1 (t/3 is fourth order).** Exactly `t = 3 − h⁴·[3]`, i.e. `q⁶(t − 3) = −(q² − 1)⁴(q⁴ + q² + 1)`. So `t/3` has no second-order term: `ln(t/3) = −16ℓ⁴ + O(ℓ⁶)`. Lean, ring-first.
* **B2 (the cell's second-order coefficient is 3/2).** `ln((m_n − m_p)/(2m_e)) = 2ℓ + (3/2)ℓ² − ℓ³ + O(ℓ⁴)`: `1/2` from `[2]/2` (the K2 count over the Markov parameter `z_D = q²/[2]`), `1` from the tower, `0` from `t/3`. sympy series.
* **B3 (diagnostic only).** Read the remainder as a pure second-order term `exp(Δc·ℓ²)`: `Δc ≈ 1.23`, so the data's second-order coefficient is about `2.73`, against the model's `3/2`. No candidate is proposed from this number.
* **B4 (tower placement as a theorem).** In the jet-tower form `m = m⁽⁰⁾ + Σ_{n≥1} x^n Δ⁽ⁿ⁾` with `x = ħ_q²`, the unit-weight reading `Δ⁽ⁿ⁾ = m⁽⁰⁾` gives `m = T·m⁽⁰⁾` (`T(1 − x) = 1`); a free mass (`Δ⁽ⁿ⁾ = 0`) gives `m = m⁽⁰⁾`; and a difference of two dressed masses is `T` times the difference. So a ratio (bound difference)/(free unit) carries exactly one `T`. Lean, ring-first, over a commutative ring with `T·(1 − x) = 1`; the series is replaced by its closed form, which is the stated reading (the convergence is `prop:jet-tower-convergence`).

## Disclosure

The factorisation in B1 and the series in B2 were seen in a scratch sympy run before this file was written. The ℓ² value in B3 uses `F_need` from part 1.
