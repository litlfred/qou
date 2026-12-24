---
name: one-voice-style-guide
description: Author voice profile and narrative style guide. Reference when authoring or editing prose. Pairs with `one-voice-audit` (mechanical sweep for status leaks, emoji, and Unicode crashes).
roles: [reader, collaborator]
triggers:
  - "one voice style"
  - "voice profile"
  - "author voice"
  - "narrative style"
  - "before committing narrative"
input: https://litlfred.github.io/bootstrap/v0/schemas/skills/shared/message.schema.json
output: https://litlfred.github.io/bootstrap/v0/schemas/skills/shared/message.schema.json
---

# One-Voice Style Guide — Author Voice Profile

> **See also:** `one-voice-audit` is the mechanical sweep (greps for
> ✅/TODO/first-person work tone). This file is the *style profile*
> agents follow when *writing* prose; the audit is what runs *after*.

Reference this skill when authoring or editing narrative content
(.md files).
It ensures the paper speaks with a single, consistent voice across
all chapters, sections, and the running SU(2) example.

## Author Voice Profile

Frederick Carl Leitner writes with **crystalline precision in the
service of clarity**. The voice is:

- **Authoritative and precise**: No hedging, no editorializing, no
  personal asides. Every sentence carries mathematical weight.
- **Collaborative**: "We" for joint reasoning with the reader, never
  "I". The reader discovers alongside the author.
- **Object-focused**: Prioritizes what structures *do* over what they
  *are*. The paper's thesis — "we ask what its mechanics do" — is
  embedded in the prose itself.
- **Economical**: No filler, no rhetoric. If a result is striking,
  the mathematics shows it; the prose does not comment on it.

### Sentence patterns

- **"Not assumed; derived"**: "The symmetry group is not assumed; it
  emerges via Tannaka–Krein reconstruction." Distinguishes derivation
  from stipulation.
- **"Forced by"**: Structures are "forced by the Frobenius–Hopf
  structure, not by assumption."
- **"Equivalent viewpoints"**: "not competing descriptions but
  equivalent viewpoints, exchanged by..."
- **"Precisely" language**: "makes the observation from paragraph two
  precise" — exactness is paramount.
- **Never begins a sentence with a math symbol**: always "The operator
  $X$", not "$X$ is..."

### Pacing

Layered introduction, repeated at every scale (paragraph, section,
chapter):

1. Accessible observation or motivation
2. Precise mathematical statement
3. Formal definition or theorem
4. Consequence or example (SU(2) running example)

## The Milnor exposition standard (STRICT)

The author voice above **is** the Milnor voice: the gold standard for
clarity in this paper is John Milnor's expository writing (*Morse
Theory*; *Characteristic Classes*; *Topology from the Differentiable
Viewpoint*; *Lectures on the h-Cobordism Theorem*). Every narrative
block should read as Milnor would write it. Concretely, eight
hallmarks — each a positive authoring target, and each a scored
dimension of the `expo-milnor-clarity` QA param (below):

1. **Economy.** No wasted words. Short declarative sentences; every
   sentence load-bearing. (Mirrors *Economical* above.)
2. **Concrete before abstract.** A guiding example, picture, or special
   case appears before or alongside the general statement — never
   abstraction dumped without an anchor. (Mirrors *Pacing* step 1/4.)
3. **The "Why" precedes the "What".** The reader is told the *purpose*
   before the machinery; motivation is stated up front, not back-filled.
4. **Uncluttered notation.** Notation is lightweight — the reader
   wrestles only with concepts, never with symbols. Each symbol is
   introduced at first use; no glyph is hoarded ahead of need or reused
   for two meanings. (Reinforces the notation register, §7aa of AGENTS.)
5. **Linear argument.** Each step visibly follows the previous; no
   forward references to un-introduced ideas, no "as we will see"
   leaning on later material.
6. **Prose carries the argument.** Sentences explain; formulas
   punctuate. A displayed equation never *replaces* the explanation of
   why it holds.
7. **Surgical cleanliness / right-tool framing.** Strip every
   unnecessary technicality. When a heavy result is invoked (a big
   theorem, a hard lemma — Sard, Tannaka–Krein, Wedderburn), frame it so
   its *necessity is obvious*: the reader sees *why it is the exact tool*
   for the problem at hand, not a fact dropped in unmotivated. No
   "for completeness" technicality pileups.
8. **Respect for the reader's time and intelligence.** Trust the
   reader — no belaboring the trivial, no condescension, no ceremony;
   and equally no *disrespectful gaps* (nothing load-bearing hand-waved
   as "clearly"). Over-explaining the obvious and hand-waving the hard
   part are the same defect: both waste the reader's attention.

### Three exemplars: Milnor, Hatcher, Vakil (owner, 2026-12-19)

The exposition audit reads every block against three authors, not one.
Owner, verbatim: *"milnor audit = milnor + hatcher + the third person"*,
the third being Vakil, the other exemplar already held for overviews
([`section-overview`](section-overview.md) §Exemplars; excerpts in
[`docs/exposition-exemplars/`](../../docs/exposition-exemplars/)).

