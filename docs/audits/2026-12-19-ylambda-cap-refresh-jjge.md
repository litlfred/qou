# y_lambda_at 30 → 50 digit cap: the refresh has nothing to refresh (bean qou-jjge)

Date: 2026-12-19. Measured on `origin/main` (`c8987eabca` + 60 commits), with
mpmath 1.4.1 and Python 3.13.

## Scope, measured

`y_lambda_at` gained 50 output digits in PR #5641, merged
2026-08-24T12:59:14Z. Producers that call it directly: **176**. Committed
witnesses that name one of them as `scriptFile`: **107**. Of these:

| group | count | what it means |
|---|---:|---|
| written after 2026-08-24 | 77 | already at the 50-digit cap |
| written 2026-08-09 … 2026-08-24 | 13 | convention D, 30-digit cap: **the bean's population** |
| written before 2026-08-09 | 15 | convention C era. Not a digit-tail question; belongs to the post-C→D regen, bean `qou-gjkv` |
| no date field | 2 | `milnor-a4-deficit-h-form`, `delta-tr-attribution` |

I did not measure the transitive import cone. A module-level cone from
`wedderburn_jones_markov` reaches 1,471 files, because shared helpers import
it, so it does not separate real consumers.

## The 13, re-run

Method: each producer was re-run and compared against `git show origin/main:<witness>`.
Volatile provenance was masked, and the tree was restored between producers.

- **None of the 13 moves in digits 31–50 of any value.** The bean's premise,
  "stale in their last ~20 digits", does not hold for any witness in its
  direct population.
- 8 of the 13 differ only in metadata:
  - `engineVersion`;
  - `precisionMetadata.compute_dps`, which now records the live `mp.dps`
    (bean `qou-8zve`; earlier runs recorded the package default 70 even for
    float64-tier probes).

  Three show no difference at all.
- Three moved **substantively**. Each comes from a code change after August,
  not from the digit cap, so I did **not** refresh them here:
  - `binding-perblock-bond-type-a3` (`binding_perblock_bond_type_a3.py`):
    assertion `deuteron_recovers_perblock_bond` goes **0.0473 → 0.926**, so it
    flips from passing to failing (tolerance 0.05). The committed witness
    shows `allPassed: true`, which a fresh run no longer gives.
  - `probes/qbessel-reeb-order-justification`: the integer-order `raw` goes
    **9.715 → 1.0152**, and the top block moves (5,1) → (3,3).
  - `rho-k-full-via-wenzl-lr`: the upstream witness hash changed, giving 256
    structural keys.
- `he3-pairknot-clambda-coulomb-probe` values move at about 1e-15 relative.
  That is float64-tier noise in a probe that runs at `compute_dps` 30, not
  the cap.
- `alpha-em-f-t4-weight-value-transport` exits 1 on a fresh run. The other
  12 complete.

## Recommendation

Close jjge's stated purpose: there is no digit-tail refresh to do. The two
substantive drifts, the failing deuteron assertion and the q-Bessel order,
are real stale witnesses with consequences. They belong to their own
producers' owners and should not be silently regenerated here.

## Bisect: why binding_perblock_bond_type_a3 no longer reproduces its witness

The drift does not come from `y_lambda_at`. It is the intra-nucleon braid word.
Commit `7db032fb48` (2026-09-05, bean `qou-hu1f`) changed the default
`intra_order` of `canonical_braid_crossings.atom_canonical_crossings` from
`"grouped"` to `"borromean"`, so each nucleon's intra word is now β_Bor =
(σ₀σ₁⁻¹)³. The probe calls `atomic_braid_to_crossings` without the argument,
so it picked up the new word.

Measured at H_6, proton q₀, convention D, bond energies in MeV:

| intra_order | pn | pp | nn |
|---|---|---|---|
| `borromean` (current default) | 0.16455 | 0.43444 | 0.14261 |
| `grouped` (pre-2026-09-05) | 2.32969 | 2.12836 | 2.43558 |

The `grouped` row reproduces the committed witness. E₀ and y_λ are unchanged,
and the convention-C y_λ gives the same `borromean` row.

Whether the probe should pin `intra_order="grouped"` as a historical record or
be re-scored on β_Bor is a question about which word is canonical. That word is
ruled, so the decision is the owner's. Nothing is changed here.

