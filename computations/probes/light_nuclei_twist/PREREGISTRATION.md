# Preregistration: does a twist (framing) supply the missing A <= 3 binding? (written before any number below is computed)

Date 2026-12-05. Scope (a) diagnostic; nothing wired; exact arithmetic in Q(q) (sympy), proton pin only for the final numerals; no measured value enters any rule, AME appears only in the comparison column.

## Facts taken from main (not computed here)
Production (PR 12115 witness, mass-table-comprehensive): 2H strong part before the contact budget B_3d = 2.278280 MeV, after = 1.139140 (exactly 1/2, the bond share s = 1/2); 3H 9.132416 -> 5.956382 (ratio 1.5333). AME 2.22452, 8.48180.
Connected-channel rule (PR 11772, audit 2026-12-05-a3-connected-channel): B = E+(A) * C_A(c^(A+1)); c^A = Delta^2 is the full twist, so that word already contains one full twist.

## Questions
Q1 (coordinator lead 1): is the full twist Delta^2 = c^A a usable extra contact weight on 2H, 3H?
Q2 (lead 2): does a framing (full twist) on the single deuteron edge restore the factor 2 of s = 1/2?
Q3 (user): where does A <= 3 binding come from: the scale E+ or the twist?

## Rule (fixed now)
C_A(w) = tr_D(P_conn w) / tr_D(T_c) exactly as in a3_connected_channel_probe.py (convention D, z = q^3/(q^2+1), connected = full support). Words w = c^k, k = 1..2A+1 (k = A is Delta^2, A+1 is the PR 11772 word, 2A+1 is Delta^4 c), A = 2, 3. Twist multiplier M_A(k) = C_A(c^k)/C_A(c). Also the pure-framing multiplier F_A = q^(A(A-1)) (unsigned holonomy, q per crossing, the 2026-12-03 ruling).
Absolute value B_A(k) = E+(A) C_A(c^k), E+ as in PR 11772.

## Criteria (stated now)
- P1 (restore, structural): a multiplier M_A(k) or F_A passes iff it is within 5 % of BOTH restore targets with the same rule: 2.0000 (2H) and 1.5333 (3H). Restore targets are production ratios, not data.
- P2 (data, secondary): passes iff within 5 % of AME for 2H and 3H.
- P3 (what carries the binding): report B_A(1)/B_A(A+1) = untwisted share.
Trials: 2 nuclei x (2A+1 words, 5 + 7 = 12 words, plus 2 framing values) = 14 candidates x 2 criteria = 28 checks; with a 5 % window against targets spread over about one decade the chance of one candidate passing P1 for both nuclei is about 14 * 0.1 * 0.1 = 0.14 before any structure. The word k = A+1 is the already-reported rule: its P2 result is not new evidence.
Outcome reported whatever it is. Any later variant is labelled post hoc.
