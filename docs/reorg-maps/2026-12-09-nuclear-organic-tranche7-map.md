# Reorganization Ledger — Stability Epic `qou-aajn` Tranche 7 (`nuclear-interactions` & `organic-chemistry` + `QOU.Nuclear` Root Wiring)

- **Date:** `2026-12-09`
- **Branch:** `claude/stability-nuclear-organic-tranche7-20261209`
- **Beans:** `qou-aajn`, `qou-ylm8`, `qou-r8nu`, `qou-6dtd`, `qou-trt3`
- **Discipline:** Strict `DO-NOT-TOUCH-DERIVATIONS` (**zero** edits to any theorem, proposition, lemma, definition, proof, conjecture, or empirical comparison block; all Wave-7 and `OC-1..OC-6` blocks preserved byte-identically).

---

## 1. Before / After Structural Summary

| Chapter / Metric | Before | After | Delta |
|---|---:|---:|---:|
| `nuclear-interactions` over-dense sections (`> 18` blocks) | `5` (`37, 48, 54, 36, 26`) | **`0`** (max `17`) | **`-5`** |
| `nuclear-interactions` sparse leaf sections (`< 3` blocks) | `0` | **`0`** (min `5`) | `0` |
| `nuclear-interactions` headless leaf sections | `1` (`sec:confinement-selection-lp`) | **`0`** (`25/25` `prose`/`introduction`) | **`-1`** |
| `nuclear-interactions` leaf sections / subsections | `14` | **`25`** (`5–17` blocks each) | **`+11`** |
| `organic-chemistry` over-dense sections (`> 18` blocks) | `0` (`4, 12, 17`) | **`0`** (`4, 12, 10, 7`) | `0` |
| `organic-chemistry` sparse sections (`< 3` blocks) | `0` | **`0`** | `0` |
| `organic-chemistry` headless sections | `0` | **`0`** (`4/4` `prose`/`introduction`) | `0` |
| Lab-log / orphan-reconnect / shim blocks retired to `fsh-guts` | `0` | **`6`** (`24` files) | **`-6`** |
| New Milnor lecturer-cadence opening `prose` leads | `0` | **`+11`** (+2 promoted mid-section leads) | **`+11`** |
| `QOU.Nuclear` modules wired into `QOU.lean` root closure | `280 / 535` (`255` missing) | **`340 / 535`** (`195` missing) | **`+60`** |
| `QOU.lean` transitive root closure (`lean-root-coverage-audit.py`) | `4,447` (`2,126` missing) | **`4,507`** (`2,066` missing) | **`+60`** |

---

## 2. Deliverable A — Lab-Log, Orphan-Reconnect & Merged-Shim Retirement (`qou-ylm8`)

All 6 blocks were verified to have **zero** live incoming references across `folio/`, `scripts/`, `computations/`, `qou-mass/`, and `ACCURACY.md`, and **zero** newly orphaned outgoing `uses[]` targets, then archived byte-identically to `cat/cat-harness/fsh-guts` (`--dest retired-blocks/nuclear-interactions`, commit `9514ea637a8`):

| Block Stem (`nuclear-interactions/`) | Label | Kind | Retirement Reason | `fsh-guts` Commit |
|---|---|---|---|---|
| `particle-interactions-orphan-reconnect-intro` | `sec:particle-interactions-orphan-reconnect-intro` | `prose` | Zero-ref mid-section orphan-reconnect shim created during prior orphan-wiring pass | `9514ea637a8` |
| `descent-mirror-intro` | `sec:descent-mirror` | `prose` | Zero-ref former-subsection meta-narration shim (`"The following remark records..."`) stranded mid-section in `sec:varying-euler-mirror` | `9514ea637a8` |
| `genus-2-intro` | `subsec:genus-2` | `prose` | Zero-ref former-subsection meta-narration shim (`"This subsection proves..."`) duplicating `varying-euler-intro` immediately above it | `9514ea637a8` |
| `gram-matrix-h3-symbolic-eval-role` | `rem:gram-matrix-h3-symbolic-eval-role` | `remark` | Zero-ref SymPy float-agreement lab log (`2.1e-16` SymPy check + `"Downstream consumers can now rely on proven structural properties"`) | `9514ea637a8` |
| `nuclear-groebner-reduction-computational` | `rem:nuclear-groebner-reduction-computational` | `remark` | Zero-ref 2-sentence compute-tractability lab stub with zero formulas or citations | `9514ea637a8` |
| `n-equals-1-vacuous-magic-context` | `rem:n-equals-1-vacuous-magic-context` | `remark` | Zero-ref remark wedged between `prop:n-equals-1-vacuous-magic` and its proof carrying auto-generated archimedean-specialisation boilerplate on an `ℕ` base case | `9514ea637a8` |

