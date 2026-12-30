---
# qsb4
$schema: bean/1.0.0
title: 'QA drain: da-* adversarial-review fails triage (1192)'
status: in-progress
type: task
priority: normal
tags:
    - qa-drain
    - lean-proof-progress-table
    - reorg-2026-10-04
created_at: 2026-07-02T16:43:24Z
updated_at: 2026-12-30T03:54:00Z
parent: qou-5vkl
targets:
    - 'prop:confinement-phase-stratification'
    - 'prop:fiber-adjoint-involution'
    - 'conj:three-calibration-inputs'
    - 'rem:observation-braid'
    - 'rem:observation-intent-energy'
    - 'conj:n-v-tower-depth-ninety'
    - 'conj:q-plancherel-asymptotic-skeleton'
---

Worst: quantum-observable-universes 223, particle-interactions 223, mass-theory 154. Start with top blocks prop:lepton-meson-torus-knot-dictionary (15 fails), prop:confinement-phase-stratification (10), prop:fiber-adjoint-involution (7). Judgment-heavy: each needs re-review + fix or rebut per devils-advocate-watcher.

## 2026-12-15 round-2 reconcile (milestone drain, thread "Drain the stability backlog chores")

Category: content/exposition (owner-scoped). Verdict: open; content-wide reorg or QA drain under its own owner card. Checked against origin/main and the merged/closed state of every PR this bean names; no merged PR after this bean's last update settles it. Not re-measured beyond that. Ledger: /mnt/project-files/milestone-drain-2026-12-15/batch-stability-specz-gist-work/reconcile.tsv.

2026-12-23: claimed (thread "Drain the exposition backlog lane"). Re-measured on main: 96 current fails (latest entry per block and criterion) on 73 blocks, 3 of them on blocks that no longer exist; the 1,192 of July were mostly re-reviewed since. Every one of the 96 was read against older text, so each needs reading against the page as it is now.

2026-12-23 (later): triage done, issue #18475. All 93 current fails on existing blocks read against today's text: 74 pass, 2 warn, 17 still fail on 13 blocks. New verdicts are appended in PR #18477, which also cleans process notes and small errors on seven pages. Corrections for 8 of the 13 blocks are on branch `claude/review-math-corrections`, waiting for the owner's card. The other 5 need something else:

- `conj:three-calibration-inputs` (mass-theory): the statement asks for values in Z[q0^(1/2), q0^(-1/2)], but m_e/(q0(q0-1)) and m_e*8G, both used in the paper, are not of that form. Owner's choice of the value ring.
- `rem:observation-braid`, `rem:observation-intent-energy`: observer intent as a physical driver. A reading of the author's; owner's choice.
- `conj:n-v-tower-depth-ninety`: 90 is chosen by the residual; tracked by qou-aw45.
- `conj:q-plancherel-asymptotic-skeleton`: the Lean theorem is about a variance majorant 1/sqrt(n-3) that the page no longer states. Needs a Lean target that matches a clause of the page.

2026-12-23: the owner approved the corrections and the merges on a card. PR #18477 (cleanup), PR #18562 (eighteen corrected pages, stacked on it) and PR #18494 (q* values) are with the merge steward.

2026-12-24: PR #18477, PR #18562 and PR #18494 are merged. Left for this item: the five blocks listed above that need a decision or other work.

## 2026-12-30 01:49Z — Live Re-Measurement on `origin/main` @ `6e5cfaac6633` (`1,192 -> 96 -> 12` live `da-*` fails across `7` live blocks)

Scanned all `4,788` `test/attestations/block-qa/**/*.attestations.json` files and `283` legacy `folio/**/*.qa.json` files across all `14` `da-*` criteria (latest-timestamp verdict per `(block, criterion)`), plus `scripts/reaudit-proof-deterministic.py` dry-run:

