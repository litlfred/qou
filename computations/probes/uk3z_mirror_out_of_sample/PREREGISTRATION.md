# uk3z: λ̄_π as the charge-term length, out-of-sample mirror test (preregistered)

Bean qou-uk3z. Written and committed 2026-12-22 BEFORE any of the pairs below was computed or read from AME.
Thread "Prove the Bohr radius via virial balance" (https://claude.ai/code/session_01Qmmkt4sgoMU66tAbhNUM3z).

## Why out of sample
The law `split_pred = (3/5) α ΔZ(Z−1) m_π / A^{1/3}` (charge-term length λ̄_π = ħc/m_π, CAL-3, coefficient 1,
uniform ball 3/5) was set on 8 mirror pairs A = 3…39 (commit a3e9b8b9869, mean ratio 0.985 ± 0.069). Those 8 pairs
were seen, so they cannot test it. The review salvage (docs/audits/2026-12-03-review-salvage.md, S17) asks for a test
with the coefficient fixed in advance. This is that test, on pairs the law has never been compared with.

## Fixed formula (no change allowed after this commit)
- `split_pred(A, Z_lo) = (3/5) · α · [Z_hi(Z_hi−1) − Z_lo(Z_lo−1)] · m_π / A^{1/3}`, `Z_hi = Z_lo + 1`.
- α = the bare derived form 1/(q₀[9]_q[10]_q) at the production pin, exactly as in
  `computations/deltalambda/mirror_split_continuum_em_probe.py` (Form C differs by ppb, far below any bar here).
- m_π = M_PI_PM_MEV_VALIDATION (CAL-3, charged pion). No other constant; nothing tuned.
- Comparison side only: `split_AME = B(Z_lo, A) − B(Z_hi, A)` from `_ame_binding_mev` (AME2020).

## Fixed sample
Every T_z = ±1/2 mirror pair (A = 2 Z_lo + 1) with 9 ≤ A ≤ 99, except the 8 in-sample pairs (A = 3, 7, 11, 13, 15, 23,
27, 39), for which BOTH nuclides are in the vendored AME2020 table with `estimated: false` (measured, not
extrapolated). Pairs failing that are listed as excluded, not dropped silently.

## Pass bar (fixed)
- P1: mean of r = split_AME / split_pred over the sample lies in [0.90, 1.10].
- P2: every pair has r in [0.75, 1.25].
- P3 (scaling): the least-squares slope of r against A^{1/3} has |slope| ≤ 0.05 per unit A^{1/3}.
PASS = P1 and P2 and P3. Any other outcome is reported as it comes out, with no re-choice of formula, sample or bar.
