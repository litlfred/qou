/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.MathlibExt.SchlafliBessel.AbsBesselJLe
import QOU.Transcendental.MathlibExt.SchlafliBessel.BesselJTendstoAiryAi

/-!
# Schläfli's integral for Bessel functions of real order, and the Airy limit

The Bessel function `J_ν` and the Airy function are given by their power series (`BesselAiryReal`).
The files in `SchlafliBessel/` prove, in this order:

1. **Hankel's integral** (`im_contour_hankel`). For `a > 0`, `s ≥ 0`,
   `Im ∮ exp(a e^w − s w) dw = π a^s / Γ(s + 1)` over the path `0 → iπ → iπ + ∞`. For `−2 < s < −1`
   both parts of the path are power series and Euler's reflection formula applies; integration by
   parts moves `s` up by one.
2. **Schläfli's integral** (`im_contour_schlafli`). `Im ∮ exp(r sinh w − ν w) dw = π J_ν(r)` for
   `r > 0`, `ν ≥ 0`: expand `exp(−(r/2) e^{−w})` and use 1 term by term.
3. **The bent contour** (`besselJ_eq_ray`). An entire function has a primitive, so the path may start
   at any real `x ≥ 0` and follow the ray of angle `π/3`. There
   `Re sinh(x + u e^{iπ/3}) ≤ sinh x + cosh x · u/2 − u³/80` (`re_sinh_ray_le`).
4. **The edge bound** (`abs_besselJ_le`). With `r = 2/h³`, `0 < h ≤ 1` and `r cosh x − ν ≤ M/h`,
   `|J_ν(r)| ≤ C_M h exp(−(ν x − r sinh x))`.
5. **The Airy function on the ray** (`airyAi_eq_ray`), from the moments of `exp(−v³/3)`.
6. **The Airy limit** (`besselJ_tendsto_airyAi`). `h⁻¹ J_{2/h³ + ξ/h}(2/h³) → Ai(ξ)` as `h → 0⁺`,
   uniformly on bounded intervals, by dominated convergence with a bound that does not depend on `ξ`.

Each file holds one archimedean statement (strangler ratchet `transcendental-per-theorem`).
Johansson's Lemma 3.9 follows in `QOU/Transcendental/BraidKnotOctonion/JohanssonLemma39/`.

-- Ref: [johansson2001] K. Johansson, Ann. Probab. 29 (2001) 1–35, Lemma 3.9.
-/
