---
# qou-mp5s
$schema: bean/1.0.0
title: "Post-#21664 gate scripts uncovering pre-existing meqou-* corpus findings (chapter-intro-highlight, vacuum-aether monograph, link-defined-terms)"
status: in-progress
type: task
priority: high
created_at: 2026-12-30T11:55:00Z
updated_at: 2026-12-30T12:18:00Z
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


## 2026-12-30 — Wave-2 Root-Cause Breakdown of All `29` Item-1 (`chapter-intro-highlight-check.py --all-papers`) Findings

Read-only audit of all `22` tagged blocks (`29` findings = `22` `not-in-intro` + `7` `recovery-not-remark`) across the 5 MEQOU volumes on `origin/main @ 1416b836a58`. **Zero (`0`) findings are broken/dangling `#21664` split links** (every existing cross-paper `meqou-*:#label` link resolves cleanly). Instead, the `29` findings partition into **three exact structural classes**:

### Class A — Section-Intro / Merged-Chapter Scope Mismatch (`16` of `22` `not-in-intro` findings)
`chapter-intro-highlight-check.py`'s `intro_of(chapter_dir)` checks **only the first block of the chapter manifest's first section** (e.g. `vol-iii-real-numbers-intro.md`, `quantum-networks-intro.md`, `qou-definition-intro.md`, `intro-archimedean-realization-kashaev.md`, `observations-intro.md`, `sm-intro.md`). All **16** blocks below are **already linked in their own section's `*-intro.md` (or merged former-chapter opener) inside that exact same chapter**:
- **Vol 0 `meqou-foundations` (`3/3` `not-in-intro` blocks):**
  1. `quantum-networks-and-entanglement/incoherent-transmission-composition` (`prop:incoherent-transmission-composition`) — already linked in `quantum-networks-and-entanglement/electrical-networks-kron-intro.md` (former chapter opener before electrical networks merged into `quantum-networks-and-entanglement`), vs first block `quantum-networks-intro.md`.
  2. `quantum-observable-universes/jones-markov-trace` (`thm:jones-markov-trace`) — already linked in section opener `quantum-observable-universes/braiding-markov-vertex-operator-intro.md` (+ `introduction/intro-key-results.md`), vs first block `qou-definition-intro.md`.
  3. `quantum-observable-universes/transcription-fibre-rank-two` (`prop:transcription-fibre-rank-two`) — already linked in section opener `quantum-observable-universes/braiding-markov-vertex-operator-intro.md` (+ `introduction/intro-key-results.md`), vs first block `qou-definition-intro.md`.
- **Vol 2 `meqou-standard-model` (`1/4` `not-in-intro` block):**
  4. `mass-archimedean-realisation/koide-fibre-generation-weight` (`prop:koide-fibre-generation-weight`) — already linked in section opener `mass-archimedean-realisation/phi-q-lepton-mass-tower-intro.md` (+ `introduction/intro-key-results.md`), vs first block `intro-archimedean-realization-kashaev.md`.
- **Vol 3 `meqou-empirics` (`8/8` `not-in-intro` blocks):**
  5. `observations/alpha-em-two-loop-bloch-schwinger` (`conj:alpha-em-two-loop-bloch-schwinger`) — already linked in section opener `observations/conditional-hypotheses-ew-nine-strand-intro.md` (+ `introduction/intro-key-results.md`), vs `observations-intro.md`.
  6. `observations/muon-lepton-relation` (`conj:muon-lepton-relation`) — already linked in section opener `observations/conditional-hypotheses-ports-beta-leptons-intro.md` (+ `introduction/intro-key-results.md`), vs `observations-intro.md`.
  7–8. `predicted-spectra/{bohr-kinetic-scale-from-dirac, bohr-model-from-scale-balance}` — already linked in section opener `predicted-spectra/bohr-model-intro.md` (behind Volume III opener `vol-iii-real-numbers-intro.md`).
  9–11. `predicted-spectra/{dirac-coulomb-first-order, dirac-coulomb-large-component, dirac-square-spin-factor}` — already linked in section opener `predicted-spectra/fine-structure-intro.md` (`dirac-square-spin-factor` also in `zeeman-spin-factor-intro.md`).
  12. `predicted-spectra/zeeman-lande-spin-half` — already linked in section opener `predicted-spectra/zeeman-spin-factor-intro.md`.
