# Audit: Post-Refactor 5-Volume MEQOU Translation Sync (`.pot` Re-Extraction, Stale `#:` Cleanup, & 5-Locale `.po` Sync)

**Date:** 2026-12-31  
**Branch:** `antigravity/w13-translation-sync-5vol`  
**Base Commit:** `9bbca4d972b3124e5d5654a6da19ea6a2e26497c` (`origin/main`, post Merge Trains 8, 9A, and 9B)  
**Scope:** Re-extract `.pot` templates across all `47` chapters of the 5 split `folio/meqou-*` volumes (`meqou-foundations`, `meqou-geometry-and-mass`, `meqou-standard-model`, `meqou-empirics`, `meqou-annexes`), `folio/speculative-open-problems/q-geometric-langlands`, the `5` MEQOU volume manifests, and `qou`'s authored glossary scheme (`qou--paper-quantum-observable-universe`), and synchronize all `5` UN locales (`ar`, `es`, `fr`, `ru`, `zh`) via compendium-backed GNU `msgmerge` with zero translation loss.

---

## 1. Root Cause & Baseline Audit

Following the five-volume split (`folio/quantum-observable-universe/` → `folio/meqou-{foundations,geometry-and-mass,standard-model,empirics,annexes}/` plus `folio/speculative-open-problems/`), the committed gettext catalogues under `translations/` exhibited four structural defects:

1. **Stale `#:` source references (`5,575` tokens in `.po` / `1,115` tokens in `.pot`):**
   - `851` stale `#:` reference lines (`1,115` path tokens across `109` unique missing paths) in `7 / 34` top-level `.pot` files and `4,255` stale `#:` lines (`5,575` tokens) in `35 / 175` `.po` files.
   - `60` references (`10` `.pot` + `50` `.po`) still pointed to removed `folio/quantum-observable-universe/q-geometric-langlands/q-geometric-langlands.ts` (moved to `folio/speculative-open-problems/q-geometric-langlands/q-geometric-langlands.ts`).
   - `66` prose-translated files had migrated out of existing full-prose chapters into newly created split chapters (`47` into `folio/meqou-geometry-and-mass/mechanics-of-the-aether/`, `16` into `folio/meqou-geometry-and-mass/q-geometry/`, `2` into `folio/meqou-standard-model/particles-defined/`, and `1` into `folio/meqou-standard-model/mass-archimedean-realisation/`), leaving `16` split chapters and all `5` volume manifests (`meqou-*.ts`) without `.pot`/`.po` catalogues.
2. **Pre-existing duplicate `msgid` syntax failures (`5 / 175` `.po` files):**
   - `translations/{ar,es,fr,ru,zh}/introduction.po` failed GNU `msgfmt --check-format` due to duplicate `msgid` definitions around lines `2972` and `4230–4254`.
3. **Out-of-date glossary templates (`5` locales):**
   - `translations/{ar,es,fr,ru,zh}/glossary/qou--paper-quantum-observable-universe.pot` had drifted from `glossary/paper-quantum-observable-universe.glossary.json` (`706` authored entries).

---

## 2. Sync Methodology (Official Extractors + Zero-Loss Compendium Merge)

1. **Official `.pot` Re-Extraction (`cat-harness-tools/pipeline/pot-extract.ts`):**
   - Re-extracted all `11` existing full-prose chapters plus the `3` new split chapters that absorbed moved prose-translated files (`mechanics-of-the-aether`, `q-geometry`, `particles-defined`) using `extractMarkdown`, `extractFromManifest`, recursive chapter manifest heading traversal (`msgctxt "title"`), and `formatPot`.
   - Re-extracted all `21` existing manifest-only chapters (including `q-geometric-langlands` from `folio/speculative-open-problems/q-geometric-langlands/q-geometric-langlands.ts`) and `13` new manifest-only split chapters (`dynamics-of-the-vacuum`, `mass-habiro-plancherel`, `mass-archimedean-realisation`, `sm-forces-and-charges`, `sm-qed`, `sm-qcd`, `sm-weak-force`, `sm-one-generation`, `predictions-and-falsifiers`, `appendix-knot-stokes-data`, `appendix-finite-duality`, `appendix-transfer-matrices`, `appendix-closed-access-index`) plus the `5` MEQOU volume manifests (`meqou-*.ts` `title` and `abstract`).
   - Preserved `translations/navbar.{pot,po}`, `translations/quantum-observable-universe.{pot,po}`, and `translations/{ar,es,fr,ru,zh}/processes/atomic-mass-drift-check.pot` with **zero file deletions** (`fsh-guts-deletion-guard.py --base origin/main` passes with `0` deletions).
2. **Official Glossary Template Sync (`folio-assistant-core/scripts/glossary-pot.ts`):**
   - Regenerated `translations/{ar,es,fr,ru,zh}/glossary/qou--paper-quantum-observable-universe.pot` (`706` authored entries, verified `potForCheck === true` on all `5` locales) and merged into each locale's `qou--paper-quantum-observable-universe.po`.
3. **Compendium-Backed Per-Locale `.po` Sync (`msguniq` + `msgcat` + `msgmerge`):**
   - For each locale in `{ar, es, fr, ru, zh}`:
     - Deduplicated every existing `.po` with `msguniq --use-first --no-wrap` (fixing all `5` duplicate-`msgid` errors in `introduction.po` while preserving the first non-empty translation).
     - Built a locale-wide translation-memory compendium via `msgcat --use-first --no-wrap` across all cleaned `.po` files.
     - Ran Pass 1 `msgmerge --no-wrap --no-fuzzy-matching --compendium <comp>` to migrate **100% of exact moved-block translations** across chapters cleanly without `#, fuzzy` degradation (`110` exact translations migrated into `mechanics-of-the-aether.po`, `26` into `q-geometry.po`, `38` into `particles-defined.po`, and `9` preserved in `q-geometric-langlands.po` per locale), followed by Pass 2 local fuzzy matching (`msgmerge --no-wrap`) on existing chapters (`<= 1,500` entries) and `#~` obsolete preservation for removed/edited strings.