---

## 3. Deliverable B — Dense-Section Splits & Lecturer-Cadence Story Leads (`qou-r8nu` + `qou-6dtd`)

Reading order of all mathematical blocks is preserved 100% identically (`0` new forward `uses[]` or `L4` forward links):

1. **`nuclear-interactions` §2 (`sec:confinement-selection` subsections):**
   - Added opening `prose` lead `confinement-selection-lp-intro` to headless `sec:confinement-selection-lp` (`13 -> 14` blocks).
   - Split `36`-block `sec:confinement-selection-confinement-sdp-vs` into 3 subsections:
     * `sec:confinement-selection-confinement-sdp-vs` (`12` blocks, existing lead `confinement-selection-confinement-sdp-vs-intro`)
     * `sec:confinement-phase-chamber-duality` (`15` blocks, new lead `confinement-phase-chamber-duality-intro`)
     * `sec:algebraic-primality-qbeta-parity` (`11` blocks, new lead `algebraic-primality-qbeta-parity-intro`)
2. **`nuclear-interactions` §3 (`48`-block `sec:nn-isospin-interface` -> 4 sections):**
   - `sec:nn-isospin-interface` (`12` blocks, existing lead `nn-isospin-interface-intro`)
   - `sec:isospin-interface-wigner-crystal` (`14` blocks, new lead `isospin-interface-wigner-crystal-intro`)
   - `sec:wigner-cusp-monopole-electroweak` (`11` blocks, new lead `wigner-cusp-monopole-electroweak-intro`)
   - `sec:kirchhoff-port-few-body-bbn` (`14` blocks, new lead `kirchhoff-port-few-body-bbn-intro`)
3. **`nuclear-interactions` §7 (`54`-block `sec:transfer-beta-decay` -> 4 sections):**
   - `sec:transfer-beta-decay` (`11` blocks, existing lead `transfer-beta-decay-intro`)
   - `sec:qbeta-spectral-bridge-silver-null` (`13` blocks, promoted mid-section lead `transfer-beta-decay-q-beta-spectral-intro`)
   - `sec:gamow-teller-typeb-radiative-splits` (`16` blocks, new lead `gamow-teller-typeb-radiative-splits-intro`)
   - `sec:cabibbo-shape-cottingham-mec` (`16` blocks, new lead `cabibbo-shape-cottingham-mec-intro`)
4. **`nuclear-interactions` §10 (`36`-block `sec:branching-qvalue` -> 3 sections):**
   - `sec:branching-qvalue` (`12` blocks, existing lead `branching-qvalue-intro`)
   - `sec:frobenius-positivity-seniority-qalpha` (`15` blocks, new lead `frobenius-positivity-seniority-qalpha-intro`)
   - `sec:alpha-halo-simplicial-droplet-slopes` (`11` blocks, new lead `alpha-halo-simplicial-droplet-slopes-intro`)
5. **`nuclear-interactions` §12 (`26`-block `sec:beta-stability-closure` -> 2 sections):**
   - `sec:beta-stability-closure` (`15` blocks, existing lead `intro-beta-stability-closure`)
   - `sec:color-tube-bstarstar-isobaric-rearrangement` (`12` blocks, new lead `color-tube-bstarstar-isobaric-rearrangement-intro`)
6. **`organic-chemistry` §3 (`17`-block `sec:carbon-chains-benzene` -> 2 sections):**
   - `sec:carbon-chains-benzene` (`10` blocks, existing lead `carbon-chains-benzene-intro`)
   - `sec:organic-taxonomy` (`7` blocks, promoted mid-section lead `organic-taxonomy-intro`, restoring the taxonomy + `OC-6` four-strand confinement toolbox section cleanly now that `OC-6` lifted it well above the `< 3` threshold).

---

## 4. Deliverable C — `QOU.Nuclear` Umbrella Root Wiring (`qou-trt3`)

60 pure-algebraic (`0 sorry`, `0 axiom`, `0 Float`, `0 ℝ/ℂ`, `0` critical/major lint, `0` declaration collisions) `QOU.Nuclear.*` modules compiled cleanly via `scripts/lean-direct-cone.sh -k -j 1` (`done: ok=60, up-to-date=2 in 228s, err=0`) and wired into `folio/quantum-observable-universe/lean/QOU.lean` in sorted alphabetical order.
