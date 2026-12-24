# Positive basis for nucleon bond words (bean `qou-brng`)

Question (thread "L2 1 PPQ derivation and gaps", Carl, Dec 5 2026): can the reading-3 trace ratio
`r = τ(xK)/τ(x)` of a bond word be expanded in a basis where every term has one sign, so that the
A = 4 passers above the pair bound (8 merges, binding `−log₂ r` = 6.80–7.04,
`../binding_merge_cap/core-extension-A4-x4-m8-binding.json`) can be shown to beat every word with at most
6 merges term by term? Setting: `x = V(0)³` per nucleon, `K` a product of `V(s) = σ_s σ_{s+1}⁻¹`,
convention D (`σ = q − e`, `σ⁻¹ = q⁻¹ − e`), two-row Markov trace, proton pin `q0`. Nothing fitted;
AME not read; the ratio is never used to select physics (ruling B). The annealing search below
maximises `−log₂ r` only to test the comparison claim itself.

## Results

1. **No letter-wise positive basis (Lean, sorry-free).**
   `QOU/Nuclear/BondLetterPositiveBasisNoGo.lean`: on the `(2,1)` nucleon block, `tr V = 1 − q² − q⁻² =
   −(1 + h²)` and `det V = 1`. A nonnegative combination of matrices with nonnegative trace has
   nonnegative trace, so no basis whose members have nonnegative `(2,1)` character expands one bond
   letter with nonnegative coefficients. Both the Temperley–Lieb diagram basis (`(2,1)` characters
   `2, d, d, 1, 1`) and the Kazhdan–Lusztig basis `C'_w` (`2, d, d, 1, 1, 0`, with `C'_{w₀}` acting by
   zero) qualify, at every real `q > 0`. Signs of characters do not depend on the basis, so the sign
   cancellation seen in the Hecke `T_w` and TL expansions cannot be removed letter by letter.
2. **The nucleon factor is positive.** Same file: `tr_(2,1) V³ = (1 + h²)(3 − (1 + h²)²)`, positive
   exactly when `(1 + h²)² < 3` (`trace_V_cube_pos`); at `q0` it is 1.994. The prefix `x` has every
   Gelfand–Tsetlin (seminormal) diagonal entry nonnegative: 126/126 at A = 3, 924/924 at A = 4
   (`gt-cancellation-*.jsonl`). The diagonal factors over nucleon windows; every 3-box window shape up to
   40 gives entries ≥ 0.983 at `q0`, and some go negative for `q ≥ 1.6`
   (`prefix_window_positivity.py`).
3. **Cancellation left in each basis** (A = 3 four-merge passers; A = 4 eight-merge passers):
   TL diagram basis, exact `Z[q, q⁻¹]` coefficients: positive part 35–147 × the total
   (`tl-cancellation-A3-m4.txt`). Gelfand–Tsetlin idempotents: positive part 1.5–2.0 × (A = 3) and
   2.3–3.3 × (A = 4), about half the entries negative. The irreducible split
   `Σ_λ y(λ) χ_λ(xK)` has every term ≥ 0 for a passer: that is reading 3 itself, and it is the only
   one-sign decomposition found.
4. **The comparison fails for unbounded word length.** Annealing over words of length ≤ 30
   (`anneal_search.py`, float64 GT engine `gt_fast.py`, hits rechecked by `recheck_hits.py` with the corpus
   40-digit path and the independent Schur–Weyl trace):

   | A | merges | short words (L ≤ 5–6) | long words (L ≤ 30) |
   |---|---|---|---|
   | 2 | 2 | 1.99–2.56 bits | 2.84 bits |
   | 3 | 4 | 3.35–3.98 bits | 4.72 bits (40-digit recheck) |
   | 4 | 6 | none pass at L ≤ 6 | 6.69 and 6.92 bits (40-digit, Schur–Weyl dev ≤ 2e-41) |

   The A = 4 eight-merge passers read 6.80–7.04 bits. So the 6-merge passer
   `V4V5V4V8V4V5V9V4V7V7V5V9V0V1V2V0V6V9V1V2V7V5V3V2V8V9V5` (length 27, 6.924 bits) reads more than five of
   the eight 8-merge passers (6.797 ×2, 6.857 ×3), and the claim "every 8-merge passer beats every word with
   at most 6 merges" is false at `q0` once length is unbounded. What survives: the long-word excess over
   the merge count stays below one bit in every search (0.84, 0.72, 0.92 bits at A = 2, 3, 4), while the
   8-merge passers sit 0.96–1.20 bits below their merge count.

## Files

`tl_engine.py` exact TL diagram algebra; `tl_cancellation.py`; `gt_fast.py` float64 seminormal engine;
`gt_cancellation.py`; `prefix_window_positivity.py`; `anneal_search.py`; `recheck_hits.py`;
`anneal-A{2,3,4}-m*.jsonl`, `recheck-A4.jsonl`.