| Exemplar | What a block takes from it | Hallmarks it sharpens |
|---|---|---|
| **Milnor** (*Morse Theory*, *Characteristic Classes*) | Economy: short declarative sentences, no wasted words, heavy tools framed as the exact tool. | H1, H4, H6, H7 |
| **Hatcher** (*Algebraic Topology*, Ch. 1 opening) | The problem first, in one sentence, then one guiding image or example before the formal definition ("let us look at a few preliminary examples before giving the formal definitions"). | H2, H3 |
| **Vakil** (*The Rising Sea*, §1.1) | Motivation that names the bottleneck the new object removes, built from things the reader already knows; a forward reference states a logical dependency, never a table of contents. | H3, H5, H8 |

A block passes the audit when it reads as economical as Milnor, opens on
its problem and a concrete anchor as Hatcher does, and motivates each new
object by the obstacle it clears as Vakil does. Short attributed quotes
only; the books stay in qou-private (light-ingest rule, 2026-12-04).

These are enforced two ways: (a) as **author guidance** here in the
one-voice profile — write to them from the first draft; and (b) as an
explicit **agentic-QA sidecar param**, `expo-milnor-clarity`, an
agent rater that scores each block 0–2 on H1–H8 and records the
score + weakest dimensions in the block's `.qa.json`. Per owner ruling
(2026-07-04) the rater is a **strict gate**: `pass` only on a perfect
16/16 (every hallmark a 2), `warn` for 12–15, `fail` for ≤ 11. The
Milnor standard is *perfection* — a single non-perfect dimension drops
the block out of `pass`. Full spec (rubric, prompt, scoring, fixtures):
[`docs/requirements/2026-07-04-folio-assistant-proof-narrative-checkers.md` §5A](../../../docs/requirements/2026-07-04-folio-assistant-proof-narrative-checkers.md).

## The primary reader (owner ruling, 2026-09-15 — STRICT)

