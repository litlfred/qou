# cat/cat-harness/fsh-guts

The kept trashcan of `qou`: deprecated or relocated material that is never rendered or published. It is a named-subgraph special branch, the same shape as the platform's own `cat/cat-harness/fsh-guts` (declared in folio-assistant `cat-harness/scripts/special-branches.json`).

- **Layout:** paths mirror the checkout (`fsh-guts/**`). The root `manifest.json` (`state-manifest/v1`, `keyedBy: tip`) is what makes this a state branch.
- **Contents at seed:**
  - `fsh-guts/` = qou `main`'s `fsh-guts/` tree (122 files).
  - `fsh-guts/deprecated/computations/` = `computations/_deprecated/` (1738 files).
  - `fsh-guts/deprecated/docs/audits/` = `docs/audits/_deprecated/` (66 files).
  - `fsh-guts/deprecated/qou-mass/src/qou_mass/data/` = `qou-mass/src/qou_mass/data/_deprecated/` (18 files).
  - Each file is byte-identical to main at seed commit 2a34fae18d.
- **Status: SEED.** `main` is still the source of truth. Nothing has been removed from `main`. Cut-over (removing these trees from `main` and re-pointing the live readers) is a separate, owner-approved step.
- **Writes:** spliced onto the tip and never force-pushed. This branch is never merged into `main`.

Owner, 2026-10-10: "_deprecated is now branch cat/cat-harness/fsh-guts (or should be. migrate if not)".

## Later additions

- `fsh-guts/deprecated/library-orphan-blocks/library/<id>/blocks/` (2026-10-11): 25,449 files (14,645 `.jsonld` + 10,804 `.md`) that qou#7692's graph regeneration left referenced by no section, mostly block ids the generator has since renamed (`lemma-sec-…` → `lem-sec-…`). Byte-identical to qou `main` 996ea12332. Owner, 2026-10-11: "1 -> fsh-guts".
- `fsh-guts/deprecated/library-orphan-blocks/library/<id>/blocks/` (2026-10-11, second batch): 840 files (420 `.jsonld` + 420 `.md`) from 15 papers whose sections were re-cut when outline headings started matching through accents (cat-harness-tools pdf-structure accent fix). Byte-identical to qou `main` c1ce42d616. Same owner ruling as above.
- `fsh-guts/deprecated/visualizer/` (2026-12-03): the old floating-point simulator: `crates/qou-visualizer-core`, `crates/qou-visualizer-wasm`, `simulators/qou_particle_network_visualizer.html`, `simulators/qou_double_slit_visualizer.html` and their two `tool-defs/` entries, byte-identical to qou `claude/project-thread-m70g8g` at bfa31e06a4. Their exact parts (braid-word crossing counts, Hecke crossing projectors, the double slit) were rebuilt on `crates/qou-mesh` and `simulators/qou_ring_mesh.html` (qou#11115). Owner, 2026-12-03, decision card option A: "Rebuild exact parts, retire rest".
  Also `simulations/` (2026-12-03, same ruling): the Python wrappers `q_dynamics_engine.py` and `q_double_slit.py` that drove the old `qou-visualizer-cli`, and their output image.
  Also the two definition blocks `def:viz-double-slit` and `def:viz-particle-network` (with `.md`, `.lean`, `.jsonld`) and their library file `QOU/Observations/VisualizerState.lean` (imported by nothing). Owner, 2026-12-03, decision card option B: "Retire them to fsh-guts".