## Sweep: which older witnesses depend on the intra word

Run 2026-12-19 11:55–13:31Z. Population: the 86 witnesses computed before 2026-09-05 whose
producer reaches `atom_canonical_crossings` (call-graph scan). Each producer ran twice on this
branch, once with `intra_order` forced to `"grouped"` and once on the current default
`"borromean"`, 120 s cap per run. Fields compared after masking timestamps, timings, hashes and
environment. The tree was restored after every run. No witness is regenerated here.

| outcome | count |
|---|---|
| both runs exit 0, output depends on the word | 19 |
| both runs exit 0, output identical | 30 |
| at least one run failed or timed out | 37 |

Word-sensitive witnesses (fields differing grouped vs borromean; fields where each run differs from
the committed witness; `allPassed` under each word):

| witness | fields changed by the word | committed vs grouped | committed vs borromean | allPassed grouped / borromean |
|---|---|---|---|---|
| `probe-4b-li6-non-rectangular-scan.witness.json` | 64 | 65 | 65 | pass / pass |
| `atom-nf-symbolic-D.witness.json` | 61 | 12 | 58 | — / — |
| `probes/mixed-sign-cyclic-square-does-reopen-milnor.witness.json` | 57 | 2 | 59 | pass / fail |
| `reeb-rotation-pn-test-reeb.witness.json` | 51 | 32 | 57 | fail / fail |
| `gram-transfer-quadratic.witness.json` | 37 | 939 | 925 | fail / pass |
| `derive-binding-chain-cooperative.witness.json` | 21 | 0 | 21 | pass / pass |
| `bn-minus-bp-winding-iterate.witness.json` | 18 | 9 | 18 | — / — |
| `meson/satellite-cable-escapes-the-bound.witness.json` | 16 | 9 | 21 | pass / fail |
| `chi-content-single-mode.witness.json` | 15 | 0 | 15 | — / — |
| `binding-perblock-bond-type-a3.witness.json` | 14 | 7 | 19 | pass / fail |
| `probes/pn-pair-two-sector-split.witness.json` | 12 | 29 | 40 | pass / pass |
| `probes/colour-weighting-trace-magnitude.witness.json` | 12 | 18 | 28 | pass / fail |
| `probes/aoperator_a5_crosscheck.witness.json` | 11 | 5 | 12 | pass / fail |
| `probes/binding-color-vs-charge-tn3he-perknot-rerun.witness.json` | 9 | 20 | 20 | fail / fail |
| `kite-tail-reconciliation.witness.json` | 6 | 44 | 44 | fail / fail |
| `probes/homflypt-operator-valued-probe.witness.json` | 6 | 7 | 7 | pass / pass |
| `he3-pairknot-clambda-coulomb-probe.witness.json` | 4 | 12 | 16 | pass / pass |
| `chi-content-eigenbasis.witness.json` | 3 | 1 | 4 | — / — |
| `ocneanu-cancellation-derivation.witness.json` | 1 | 1 | 2 | fail / fail |

What this shows:

* **5 probes pass their own assertions on the old grouped word and fail on β_Bor:** `mixed-sign-cyclic-square-does-reopen-milnor`, `satellite-cable-escapes-the-bound`, `binding-perblock-bond-type-a3`, `colour-weighting-trace-magnitude`, `aoperator_a5_crosscheck`. Their recorded conclusions were reached on the pre-2026-09-05 word.
* `gram-transfer-quadratic` goes the other way: it fails on grouped and passes on β_Bor.
* `derive-binding-chain-cooperative` and `chi-content-single-mode` reproduce their committed witness exactly on grouped (0 fields) and move on β_Bor. (`binding-perblock-bond-type-a3` shows the same word dependence, plus 7 fields that drift for another reason.)
* A nonzero "committed vs grouped" count means the witness has also drifted for a reason other than the word.
* Of the 37 failed runs, 23 exit 1 under both words (broken independently of the word) and 11 hit the 120 s cap; these are undecided, not word-invariant.

Same open question as the bisect above: pin `grouped` as a historical record or re-score on β_Bor. The
word is ruled, so that choice is the owner's. Raw per-witness data: `/tmp/jjge/intra_run.json` (copied to
`/mnt/project-files/handoff/jjge-intra-word-sweep-2026-12-19.json`).
