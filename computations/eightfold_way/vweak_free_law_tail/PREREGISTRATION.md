# Preregistration: free-cumulant tail of the v_weak fixed point (bean qou-vewd)

Written 2026-12-27 before the probe first runs. Owner card 2026-12-27 18:08Z: "One research pass"
on `BringZeroModeScaleIdentification`.

## Question

The fixed point in `BringZeroModeScaleIdentification`
(`QOU/Transcendental/StandardModel/ElectroweakConditionalDischargeReal.lean`) is

    N = T·D + 1/π + σ·(1/N)·H·(1 − c/N),   σ = −1, D = [2]/2, H = [2]/(8π), c = h², h = q − q⁻¹,
    T = q[4][6][8], evaluated at the proton pin q₀.

`VevResolventContraction` / `VevFreeLawStructure` read it as a resolvent equation
`T' = 1/a + R(a)` whose R-transform `R(w) = Hw − cHw²` has free cumulants `κ₂ = H`, `κ₃ = −cH`
and **no higher cumulants**. The 2026-12-18 attack names the law behind it as a signed free
compound Poisson law (`P_rate`). A free compound Poisson law with one jump `x` has every
cumulant `κ_n = λxⁿ`, not just two. Matching `κ₂ = H`, `κ₃ = −cH` gives `x = −c`, `λ = H/c²`, and
then `κ_{n+1}/κ_n = −c` for every `n ≥ 2`, so the full self-energy is the geometric
resummation `Hw/(1 + cw)` (κ₁ excluded: it is a constant shift that the tree already carries).

So the premise silently truncates the law at κ₃. The question: does that truncation choice
matter, i.e. is it a hidden selection?

## Arms (both evaluated, both reported)

- **A (premise as stated):** self-energy `σ·H·w·(1 − c·w)`, `w = 1/N`.
- **B (single-jump completion, all cumulants):** self-energy `σ·H·w/(1 + c·w)`.

## Predictions (written before running)

- P1: each arm has exactly one root with `N > T·D` near the shipped value 262.418…
- P2: `|N_B − N_A| / N_A < 1e-12`. Reason: `c·w ≈ 0.044/262 ≈ 1.7e-4`, so the first dropped
  term `σHc²w³` is `≈ 0.08 · 1.9e-3 · 5.5e-8 ≈ 1e-11` absolute, `≈ 3e-14` relative.
- P3: the difference is below the measured 1σ window on `v_weak/m_p` (267 ppb) by at least
  four orders of magnitude, so **no comparison with data can distinguish the two arms**, and
  the truncation is not a selection against the target.

What each outcome would mean:
- P2 and P3 hold: the truncation at κ₃ is numerically inert. The premise's content is the
  value of κ₂ and κ₃ (H, c, σ) and the zero mode; the cumulant tail is not a degree of freedom.
  Scope (a); it derives nothing.
- P2 fails: the tail is a live choice and must be ruled before the row can be cited.

## Method

mpmath at 60 digits (`mp.dps = 60`), proton pin `q₀ = 1.10997858275138080759` (exact decimal string,
the same pin as `computations/eightfold_way/vweak_bring_zero_mode/probe.py`). No float64.
No measured value enters either root; the 267 ppb window is quoted only in P3.
