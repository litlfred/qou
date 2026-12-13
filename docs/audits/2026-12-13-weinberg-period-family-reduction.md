# Weinberg running period: reduction of the candidate family (beans qou-mr0u, qou-d69e)

Date 2026-12-13. Branch `claude/weinberg-period-prune-2026-12-13`. Scope-(a) result: nothing is selected (owner card 2026-12-10, `selected = none`). No measured value enters any proof or the probe.

## Literature first
Georgi-Quinn-Weinberg 1974 (one-loop running from sin^2 = 3/8), Amaldi-de Boer-Furstenau 1991 (minimal SM does not unify), Mohapatra-Senjanovic (two-stage LR). Corpus: `WeinbergAngleRgAndStrangeMesonChannel.lean`, `TwoStageWeinbergThresholdRG.lean`, `two-stage-weinberg-chiral-threshold-*`, accuracy row in ACCURACY.md line ~968. Nothing in the corpus derives the period; this audit did not find a derivation.

## Result
With t = ln(M_U/M_Z)/(2 pi), h = q - 1/q, s = [2]_q:
- G (genus) t = 4; F ([2]^2) t = 4 + h^2 exactly (`s_sq`); Q ([4]) t = s(2 + h^2) = 4 + (5/2) h^2 + O(h^4) (`q4_eq_s_mul`, probe series).
- All three equal 4 at q = 1, are bar-even, and are strictly ordered 4 < [2]^2 < [4] for s > 2 (`classical_limit`, `bar_even`, `strict_order`).
- The cleared GQW shift between candidates is exact: 24 A (x_G - x_F) = 109 h^2 (`gqw_shift_genus_to_fibre`), and 109([4]-4) for Q.
- So the open datum is ONE q-correction coefficient c in t = 4 + c h^2: c in {0, 1, 5/2}. Target-free structure (classical limit, bar parity) does not choose c.
- Sweedler 4-hop t_S = 4 ln(1/(q^2-1))/(2 pi) = 0.92997 at the proton q0 diverges as q -> 1. Excluding it needs the premise "the period has a finite classical limit"; that premise is NOT proved here, so S is reported as backup, not excluded.

q0 (proton) = 1.10997858275138...; t values: S 0.929969, G 4, F 4.043706, Q 4.109682 (60 dps, `computations/probes/weinberg_period_family_probe.py`, `.out.json`).

## Not done / next
1. A derivation of c (what q-invariant of Sigma_4 the period is). Candidates: Verlinde/TQFT-type genus-4 invariants, Euler characteristic of a quantum moduli; untested.
2. Two-stage pair (M_R, M_U) (S2): unchanged, `TwoStageWeinbergThresholdRG` class has no instance.
3. Exhaustion count: whether the candidate list is complete is the ledger thread's question ("Find total number of SM terms"); here only the structure above is claimed.
4. Existing lemma `sm_orderedRing_rg_threshold_obstructions` carries the hypothesis `127 < invAEM` (an empirical-looking bound) inside a proof statement; worth replacing with a structural hypothesis (not changed here).
5. Lean verified lean-direct exit 0, no sorryAx (one import fixed: Mathlib.Tactic.Linarith).
