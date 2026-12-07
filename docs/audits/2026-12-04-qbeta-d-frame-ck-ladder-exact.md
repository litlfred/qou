# Q_β: the D-frame c_k ladder, exact, beyond N = 0

**Date:** 2026-12-04. **Beans:** `qou-cds1` (S1: re-derive the Q_β c_k ladder under D), `qou-q2oa`
(ladder phase α). **Gap source:** [`2026-12-04-gg-derivation-chain-red-team.md`](2026-12-04-gg-derivation-chain-red-team.md)
item 9 and gap 8; [`2026-12-04-gg-red-team/E-archimedean-qbeta.md`](2026-12-04-gg-red-team/E-archimedean-qbeta.md)
row 15 ("c_k ladder TRUNCATED at N = 0").

**Lean:** `QOU/Nuclear/DFrameCkLadderExact.lean` (namespace `QOU.QBeta.DFrameCkLadder`), sorry-free, axioms
`[propext, Classical.choice, Quot.sound]`, generic `CommRing`, no new strangler crossing.
**Probe:** `computations/probes/qbeta_d_frame_ck_ladder_exact_probe.py` → `qbeta-d-frame-ck-ladder-exact.witness.json`
(16/16; exact `fractions`, with mpmath only to check the closed form).

## Result

The scored D-frame row is `Q_β = |ε_flavour(V³)| · E₀`, with `ε_flavour(V³) = (q²−1)P(q)/(q⁴(q²+1)³)` and the
canonical scale `E₀ = m_e (q⁴+1)/(q²(q²−1)) / (1 − ℏ_q²)` (U-1 class unit, owner ruling 2026-12-04). Apart from
the unit `m_e`, every factor is rational in `q`, and the `(q² − 1)` cancels between `ε` and `E₀`.

In the tower variable `x = ℏ_q = 1 − q⁻¹` the whole row is one rational function:

    Q_β / m_e = R(x) = Pt(x)·((1−x)⁴ + 1) / ((1−x)⁵ (1+x) (x² − 2x + 2)³),   Pt(x) = −(1−x)¹² P(1/(1−x)),

with `R(0) = 3/4`. It factors uniquely as a product ladder

    R(x) = (3/4) · ∏_{k≥1} (1 + c_k x^k),

| k | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 |
|---|---|---|---|---|---|---|---|---|
| c_k | −1 | 3/2 | 1/2 | −15 | −135/4 | −238/3 | −1211/8 | −4559/16 |

The probe lists 40 rungs. Every `c_k` lies in `ℤ[1/6]`. They come from the division-free recursion
`c_n = [xⁿ]((4/3)R / ∏_{k<n}(1 + c_k x^k))`, with no factorial and no `1/k`. Lean proves the first six over
any commutative ring (`ladder_six_rungs`).

**Where the archimedean step is.** Only `q₀` is archimedean. It enters as the located rational cut of
`q0-80dps-anchor-roundtrip.witness.json` (width 1e-85). Every partial product and every tail is then
evaluated in exact rationals on that cut, with a Lipschitz bound for the cut width.

**Tail after N rungs**, `T_N = R / ((3/4)∏_{k≤N}(1 + c_k x^k)) − 1`, at `q₀`:

| N | 0 | 1 | 2 | 4 | 6 | 10 | 20 | 40 |
|---|---|---|---|---|---|---|---|---|
| T_N | −8.7e−2 | +1.3e−2 | −1.4e−3 | −4.2e−4 | −1.8e−5 | −6.9e−8 | −8.3e−14 | −2.1e−25 |

The full product reproduces the dashboard value 0.349878974933 MeV.

**Growth (measured, not proved).** `|c_k|^{1/k}` rises toward `1/x* = 2.744`. Here `x* = 0.36441` is the smallest
zero of `R`, the first `q > 1` where `ε_flavour(V³)` changes sign (`q* = 1.57334`). So the ladder's radius in
`ℏ_q` is set by the flavour sign flip, and each rung at `q₀` gains a factor of about `x₀/x* ≈ 0.27`.

**The tower factor is one Witt rung.** In the additive (Witt) form `(4/3)R = ∏(1 − x^k)^{−a_k}`, the ruled
factor `1/(1 − ℏ_q²)` is exactly `a₂ += 1` and nothing else (probe). In product-ladder form it is `c_k = 1` at
`k = 2, 4, 8, …` (`tower_rungs`, proved). The tower series itself stays ruled, not derived (`qou-y3bm`, owned by
the mass-tower thread).

## What this closes and what it does not

* **Closes:** red-team row 15 as stated. The scored D-frame value is not truncated at `N = 0`. It is the
  whole ladder summed, and the ladder is now explicit: exact rungs, a tail on the `q₀` cut, one
  archimedean step.