- **Deterministic proof criteria:** `0` remaining `proof-no-decide-masking` fails and `0` remaining `proof-no-trivial-true` fails corpus-wide.
- **Total latest-wins `da-*` `fail` verdicts:** **`12` across `7` live blocks** (`+ 3` orphaned `da-non-sequitur` fails on `3` deleted/retired proof blocks = `15` files/verdicts total), down from `1,192` (July) and `96` (Dec 23):
  1. **5 known owner-decision / tracked QOU blocks from Dec-24 triage (`9` fails, all `2026-12-23` `[qsb4 triage]`):**
     - `folio/quantum-observable-universe/mass-theory/three-calibration-inputs-proof` (`1`: `da-non-sequitur` — value ring $\mathbb{Z}[q_0^{1/2}, q_0^{-1/2}]$ vs $m_e/(q_0(q_0-1))$ and $m_e\cdot 8G$; owner choice of value ring).
     - `folio/quantum-observable-universe/measurement-observation/observation-braid` (`2`: `da-false-claim`, `da-physical-implausibility` — observer interaction reading; owner choice).
     - `folio/quantum-observable-universe/measurement-observation/observation-intent-energy` (`2`: `da-false-claim`, `da-physical-implausibility` — intent raising $q$; owner choice).
     - `folio/quantum-observable-universe/observations/n-v-tower-depth-ninety` (`2`: `da-hidden-dof`, `da-empirical-fragility` — $90$ chosen by residual; tracked by `qou-aw45`).
     - `folio/quantum-observable-universe/observations/q-plancherel-asymptotic-skeleton` (`2`: `da-lean-narrative-divergence`, `da-referee-verdict` — Lean variance majorant $1/\sqrt{n-3}$ no longer stated on page).
  2. **1 stale July-7 false-compile-error QOU block (`2` fails — mechanical cleanup filed in `qou-au2d`):**
     - `folio/quantum-observable-universe/quantum-observable-universes/jones-markov-trace` (`2`: `da-reproducibility`, `da-referee-verdict` dated `2026-07-07T14:26:55Z` by `gemini-3.1-pro`, citing `jones-markov-trace.lean:38:13: error: unexpected token 'section'; expected 'lemma'` — the July statement-extractor parse artifact handled by `scripts/reaudit-da-compile-claims.py`; `jones-markov-trace.ts` now points at 0-sorry `qou:QOU.SchurWeyl.JonesMarkovCommRing.jones_markov_trace_commRing`).
  3. **1 Speculations block (`1` fail from `2026-11-15`, issue `#8030`):**
     - `folio/speculative-open-problems/q-geometric-langlands/q-hecke-eigenvalue-proof` (`1`: `da-non-sequitur` by `agent:sidecar-review-2026-11-15` — braided vs symmetric Tannaka reconstruction of $\check{G}_q$ at generic $q$).
  4. **3 orphaned `.attestations.json` files for deleted/retired proof blocks (`3` `da-non-sequitur` fails — `fsh-guts` retirement filed in `qou-au2d`):**
     - `folio/quantum-observable-universe/mass-theory/unified-iterative-correction-proof`
     - `folio/quantum-observable-universe/mass-theory/wedderburn-bratteli-recursion-proof`
     - `folio/quantum-observable-universe/nuclear-interactions/q-beta-spectral-bridge-proof`

## 2026-12-30 Wave-7 Deep Root-Cause Classification on `origin/main` @ `0eccf6c1084` (`12` Live `da-*` Fails = `5` Already Fixed `[A]` + `7` Genuine Live / Owner-Gated `[B]`)

Read the live `.md`, `.ts`, co-located/central `.lean`, `git log`, and `.attestations.json` entries for every one of the `7` live blocks (`12` `da-*` fails, plus the `3` orphaned deleted-block `.attestations.json` files) on `origin/main` @ `0eccf6c1084`:

