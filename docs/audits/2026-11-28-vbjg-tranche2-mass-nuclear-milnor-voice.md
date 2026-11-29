# Core Mass, Confinement, Nuclear, Spectra & Observation Chapters Milnor-Voice & Branch-Jargon Remediation (`qou-vbjg` Tranche 2)

**Date:** 2026-11-28  
**Bean:** `Refs: qou-vbjg`  
**Scope:** 11 disjoint chapter directories under `folio/quantum-observable-universe/` (`2,129` `.md` blocks; `2,142` scanned by `paper-commentary-audit.ts`):
1. `introduction/`
2. `notation/` *(excluding generated index files `definition-index.md`, `volume-index-*.md`, `notation-sources*.md`)*
3. `models-of-qous/`
4. `knots-particles-confinement/`
5. `mass-theory/`
6. `mass-endomorphism/`
7. `climax-volume-mass/`
8. `nuclear-interactions/`
9. `predicted-spectra/`
10. `observations/`
11. `measurement-observation/`

---

## 1. Before / After Audit Counts Across the 11 Tranche 2 Directories

| Audit / Detector | Before | After | Notes |
|---|---:|---:|---|
| `paper-commentary-audit.ts` failing blocks (11 dirs) | `3` (`13` non-advisory hits) | **`0`** (`0` non-advisory hits) | Cleared `cyclotomic-boundary-at-keystone.md` (`6` repo-script paths relocated to `.ts` `authorNotes` + `5` `sorry-free` removed), `unified-iterative-correction-table-data.md` (`bean qou-ypq6` relocated to `.ts` `authorNotes`), and `deuteron-binding-dressing-proton-net.md` (`superseded by` + `owner ruling`). |
| `voice-leak-audit.ts` authored `L1` (`lean-word` / `proof-assistant`) | `10` | **`0`** | Cleared `down-quark-properties.md`, `cyclotomic-boundary-at-keystone.md` (`7` hits), `spectral-sequence-h3-explicit.md`, and `explicit-alpha-k-h4.md` (13 generated index hits in `notation/` untouched per guardrail). |
| `voice-leak-audit.ts` authored `L2` (`lean-file` / `repo-file`) | `7` | **`0`** | Cleared `frobenius-dual-h3-remark.md` (`MarkovGramDegenerate.lean`) and `cyclotomic-boundary-at-keystone.md` (`6` `computations/*` paths). |
| `voice-leak-audit.ts` authored `L3` (`we` / `our`) | `5` | **`0`** | Cleared `introduction/intro.md` (paraphrased outside verbatim Heisenberg 1958 and Wigner 1960 noun-phrase quotations without altering quoted text), `pair-skein-mass-formula-proof.md`, and `shell-closure-stability-proof.md`. |
| `voice-leak-audit.ts` non-advisory `L4` (forward links, 11 dirs) | `14` | **`14`** | Zero new forward links introduced. |
| `voice-leak-audit.ts` authored `L5` (`convention C`) | `1` | **`0`** | Replaced `Markov convention C` / `convention D` in `deuteron-binding-dressing-proton-net.md` with explicit trace parameters $z = 1/(q+q^{-1})$ and $z = q^3/(q^2+1)$. |
| Inline `qou:QOU.*` / `QOU/*.lean` Lean callouts & `docs/audits/*` / `computations/*.py` prose links | `13` | **`0`** | Removed `qou:QOU.QBeta.*` (`conj-im-q-physical-role.md`), `qou:QOU.BraidKnot.*` (`mu-p-residual-two-readings.md`), `geometric_ne_rydberg` / `QOU/MassTheory/GammaGammaStageLadder.lean` (`shell-structure-eigenvalues-proof.md`), and repo-script / audit links (`binding-manybody-jet-filtration.md`, `jet-filtration-binding-extensive.md`, `knot-operator-transition.md`, `mass-table-z1-20.md`), relocating provenance paths to `.ts` `authorNotes`. |
| ISO dates, `owner ruling`, `issue #8094`, `§3b-cond`, `milestone M0/M1/M2`, `walls W1–W2`, `scope-(a/b)`, meta `this block` / `the corpus` / `refactor` / `producer` in `.md` prose | `88` | **`0`** | Rewritten in third-person Milnor mathematical prose across `43` authored `.md` blocks with zero premise or caveat weakening (`CAL-1/2/3` manuscript calibration anchors preserved per `qou-vbjg` guardrail). |
| Raw `prop:`/`thm:`/`def:`/`lem:`/`conj:`/`rem:`/`obs:`/`eq:` labels in authored `.md` prose | `122` | **`0`** | Replaced `112` markdown link texts + `10` bare/comment/section-qualified labels across `56` `.md` blocks with mathematical noun phrases without altering URL targets. |
| Unlinked `"substrate"` occurrences in authored `.md` prose (11 dirs) | `1` (`2` link texts) | **`0`** | Updated `[Frobenius–Hopf substrate]` and `[substrate parameter]` in `notation/glossary-aether.md` to `aether` terminology. |
| Mechanical / branch-jargon / interrogative `.ts` `title:` fields (11 dirs) | `294` (`25` non-table + `269` `-table*-data.ts`) | **`0`** | Stripped `(§3b-cond)`, `Piece A —`, raw `[prop:...]`, `Lean`, `open-R&D`, `refactoring`, and interrogative `Why/Where/What/Which` openings across `25` non-table `.ts` files, and replaced all `269` `"Data table k from ..."` / `"Table k from ..."` placeholders with declarative mathematical titles; regenerated all `294` `.jsonld` sidecars. |
| Corpus-wide `link-defined-terms.py --count` | `131` | **`6`** | Applied `128` first-use defined-term links across `39` files in the 11 Tranche 2 chapters while keeping non-advisory `L4` constant (`14`). |

---

## 2. Verification Gates

All repository validation and ratchet gates pass with zero defects:

- `bun run folio/pipeline/paper-commentary-audit.ts <11 dirs>`: **`0` failing** (`2,142` files scanned)
- `python3 scripts/lean-callout-check.py --check`: **`0` Lean call-outs in narrative prose**
- `python3 scripts/internal-ref-check.py --check`: **`0` unlinked internal references**
- `python3 scripts/proof-of-reciprocity-audit.py --check`: **`0` reciprocity defects**
- `python3 scripts/link-defined-terms.py --count`: **`6`** (`<= 131`)
- `./scripts/gen-block-jsonld.sh --check --paper quantum-observable-universe`: **clean** (`294` nodes regenerated; verified per-paper `@context`, never shared default context)
- `bun scripts/run-validate.ts`: **`✓ Valid` (`0` errors)**
