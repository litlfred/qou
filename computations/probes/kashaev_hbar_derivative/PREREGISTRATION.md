# Pre-registration: ħ-derivative reading of the Kashaev log against the mass pins (2026-12-06)

Written before the run. Conditional scope (owner choice 2026-12-06): nothing wired, `def:mass-identity` unchanged.
Lean class: `QOU/Transcendental/MassTheory/HbarDerivativeCarrier.lean`.

Quantities (mpmath, 60 dps, no float64): `K_N = ⟨4₁⟩_N`, `ħ_N = 2π/N`,
`D_N = −Δ_ħ log K_N = (log K_{N+1} − log K_N)·N(N+1)/(2π)`, `Vol = 2·Cl₂(π/3)`,
stripped `D'_N` uses `log K_N − (3/2) log N`. Pins read in the probe only (never in a proof):
CODATA-2022 `m_μ/m_e = 206.7682827`, giving `q₀` via `m_μ/m_e = Vol/ħ_q²`, `ħ_q = 1 − q₀⁻¹`.

Predictions:
- **P1** `ħ_N²·D'_N → Vol`; at N = 63, within 0.1 %.
- **P2** the raw reading exceeds `Vol/ħ²` by relative `3ħ/(2Vol)`; at N = 63 about 7 %.
- **P3** at the integer nearest `2π/ħ_q` (63), `D'_N` does NOT reproduce `m_μ/m_e`; it misses by more than 0.5 %
  (integer N differs from `2π/ħ_q ≈ 63.4`). This is the test of "does it land as a numerical identity".
- **P4** differentiating in `log q₀` instead of `ħ_q` misses `m_μ/m_e` by the factor `(ħ_q/log q₀)² ≈ 0.90`.
- **P5** the proton pin `m_p/m_e = 2(m_μ/m_e)F_Bor − 12` is untouched: `F_Bor` and `12` are not outputs of any
  reading of `⟨4₁⟩` (previous refutation, `2026-12-01-mtower-f18-dilog-routes.md`); the probe only reports the
  size of the `12 m_e` term against the derivative-reading error.

Verdict rule: "likely to land" only if P3 fails to be rejected, i.e. a ≤ 1 ppb match; otherwise Conditional only.

## Results (probe.py, output in probe.out.txt; mpmath 60 dps)
- **P1 REJECTED.** Stripped reading at N = 63 is +1.54 % above Vol (predicted < 0.1 %). It falls linearly in ħ
  (3.12 % at N=30, 0.249 % at N=400): a forward difference carries an O(ħ) offset.
- **P2 holds in sign and order**: raw reading +8.97 % at N = 63 versus 3ħ/(2Vol) = 7.37 % plus the 1.5 % of P1.
- **P3 numerically rejected, verdict unchanged.** At N = 63 the stripped reading is +0.22 % from m_μ/m_e (predicted > 0.5 %),
  but N = 64 gives +3.4 %: the 63 agreement is two O(1 %) errors of opposite sign (integer N vs 2π/ħ_q = 63.414, and P1's offset)
  cancelling. It is 2.2·10⁶ ppb from the pin, so the verdict rule gives "Conditional only".
- **P4 holds**: (ħ_q/log q₀)² = 0.9017; Vol/(log q₀)² misses m_μ/m_e by −9.83 %.
- **P5 holds**: 12/(m_μ/m_e) = 5.80 %, larger than the 1.5 % derivative-reading offset; F_Bor, 2 and 12 remain inputs.
