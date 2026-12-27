---
$schema: folio-memory/v1
id: a-number-can-be-stale-by-convention-and-by-import-cone-at-once
label: trap
summary: "a number can be stale by CONVENTION and by IMPORT-CONE at once"
createdAt: 2026-12-26
processes:
  - Process_QouEvidenceGatheringAndProvenance
references:
  - kind: agent
    id: corpus-grepper
---
Before citing any measured binding/Gram figure predating **2026-08-09**, check
both. Worked case, all four witnesses from one 2026-07-11 session:

- **Convention.** `binding_ghost_gram_quadratic.py`'s `⟨g⟩²_G = −0.4275` and
  the `b*` bridge's `0.8550672621` are convention **C**. `pyhecke/gram.py`'s
  own historical banner lists C eigenvalues `−0.855067 … +3.476950` against D
  `−0.752702 … +4.230339` — the "bit-identical" check value *is* the C
  eigenvalue. Convention D is canonical (owner ruling 2026-08-15) and under it
  `G` is **singular**, so the Gram inverse the route wants does not exist
  (bean `qou-cds2`).
- **float64.** All four are on `computations/raw-float64-baseline.json`
  (`binding-ghost-gram-quadratic` 1, `binding-bstar-bridge` 4,
  `binding-bond-extensive-derivation` 1, `binding-edge-set-selection` 4). The
  probe does `np.array(G.G, dtype=float)` — the banned pattern.
- **Import cone.** Bean `qou-wlaf` measured a sibling binding witness wrong by
  5–49 % because `atom_braid_word_3A` was mpf-ified *downstream*; the
  producer file never changed, so `scriptHash` triage cannot see it.

Distinguish the **algebra** from the **numbers**: split-link factorisation,
tracelessness, and `C(w) = tr(w²) − tr(w)² = ⟨δw⟩²_G` are convention-free and
survive; every decimal in that audit does not.

_Converted 2026-12-27 from `.claude/agent-memory/corpus-grepper/library-and-staleness-traps.md` (owner card "Traps and stable facts only")._
