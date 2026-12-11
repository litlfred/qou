# Lepton folding: where it helps compute or accuracy (survey, 2026-12-06)

Basis: PR 12499 (`LeptonSixFolds.lean`): six alternating folds, 12 = 6 core + 6 lepton, generic-ring skeleton
`(wp wm)^k`; folds 5-6 need the unprovided class `LeptonSlotRestart`. Literature: Jones 1987 (Ocneanu trace
multiplicativity) is already cited by `qbeta_y3_nine_strand_blind_expectation_probe.py`, which cancels the lepton
factor by it. Probe: `computations/probes/lepton_fold_trace/lepton_fold_trace_probe.py` (exact rational q, run at 11/10 and 3/2, 4/4 each).

| # | Site | Change | Test | Verdict |
|---|------|--------|------|---------|
| 1 | Trace of `V0^3 V3^2 V4` (9 strands) | split at unused generator: `tr = tr(V0^3)·tr(V0^2 V1)` | T1, T2 exact | **Compute win, same value.** Block sizes 3!·4! instead of 9!. Already used implicitly in the y3 probe; no shared helper exists. |
| 2 | Fold product `(wp wm)^k` as trace shortcut | trace of V0^m is geometric | T3 | **Negative.** Ratios tr(V0^{m+1})/tr(V0^m) differ; the skeleton is combinatorial, not a trace. |
| 3 | Power shortcut for `V0^m` via linear recurrence (order <= dim TL_3 = 5) | O(1) per power | T4 not run (22 crossings, state sum too slow) | **Untested**; needs a matrix-power implementation, not done here. |
| 4 | m_mu/m_e, F_Bor, c_3, pin split 11.614 ppb, proton 6 m_e term | use folds 5-6 to change a lepton trace | none possible | **Blocked**: folds 5-6 are Conditional on `LeptonSlotRestart` (no instance); T2 shows the lepton factor cancels in the nucleon trace, so it cannot move nucleon-side numbers. Never Derived. |
| 5 | One-sided weak vertex `(1+o)^-2`, `o = tanh(ln q)` (PR 12419, Conditional) | scalar in q | T2 | **No interaction found.** It is a q-only scalar and the lepton trace factors out, so no compute or Lean conflict from the fold structure. Its own code in 12419 was not re-run here. |
| 6 | Strand-count assertions | `InRange 6` for lepton, 9 for beta word | Lean in 12499 | Safe, already proved there. |

Not claimed: any change to a measured-value comparison. Next step if wanted: factor helper (row 1) in pyhecke.
