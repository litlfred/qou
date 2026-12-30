---
# qou-mp5s
$schema: bean/1.0.0
title: "Post-#21664 gate scripts uncovering pre-existing meqou-* corpus findings (chapter-intro-highlight, vacuum-aether monograph, link-defined-terms)"
status: todo
type: task
priority: high
created_at: 2026-12-30T11:55:00Z
updated_at: 2026-12-30T11:55:00Z
parent: qou-5vkl
---

During the post-`#21664` (5-paper split into `folio/meqou-{foundations,geometry-and-mass,standard-model,empirics,annexes}/`) `scripts/` path sweep on `origin/main @ 1416b836a58`, 16 non-breaking `scripts/` tools were migrated to `paper_roots(ROOT)` / `meqou-*` (plus `qou-f4ej` namespace-aware `lean-decl-modules.py` FQN lookup), while **3 CI/hook gate-bearing scripts** uncovered pre-existing corpus debt when pointed at `folio/meqou-*` and were deliberately NOT flipped to fail-by-default so CI gates stay green until their uncovered findings are drained:

### 1. `scripts/chapter-intro-highlight-check.py` (`29` findings across `folio/meqou-*`; gated by `scripts/check-sidecars.sh:515`)
`--all-papers` (with cross-paper `](meqou-*:#label)` link support) was added to `scripts/chapter-intro-highlight-check.py`. Running `python3 scripts/chapter-intro-highlight-check.py --all-papers --warn` uncovers **29 findings** (`22` `not-in-intro`, `7` `recovery-not-remark`):
- **`folio/meqou-foundations` (`4`):**
  - `recovery-not-remark` + `not-in-intro`: `quantum-networks-and-entanglement/incoherent-transmission-composition` (`prop:incoherent-transmission-composition`, intro `quantum-networks-intro.md`)
  - `not-in-intro`: `quantum-observable-universes/jones-markov-trace` (`thm:jones-markov-trace`, intro `qou-definition-intro.md`)
  - `not-in-intro`: `quantum-observable-universes/transcription-fibre-rank-two` (`prop:transcription-fibre-rank-two`, intro `qou-definition-intro.md`)
- **`folio/meqou-geometry-and-mass` (`0`):** clean.
- **`folio/meqou-standard-model` (`4`):**
  - `not-in-intro`: `knots-particles-confinement/three-generations-even-ladder` (`prop:three-generations-even-ladder`, intro `knotted-particles-history.md`)
  - `not-in-intro`: `mass-archimedean-realisation/koide-fibre-generation-weight` (`prop:koide-fibre-generation-weight`, intro `intro-archimedean-realization-kashaev.md`)
  - `not-in-intro`: `particles-defined/electron-anomalous-moment-sum-rule` (`prop:electron-anomalous-moment-sum-rule`, intro `particles-defined-intro.md`)
  - `not-in-intro`: `particles-defined/lepton-connector-monodromy` (`prop:lepton-connector-monodromy`, intro `particles-defined-intro.md`)
- **`folio/meqou-empirics` (`14`):**
  - `not-in-intro`: `observations/alpha-em-two-loop-bloch-schwinger` (`conj:alpha-em-two-loop-bloch-schwinger`, intro `observations-intro.md`)
  - `not-in-intro`: `observations/muon-lepton-relation` (`conj:muon-lepton-relation`, intro `observations-intro.md`)
  - `recovery-not-remark` + `not-in-intro` (`6` blocks x `2` = `12` in `predicted-spectra/`, intro `vol-iii-real-numbers-intro.md`): `bohr-kinetic-scale-from-dirac`, `bohr-model-from-scale-balance`, `dirac-coulomb-first-order`, `dirac-coulomb-large-component`, `dirac-square-spin-factor`, `zeeman-lande-spin-half`.
- **`folio/meqou-annexes` (`7` in `appendix-standard-model/`, intro `sm-intro.md`):**
  - `not-in-intro`: `colour-strand-count`, `even-strand-generation`, `gqou-multiindex-transfer-and-quantum-pressure-unification`, `hypercharge-fermat-cubic`, `physics-sm-completeness-against-qou-question`, `qou-operator-exhaustion-vs-physics-sm`, `quark-top-row-from-weight-symmetry`.
- **Action to close (1):** Link or re-tag those blocks in `folio/meqou-*`, then flip `scripts/chapter-intro-highlight-check.py` default to `--all-papers`.

### 2. `scripts/vacuum-aether-axiom-audit.py` (`54` uncovered monograph `.md` findings; gated by `scripts/strangler-ratchet-diff.py`)
`scan_corpus()` line 407 still scans `FOLIO_QOU.rglob("*.md")` (`0` statement `.md` blocks post-`#21664`). Scanning all `5,488` statement `.md` blocks across `paper_roots(ROOT)` (mapping `folio/meqou-*/<ch>/<f>` back to legacy `folio/quantum-observable-universe/<ch>/<f>` keys in `docs/audits/vacuum-aether-hypothesis-baseline.json` + `vacuum-aether-exceptions.json`) uncovers **54 new/grown monograph `.md` findings** (`53` `field_on_ring_algebra` + `1` `overbundled_qou_axiom`, e.g., `appendix-standard-model/{colour-free-condensate-potential,hecke-sign-channel-is-fermi,label-trading-one-factor}.md`, `appendix-surreals/standard-part-of-a-universe.md`, `braids-and-knots/{categorical-braiding-intro,gs-composition-diamond,gs-diamond-lemma,gs-normal-form-basis,sign-line-bar-normaliser,tl-loop-weight-cocycle}.md`, `dynamics-of-the-vacuum/{elementary-strand-scope,exterior-states,independent-strands}.md`).
- **Action to close (2):** Drain or adjudicate those 54 `.md` blocks (restating field wording over commutative rings where algebraic, or recording reviewed exceptions), then migrate `vacuum-aether-axiom-audit.py` `scan_corpus()` + baseline keys to `paper_roots(ROOT)`.

### 3. `scripts/link-defined-terms.py` (`20,356` unlinked first-uses vs `lint-baseline.json` ceiling `138`; gated by `scripts/lint-gates.sh` `term-links:unlinked`)
Currently raises `FileNotFoundError` on `folio/quantum-observable-universe/glossary.json` (moved to `folio/meqou-foundations/glossary.json` in `#21664`), causing `lint-gates.sh` to `SKIP` `term-links:unlinked`. Updating `link-defined-terms.py` to scan `paper_roots(ROOT)` + `folio/meqou-foundations/glossary.json` and recognize cross-paper `](meqou-*:#label)` / `:refterm[...]{#meqou-*:slug}` links measures **`20,356` unlinked first-uses** across the 5 volumes (accumulated over Dec 1–30 since the Nov-28 `138` baseline).
- **Action to close (3):** Run a coordinated `link-defined-terms.py --apply` prose pass across `folio/meqou-*` together with migrating `scripts/link-defined-terms.py` so `term-links:unlinked <= 138` in `scripts/lint-gates.sh`.

Session: https://claude.ai/code/session_d366d3f8742e4f4da683407b1186f947
