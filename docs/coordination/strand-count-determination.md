# Determining the strand count of a system, and using it in computation

Written 2026-12-06 (issue 12480, PR 12481) after a thread guessed "12 strands" for the proton-to-neutron decay. The number 12 is a fold count there. Table sources are re-read against the files, not copied. Scope: orientation and discipline; nothing here is Derived.

## 1. Three different integers

- **Strand count**: the n of B_n the word lives in (spare unknot strands count if the system includes them).
- **Crossing count**: the length of the word.
- **Fold count**: the length of a folding word (an alternating word, `vertexChain`). For `vertexChain` it equals the crossing count, but a non-alternating word (e.g. `nuc11_interleaved`) has crossings and no fold count.

Never read one off the other. Strands from the corpus come from the object (nucleus: 3A; decay: 3 nucleon + 6 lepton), crossings from the word.

## 2. Corpus values (lines re-read 2026-12-06)

| object | strands | folds / crossings | source |
|---|---|---|---|
| nucleon core `V0^3` (proton and neutron) | 3 | 6 folds | `folio/quantum-observable-universe/lean/QOU/BraidsAndKnots/BetaDecayFoldingWord.lean` 15-19 (doc), 160-162 |
| `nuc11_interleaved` = `NUC9 + [0,0]` | 3 | 11 crossings (not alternating) | `computations/probes/bring_route2/bring_route2_probe.py` 27-29; `tools/pyhecke/python/pyhecke/atom.py` `nucleon_gen_chains` (466), `atom_braid_word_3A` |
| lepton word `V0^2 V1` | 6 (generators 0-2 act; strands 4, 5 spare) | 6 folds | `BetaDecayFoldingWord.lean` 20-22, 165-183; `.../QOU/Nuclear/NineStrandBetaAmplitude.lean` 11-14 |
| initial state `n (x) Omega6`, `Omega6 = 1_6` | 3 + 6 = 9 | 6 folds (core only) | `.../Nuclear/NineStrandBetaAmplitude.lean` 11-14; `.../Nuclear/NineStrandConditionalDischarge.lean` 24-26 (postulate), 46-48 (`vacuum6_vs_hopf_closure_distinct`), 149-153 (`vacuumWord6`) |
| final state `betaFinalFold = vertexChain [0,0,0,3,3,4]` | 9 (generators 0-5 act) | 12 folds (`betaFinalFold_length`, line 193), 7 components (`betaFinalFold_components`, lines 40 and ~202) | `BetaDecayFoldingWord.lean` 189-203; `docs/coordination/folding-words.md` row 18 |
| decay step alone | 6 | 6 folds (`decay_from_split_vacuum`, 214-216) or 0 under R1 | `BetaDecayFoldingWord.lean` 43-46 |
| 2H, 4He (reference) | 6, 12 | 23, 47 crossings (measured with `atom_braid_word_3A`) | `computations/mass_at_3A_proper.py` (3A strands); `docs/audits/2026-11-27-ring-binding-and-decay.md` row 32 |

So the decay system is **9 strands** before and after. **12** is the fold count of `betaFinalFold` on 9 strands, and the strand count only of the helium-4 word. Full discussion: `docs/audits/2026-12-06-decay-tetrahedron-fold-twelve.md` section 4.

## 3. Open items (not fixed by the corpus)

1. The initial 9-strand state has a word only through the postulate `Omega_init = 1_6` (split vacuum).
2. Fold steps 6-11 are conditional on the unproved class `FoldSlotShift` (C-FW1), because the lepton word leaves the single strip at fold 4.
3. Whether the decay adds 6 folds (split vacuum) or 0 (reading R1) is an open reading.
4. No corpus word puts initial and final states on one strip. A combined 12- or 18-strand word, or an 18/28-letter stack, is a probe construction, not a corpus word.

## 4. Rules for computation

1. **Take the count from the word.** Compute strands, crossings and fold count from the word with `computations/probes/decay_tetrahedron_fold/strand_counts.py` (`word_counts(word, declared_strands)`), and assert the declared strand count is at least the acting count. Never hardcode a count or infer one from a name or a number seen in a table.
2. **Say which count a variable holds.** Name it `n_strands`, `n_crossings` or `n_folds`; do not use a bare `n` as a multiplier.
3. **If the corpus does not fix it, say so and run every candidate**, reporting each result (as section 4.3-4.4 of the audit does). Do not pick the count that gives the nearer number.
4. **No fitting.** A count chosen because the product lands near a target is selection against the target; a hit at the decoy-null level is not a result.
5. Integer words and mpmath only; run `scripts/nonexact-compute-audit.py --check`.