The Milnor standard above says *how* to write. This section fixes *for
whom*, because every hallmark ("concrete before abstract", "respect for
the reader's time") is a statement about a particular reader, and the
paper has been written for several at once. The owner's ruling, recorded
here in the terms it was given:

> Definitions as general as possible, but let the examples make it more
> concrete for the primary audience: mathematics graduate students in
> their second year, after they have taken their core courses. They do
> not know derived or monoidal category theory or sheaves, but have had
> complex-manifold and group-theory level exposure. This is not a
> category-theory or algebraic-geometry course: they are expected to look
> up proofs and detail, but should be gently informed of the relevant
> consequences, in Milnor style. The examples should be ones they are
> familiar with from their core courses. They have had only undergraduate
> physics courses.

What this fixes, hallmark by hallmark:

- **Definitions stay general.** A definition is stated at the generality
  the mathematics needs — a monoidal category, a dg-category, a Frobenius
  object — and is *not* dumbed down to the example. Generality is what
  makes the definition reusable across chapters; the example is what
  makes it legible.
- **Examples are the reader's own.** The concrete instance that follows a
  definition is drawn from the second-year core: finite-dimensional
  vector spaces and their tensor products; representations of finite
  groups and of $\mathrm{SU}(2)$; a compact Riemann surface and its genus;
  a finite CW complex and its Euler characteristic; $\mathbb{C}[G]$; the
  de Rham complex of a smooth manifold; a matrix and its trace. Never an
  example the reader must first learn in order to be helped by it.
  (So: illustrate Hochschild homology on $\mathbb{C}[x]$ or on a matrix
  algebra before, or instead of, on a scheme; illustrate a distinguished
  triangle by a short exact sequence of chain complexes; illustrate the
  categorical trace by the ordinary trace of a matrix.)
- **Consequences are told; proofs are cited.** When a heavy theorem is
  invoked (Hochschild–Kostant–Rosenberg, Tannaka–Krein, Riemann–Roch,
  Orlov representability), the block says in one or two sentences *what it
  buys us here* and *which hypothesis it needs*, and cites where the proof
  lives. It does not reprove it and does not merely name it. A reader who
  has seen the result once in a seminar should recognise it and see why it
  is the exact tool (hallmark 7); a reader who has not should learn what
  to look up and what they will get for looking.
- **The reminder-remark is a legitimate block kind.** When a block leans
  on a notion the reader met in a core course but may not remember in the
  form needed — the Euler characteristic as an alternating sum, the
  Grothendieck group, the trace of an endomorphism of a dualisable object
  — a short `remark` restating that notion, in the paper's notation and
  at the paper's generality, is the right tool. It is not padding; it is
  hallmark 8 (no disrespectful gaps). Keep it to the form the argument
  needs, and let the example carry the rest.
- **Physics is explained, never presumed.** The reader has undergraduate
  physics only. A physical name attached to a model term (mass, gauge
  field, action) is introduced as a *name for a construction* (AGENTS.md,
  "the paper is a mathematical model by default"), and the physical
  reading is given in a follow-on remark, not assumed as background.
- **The running example is the load-bearing example.** The $\mathrm{SU}(2)$
  thread (§Running Example Consistency, below) is exactly the kind of
  example the ruling asks for — a compact group the reader has met, a
  two-dimensional representation with explicit matrices — and every new
  definition in the QU / QOU / lifting chapters owes it an instance.

What this does **not** license: lowering the generality of a definition
to match the example; omitting a hypothesis because the example happens
to satisfy it; or replacing a cited theorem's statement with a slogan. The
standard is Milnor's *Characteristic Classes*: the definitions are for
everyone, the examples are for the second-year reader, and the reader is
trusted to follow a citation.

## Paper-Level Voice Rules

| Rule | Standard | Violation example |
|------|----------|-------------------|
| **Person** | First-person plural ("we") | "the author shows", "one can see", "it is shown" |
| **Referent** | "this paper" | "this book", "this work", "the present article" |
| **Tense** | Present ("we define", "the theorem states") | Past ("we defined", "the theorem stated") |
| **Tone** | Direct, declarative, no editorializing | "surprisingly", "remarkably", "it is perhaps the most", "interestingly" |
| **Math voice** | Active ("we construct $X$") for new definitions; passive ("$X$ is called") for established terms | Mixing active/passive for the same concept |
| **Reader address** | Never address the reader directly | "you can verify", "the reader will note" |

### No audit or agent commentary in paper prose (STRICT, owner 2026-10-11)

The paper presents mathematics, and physics at the comparison points. It
does not narrate its own production. Specifically, prose never carries:

- the corpus's history — "earlier drafts asserted", "an earlier version of
  this definition opened", "this was corrected", "retracted";
- formalisation grading — "sorry-free", "axiom-free", "not formalised", "the
  Lean backing does not carry it", "absent from Mathlib";
- repository furniture — bean IDs, PR numbers, `computations/` or
  `docs/audits/` paths, backticked `.lean` paths;
- provenance stories — "measured on …", "re-measured", precision gates, stale
  witnesses;
- agent speech — "an agent found", "this session", "we tried X";
- defensive hedges about the text itself — "in the loosest terms that are
  still honest", "stating them as one conjunction is deliberate".

Name the formal statement if useful ("The formal statement is
`QOU.X.thm`."); do not grade it. Such material goes to the block's
`authorNotes` (AGENTS.md §4d) or to a `docs/audits/` document.

**Exception.** An open conjecture may carry one brief remark — a few
sentences in scholarly voice — on its current status and possible routes.

Check: `bun run folio/pipeline/paper-commentary-audit.ts <chapter-dir>`.

### Timeless present: never narrate superseded prototypes or older failures of this paper (STRICT, owner 2026-12-01)

Paper prose speaks in the **timeless present** about the live mathematical model and its live comparison with experiment (including live open discrepancies, which anti-fit honesty requires). It **never** narrates deprecated internal approximations, abandoned prototypes, or older failures of *this* paper:

- **Forbidden (internal self-history):** *"improving on an earlier one-dimensional chain that under-predicted heavy binding by $69\%$"*, *"replacing an earlier two-parameter ansatz"*, *"the older muon relation"*, *"unlike the former wrapper"*, *"compared with an earlier calculation in this paper"*. Revision history of this manuscript belongs strictly in `.ts` `authorNotes`, git commits, or `docs/audits/`.
- **Permitted and distinct (external literature):** Contrasting the model in a scholarly remark or historical paragraph with **external** theories or failures in the published literature, explicitly attributed via `\cite{...}` (for example, Thomson's 1867 vortex-atom programme and its abandonment `\cite{thomson1867vortexatoms,kragh2002vortexatom}`, or semi-empirical liquid-drop fits).

Enforced mechanically by `folio/pipeline/paper-commentary-audit.ts` (`commentary-corpus-history`) and `folio/pipeline/negative-voice-audience-audit.ts` (`voice-no-internal-discussion:agent-to-editor`).

### Opening & key-results approachability rule (STRICT, owner 2026-12-01)

Chapter openings (`lead: true`) and overview / key-results sections are the cold reader's entry point and must satisfy four additional constraints:

1. **Concrete geometric picture before machinery (`H2`, `H3`).** Open on the physical/mathematical question and the strand/knot/network picture in plain language — never on unanchored categorical slogans or tables of *particle words* and *states* before those concepts have been introduced.
2. **Zero `Status:` / `Class:` audit-log fragments.** Weave derivation status (*proved from the axioms*, *conditional on named premises*, *selected across a finite scan*, *still open*) naturally into complete English sentences.
3. **Zero undefined forward glyphs or internal slang.** Do not drop raw symbols (`\dim\tau(V) = 2`, `Q = 2/3`, `\tau_0(T_i) = 0`, `z_D`) or internal shorthand (`a selected cell`, `the derived mass tower`) ahead of their definitions.
4. **Unit-free human context alongside precision figures.** Pair parts-per-million / parts-per-billion figures with plain percentages or experimental standard-deviation context so a mathematician or general scientific reader can gauge every comparison immediately.

### Section and chapter overview rule (STRICT, owner 2026-12-18)

Every chapter and every section opens with a narrative overview block:
hook, central goal, local roadmap with logical dependencies (no empty
signposting), optional standing conventions; about 100 to 250 words for a
section. Every chapter also carries a `prose:<chapter>-chapter-thread`
block that walks its sections. The overview must match what the section
actually proves. Full rule and review procedure:
[`section-overview`](section-overview.md).

## Title Conventions (chapter / section / subsection)

Titles are the table-of-contents face of the paper's story. Three
rules, enforced by `content/pipeline/qa-section-title-audit.ts` (machine
pass) plus an agent coherence pass:

1. **Short and concise.** A title is a noun phrase naming the section's
   *one* governing idea — not a sentence, and not a comma-list of every
   concept in the section. Three-plus comma-joined concepts
   ("A, B, C, and D") and over-long titles are flagged.

2. **Ownership hierarchy.** The **paper** is responsible for its
   **chapter** titles, each **chapter** for its **section** titles,
   each **section** for its **subsection** titles. A title is judged
   coherent *read against its responsible parent*: it must make sense
   in that container without outside context, and distinguish itself
   from its sibling sections.

3. **Title from the story, not the label.** Read the section's content
   blocks (the intro block states the arc) and title it by what the
   section *does* in the chapter — never by mechanically de-slugging
   its `label`. Bad (label-derived): "Confinement operator selection :
   vs". Good (story-derived): "Which confinement constraints survive".

**Never ship an auto-split artifact title** — a trailing ` : <tag>`
(` : vs`, ` : generation`, ` : characterisation`, ` : comparison`)
left by the chapter-restructure migration is meaningless out of context
and is a hard defect. Run
`bun run cat-harness-tools/pipeline/qa-section-title-audit.ts` before committing
chapter-manifest changes. (Note: the bilingual Franco-Russian terminal section
headings below — `Задачи: <description>`, `Notes et remarques: <description>`,
and `Compléments sur <sujet>: Complements on <Topic>` — attach the colon directly
to the Cyrillic/French prefix with a capitalised multi-word subtitle after `: `,
so they never match the ` : <lowercase-tag>` auto-split defect.)

## Franco-Russian Pure-Mathematics Chapter Architecture (`Spine → Задачи → Notes et remarques / Compléments`, STRICT, owner 2026-12-08)

Pure-mathematics chapters and pure-mathematics chapter slices follow a three-part
chapter silhouette uniting the Bourbaki / Grothendieck–Dieudonné (*EGA* / *SGA*)
deductive spine and end-of-chapter *Compléments* with the Russian *задачник*
(*Задачи*) tradition of concrete worked instantiations:

```
1. Deductive Spine      (body sections: def / lem / prop / thm / prf / cor / conj)
2. Worked Problems      (sec:<chapter>-zadachi:      "Задачи: <locale translation>")
3. EGA/SGA Commentary   (sec:<chapter>-complements:  "Notes et remarques: ..." or "Compléments sur ...: ...")
```

**Owner, 2026-12-14 (every chapter, not only the pure-mathematics scope):**
the French and Russian sections are always the last sections of the chapter,
and each title is `<foreign tag>: <description of what this section covers>`.
A bare translation of the tag (`Worked Problems`, `Notes and Remarks`) is not a
description. `folio/pipeline/ega-sga-remarks-audit.ts` enforces both
(`terminal-section-order`, `generic-bilingual-subtitle`).

### 1. Exact Chapter & Section Scope (`FRANCO_RUSSIAN_MATH_SCOPE` — Physics Excluded)

- **In-scope full pure-mathematics chapters (`10`):**
  `quantum-universes` (Ch 1), `quantum-observable-universes` (Ch 2),
  `models-of-qous` (Ch 3), `lifting-and-descent` (Ch 4),
  `braids-and-knots` (Ch 5), `quantum-networks-and-entanglement` (Ch 6),
  `brings-surface` (Ch 7), `mass-endomorphism` (Ch 10),
  `climax-volume-mass` (Ch 11), and `appendix-surreals` (Annex D).
- **In-scope pure-mathematics section slices of bridge chapters (`3`):**
  - `knots-particles-confinement` (Ch 8): **only `§§8.1–8.6`**
    (`sec:interactions-are-pairwise`, `sec:nucleon-derivation`,
    `sec:hadron-algebra`, `sec:skein-particle-generation`,
    `sec:borromean-reidemeister`, `sec:confinement-level`). Particle,
    electroweak, and nuclear-shell sections `§§8.7–8.12` remain inline.
  - `mass-theory` (Ch 12): **only algebraic/analytic sections `§§12.1–12.47`**
    (all sections preceding `sec:mass-physical-face`). Both
    `sec:mass-physical-face` and `sec:mass-open-problems` remain untouched.
  - `information-theory` (Ch 21): **only pure-mathematics complexity, dynamics,
    bandwidth, and spectral sections** (`sec:info-time-computation`,
    `sec:golden-julia-dynamics`, `sec:skein-trace-bandwidth-rigidity`,
    `sec:q-heat-kernel-analysis`, `sec:incompleteness-horizon`). Physics,
    thermodynamics, and cosmology sections (`sec:info-emergent-gravity`,
    `sec:speed-of-light`, `sec:optical-fibre-1d-qou`,
    `sec:planck-scale-computation`, `sec:stat-mech`, `sec:phase-transitions`,
    `sec:horizons-aeons`, `sec:swampland-connections`,
    `sec:info-geometry-variants`) remain inline.
- **Strictly excluded (`0` `ex:*` or `rem:*` relocated — `"does not apply to phys"`):**
  All `9` physics, phenomenology, and chemistry chapters (`nuclear-interactions`,
  `gravity-spacetime`, `predicted-spectra`, `observations`,
  `molecular-construction`, `organic-chemistry`, `fluid-dynamics`,
  `stochastic-mechanics`, `measurement-observation`), `eightfold-way` (Ch 9),
  front matter (`introduction`, `authors-note`), and reference/code annexes
  (`appendix-knot-periodic-table`, `appendix-mass-binding-algorithms`,
  `appendix-standard-model`, `appendix-formalisation-notes`, `notation`,
  `appendix-classical-results`). In excluded chapters, inline `ex:*` and `rem:*`
  blocks beside empirical tables, residuals, and physical mechanisms remain in
  place.

### 2. Placement & Spine-Coupling Rules (`0` Forward References)

1. **Deductive Spine (`body sections`).** Body sections in in-scope pure-math
   chapters/slices carry `introduction` / `prose` openers, `definition`,
   `lemma`, `proposition`, `theorem`, `proof`, `corollary`, `conjecture`,
   `algorithm`, and `computation` blocks — plus **only spine-coupled `ex:*` and
   `rem:*` blocks** that at least one downstream mathematical spine block in the
   **same chapter** references (`uses[]`, `interprets`, `of`, or `(#ex:...)` /
   `(#rem:...)`). Keeping spine-coupled `ex:*`/`rem:*` ahead of their dependent
   theorems (or promoting Lean-backed mathematical remarks to `lemma` /
   `proposition`) guarantees **`0` intra-chapter forward references (`L4b`)**.
2. **Worked Instantiations (`sec:<chapter>-zadachi`).** Every sink `example`
   (`ex:*`) block in an in-scope pure-math chapter/slice (`0` same-chapter
   spine dependents) is placed in `sec:<chapter>-zadachi` immediately after the
   deductive spine (and before `Notes et remarques` / `Compléments`), ordered
   topologically and in chapter reading order:
   - Single section (`<= 35` blocks): **`Задачи: <description of what the problems cover>`**, e.g. *`Задачи: the structures of a quantum universe on SU(2)`*
   - Sub-split sections or subsections (`> 35` blocks, each `<= 35` blocks and
     always $\ge 2$ subsections if nested): **`Задачи: Worked Problems on <Topic>`**
   - **Script discipline (STRICT):** Always write authentic Russian Cyrillic
     **`Задачи:`** (UTF-8 `U+0417 U+0430 U+0434 U+0430 U+0447 U+0438`),
     **NEVER** Latin transliteration `"Zadachi:"`.
3. **EGA/SGA Commentary (`sec:<chapter>-complements`).** Every sink `remark`
   (`rem:*`) block in an in-scope pure-math chapter/slice (`0` same-chapter
   spine dependents, and not depended on by a `Задачи` block that appears after
   it) is placed at the end of the chapter after `Задачи`, ordered
   topologically so any remark $R_1$ referenced by remark $R_2$ precedes $R_2$:
   - Single terminal section (`<= 35` remarks):
     **`Notes et remarques: <description of what the remarks cover>`**
   - Sub-split topical sections or subsections (`> 35` remarks, each `<= 35`
     blocks):
     **`Compléments sur <sujet français accentué>: <locale translation>`**
     (authentic French accents and articles required — e.g.,
     *`Compléments sur la surface de Bring: Complements on Bring's Surface`*,
     *`Compléments sur l'algèbre d'Iwahori–Hecke: Complements on the Iwahori–Hecke Algebra`*;
     never unaccented `"Complements sur ..."`). Keep titles concise ($\le 1$
     comma) for `qa-section-title-audit.ts`.
4. **Explicit sentence-1 back-links (no bare deictics).** Every block placed in
   `Задачи` or `Notes et remarques` / `Compléments` must stand on its own miles
   from its parent theorem:
   - `rem:*` blocks must carry `interprets:` in `.ts` AND open paragraph 1 with
     an explicit markdown back-link (`In [Theorem 5.4](#thm:jones-markov-trace), …`).
   - `ex:*` blocks in `Задачи` must carry `uses:` in `.ts` AND open paragraph 1
     with an explicit markdown back-link (`For [Definition 1.2](#def:quantum-universe), …`).
   - Unanchored deictic openers (*"In the theorem above"*, *"The preceding
     definition"*, *"This proposition shows"*, bare *"Here …"*) without a
     sentence-1 `](#...)` link are flagged by `ega-sga-remarks-audit.ts`.

### 3. Multi-Locale Section-Header Convention (`en, ar, es, fr, ru, zh`)

Across all six locales configured in `index.config.json` (`defaultLocale: "en"`,
`supportedLocales: ["ar", "es", "fr", "ru", "zh"]`), translators in
`translations/<locale>/*.po` **preserve the Russian Cyrillic or accented French
prefix before `:` verbatim** and translate only the `<locale translation>`
subtitle after `: `:

| Canonical `en` Section Title | `ar` (العربية) | `es` (Español) | `fr` (Français) | `ru` (Русский) | `zh` (中文) |
| :--- | :--- | :--- | :--- | :--- | :--- |
| `Задачи: Worked Problems` | `Задачи: مسائل محلولة` | `Задачи: Problemas resueltos` | `Задачи: Problèmes résolus` | `Задачи: Проработанные задачи` | `Задачи: 演算习题` |
| `Задачи: Worked Problems on <Topic>` | `Задачи: مسائل محلولة حول <الموضوع>` | `Задачи: Problemas resueltos sobre <tema>` | `Задачи: Problèmes résolus sur <sujet>` | `Задачи: Проработанные задачи по теме <тема>` | `Задачи: 关于<主题>的演算习题` |
| `Notes et remarques: Notes and Remarks` | `Notes et remarques: ملاحظات وتعليقات` | `Notes et remarques: Notas y observaciones` | `Notes et remarques: Notes et commentaires` | `Notes et remarques: Примечания и замечания` | `Notes et remarques: 注记与评注` |
| `Compléments sur <sujet>: Complements on <Topic>` | `Compléments sur <sujet>: تكميلات حول <الموضوع>` | `Compléments sur <sujet>: Complementos sobre <tema>` | `Compléments sur <sujet>: Compléments et notes sur <sujet>` | `Compléments sur <sujet>: Дополнения: <тема>` | `Compléments sur <sujet>: 关于<主题>的补充与注记` |

**LaTeX (`pdflatex`) & HTML support:** `folio/quantum-observable-universe/latex/layout.tex`
and `scripts/build-paper-pdf.sh` load `[T2A,T1]{fontenc}` (keeping `T1` as
`\encodingdefault` while binding Cyrillic LICR commands via
`\DeclareTextSymbolDefault{...}{T2A}` onto `cm-super` Type 1 vector fonts, with
`texlive-lang-cyrillic` in `.github/workflows/paper-pdf.yml`), so raw UTF-8
`Задачи` and accented French `Compléments` render natively in section headers,
running heads, `\tableofcontents`, and Unicode PDF bookmarks.

**Mechanical check:** `bun run folio/pipeline/ega-sga-remarks-audit.ts` (see
`one-voice-audit.md`).

## Chapter Context Snippets

Use these when writing or reviewing content for a specific chapter.
Each snippet captures the chapter's intent, its place in the paper's
arc, and the voice it requires.

### Ch 0 — Introduction

**Paper context**: The introduction frames the entire paper. It begins
with everyday observations (color, rotation, time, volume, free will,
computation) and shows that these determine a specific algebraic
structure. It previews each chapter without proving anything.

**Intent**: Convince the reader — who may know complex numbers and
calculus but not category theory — that the axioms are natural and
their consequences are concrete. Plant the seed: constants need not
be constant.

**Voice**: Accessible, first-person plural, no jargon without
immediate explanation. Short, vivid sentences for observations;
longer, precise sentences for mathematical content. No editorializing
— let the scope of the consequences speak for itself.

**Map to content**: Observations (¶1-2) → "lack of assumption" about
constants (¶3) → categorical language (¶4) → QOU definition (¶5) →
consequences preview (¶6-8) → chapter-by-chapter guide (¶9+).

---

### Ch 1 — Quantum Universes

**Paper context**: Lays the algebraic foundation. Everything in the
paper rests on the triple $(\mathbf{C}, A, \tau)$ defined here.

**Intent**: Introduce the quantum universe axioms (rigid monoidal
category, Frobenius–Hopf object, fibre functor) and derive their
first consequences (Frobenius relation, dagger involution,
Tannaka–Krein). Each definition is immediately grounded by the
SU(2) running example ($A = \mathcal{O}(\mathrm{SU}(2))$,
$V = \mathbb{C}^2$).

**Voice**: Definition–theorem–example rhythm. Formal mathematical
prose. Definitions are boxed; examples follow immediately. The SU(2)
example uses explicit matrix entries ($\alpha, \beta, \bar\alpha,
\bar\beta$) so a reader with linear algebra can follow.

**What a writer should know**: Every new definition needs a
corresponding `ex:*-su2` example block. The reader should be able
to verify each claim by working in $\mathbb{C}^{2 \times 2}$.

---

### Ch 2 — Quantum Observable Universes

**Paper context**: Promotes QU to QOU by adding three axioms
(observability, measurability, volume). This is where SU(2) emerges,
the Dirac operator decomposes, and the substrate parameter $q$
appears.

**Intent**: Show that the three additional axioms — which encode
that the universe is shared, measurable, and has volume — force
the gauge group to be SU(2), produce the categorical action
(gravity + gauge + matter), and introduce the deformation parameter
$q$ that parametrises the departure from the classical limit.

**Voice**: Same definition–theorem–example rhythm as Ch 1, but
building on Ch 1 vocabulary. Can assume the reader knows "rigid
monoidal category" and "Frobenius pairing" without re-explanation.
The SU(2) example continues: emergence of SU(2) as
$\mathrm{Aut}^{\otimes}(\tau)$, the maximal torus, weight
decomposition, spin labels.

**What a writer should know**: This chapter is the most technically
dense. Proofs may be deferred to the Elaboration section (§14) but
the main line must remain accessible. The categorical action formula
is the culmination — it must be motivated before it is displayed.

---

### Ch 3 — Lifting and Descent

**Paper context**: Addresses the global extension problem. Local
categorical data (on $A$) must be lifted to the jet object $J^1(A)$
and iterated into the brane tower. The Yekutieli lifting condition
makes this precise; the Descartes condition $\chi(A) = -6$ emerges
as the unique obstruction-consistent value.

**Intent**: Build the brane tower $\{A_n\}$, show that lifting
fails precisely when the obstruction class $\kappa(x)$ is nonzero,
derive the mass identity, and arrive at $\chi(A) = -6$ as a
forced conclusion.

**Voice**: Technical, proof-heavy, but still first-person for
narrative glue ("We now iterate the prolongation..."). Obstruction
theory language (gerbes, cocycles, descent data). The SU(2) example
continues at each brane-tower level.

**What a writer should know**: The key results are
`thm:qu-to-qou` (main theorem), `def:mass-identity`, and
`def:descartes-condition`. Every block should trace its logical
dependence back to these. The Yekutieli lifting condition is the
engine; cite [yekutieli2010] for the gerbe-theoretic foundation.

---

### Ch 4 — Braids and Knots

**Paper context**: Replaces continuum path integrals with discrete
braid-group computations. Particles are knots; interactions are
Skein relations; mass is hyperbolic volume divided by $\hbar_q^2$.

**Intent**: Develop a purely mathematical model, built entirely from
the categorical data, for objects we call photons, electrons, atoms.
These are associated to knots which, by self-duality, encode not only
what the objects *are* but how they interact. Describe explicitly the
transfer matrices that govern all particle interactions through
computational cost. Derive interaction completeness: exactly 7
transfer matrices on $\Sigma_4$. Show that physical constants (mass,
crossing energy, binding energy) are parametrised solely by $q$.
Electronic shells arise as torus knots in Gröbner bases.

**Voice**: Computational and concrete. Explicit matrices, crossing
diagrams, worked calculations. "We compute the R-matrix...",
"The transfer matrix acts as...". The SU(2) example gives way to
explicit knot calculations (trefoil, figure-eight, Borromean links).

**What a writer should know**: The reader should be able to follow
every knot calculation with pencil and paper. Use the Hecke algebra
generator $\sigma_i$ (never $T$); the same symbol $\sigma_i$ serves
both as braid generator in $B_n$ and its image in $H_n(q)$. Jones
polynomial is $J_K(q)$ (never $V_K(t)$). Hadrons are
$\mathfrak{H}$ (fraktur). The topological mass formula
$\mathfrak{m}(K) = \mathrm{Vol}(K)/\hbar_q^2$ is the chapter's
central equation.

---

### Ch 5 — Models of QOUs

**Paper context**: Concrete realisations. Part A covers general
models (archimedean, $p$-adic, finite-field, Witt-vector, Jones
polynomials, fluid dynamics). Part B is the Descartes universe:
Bring's surface $\Sigma_4$ as the specific QOU with $\chi(A) = -6$.

**Intent (Part A)**: Show that the QOU axioms admit realisations over
different ground fields. The archimedean model (over $\mathbb{C}$)
connects to Calabi–Yau, ALE spaces, instantons. Non-archimedean
models ($p$-adic, finite-field) demonstrate universality.

**Intent (Part B — Descartes)**: Study Bring's surface — the
universal genus-4 curve with automorphism group $S_5$ — as a
concrete model for QOU. Develop coordinate systems for the red,
green, and blue color tubes (the exceptional divisors where all
particle interactions occur). Identify specific torus knots with
specific particles. Derive the Descartes theorem: Bring's surface is
the terminal object in the category of QOUs with $\chi(A) = -6$.

**Voice (Part A)**: Expository, showing how the abstract framework
specialises to familiar geometric objects.

**Voice (Part B)**: The most "hands-on" chapter. Coordinate-heavy,
with explicit equations for Bring's surface ($\sum x_j = \sum x_j^2
= \sum x_j^3 = 0$), color tube coordinates, color elliptic curves,
and particle assignments. The reader should feel they are working
inside the surface.

**What a writer should know**: "Color tubes" are the geometric
objects (twisted, fractal, knotted); "color tube coordinates" are
the coordinate system. Particles are fraktur ($\mathfrak{u}$,
$\mathfrak{d}$, $\mathfrak{e}$). The Descartes theorem is a
categorical statement about terminal objects — prove it categorically,
then interpret geometrically.

---

### Ch 6 — Physical Observations

**Paper context**: Reaps the rewards of the mathematical machinery.
Confronts theory with experiment using CODATA/PDG data.

**Intent**: Estimate $q$ from the muon-to-electron mass ratio. From
this single parameter, compute estimated masses for all hadrons
(agreeing with observed values to good precision), hadron half-lives
via transfer matrices (aligning with observation), and hydrocarbon
energetics. Also: double-slit predictions, nuclear stability, CMB
signatures, and proposed experiments.

**Voice**: Data-driven. Comparison tables, error bounds, plots. "We
estimate", "the predicted value is $X \approx Y$", "which agrees
with the CODATA value to $n$ significant figures". No claims of
precision beyond what the numbers show. Use $\approx$ for all
derived/observed values (never $=$ without an error term).

**What a writer should know**: This is where the paper is most
vulnerable to overclaiming. Every numerical statement must use
$\approx$. The consistency window $q \in [1.109, 1.112]$ is
overdetermined by three independent measurements — state this fact
without commentary on how "remarkable" it is. Numerical $q$ values
are permitted only in this chapter and Ch 0.

---

### Ch 7 — Information-Theoretic Perspectives

**Paper context**: Addresses Wigner's "unreasonable effectiveness"
question. The QOU mechanics are Turing complete; computation is
intrinsic to the algebraic substrate.

**Intent**: Show that the same categorical structure that produces
particles and forces also supports computation (Gröbner basis
confluence), generates an arrow of time (Reeb flow), produces
fractal dynamics (Julia sets at the boundary), and derives
$E = mc^2$ from the information speed of light $c_q = 1/(q-1)$.

**Voice**: Speculative but grounded. "The framework suggests",
not "we prove", for claims that extend beyond the established
formalism. Mark conjectures clearly. The Hausdorff dimension
formula $d_H(q) = (2q-1)^2/q^3$ and the mass-energy equivalence
$E_{\mathfrak{H}} = \mathfrak{m}_{\mathfrak{H}} \cdot c_q^2$ are
derived results; state them as theorems. The Big Bang as an
information-theoretic event and Planck-scale computation are more
speculative — frame accordingly.

**What a writer should know**: This chapter connects to computer
science and information theory. Assume the reader knows basic
computability (Turing machines) but not the categorical encoding.
The Skein Turing machine construction is the key technical result.

---

### Glossary (Ch 8) and Appendices

**Voice**: Reference material. Terse, definitional. Each glossary
entry maps a paper term to a Mathlib declaration. The knot-periodic
table is a data table, not prose. The index of definitions is
machine-generated.

## Running Example Consistency

The SU(2) running example (starting from `ex:rigid-monoidal-vect`
and `ex:quantum-universe-su2`) must maintain consistent notation
and voice across all chapters:

| Element | Notation | First introduced |
|---------|----------|-----------------|
| Category | $\mathrm{Rep}(\mathrm{SU}(2))$ | Ch 1 |
| Frobenius-Hopf object | $A = \mathcal{O}(\mathrm{SU}(2))$ | Ch 1 |
| Fundamental rep | $V = V_{1/2} \cong \mathbb{C}^2$ | Ch 1 |
| Basis | $\{e_1, e_2\}$ for $V$ | Ch 1 |
| Matrix generators | $\alpha, \beta, \bar{\alpha}, \bar{\beta}$ | Ch 1 |
| Fibre functor | $\tau$ (forgetful functor) | Ch 1 |

When extending the example in later chapters, always reference back:
"Continuing the SU(2) example from §1..." or use the `interprets`
field pointing to the earlier example block.

## Terminology Consistency

| Term | Correct | Incorrect |
|------|---------|-----------|
| Geometric tubes on Bring's surface | color tubes | color tubes, chiral tubes |
| Coordinate system for r,g,b | color tube coordinates | color tube coordinates |
| Physical chirality (experiments) | chiral | color |
| Hadron variable | $\mathfrak{H}$ | $H$ (plain italic) |
| Hadron mass | $\mathfrak{m}_{\mathfrak{H}}$ | $\mathfrak{m}_H$, $m_H$ |
| Category | $\mathbf{C}$ (bold) | $\mathcal{C}$ (calligraphic) |
| Fibre functor | $\tau$ | $\omega$, $U$ |
| Energy | $\mathbf{E}$ (bold) | $\mathfrak{E}$ (fraktur) |
| Mass | $\mathfrak{m}$ (fraktur) | $m$ (plain) |
| Substrate parameter | $q$ (symbolic) | $q = 1.1097$ (numerical, except Ch 6) |

## Editorializing Blacklist

The following phrases and patterns must never appear in the paper:

- "surprisingly", "remarkably", "interestingly", "notably"
- "perhaps the most surprising/important/significant"
- "it is worth noting that"
- "the reader will appreciate"
- "it turns out that" (just state the result)
- "one might expect" (state what happens, not what was expected)
- "a beautiful result" / "an elegant proof"
- Any commentary on the importance or surprise value of results

Results speak for themselves.

## Pre-Commit Checklist

Before committing any .md content, verify:

1. [ ] **Person**: All narrative uses "we" (first-person plural)
2. [ ] **Referent**: "this paper" (never "this book/work/article")
3. [ ] **Tense**: Present tense for definitions and theorems
4. [ ] **Tone**: No editorializing phrases (check blacklist above)
5. [ ] **Notation**: All symbols match the notation register (§7aa)
6. [ ] **Color/color**: Geometric tubes = "color"; coordinates = "color"
7. [ ] **Hadron fraktur**: $\mathfrak{H}$ for hadrons, not $H$
8. [ ] **Example thread**: SU(2) examples use consistent notation
9. [ ] **Cross-chapter**: Terms introduced in earlier chapters are
       referenced, not re-defined
10. [ ] **Chapter voice**: Content matches the chapter context snippet
11. [ ] **No audit / agent commentary**: no corpus history, formalisation
        grading, bean/PR/path references, provenance stories or agent speech
        in prose (open conjectures: one brief status remark allowed).
        `paper-commentary-audit.ts` exits 0 on the chapter.
12. [ ] **Render-QA (math-bearing `.md`)**: Ran `local/markdown-render-check`
        — delimiter balance, no `\operatorname`, no `+`/`-`/`*` line-starts in
        `$$`, align-family fenced as ` ```tex `, **and** the expository pass
        (every symbol glossed before use; no notation collisions). MANDATORY
        before commit per AGENTS.md §"Render-QA gate for math-bearing `.md`";
        if the pipeline render can't run, state the change was not
        machine-validated.

## Procedure

1. **Read** the target .md file(s)
2. **Identify** the chapter and section context (see snippets above)
3. **Check** each rule in the pre-commit checklist
4. **Flag** violations with file path, line number, and fix
5. **If ambiguous** — if you're unsure whether a passage should be
   active or passive, concrete or abstract, or what the author's
   intent is — **ask the author** using AskUserQuestion before
   making changes
6. **Fix** all clear violations
7. **Report** summary of changes made
