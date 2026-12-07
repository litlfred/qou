# Is the ×2.236 Q_β factor a binding-slope effect? Composite β data cannot see it; it lives in the free-neutron datum (2026-12-05)

Epic `qou-2tzh`. Uses the PR 12144 witness (`beta-accuracy-table.witness.json`, 1009 β⁻ transitions, exact frame Q = Q_n + ΔB). Diagnostic, nothing wired.
Preregistration (written before reading the numbers): the factor is a weak-sector structure only if (i) the composite error does not absorb a 0.43 MeV (= 0.78233 − 0.34988) shift in Q_n, and (ii) the slope/offset terms are not of that size.

## Literature and corpus
No outside source fixes it; corpus: PR 12144 (error is dDB), the √5 flag and q-analogue audits (PR 12148).

## Numbers (from the witness, three binding columns OLD / CAP / NEW)
* The table's Q_n is 0.34988 MeV; the required value is 0.78233, ratio **2.2360**: the ×2.236 *is* the free-neutron gap, not a composite one.
* Share of squared error from dQ_n is **0.2–0.3 %**; dΔB carries **91–92 %**.
* Swapping Q_n for the exact 0.78233 changes mean |error|/Q only 6 % (NEW 4.050 → 3.805; OLD 6.09 → 5.74). The scored per-state 0.948 gives 3.716, lower than exact, because the composite error has a mean offset (mean dΔB −5.8 MeV) that more positive Q_n partly cancels. **A lower composite score does not validate a Q_n value.**
* After the asymmetry shape alone the rms is 3.6 MeV; the free const left over is +3.3 MeV. A 0.43 MeV Q_n shift is 8× smaller than the fitted slope-and-offset freedom and 8× smaller than the residual rms.

## Verdict (scope a)
(i) fails to constrain: composite β cannot detect or refute a 0.43 MeV Q_n shift, so it neither supports nor excludes the factor as weak-sector structure. (ii) The slope/offset terms are 8–20× larger than the factor, so the factor is **not** an isospin-slope effect either: slope error (asymmetry cusp ~6× too large) is a separate, larger defect that must be fixed first and does not feed back into the free-neutron value, which has no binding. The factor is testable only on the free neutron (A = 1) or on a nucleus where the binding difference is derived to better than 0.1 MeV (³H, deuteron class).

## Assembly tests not yet run (stated, not claimed)
E₀ unit against the base: the E₀-form audit (PR 12068) already shows no E₀ form removes the 11.6 %; the two-functional split follows the shared-trace audit (one positive trace on H₃ is excluded). A new test would need a second weight; none is in the corpus.