---

## 3. Before / After Quantitative Verification

### 3.1 Stale `#:` Source References & Syntax Checks

| Metric | Before (`origin/main`) | After Sync | Delta |
|---|---:|---:|---:|
| Top-level `.pot` catalogues (`translations/*.pot`) | `34` | `55` | `+21` (`16` new chapters + `5` volume manifests) |
| Total `.pot` catalogues (incl. `5` glossary + `5` BPMN) | `44` | `65` | `+21` |
| Total `.po` catalogues (`5` UN locales) | `175` | `280` | `+105` (`21 × 5`) |
| Stale `#:` lines in `.pot` (content + glossary) | `851` (`1,115` tokens, `109` missing files) | **`0`** | **`-851` (`-100%`)** |
| Stale `#:` lines in `.po` (all `5` UN locales) | `4,255` (`5,575` tokens, `109` missing files) | **`0`** | **`-4,255` (`-100%`)** |
| Stale `folio/quantum-observable-universe/` `#:` refs | `60` (`10` `.pot` + `50` `.po`) | **`0`** | **`-60` (`-100%`)** |
| GNU `msgfmt --check-format` valid `.po` files | `170 / 175` (`5` errors) | **`280 / 280` (`0` errors)** | **`+110` valid, `-5` errors** |
| `cat-harness-tools/pipeline/po-inject.ts` `parsePo` | — | **`280 / 280` (`8,574` entries/locale)** | `0` parse failures |
| `glossary-pot.ts` `potForCheck` (`qou` templates) | `0 / 5` current | **`5 / 5` current (`706` entries)** | `+5` current |

### 3.2 Per-Locale `.po` Coverage & Preservation (`ar, es, fr, ru, zh`)

| Locale | `.po` Files | `msgfmt` Valid | Active Translated | Fuzzy | Untranslated (New Split Prose/Headings) | Preserved Obsolete (`#~`) | Stale `#:` Lines |
|---|---:|---:|---:|---:|---:|---:|---:|
| `ar` | `56` | `56 / 56` | `7,339` | `128` | `15,566` | `3,832` | **`0`** |
| `es` | `56` | `56 / 56` | `7,339` | `128` | `15,566` | `3,834` | **`0`** |
| `fr` | `56` | `56 / 56` | `7,339` | `128` | `15,566` | `3,834` | **`0`** |
| `ru` | `56` | `56 / 56` | `7,339` | `128` | `15,566` | `3,834` | **`0`** |
| `zh` | `56` | `56 / 56` | `7,339` | `128` | `15,566` | `3,834` | **`0`** |

*(Note: `translations/{ar,es,fr,ru,zh}/processes/atomic-mass-drift-check.pot` keeps its upstream `translate-bpmn.ts` relative path `../folio-assistant-sci/processes/content/atomic-mass-drift-check.bpmn`, which `translate-bpmn.ts --check` already certifies as `0 out of date`.)*

---

## 4. Preflight Gates

- `python3 scripts/fsh-guts-deletion-guard.py --base origin/main` → **OK** (`0` deletions).
- `python3 scripts/check-ts-string-escapes.py` → **PASS** (`0` findings across `7,677` `.ts` files).
- `python3 scripts/kg-dangling-edges.py` → **PASS** (`7,586` nodes, `13,658` edges, `0` dangling).
- `msgfmt --check-format -o /dev/null` across all `280` `.po` files → **`280 / 280` PASS (`0` errors)**.

---

## Literature

1. **GNU gettext Manual (`msguniq`, `msgcat`, `msgmerge`, `msgfmt`):** Ulrich Drepper, Jim Meyering, François Pinard, & Bruno Haible, *GNU gettext utilities*, Free Software Foundation, Version 0.21 (2020), https://www.gnu.org/software/gettext/manual/gettext.html — defines PO/POT syntax, compendium-assisted translation memory (`--compendium`), obsolete message preservation (`#~`), and format validation (`msgfmt --check-format`).
2. **WHO SMART Guidelines Translation Extraction Convention:** World Health Organization, *SMART Base Implementation Guide — `extract_translations.py`*, https://github.com/WorldHealthOrganization/smart-base/blob/main/input/scripts/extract_translations.py — upstream markdown paragraph/heading/table segmentation specification mirrored by `cat-harness-tools/pipeline/pot-extract.ts` and `cat-harness-tools/pipeline/po-inject.ts`.
3. **W3C SKOS Simple Knowledge Organization System Reference:** Alistair Miles & Sean Bechhofer (eds.), *SKOS Simple Knowledge Organization System Reference*, W3C Recommendation (18 August 2009), https://www.w3.org/TR/skos-reference/ — multilingual `prefLabel`/`altLabel`/`definition` vocabulary architecture underlying `glossary/paper-quantum-observable-universe.glossary.json` and `folio-assistant-core/scripts/glossary-pot.ts`.
4. **IETF BCP 47 Language Tags:** Addison Phillips & Mark Davis (eds.), *Tags for Identifying Languages (BCP 47 / RFC 5646)*, IETF (September 2009), https://datatracker.ietf.org/doc/html/rfc5646 — standard locale identifiers for the six UN official languages (`ar`, `en`, `es`, `fr`, `ru`, `zh`) used by `translations/<locale>/`.
