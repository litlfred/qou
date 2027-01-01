# Prerequisite pointers at the start of each section: proposal

Scope: the QOU monograph (`folio/quantum-observable-universe`) and the Speculations paper
(`folio/speculative-open-problems`). Read-only scoping on branch
`claude/citation-audit-1798537797`; nothing in the repository was edited.

Data: [`requisites.json`](requisites.json), produced by [`compute.py`](compute.py)
(`python3 -I compute.py`, about 4 s; flags `--min-edges`, `--max-pointers`,
`--include-forward`, `--baseline`, `--out`). Numbers below are from that run.

## 1. What is there now

**Structure.** A paper manifest lists chapters (`chapterRef({dir})`); each chapter manifest
`<dir>/<dir>.ts` lists `section({title, label, blocks: [...]})`, and each block is a flat
`<stem>.ts` + `<stem>.md` (+ `.lean`) in the chapter directory. QOU has 46 chapters and
**542 sections**; Speculations has 9 chapters and **26 sections**.

**Where the sentence would go.** 551 of 568 sections open with a `prose` or `introduction`
block (QOU 526/542, Speculations 25/26). In a chapter's first section the leading run is
`<chapter>-intro` (chapter introduction), then `<chapter>-chapter-thread`, then the section's own
`-intro`; the script picks the section's own intro (last `-intro` in the leading run, never the
chapter thread). The 17 sections with no opening prose block start with a proposition, remark,
definition, theorem or conjecture (listed in `requisites.json`, field `first_block_kind`); those
would need a one-sentence prose intro or be skipped.

**Existing conventions.**

- No "Prerequisites" or "This section uses Chapter N" convention exists in either paper. Two
  intros use "This section uses …" in a different sense (what it applies). The only grep hits for
  `Prerequisite` are two Lean files.
- Chapter references are written as titled links, never by number:
  `[*Braids and Knots*](#chap:path-integrals-braiding)`, `[the mass chapter](#chap:mass-endomorphism)`
  (124 `.md` files). Numbers would drift: the volume restructure of 2026-12-18 renumbered chapters.
- Cross-paper links use `#<paper-dir>:<label>`, e.g.
  `[Syracuse lift](#quantum-observable-universe:prop:q-syracuse-lift)` (149 Speculations files),
  with `\cite{leitner2026}` for the monograph. In the PDF the LaTeX renderer
  (`cat-harness-tools/pipeline/render-latex.ts`, `case "link"`) prints a cross-paper link as
  **plain text** with no target, so the link text itself must name the chapter and paper.
- `skills/local/qou-content-architecture.md` §Highlighting key results (owner 2026-12-03): key
  results are linked from the chapter introduction, checked by
  `scripts/chapter-intro-highlight-check.py`. The pointer sentence is the same kind of intro
  duty one level down; that checker is the natural place to add a check.
- **The Electrical Networks volume is not a paper.** `folio/lean-electrical-networks/` holds
  `chapter-01-kirchhoff.md` … `chapter-19-kahler-dirac.md` plus `structure.md` (module → chapter
  list, 104 modules placed, 17 assigned back to the paper) and is not in `folio/folio.ts`, so it
  has no labels and no `#lean-electrical-networks:…` route. Nothing in either paper links to it
  yet. A relative `.md` link would render in LaTeX as a broken `\href`; use the GitHub URL (under
  150 characters, the PR-body limit in AGENTS.md) until the volume is registered as a folio paper.
- The other theme packages (`MathlibExt`, `HeckeTemperleyLieb`, `BraidKnotOctonion`,
  `ToricConicOpt`, `TwistedFrobeniusHopf`, `CompactQuantumMetrics`, `QCalculus`) have **no
  expository volume yet**, so there is nothing to point to. The script still counts their edges
  (scope `theme-library-no-volume`): 259 sections have such edges, with
  HeckeTemperleyLieb 506, BraidKnotOctonion 474, MathlibExt 443, ToricConicOpt 187 edges. When
  those volumes exist, the same script gains targets once each volume has a `structure.md`.

## 2. How requisite chapters are computed

For every block of a section, each of these is an edge to a chapter other than the section's own,
counted once per (source block, target):

| type | from | resolves through |
|---|---|---|
| `uses` | the block's `uses[]` | labels and stems of both papers, `sec:`/`chap:` labels, `paper-dir:label` |
| `link` | `](#label)` / `](#paper-dir:label)` in the block's `.md` | the same index |
| `lean-ref` | the block's `lean.ref` declaration | a declaration index over the eight theme libraries (namespaces tracked), then the module, then `structure.md` |
| `lean-imp` | `import`s of the block's sibling `.lean`, and of the module holding its `lean.ref` (one hop) | import shims (`MathlibExt.Electrical.Kron` → `ElectricalNetworks.Kron`) are followed, then `structure.md` |

Two traps the script handles: no paper block names an `ElectricalNetworks.*` declaration
directly (the declarations keep the namespace `MathlibExt.Electrical`, and paper files import the
old shim paths), so a path-only match finds nothing; and a `lean.ref` must never resolve to a bare
library root (`QOU.lean` imports the whole library and made every section depend on everything).

