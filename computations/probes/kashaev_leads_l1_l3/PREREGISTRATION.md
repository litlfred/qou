# Pre-registration: leads L1–L3 for the ħ-derivative reading, carrier = prefactor-stripped log (2026-12-06)

Written before the run. Owner choices 2026-12-06: "Probe as preregistered" for L1–L3; carrier "Prefactor-stripped log"
(`L(ħ) = log K_N − (3/2) log N`, class `HbarDerivativeCarrier` already merged, PR 12430). Nothing is wired,
`def:mass-identity` unchanged. mpmath at project `COMPUTE_DPS`, no float64. Pins are read in the probe only, never in a proof.
Notation: `K_N = ⟨4₁⟩_N`, `ħ_N = 2π/N`, `Vol = 2·Cl₂(π/3)`, `R_N = −ΔL/Δħ`.

## L1 — is there a derived, non-fitted route to Vol/ħ²?
Candidate route: replace the forward difference of the previous probe by the symmetric (central) difference
`R_N^c = (L_{N+1} − L_{N−1})/(ħ_{N−1} − ħ_{N+1})`, which is fixed by the cited leading asymptotic alone
(no parameter, nothing tuned): for `L = Vol/ħ + c + a₁ħ + …` the forward offset is O(ħ) and the central one is O(ħ²).
- **P1a** `ħ_N² R_N^c / Vol − 1` is below 0.1 % at N = 63.
- **P1b** that error scales like ħ²: the ratio of errors at N = 60 and N = 120 lies in [3, 5].
- **P1c** the forward-difference error scales like ħ: the same ratio lies in [1.6, 2.4].
Reject-the-route rule: if P1a or P1b fails, the central reading is not a derived route either.

## L2 — ħ_q = 1 − q⁻¹ versus log q
- **P2a** `ħ_q/log q = 1 − ℓ/2 + O(ℓ²)` with `ℓ = log q₀`; measured against the series to second order, residual of order ℓ³.
- **P2b** the exact reading in `log q` misses `m_μ/m_e = Vol/ħ_q²` by `(ħ_q/log q₀)² − 1 ≈ −9.8 %`, for any `Vol`.
- **P2c** the q′ with `Vol/(log q′)² = m_μ/m_e` is `q′ = e^{ħ_q}`; it differs from `q₀` by more than 1 % (so the two normalisations select different q).

## L3 — N* = 2π/log q₀ ≈ 60.22 is not an integer
- **P3a** `N* = 2π/log q₀` lies within 0.3 of 60.22 and is not an integer; the quantum-ħ value `2π/ħ_q` is ≈ 63.4, also non-integer.
- **P3b** at the two integers bracketing each of those, `R_N^c` is more than 0.1 % from `m_μ/m_e` (spacing 1/N ≈ 1.6 % per step, so no integer can hit a ppb-level match).
- **P3c** consequently no point of the Kashaev family `q = e^{2πi/N}` carries the pin; real `q₀ > 1` never does (Lean, merged).

Verdict rule: a lead "lands" only if its ≤ 1 ppb prediction survives; otherwise it is reported as a negative or a structural fact.

## Results (probe.py, output in probe.out.txt)
- **P1a holds**: central-difference error at N = 63 is −0.0704 % (< 0.1 %); the forward difference was +1.54 %.
- **P1b holds**: central errors at N = 60/120 and 120/240 shrink by 4.06 and 4.03 (O(ħ²)). **P1c holds**: forward ratio 1.97 (O(ħ)).
  So the central reading is a parameter-free route to the coefficient `Vol` of `1/ħ²` *as a limit*: it uses only the cited
  leading asymptotic, and its residual is the next term `a₁ħ` of the log. It is a limit statement, not a mass identity.
- **P2a holds, with the series stated exactly**: `ħ_q/log q = (1 − e^{−ℓ})/ℓ = 1 − ℓ/2 + ℓ²/6 − …`; measured residual
  against the first-order form is 0.00177 = 0.162 ℓ² (≈ ℓ²/6). (The pre-registration said "to second order, residual ℓ³": true of the series
  `1 − ℓ/2 + ℓ²/6`, whose next term −ℓ³/24 ≈ −4.7·10⁻⁵ is the residual.)
- **P2b holds**: `(ħ_q/log q₀)² − 1 = −9.826 %`.
- **P2c REJECTED as stated**: `q′ = e^{ħ_q}` differs from `q₀` by −0.525 % (predicted > 1 %). Order of magnitude right, threshold wrong;
  the two normalisations pick different `q` at the 0.5 % level, which is still 5·10⁶ ppb.
- **P3a holds**: `2π/log q₀ = 60.218`, `2π/ħ_q = 63.414`; neither is an integer.
- **P3b holds**: central reading versus `m_μ/m_e` at N = 60, 61, 63, 64: −10.5 %, −7.5 %, −1.37 %, +1.79 %. No integer is within 1 %.
- **P3c holds** (structural, Lean): no point `e^{2πi/N}` equals `q₀`.

Verdict: L1 gives a derived coefficient-of-the-limit route (a Conditional input), L2 and L3 are structural negatives for a numerical identity
`Vol/ħ_q² = m_μ/m_e` from the Kashaev family. Nothing here is a Derived mass identity.
