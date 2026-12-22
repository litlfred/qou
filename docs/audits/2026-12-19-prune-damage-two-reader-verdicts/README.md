# Prune-damage two-reader verdicts, 2026-12-19 (bean prn1)

The 138 `uses[]` edges still lost from the 2026-08 transitive prunes (`scripts/prune-damage-redrive.ts --all` on main 07510cc4c6 plus PR 15798), each read by two readers who could not see each other's verdicts (`uses-editorial-review` two-reader standard).

| A \ B | restore | drop | unsure |
|---|---|---|---|
| restore | 26 | 4 | 1 |
| drop | 4 | 84 | 13 |
| unsure | 0 | 0 | 6 |

- Restores are NOT applied here. Thread "Drain citation and exposition beans" read the same 138 first (its readers A and B; `/mnt/project-files/prn1-2026-12-19/`) and owns the restore PR (20 edges, with the `uses-edge-rejections.json` ledger check). These two verdicts serve as readers C and D: a third and fourth reading for that thread's 10 split edges. The 21-edge commit made here was reverted.
- Held back: `prop:level-sufficiency -> def:confinement-category` (closes a cycle with the existing reverse edge); three `conj:* -> def:standard-part-functor` and `rem:knot-particle-dictionary -> prop:fermion-boson-knot-link` (forward references inside their chapter; need a relocation or `foreshadows[]` decision).
- The 84 agreed drops are reader verdicts that the source does not need the target. They are left undeclared, not deleted from any record.
- The 24 split or unsure edges are left alone, as the skill says.

Files: `edges-paths.tsv` (source, target, source .ts, target .ts), `readerA.tsv`, `readerB.tsv` (source, target, verdict, reason).
