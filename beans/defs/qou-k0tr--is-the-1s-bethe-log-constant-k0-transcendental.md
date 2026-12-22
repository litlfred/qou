---
# qou-k0tr
$schema: bean/1.0.0
title: 'OPEN: is the 1S Bethe-log constant k0 transcendental? (each truncation is, given Baker)'
status: todo
type: epic
priority: normal
tags:
    - open-conjecture
    - transcendence
    - hydrogen
created_at: 2026-12-19T15:30:00Z
updated_at: 2026-12-22T11:20:25Z
parent: b9cj
---

Open conjecture. Do not complete this bean until the mathematics closes (AGENTS.md 13a).

## Question
Is `ln k0(1S)`, equivalently the series limit `S = Σ_{k≥2} (2/k − I_k)`, transcendental?
`S = −1.788460166474283626909151395818908302326819971…` (agrees to 1e−62 across two precisions).

## What is known (PR litlfred/qou#14119)
- `I1S_log_form`: `I_{n+2} = aRat n + bLog n · ln((2n+4)/(n+1))`, rational coefficients. Proved.
- `truncation_log_part_pos`: `bLog n = (n+2)α^(2n+2)(1−α)^4 > 0`, α=(n+1)/(n+3), so the log
  part of every truncation is > 0. Proved, no hypothesis.
- `truncation_transcendental`: every finite truncation is transcendental, conditional on the
  class `BakerRationalLogs` (Baker 1966; Hermite–Lindemann suffices). No instance.
- Exact probe `bethe_log_truncation_log_part_probe.py`: Λ_N ≠ 0 for N ≤ 200 (now subsumed).

## Shape of the limit (scope a)
`Σ_k g_k(y) = 16/(1−y²)³ · [geometric in q + y(1−y²)·q·Φ(q,1,1−y)]`, Φ the Lerch
transcendent. With `Φ(q,1,1−y) = ∫₀¹ t^(−y)/(1−qt) dt`, S is a double integral of an algebraic
function times `t^(−y)`: NOT shown to be an exponential period (CORRECTED 2026-12-19 17:30Z: the t-exponent
depends on s, so the integrand is exp(-y(s) ln t)·algebraic, not KZ form). S is a convergent
series of exponential periods; whether S is itself a period/exponential period is open.

## Negatives
PSLQ at 60 digits: no relation with bases 1, ln2, ln3, π², ζ(3), Li₂(1/2), Li₂(1/3) and
products to weight 3. Scope (a): absence of a small relation, not a proof of irreducibility.

## Next honest steps
1. Literature: transcendence of Lerch values Φ(q,1,a) at rational a and of integrals of t^(−y);
   Nesterenko/Shidlovskii (E- and G-functions) may apply to the y-integral.
2. Check whether the inner sum is a G-function in q; if so Siegel–Shidlovskii type results may
   apply after integration in y.
3. Extend PSLQ with Lerch/Hurwitz-zeta derivative bases ψ'(a), Catalan-type constants.

Audit: docs/audits/hydrogen-spectral-algebra/2026-12-19-k0-transcendence-preregistration.md

## 2026-12-19 17:35Z (claimed by thread E8a3oG)
- Literature search: only numerical evaluations of ln k0 (e.g. quant-ph/0504001); no closed form or
  transcendence statement found (search, not full reading).
- Extended PSLQ at 80 digits on L = ln k0 with bases incl. gamma, ln pi, Catalan, psi'(1/3), psi'(1/4),
  pi*ln2, e^-1,e^-2,e^-4: negative. One returned relation (coeffs ~3.5e5) had residual 1.6e-60 at 85
  digits, so rejected as spurious.
- S to 85 digits: -1.788460166474283626909151395818908302326819971271001011666793898732916825572023533737
- Remaining next steps: G-function / Siegel-Shidlovskii route for the inner sum in q at fixed s;
  check whether the s-integral of Lerch(s^2,1,-y(s)) reduces (e.g. to Hurwitz-zeta derivatives).
- 17:45Z assessment of the G-function route: at fixed s the inner sum Σ_k s^(2k)/(k − y(s)) is a
  Lerch series whose parameter y(s) = (1−s)/(1+s) moves with the integration variable. The
  Siegel–Shidlovskii (E-functions) and Chudnovsky/André (G-function values) results need fixed
  algebraic parameters evaluated at algebraic points, so neither applies to the s-integral directly.
  No near-term route is left in this thread. The bean goes back to todo and stays open.
