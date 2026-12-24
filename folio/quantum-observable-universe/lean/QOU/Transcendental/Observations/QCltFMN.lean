import QOU.Transcendental.Observations.QCltFMN.Corollary30
import QOU.Transcendental.Observations.QCltFMN.KolmogorovRate
import QOU.Transcendental.Observations.QCltFMN.JonesKolmogorovOfTwoLe
import QOU.Transcendental.Observations.QCltFMN.JonesKolmogorovRoot
import QOU.Transcendental.Observations.QCltFMN.LawSKolmogorov

/-!
# Féray–Méliot–Nikeghbali, Corollary 30, proved with its constant `76.36`

`QCltBerryEsseenCited.FMNCorollary30` states the cited Berry–Esseen bound: a centred law with a
finite moment generating function near `0`, variance `V > 0` and uniform cumulant bounds
`|κ_r| ≤ N r^{r−2} (2D)^{r−1} A^r` is within `76.36·(A/σ̃)³·√(D/N)` of the normal law in
Kolmogorov distance, `σ̃² = V/(ND)`. **`fmnCorollary30`** proves it as stated.

## Why it holds

Write `B = (A/σ̃)³·√(D/N)`, the bound without its constant.

1. The cumulant bounds make the cumulant series converge on a disc around `0`. The moment
   generating function and the exponential of that series agree near `0`, so by the identity
   theorem they agree wherever both exist, in particular on the imaginary axis inside the disc
   (`complexMGF_eq_exp_near`). No moment beyond a neighbourhood of `0` is needed.
2. The mean is `0`, so the series is `V z²/2` plus terms of order at least three. The factorials
   beat the powers: `(m+3)^{m+1} ≤ (m+3)!·e^m/2` (`pow_le_factorial_mul_exp`). The remainder is
   therefore a geometric series with ratio `2eDA|z|` (`norm_ser_sub_le`).
3. At `z = it/√V` with `|t| ≤ 1/(20B)` the ratio is at most `0.544`, and the remainder is at most
   `(22/5)·B·|t|³ ≤ t²/4`. So the characteristic function of the normalised law differs from
   `e^{−t²/2}` by at most `(22/5)·B·|t|³·e^{−t²/4}` (`norm_charFun_sub_le_rate`).
4. Esseen's smoothing inequality (`QCltEsseenSharp.esseen`) with `T = 1/(20B)` gives
   `(4·(22/5)/√π + 480/(π√(2π)))·B`, and the bracket is below `76.36` (`fmn_const_le`).

## Consequences

The Berry–Esseen bounds for the Temperley–Lieb generator sum that took the corollary as a
hypothesis hold without it, with the constant `76.36`: `kolmogorov_rate` (sequences),
`jones_kolmogorov_of_two_le` (`δ ≥ 2`), `jones_kolmogorov_root` (`δ = 2cos(π/k)`, `k ≥ 4`) and
`lawS_kolmogorov` (the spectral law, `δ = q + q⁻¹`).

-- Ref: [feray-meliot-nikeghbali2019] Corollary 30, §4.1
-/