- **Annexes `meqou-annexes` (`4/7` `not-in-intro` blocks):**
  13–14. `appendix-standard-model/{colour-strand-count, quark-top-row-from-weight-symmetry}` — already linked in section opener `appendix-standard-model/intro-sm-bring-hypercharge-orientation.md` (+ `introduction/intro-key-results.md`), vs `sm-intro.md`.
  15. `appendix-standard-model/even-strand-generation` — already linked in section openers `appendix-standard-model/{sm-params-intro, sm-truncation-intro}.md` (+ `introduction/intro-key-results.md`).
  16. `appendix-standard-model/hypercharge-fermat-cubic` — already linked in section openers `appendix-standard-model/{intro-sm-hecke-realization, sm-truncation-intro}.md` (+ `introduction/intro-key-results.md`).

### Class B — Highlighted Globally in `introduction/intro-key-results.md`, Missing Local Chapter-Opener Highlight (`6` of `22` `not-in-intro` findings)
All 6 blocks are linked in Volume 0's master `introduction/intro-key-results.md`, while their own chapter's opening prose omits them:
- **Vol 2 `meqou-standard-model` (`3` blocks):**
  1. `knots-particles-confinement/three-generations-even-ladder` (`prop:three-generations-even-ladder`): chapter's first block is the Kelvin/Tait historical narrative `knotted-particles-history.md` (only links `#def:photon`); needs either a roadmap link in `knots-particles-confinement` or section-opener support.
  2. `particles-defined/electron-anomalous-moment-sum-rule` (`prop:electron-anomalous-moment-sum-rule`): linked in section guide `particles-defined/pd-leptons-guide.md`, missing in `particles-defined-intro.md`.
  3. `particles-defined/lepton-connector-monodromy` (`prop:lepton-connector-monodromy`): missing in both `particles-defined-intro.md` and `pd-leptons-guide.md`.
- **Annexes `meqou-annexes` (`3` blocks in `appendix-standard-model/`):**
  4. `gqou-multiindex-transfer-and-quantum-pressure-unification` (`thm:gqou-multiindex-transfer-and-quantum-pressure-unification`): linked in `appendix-standard-model/sm-results-index.md` and `introduction/intro-sm-completeness-synopsis.md`, missing in `sm-intro.md`.
  5. `physics-sm-completeness-against-qou-question` (`conj:physics-sm-completeness-against-qou`): linked in `introduction/{accuracy-dashboard, intro-key-results, intro-sm-completeness-synopsis}.md`, missing in `sm-intro.md`.
  6. `qou-operator-exhaustion-vs-physics-sm` (`thm:qou-operator-exhaustion-vs-physics-sm`): linked in `introduction/{intro-key-results, intro-sm-completeness-synopsis}.md`, missing in `sm-intro.md`.

### Class C — `recovery-not-remark` Tag-Placement Mismatch (`7` of `29` findings: `1` Vol 0 + `6` Vol 3)
`tags: ["classical-recovery"]` was placed directly on 6 `proposition`s and 1 `corollary` rather than on a companion `remark` with `interprets:`:
- Vol 0 (`1`): `quantum-networks-and-entanglement/incoherent-transmission-composition` (`proposition`).
- Vol 3 (`6` in `predicted-spectra/`): `bohr-kinetic-scale-from-dirac` (`corollary`), `bohr-model-from-scale-balance` (`proposition`), `dirac-coulomb-first-order` (`proposition`), `dirac-coulomb-large-component` (`proposition`), `dirac-square-spin-factor` (`proposition`), `zeeman-lande-spin-half` (`proposition`).
- **Drain recipe:** (i) credit section-opener blocks (first block of each `section(...)` in `<chapter>.ts`, matching the `section-overview` skill) in `chapter-intro-highlight-check.py` (clears `16/22` `not-in-intro` immediately), (ii) add 1-sentence highlights for the 6 Class-B blocks in `particles-defined-intro.md`, `sm-intro.md`, and `knots-particles-confinement`, and (iii) move `tags: ["classical-recovery"]` onto companion `interprets:` remarks for the 7 Class-C results, then flip `chapter-intro-highlight-check.py` default to `--all-papers`.

Session: https://claude.ai/code/session_d366d3f8742e4f4da683407b1186f947

- 2027-01-01 18:3xZ: claimed by the dtg4 thread ("Derive generations, chirality and mixing") to sort under the one-rule ruling of 2027-01-01; owner card pending.
