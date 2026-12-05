# 5₂ Kashaev asymptotics: the algebraic half, derived (2026-12-04)

Lean: [`QOU/Core/FiveTwoFormalGaussian.lean`](../../folio/quantum-observable-universe/lean/QOU/Core/FiveTwoFormalGaussian.lean) (sorry-free, any field of characteristic 0, no ℝ/ℂ),
wired into [`FiveTwoOhtsukiBridge.lean`](../../folio/quantum-observable-universe/lean/QOU/Transcendental/MassTheory/FiveTwoOhtsukiBridge.lean) (`ohtsukiOmegaSq_eq_gaussPrefactor`, `kappaOne_eq_twoLoop`).
Scripts: [`computations/probes/five_two_kappa/`](../../computations/probes/five_two_kappa/).

## Literature first

- Ohtsuki, *On the asymptotic expansion of the Kashaev invariant of the 5₂ knot*, Quantum Topol. 7 (2016) (library `104171-qt-83`): formula (7), Theorem 1.1, printed `ω` and `κ₁`; the proof is Poisson summation + saddle point.
- Dimofte–Garoufalidis, *The quantum content of the gluing equations* (2013): n-loop invariants as formal Gaussian (Feynman diagram) expansions, valued in the trace field with powers of the 1-loop torsion in the denominator.
- Ohtsuki–Takata (2015), Garoufalidis–Yoon (2024): `ω²` = torsion for two-bridge knots (unconditional), already discussed in the bridge file.

## The split

Ohtsuki's theorem has an analytic half (the sum equals the Poisson zero mode up to exponentially small terms, and the integral is asymptotic to its formal Gaussian expansion at one saddle) and an algebraic half (computing that formal expansion). Only the analytic half needs ℝ, ℂ or limits.

Formula (7) simplifies, using `(q)_n(q̄)_{N−1−n} = N` and `(q̄)_m = (−1)^m q^{−m(m+1)/2}(q)_m`, to

    ⟨5₂⟩_N = N² q Σ_{i,j ≥ 0, i+j<N} q^{−ij} / ((q)_i (q)_j²).

The expansion `log (q)_n = ħ⁻¹(π²/6 − Li₂(x)) + ½log(1−x) + ½log N + iπ/4 − ħ/24 − Σ_m B_{2m}/(2m)! ħ^{2m−1} Li_{2−2m}(x)` was checked numerically to 10⁻²⁸ (`pochhammer_constant_check.py`); the constant part is the only place a non-obvious term (`−ħ/24`) enters.

## Statements in words (semantic equivalents of the Lean)

For `y` in a field of characteristic 0 and `x = 1 − 1/y`:

1. `saddle_iff`: `(1−x)y = 1` and `x(1−y)² = 1` hold iff `x = 1 − 1/y` and `(y−1)³ = y`. These are the exponentiated critical-point equations of `V = Li₂(x) + 2Li₂(y) − uv`.
2. `hessDet_eq`: `Li₀(x)·2Li₀(y) − 1 = −(2y+1)` whenever `y ≠ 0, 1` (an identity).
3. `gaussPrefactor_eq`: on the cubic, `−1/(det H·(1−x)(1−y)²) = (y−1)/(2y+1)`; times `√−1` this is Ohtsuki's `ω²`.
4. `twoLoop_add_eq_kappa1`, `kappa1_eq_ohtsuki`: the two-loop Wick formula (cubic and quartic vertices, `W₀` and `W₁`, covariance `(−H)⁻¹`) plus `9/8` equals `14893/12696 − (583/2116)y + (275/2116)y²`, which equals both of Ohtsuki's printed forms of `κ₁`.

## New: κ₂, κ₃, κ₄

The same formal expansion carried to `ħ⁴` in exact `ℚ(y₀)` arithmetic (`gauss_exact.py`):

- `κ₂ = 9260027/14016384 − (160429/584016) y₀ + (165979/1168032) y₀²` ≈ `0.5391807004611 − 0.1005024764543 i`
- `κ₃ = 647242456987/2669280168960 − (19310210179/148293342720) y₀ + (11317646873/148293342720) y₀²` ≈ `0.18308344478 − 0.04423972080 i`
- `κ₄ = 395675041672877/5893770613063680 − (2468330282699/61393443886080) y₀ + (6707879907679/245573775544320) y₀²` ≈ `0.0480376145 − 0.0122350303 i`

Denominators are `2^a 3^b 23^c` (and `5` from `B₄ = −1/30` from `κ₃` on); `23 = |N(2y₀+1)|`, the Hessian. Independent check: exact Kashaev values for `N = 150…500` (`numhp.py`, `fitk.py`) give `κ₂` to 13 digits and `κ₃` to 10 digits. In Lean, `κ₂…κ₄` are definitions with this provenance; the Wick computation producing them is not yet formalised (follow-up).

## What is still assumed

`OhtsukiAsymptotic` (d = 0) is unchanged in strength. What it now stands for is narrower: the constants `ζ` (part B, already proved), `ω²` and `κ₁` are derived, so the class only asserts that the sum is asymptotic to its own formal Gaussian expansion at this saddle. Per-level two-sided bounds (tower cuts) for 5₂ would need explicit error constants for that step; the terms are complex, so the 4₁ positivity method does not transfer.
