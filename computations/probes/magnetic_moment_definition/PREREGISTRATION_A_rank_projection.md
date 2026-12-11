# Pre-registration A: rank-projected magnetic and axial operators

Written 2026-12-03 before `rank_projected_moment_probe.py` was run. Follow-up to
`PREREGISTRATION.md` and `FINDINGS.md` §6 (owner chose "All" follow-ups).

## Question

The joint-closure criterion (`both_close_iff`) shows that one shared `G` with the axial
factor `d = [3]_q/[2]_q^2` cannot match both `mu_p/mu_n` and `g_A`. It assumed the
isoscalar spin sum `S = <sum_i sigma_z^(i)> = 1`. At `q != 1` the undeformed
`sum_i sigma_z^(i)` is not of rank one under the q-adjoint action either
(`ad_E^2 Delta(H) ∝ (1 - q^-2) E^2 K^-1`). Replacing both operators by their rank-one
components gives the magnetic ratio `(S' + 3G')/(S' - 3G')` and `g_A = G' d`. If
`S' != 1`, the magnetic channel carries a factor the axial one does not.

## Construction (fixed now; nothing chosen afterwards)

- Same Hopf structure, coproduct, R-check and proton state `p` as
  `ga_qcg_state_derivation/qcg_state_derivation_probe.py` (#10937): `Delta(E) = E (x) K^{1/2}
  + K^{-1/2} (x) E`, same for `F`; spin and isospin both carry this structure.
- Left adjoint action on `End(C^8)`: `ad_x(Y) = sum x_(1) Y S(x_(2))`, with
  `S(E) = -K^{1/2} E K^{-1/2}`, `S(F) = -K^{1/2} F K^{-1/2}`, `S(K) = K^{-1}`.
- Casimir on the adjoint module `C = ad_F ad_E + (q ad_K + q^-1 ad_K^-1)/(q - q^-1)^2`,
  eigenvalue `(q^{2j+1} + q^{-2j-1})/(q - q^-1)^2` on rank `j`. Rank-one projector
  `P_1` = Lagrange interpolation over `j in {0,1,2,3}`.
- `S' = <p| P_1^spin(sum sigma_z) (x) 1 |p>`,
  `G' = <p| sum_i P_1^spin(sigma_z^(i)) (x) P_1^iso(tau_3^(i)) |p>`.
- Primary arm: isospin with the same `q` (as #10937). Secondary arm, reported only:
  isospin adjoint at `q^-1` (the mirror reading). Neither is selected by residual.
- mpmath, 50 dps, proton `q0 = 1.1099785827513808`; sanity checks at `q = 1`
  (`S' = 1`, `G' = 5/3`) and that `P_1` is idempotent and commutes with `ad`.

## Predictions

1. At `q = 1` the projection is the identity on these operators (`S' = 1`, `G' = 5/3`).
2. At `q0`, `S' != 1` (sign of `S' - 1` not predicted).
3. Closure of both rows needs `S' = 0.95040` and `G' = 1.69443` (from the measured
   values, comparison only). I expect it not to close: the projection is a small
   `O((q-1)^2)` effect, about 1 %, and the needed `S'` is 5 % below 1.
4. The m_s-dependence of `G` found in #10937 Test 2c is reduced but not removed:
   a rank-one operator's diagonal elements on `m = ±1/2` differ by a q-CG factor.

Every number is recorded whichever way it goes. No second construction is tried.