Each target carries `edges`, `source_blocks`, `by_type`, `direction` (`earlier`/`later` for the
same paper, `cross` for the other paper) and `already_in_intro` (the section's intro already links
that chapter, or names the volume).

## 3. Proposed format and threshold

**One sentence, the first sentence of the section's own intro block, as its own paragraph:**

> This section uses [*Title A*](#chap:a) and [*Title B*](#chap:b), and Chapter N
> ([*Volume chapter title*](https://github.com/litlfred/qou/blob/main/folio/lean-electrical-networks/chapter-NN-….md))
> of the *Electrical Networks* volume.

- Same paper: titled link to the chapter label, as the papers already do.
- Other paper: titled link `#<paper-dir>:<chap label>` **plus** the paper's name in words
  ("of the monograph \cite{leitner2026}" / "of the companion Speculations paper"), because the PDF
  drops the target.
- Volume: "Chapter N (*title*) of the *Electrical Networks* volume" with the GitHub URL; the
  volume's chapter numbers are part of its file names and are stable.
- Order: same paper (earliest chapter first), then other paper, then the volume.

**Threshold** (script defaults, adjustable by flag):

- a target needs **at least 2 edges** (`--min-edges 2`);
- **at most 4** targets, highest edge count first (`--max-pointers 4`);
- same paper: **earlier chapters only** — a later chapter is a forward reference, not a
  prerequisite (`--include-forward` to change);
- front matter (Introduction, Authors' Note, Notation) gets no pointer;
- recommended addition: name the three foundational chapters (*Quantum Universes*, *Quantum
  Observable Universes*, *Dynamics of the Vacuum*) **once**, in the paper's reading-path
  introduction, and leave them out of section pointers (`--baseline …`). Without this, *Quantum
  Observable Universes* alone is a pointer target in 168 sections and the sentence says nothing.

**Counts under each rule** (QOU / Speculations, sections that would get a sentence):

| rule | QOU | Speculations | targets |
|---|---|---|---|
| ≥2 edges, ≤4, earlier only (default `requisites.json`) | 391 (386 outside front matter) | 21 (20) | 932 + 64 |
| same, forward refs included | 415 | 21 | 1052 + 64 |
| default + baseline excluded (**recommended**) | 314 (309) | 20 (19) | 690 + 50 |
| ≥3 edges | 337 | 18 | 662 + 44 |
| ≥3 edges + baseline excluded | 265 | 16 | 482 + 37 |

Under the default rule 163 of the 932 QOU targets (and 18 of 64 Speculations targets) are already
linked from the section intro, and in 48 + 3 sections every target already is. Those sections
could be left alone, or still get the sentence for uniformity; the sentence is cheap either way.
Electrical Networks pointers: 6 QOU sections (one in *Braids and Knots*, four in *Quantum Networks
and Entanglement*, one in *Bring's Surface*); 8 sections have any volume edge. One QOU section points to the
Speculations paper (`sec:observation-observer-colimit`); 19 Speculations sections point to QOU.

## 4. Five worked examples (default rule; exact text)

### 4.1 QOU, *Nuclear Interactions and Binding*, `sec:groebner-engine` — replaces a vague "preceding chapters"

Block `nuclear-interactions/particle-interactions-intro.md`. Targets: *Quantum Observable
Universes* 12 edges, *Braids and Knots* 9, *Knots, Particles, and Confinement* 6, *Mass Analysis* 4.

Before:

> The preceding chapters assign a braid to each nucleon and a mass functional to each braid. A
> theory of nuclear structure must then say …

After (default rule):

> This section uses [*Quantum Observable Universes*](#chap:qou), [*Braids and Knots*](#chap:path-integrals-braiding),
> [*Knots, Particles, and Confinement*](#chap:knots-particles-confinement) and [*Mass Analysis*](#chap:mass-theory).
>
> The preceding chapters assign a braid to each nucleon and a mass functional to each braid. A
> theory of nuclear structure must then say …

With the baseline rule *Quantum Observable Universes* drops, *Dynamics of the Vacuum* (3 edges)
is skipped as baseline, and the fourth place goes to *Lifting and Descent* (3 edges, tied with
*Particles*).

### 4.2 QOU, *Quantum Networks and Entanglement*, `sec:electrical-networks-kron` — the volume

Block `quantum-networks-and-entanglement/electrical-networks-kron-intro.md` (the section's own
intro, after the chapter intro and chapter thread). Targets: volume Chapter 7 (*Refinement
towers*) 11 edges from 5 blocks, Chapter 5 (*Kron reduction is a Schur complement*) 8,
*Quantum Observable Universes* 8, Chapter 3 (*Infinite networks*) 5. Volume chapters 18, 1 and 2
(4, 3, 3 edges) fall off at max 4. Almost every edge here is a sibling `.lean` importing an old
`MathlibExt.Electrical.*` shim, followed to its `ElectricalNetworks.*` module.

Before:

> A finite graph with symmetric conductances already supports a complete potential theory, with
> no analytic completion. Its central results here are [Kron reduction](#prop:kron-reduction) …

After:

> This section uses [*Quantum Observable Universes*](#chap:qou), and Chapters 3
> ([*Infinite networks*](https://github.com/litlfred/qou/blob/main/folio/lean-electrical-networks/chapter-03-infinite-networks.md)),
> 5 ([*Kron reduction is a Schur complement*](https://github.com/litlfred/qou/blob/main/folio/lean-electrical-networks/chapter-05-kron-reduction.md))
> and 7 ([*Refinement towers*](https://github.com/litlfred/qou/blob/main/folio/lean-electrical-networks/chapter-07-refinement-towers.md))
> of the *Electrical Networks* volume.
>
> A finite graph with symmetric conductances already supports a complete potential theory, …

With the baseline rule *Quantum Observable Universes* drops and Chapter 18 (*The cellular Dirac
operator*) takes the fourth place.

### 4.3 QOU, *Braids and Knots*, `sec:colour-tower-kenyon-coxeter`

Block `braids-and-knots/colour-tower-kenyon-coxeter-intro.md`. Targets: *Quantum Observable
Universes* 3; volume Chapter 8 (*Ladders and reactance*) 3, Chapter 5 (*Kron reduction is a
Schur complement*) 3. Forward targets (*Quantum Networks and Entanglement*, *The Mass
Endomorphism*, 3 each) are excluded as later chapters.

Before:

> The colour values $[k+1]$ of the strand tower obey a three-term recurrence, and a three-term
> recurrence is the input-resistance recursion of a ladder network …

After:

> This section uses [*Quantum Observable Universes*](#chap:qou), and Chapters 5
> ([*Kron reduction is a Schur complement*](https://github.com/litlfred/qou/blob/main/folio/lean-electrical-networks/chapter-05-kron-reduction.md))
> and 8 ([*Ladders and reactance*](https://github.com/litlfred/qou/blob/main/folio/lean-electrical-networks/chapter-08-ladders-and-reactance.md))
> of the *Electrical Networks* volume.
>
> The colour values $[k+1]$ of the strand tower obey a three-term recurrence, …

### 4.4 QOU, *Bring's Surface*, `sec:bring-harmonics-sunset-orbifolds`

Block `brings-surface/bring-harmonics-sunset-orbifolds-intro.md`. Targets: volume Chapter 11
(*The Ihara zeta function*) 9 edges from 4 blocks; [*$q$-Geometry*] 5; *Quantum Observable
Universes* 2. *Particles* (8) and the Standard Model appendix (4) are later chapters.

Before:

> The :refterm[Hecke algebra]{#hecke-algebra} reads Bring's surface algebraically. This section
> reads its spectrum geometrically: …

After:

> This section uses [*Quantum Observable Universes*](#chap:qou) and [*$q$-Geometry*](#chap:q-geometry),
> and Chapter 11 ([*The Ihara zeta function*](https://github.com/litlfred/qou/blob/main/folio/lean-electrical-networks/chapter-11-ihara-zeta.md))
> of the *Electrical Networks* volume.
>
> The :refterm[Hecke algebra]{#hecke-algebra} reads Bring's surface algebraically. …

### 4.5 Speculations, *Collatz Problem Framing*, `sec:collatz-framing` — cross-paper

Block `collatz-framing/collatz-section-intro.md`. Targets, all in the monograph: the surreals
appendix 10 edges (already linked in the intro), *Mechanics of the Aether* 3, *Quantum Observable
Universes* 2.

Before:

> **Rung 1a position and scope.** Stepping up from Rung 0's [finite-stage decidability and
> lacunary $q$-series dichotomy](#rem:lacunary-qseries-logical-bridge), Rung 1a asks …

After:

> This section uses, from the monograph \cite{leitner2026}, the chapters
> [*Quantum Observable Universes*](#quantum-observable-universe:chap:qou),
> [*Mechanics of the Aether*](#quantum-observable-universe:chap:mechanics-of-the-aether) and
> [*Non-Archimedean Extensions, Divided-Power Series, and Surreal Valuations*](#quantum-observable-universe:app:surreals).
>
> **Rung 1a position and scope.** Stepping up from Rung 0's …

(In the PDF the three links print as their titles; "from the monograph \cite{leitner2026}" is
what tells a PDF reader where they are. Order is the monograph's chapter order.)

## 5. Open points for the owner

1. Exclude the three foundational chapters from section pointers and name them once in each
   paper's introduction (recommended), or list them wherever they meet the threshold.
2. Earlier chapters only (recommended), or also forward chapters.
3. Threshold 2 (334 sentences with the baseline rule) or 3 (281).
4. The volume link: GitHub URL now, or register `lean-electrical-networks` in `folio/folio.ts`
   first so it can be linked as `#lean-electrical-networks:…` like a paper.
5. Writing about 330 sentences is a content change to every chapter; per
   `ask-owner-before-changing` it waits for an owner decision. The script makes it mechanical and
   checkable (re-run after each chapter, and extend `scripts/chapter-intro-highlight-check.py`).