| # | Block & Label | Live `da-*` Fail Criteria (`12`) | Classification | Exact Root Cause, Commit/File:Line Evidence, & Tracking Bean |
|---|---|---|---|---|
| 1–2 | `quantum-observable-universes/jones-markov-trace` (`thm:jones-markov-trace`) | `da-reproducibility`, `da-referee-verdict` (`2026-07-07`) | **(A) Already fixed on `main`** | Stale `fh.md=bdde0d6a9d83` vs live `85b1e5994b10`. July-7 extractor parse artifact (`unexpected token 'section'`); fixed by `bb56b33a231` -> 0-sorry `[CommRing R]` `jones_markov_trace_commRing` in `BraidKnotOctonion/JonesMarkovCommRing.lean`. Re-attest post-`#21664` via **`qou-au2d`**. |
| 3–4 | `observations/q-plancherel-asymptotic-skeleton` (`conj:q-plancherel-asymptotic-skeleton`) | `da-lean-narrative-divergence`, `da-referee-verdict` (`2026-12-23`) | **(A) Already fixed on `main`** | Stale `fh.md=02f26d1998c5` vs live `952a0b8e535d`. Fixed `2026-12-26` in `c23c2712b7c` & `c4a8428cb02`: `1/sqrt(n-3)` Lean files retired to `fsh-guts`, `lean.ref` removed, proved clauses split to `prop:q-plancherel-identities` + `thm:q-plancherel-row-law`, open Clause 3 wired to `tracking: ["qou-qpl2"]`. Re-attest post-`#21664` via **`qou-au2d`**. |
| 5 | `speculative-open-problems/q-geometric-langlands/q-hecke-eigenvalue-proof` (`prf:q-hecke-eigenvalue`) | `da-non-sequitur` (`2026-11-15`) | **(A) Already fixed on `main`** | Stale `fh.md=a38fd7674279` vs live `b102cffa736a`. Fixed `2026-12-28` in `7326b4092d5`: dropped false local-system rigidity/Tannaka step, added Remark on $g \ge 1$ non-rigidity, proved 0-sorry `[CommRing R]` `CategoryTheory.Eigenobject.eigenvalue_unique` in `MathlibContrib/Algebra/CategoryTheory/EigenobjectSkyscraper.lean:77-99`. Re-attest post-`#21664` via **`qou-au2d`**. |
| 6 | `mass-theory/three-calibration-inputs-proof` (`prf:three-calibration-inputs-sketch` of `conj:three-calibration-inputs`) | `da-non-sequitur` (`2026-12-23`) | **(B) Live prose + Lean value-ring defect** | `three-calibration-inputs.md:119-121` and `MathlibContrib/LowDimTopology/ThreeCalibrationInputs.lean:48-68` (`halfLaurentEval`) claim $\hat{\mathcal{O}}(q_0) \in \mathbb{Z}[q_0^{\pm 1/2}]$, whereas `.md:137-139` uses $m_e/(q_0(q_0-1)) \in m_e \cdot \mathbb{Q}(q_0)$ and downstream sectors use period constants ($8G, \mathrm{Vol}(4_1), \pi$). Owner value-ring decision, tracked in **`qou-ro86`**. |
| 7–8 | `measurement-observation/observation-braid` (`rem:observation-braid`) | `da-false-claim`, `da-physical-implausibility` (`2026-12-23`) | **(B) Live owner-gated interpretive prose** | `observation-braid.md:5` (*"three Planck steps of intentional interaction with the state bundle"*). Owner interpretive prose call (coordinated with `#21350` & `#21682` behind `#21664`), tracked in **`qou-tzxt`**. |
| 9–10 | `measurement-observation/observation-intent-energy` (`rem:observation-intent-energy`) | `da-false-claim`, `da-physical-implausibility` (`2026-12-23`) | **(B) Live owner-gated interpretive prose** | `observation-intent-energy.md:3-7` (`fh` matches live `.md`/`.ts`; *"An observation is done with intent. Physically, intent increases the quantum energy..."*). Coordinated with `#21350` & `#21682` behind `#21664`, tracked in **`qou-tzxt`**. |
| 11–12 | `observations/n-v-tower-depth-ninety` (`conj:n-v-tower-depth-ninety`) | `da-hidden-dof`, `da-empirical-fragility` (`2026-12-23`) | **(B) Live empirical-residual selection + unconstrained carrier** | `n-v-tower-depth-ninety.md:20` (*"The integer $L = 90$ closure minimizes the residual"*) and `n-v-tower-depth-ninety.lean:16-38` (`BraneTower.depth : C -> C -> Nat` unconstrained field). Owner-gated conjecture settlement/retirement, tracked in **`qou-aw45`**. |

*(Plus the `3` orphaned `.attestations.json` stores for deleted proof blocks `unified-iterative-correction-proof`, `wedderburn-bratteli-recursion-proof`, and `q-beta-spectral-bridge-proof` — tracked for `fsh-guts` retirement in **`qou-au2d`**; `100%` of the `12 + 3` `da-*` fail verdicts now have surgical disposition beans.)*