* **Does not move Q_β.** The ladder *is* the scored closed form expanded, so the miss against CODATA (−55.3 %)
  is unchanged. That miss sits in C1 (the flavour functional) and E₀ (red-team gaps 1 and 2), not in
  truncation.
* **Does not revive the C-frame ladder.** The `cos(α − u/2)(1 − u²)∏(…)` ansatz stays pruned under D
  (`qou-cds1`, PR #5210; `LadderFactorBound`). The dashboard field `ladder_on_admissible_base_exists` means a
  ladder that *closes the gap* on an admissible base. That stays `false`, and this PR does not touch the
  dashboard.


## All-k closed form and the all-N error cut (second pass)

**Where the zeros are.** `P(q)` is palindromic in `q²`, so `P(q) = q⁶(s³ − 3s² + 1)` with `s = q² + q⁻²`.
With `s = 1 + u` the cubic becomes `u³ − 3u − 1`, and its roots are `u = ζ + ζ⁻¹` for `ζ` a primitive 18th root
of unity, i.e. `u = 2cos(π/9), 2cos(7π/9), 2cos(13π/9)`. Lean proves this over any commutative ring:
`Pq_eq_cubic`, `cubic_of_phi18`, `Pq_eq_zero_of_phi18`. So the zeros of `ε_flavour(V³)` lie over
`ℚ(ζ₁₈)⁺`. The real one, `q*² + q*⁻² = 1 + 2cos(π/9)`, gives `q* = 1.57334`.

**All-k formula.** The Witt exponents of `(4/3)R = ∏(1 − x^k)^{−a_k}` are, for every `n`,

    a_n = (1/n) Σ_{d | n} μ(n/d) g_d,     g_d = p_d(den) − p_d(num),

where `p_d` is the sum of `d`-th powers of the reciprocal roots:

* `den`: `1` (×5), `−1`, and `(1 ± i)/2` (×3 each);
* `num`: `1/(1 − z)` for `z⁴ = −1`, and `q/(q − 1)` for the twelve roots of `P`.

Each `g_d` is therefore a finite sum of powers of algebraic numbers in a cyclotomic tower. The probe
checks the formula against the exact series for `n ≤ 40`. The ghost components agree to 1e−43 and the
Witt exponents to 1e−45. The tower factor is the `−1` and one of the `1`s in `den`, i.e. Witt rung 2.

**Radius.** The largest reciprocal root is `ρ = q*/(q* − 1) = 2.74415`, attained only at the real root.
The next one is `ρ − 1 = 1.74415`, at `1/q*`. That the other moduli are smaller is a 60-dps numerical
certificate.

**All-N error cut.** For every `N`, at `x` the upper end of the `q₀` cut,

    | log((4/3)R) − Σ_{k≤N} −a_k log(1 − x^k) | ≤ C (ρx)^{N+1} / ((N+1)(1 − x)(1 − ρx)),   C = 26ρ/(ρ − 1),

using `|g_d| ≤ 26ρ^d`, with 26 the number of zeros and poles. Here `ρx₀ = 0.272`. The bound is about
50× the actual remainder:

| N | 4 | 10 | 20 | 40 |
|---|---|---|---|---|
| remainder | −4.2e−4 | −7.2e−8 | −8.5e−14 | −2.1e−25 |
| bound | 2.0e−2 | 3.7e−6 | 4.2e−12 | 1.1e−23 |

**The h = q − 1/q frame** (bean `qou-cwin`). The same function has the same leading term 3/4 and much
smaller rungs: c₁ = −1/2, c₂ = 1/2, c₃ = −1/16, c₄ = −57/64, … Each rung gains `h₀/h* = 0.223` at q₀
(against 0.272 in ℏ_q). The odd-h rungs (the bar-odd part) all have an odd numerator over a power of 2,
e.g. −1/16, −5/256, −15/2048. This echoes the 2-adic parity grading of `DLadderTwoAdicGrading`.

## The phase α (`qou-q2oa`)

**Closed as superseded for the scored row** (Carl's standing rule, beans PR #11617). The D-frame scored form has **no phase factor**. Its first-order datum is the rung `c₁ = −1`, a rational
number with no trigonometric content (at `N = 1` the ladder is `(3/4)(1 − ℏ_q) = (3/4)/q`). So "derive α
from the Wedderburn weights" is not a question the scored D-frame row asks. It is a question about the
C-frame ansatz only. It reopens only if the C-frame cos ansatz is revived.

## Reproduce

    python3 computations/probes/qbeta_d_frame_ck_ladder_exact_probe.py     # ~15 s, exact
    lean -s 65536 --root=. QOU/Nuclear/DFrameCkLadderExact.lean            # in folio/quantum-observable-universe/lean
