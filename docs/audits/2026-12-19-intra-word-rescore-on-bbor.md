# Re-score of the 19 intra-word-sensitive witnesses on β_Bor (2026-12-19)

Owner card tap 13:40:47Z: *"Re-score on β_Bor, recheck claims."* Issue #15950.

## What was done

Commit `7db032fb48` (2026-09-05, bean `qou-hu1f`) changed the default nucleon
intra word in `atom_canonical_crossings` from `grouped` to `borromean`, so
the proton/neutron core is β_Bor = (σ₀σ₁⁻¹)³. Witnesses written before that
commit still record the grouped word. The sweep in
[`2026-12-19-ylambda-cap-refresh-jjge.md`](2026-12-19-ylambda-cap-refresh-jjge.md)
(PR #15869) re-ran 86 candidate producers under both words and found 19
whose output depends on the word. Raw data:
`/mnt/project-files/handoff/jjge-intra-word-sweep-2026-12-19.json`.

This PR re-runs those 19 producers on `main` (default word, β_Bor) and
commits the regenerated witnesses. Every producer exited 0. Nothing else
in the tree changed: witnesses rewritten as a side effect of running the
audit gates were restored.

## `allPassed` changes

| witness | before → after | cause | claim |
|---|---|---|---|
| `probes/mixed-sign-cyclic-square-does-reopen-milnor` | True → False | word | "Δ = 0 is never reached" now fails: reached in 9 of 3024 cases. **Conclusion flips.** |
| `meson/satellite-cable-escapes-the-bound` | True → False | word | cable ratio 0.193 against the expected 4.99, so "the cable escapes the bound" **does not hold** on β_Bor. |
| `binding-perblock-bond-type-a3` | True → False | word | `deuteron_recovers_perblock_bond` fails (0.926 vs 0). |
| `probes/aoperator_a5_crosscheck` | True → True | **stale cache, not the word** | the first re-run read `/tmp` checkpoints keyed only by word length, so it restored grouped-word results. With the cache keyed on word and q (bean `qou-8vvq`, fix by the N26 thread), combiner and transfer agree to 1.4e-15; tr_M = 0.002155079. |
| `probes/colour-weighting-trace-magnitude` | True → False | word | compared against `atomic-tr-m-mpfr`, which carries the other word. |
| `kite-tail-reconciliation` | True → False | **not the word** | fails under grouped too in the sweep (`kite_power_drops_under_cancel`, `deuteron_pr545`): drift on `main` since the witness was written. |
| `gram-transfer-quadratic` | True → True | — | unchanged verdict. |
| `reeb-rotation-pn-test-reeb`, `ocneanu-cancellation-derivation`, `binding-color-vs-charge-tn3he-perknot-rerun` | False → False | — | already failing. |

The other 9 witnesses carry no `allPassed` and only their numbers move.

## Where the flipped claims are cited

None of the five is cited from a `folio/` content block, so no paper text
changes. Audit docs that quote them as positive results:

- satellite-cable: `docs/audits/2026-08-25-vol-trm-division-of-labour-is-sound.md`
- binding-perblock: `docs/audits/2026-06-03-nuclear-a3-dpn-plan.md`
- colour-weighting: `docs/audits/2026-12-10-uncited-negative-results-ledger.md`
- aoperator_a5: `docs/audits/2026-08-24-qfac…`, `2026-06-17-aoperator-a6…`,
  `2026-08-28-old-muon…`, and the 2026-08-25 workplan
- mixed-sign: no citation found

Those docs are dated records and are left as they are. Each flipped claim
gets a bean that names the citing doc, so whoever picks it up can decide
whether the conclusion is restated, re-derived on β_Bor, or retired.

## Precision

`computations/witness_raw_float64_audit.py --strict`: 0 regressions; the
regenerated witnesses only drained (gram-transfer 47→22, reeb 49→37,
pn-pair 24→0). The run exits 1 because of two NEW dirty witnesses already
on `main` and outside this change (`benchmarks/kratzer-zf3c`,
`probes/n12_bring_exact/bring-123-completeness`).

## Environment

The first run lacked `pyhecke_native`, and 11 witnesses dropped it from
their `environment` block. It was rebuilt from `crates/pyhecke-native`
(`maturin build --release`, 0.9.0) and those 11 producers were re-run. All
11 gave the same `allPassed` as without it, and the committed witnesses
record `pyhecke_native 0.9.0` again.

## Stale-cache check

The A=5 producer was the only one of the 19 that keeps a `/tmp` checkpoint
(`grep` for `/tmp`, `pickle` and `gettempdir` over the 19 producers and their
two `/tmp`-caching neighbours). Its keying is fixed here and it was re-run
with the old checkpoints removed. So four conclusions flip on β_Bor, not five.
