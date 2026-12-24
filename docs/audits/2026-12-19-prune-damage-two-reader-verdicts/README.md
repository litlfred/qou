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

## 2026-12-22: restores applied (issue 16016)

The restore PR promised to the citation/exposition thread never landed, and its reader A/B files are not in the repository. The 26 edges readers C and D both kept are applied here instead, less 7:

- the 5 held back above (one cycle, four forward references);
- `rem:hecke-charge-mass-duality -> def:coulomb-charge` and `-> def:vertex-operator`, which `docs/audits/uses-edge-rejections.json` already settles as rejected (2026-08-10).

That leaves 19 edges. Each was checked on the branch: no added edge closes an editorial cycle (the target does not reach the source). `prune-damage-redrive.ts` on main 141 still lost across 89 blocks; with the restores, 112 across 77 (some other lost edges become reachable again through the restored ones).

### Third reading of the 24 split or unsure edges (2026-12-22)

After the 19 restores, 112 edges are still lost. None of the 24 split or unsure edges is restored:

- Four `rem:ns-surreal-bound` / `rem:ns-blowup-physical-evidence` edges to `def:reeb-epsilon`, `def:q-from-epsilon` and `rem:conway-normal-form` are reachable again through the restored `prop:surreal-rate-calculus` and `rem:ns-surreal-bound` edges, so they are no longer lost.
- The four `rem:q-metric-contact-deformation` edges (C restore, D drop) are settled in `uses-edge-rejections.json` as overview foreshadowing (2026-08-10).
- `rem:generating-functions-solve-reeb-flow -> def:archimedean-realization-functor` (C restore, D unsure): the source's $\tau_\infty$ evaluates the dilogarithm at the archimedean place, while the target is $\mathcal{R}_{\mathrm{top}}$, the Euler characteristic followed by $\pi_\infty$. They are different maps, so this reading is drop.
- Nine edges that one reader dropped and the other was unsure about have no restore vote, and they stay dropped.
- Six edges both readers were unsure about stay unsure. Three are `conj:archimedean-stpart -> conj:infinitesimal-{frobenius,observability}` and `-> conj:vacuum-epsilon`, where a table row restates each target. The others are `conj:crossing-graded-mass-expansion -> rem:kashaev-volume-density` (the target is superseded) and `def:quark-antiquark-production -> def:{up,down}-quark` (the source names no flavour).

What is left needs a decision, not a reading: the five held-back edges above.

### The five held-back edges, settled (2026-12-22)

Owner ruling of 2026-12-22, recorded in `docs/coordination/owner-rulings.md`:
- The four forward references are now recorded as `foreshadows[]` on their sources, not as `uses[]`.
- `prop:level-sufficiency -> def:confinement-category` stays undeclared, because the existing `def:confinement-category -> prop:level-sufficiency` edge keeps its direction.

No edge of issue 16016 is left for a reader to judge.
