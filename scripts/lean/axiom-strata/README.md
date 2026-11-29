# Constructive-strata census (`qou-a4r0`)

Puts every declaration of qou's built Lean library into a stratum, using its transitive axioms as `#print axioms` reports them. This is the measurement behind milestone `qou-ifwe`.

| Stratum | Meaning |
|---|---|
| S0 | no axioms |
| S1 | `propext` and/or `Quot.sound` only |
| S2 | `Classical.choice`, but nothing from `Mathlib.Order.Zorn` |
| S3 | reaches a declaration of `Mathlib.Order.Zorn` |
| X | reaches `sorryAx` or an `axiom` declared in the library |

The census also flags three things for each declaration: whether it reaches `Real` or `Complex`, whether its own term names a classical constant, and whether it is `noncomputable`.

```bash
nice -n 15 bash scripts/lean-cache-restore.sh && source scripts/lean-direct-env.sh
python3 scripts/lean/axiom-strata/run.py scan --out /tmp/strata --jobs 3   # about 15 min, 4-5 GB of memory per job
python3 scripts/lean/axiom-strata/run.py summarize /tmp/strata
python3 scripts/lean/axiom-strata/run.py check /tmp/strata                # the ratchet
```

**Ratchet.** `check` exits 1 if any of these counts rises above [`baseline.json`](baseline.json):

- `zorn_without_real`: S3 declarations that touch neither ℝ nor ℂ;
- `local_classical`;
- `project_axiom_dependents`;
- `sorry_dependents`.

When a count falls, lower the baseline in the same PR. The ℝ/ℂ side of S3 is not ratcheted here, because it moves with milestone `qou-dk7p`.

**Caveats.**

- The census reads the oleans as built, so a stale olean is counted as it was built.
- Some library modules declare the same name. The driver imports them in separate batches, and any module that never imports is listed in `failed.txt`.
- The content-block sibling `.lean` files (`QOUBlocks`) have no oleans and are not counted.
- Choice is also present in Mathlib's own proofs (`Fin.fintype`, `Finset.range`). An S2 declaration that never touches ℝ is therefore often classical only through Mathlib. Bean `qou-b18u` proposes a stratum that separates the two cases.
