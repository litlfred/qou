# corpus-grepper — memory

Entry types: **STABLE** · **TRAP** · **BASELINE** (re-measure, never quote).
Seeded 2026-08-29 from `AGENTS.md`. Confirm entries as you use them.

---

## STABLE — step 0: `corpus_search` (MCP), before any grep

All six paths below are greps, and they share one blind spot: a grep finds
prior work only if it used **your** words. Work written in different words is
the case that actually costs a session — the grep comes back empty and reads
as a clean bill.

`corpus_search` seeds lexically and then expands along the knowledge graph,
across the authored corpus and the ingested library at once. A block that
never says "Temperley-Lieb" but `uses` one that does is one hop from the query.

Read three fields. **`why`** — MATCHED vs REACHED, and by which edge; a `~`
prefix means the edge ran backwards, so that node depends on the seed rather
than the reverse. **`seedsByProvenance`** — many ingested hits with no authored
ones means *cite it*, not *derive it*. **`emptyRoots`** — a directory present
but holding no graph nodes; an ungenerated `.jsonld` corpus answers every query
with a silence indistinguishable from "nobody has done this".

It does not replace the six: it seeds on labels, titles, kinds and tags
(`searchText: true` for companion prose), so a topic named only inside a proof
body is still a grep's job.

## TRAP — an empty `corpus_search` is not evidence until you have read `emptyRoots`

Added 2026-09-03, from the run that generated the graph. Before that day the
qou graph was **empty**: 3595 authored blocks, 576 library documents, **zero**
`.jsonld`. Every graph-backed query returned nothing and returned it in the
shape of "no results" rather than "nothing was indexed". The distinction is the
entire value of the field, so check it before treating an empty answer as an
absence — this is the same failure the tool exists to prevent, one level up.

## STABLE — the seven paths, in order

All seven must return empty (modulo the originating file) before anything is
declared open. A source file's own `## Status` / `Open math` note is **not
authoritative** — the corpus is.

1. `grep -rln <topic> docs/audits/` — owner-authorised resolutions land here
   first; the originating file's status note can lag by months.
2. `grep -rln <topic> folio/` — **whole tree** (excluding `/.lake/`), not just
   the chapter you started in. Conjectures cross-cut chapters.
3. `grep -rln <topic> computations/` — implemented Python may already
   realise what a source file calls open.
4. `docs/coordination/<theme>.md` — the ledgers. A prior agent may have
   closed it.
5. **`library/`, three tiers, cheapest first** — see below.
6. **`beans/defs/`** — `grep -rl <topic> beans/defs/` (or `beans` CLI; `.beans/`
   was renamed to `beans/defs/` in `58a1f3231c`). See the TRAP below; this is
   the path most often skipped and the one that most often holds the answer.
7. **The block's own QA verdicts (owner-approved 2026-11-22, bean `qou-tv74`)** —
   when working a specific content block, read its `reviewer.kind == "agent"`
   (and `"human"`) verdicts BEFORE any grep:
   ```sh
   python3 scripts/qa-block-verdicts.py <block-path-or-label>
   ```
   **TRAP (why `jq` on `<block>.qa.json` alone can miss verdicts):** agent
   verdicts are single-line escaped JSON strings keyed by criterion name
   (`trap-superlative`, `da-non-sequitur`) rather than by topic, so topic greps
   in path 2 miss them (1,224 blocks / 1,149 distinct block-specific analyses >
   400 chars measured on main), AND `qa-sweep` splits storage across three
   surfaces: legacy beside-the-block `folio/.../<block>.qa.json`, derived
   `test/results/block-qa/folio/.../<block>.qa.json`, and canonical
   `test/attestations/block-qa/folio/.../<block>.attestations.json`.
   `scripts/qa-block-verdicts.py` unions all three and tags each verdict
   `FRESH` / `STALE` / `UNHASHED` against the live `.md` SHA-256 prefix.

## STABLE — the library: read [`library-and-staleness-traps.md`](library-and-staleness-traps.md)
Three tiers (`INDEX.md` -> the `narrative` of `library/<doc-id>/manifest.jsonld` (`scripts/summarize-library.py --show <id>`; was `library/<doc-id>/summary.json` until 2026-11-24) -> `sections/`) plus the fourth (`ocr/`),
with counts and commands. The traps below stay here — they are what gets skipped.

## TRAP — for some docs `sections/` is BOILERPLATE; the text is in `ocr/`

25 of 542 library dirs keep their real text in `ocr/`, and the documented
`sections/` grep cannot see it. Worked cases and the measured share:
`library-and-staleness-traps.md`.

## TRAP — `uploads/` is invisible to path 5

`uploads/` and `library/` are **two stages of one pipeline, not a rename**.
A PDF sits in `uploads/` until it is processed into `library/<doc-id>/`, and
`uploads/` stays live for the next drop. Path 5 searches `library/` only, so
an un-ingested paper will not be found by any "has the corpus got this?"
check — which is exactly how a held source gets re-derived.
`scripts/migrate-uploads-to-library.py` moves one across.

(`AGENTS.md` said "renamed from uploads/ 2026-08-15" until corrected
2026-08-25; reading it that way makes a live queue look like a dead alias.)

## TRAP — the library holds 19 works more than once

Extra copies keep their text on disk, so a full-text grep lands in them.
Each carries `duplicate_of` in its section front-matter naming the copy to
prefer. **Two hits on one work are not two sources.** Neumann–Zagier is
present three times. Adjudicated in
`docs/audits/library-duplicate-ledger.json`.
`scripts/library-find-duplicates.py` *proposes*; its same-work and
different-work score ranges overlap, so a proposal is not a verdict — a
sequel sharing its setup sections outscores four true duplicates.

## TRAP — the beans path is not reachable from paths 1–5

`.beans/` is not under `docs/`, `content/`, `computations/` or `library/`,
and a coordination ledger is a different file. It is a corpus in its own
right (tens of thousands of files) and it is where a prior agent's
*conclusion* usually sits before it reaches an audit doc or a block.

Read `status` and the **whole body**, not the title:

- a **`completed`** bean is the one that bites — the answer may be a single
  sentence in the body with no artifact anywhere else;
- a **`scrapped`** bean usually names the bean that superseded it, which is
  how you find the live carrier;
- and when you are **appending** to a bean, read the whole file before you
  write — the destination is the source you are skipping. 2026-09-03
  (`qou-zrx2`): I wrote "no closed form was identified" two sections below
  "the floor has a CLOSED FORM" and "the floor is DERIVED", having read the
  bean with `tail -60`.

Worked case (added 2026-08-26 after a PR re-derived two held results): the
trail ran `qou-8pl3` → `qou-8p1i` (scrapped) → `qou-dwsh` (completed,
2026-08-03), whose body states the conclusion the PR spent a tranche
proving. Paths 1–5 cannot reach that sentence.

## TRAP — a sibling's bean is not a primary source either

The "not authoritative, the corpus is" rule applies to beans verbatim,
including beans by other agents that look authoritative because they are
specific and recent. Worked case: bean `qou-q7lf` reports a scipy-sparse
boundary in `hecke_core_legacy.unified_iterative_correction`; commits
`da645cf0f32` and `46dcfc62a57` fixed exactly that site the next day. The
bean was stale and was believed over the code.

**And the sharper version, 2026-09-04: I cited a bean for the OPPOSITE of what
it says.** I wrote "anything carrying SPIN … (the same wall bean `qou-7zob`
reaches from the flavour side)" into five merged artifacts. `qou-7zob` does not
reach that wall — it *refutes* the spin route, in its own body, via the Pauli
lock (`S=1 ⟺ T=0`), and `InterfaceScalar.separable_interface_degenerate` proves
it sorry-free. I had matched the bean on **topic** and cited it on **agreement**
without reading it. A bean cited in support is a bean you must have read to the
end; its title tells you the subject, never the verdict.

## TRAP — two ways a `content/` grep lies about coverage (2026-09-04)

**1. Vendored Mathlib sits UNDER `content/`.** `folio/quantum-observable-universe/lean/.lake/packages/mathlib/`.
A `find content` list is 20,472 files; excluding `/.lake/` it is **12,427** — every
naive `content/` count inflated ~65 %, and `hyperbolic metric` / `uniformizer` /
`Poincare` return Mathlib docstrings as corpus hits. **Filter `/\.lake/` first.**

**2. `Fuchsian` here is an ODE homonym.** All six `content/` hits are the Fuchsian
**singular point** of the C1 difference equation (`C1FuchsianExponents.lean`,
indicial `c₀² + (q−1)c₀ + (q−1) = 0`). **None is a discrete subgroup of `PSL₂(ℝ)`** —
so the count measures irregular-singularity work, not uniformisation. Same family
as `sasaki`-the-surname: check what hits ARE before reading a count as coverage.

## TRAP — "held" is not "held in full", and `references.ts` records the page count

2026-09-04. `[thurston1978]` is registered with `library: { docId: "thurston",
pages: 33, sections: 22 }`. **That is Chapters 1-2 of a ~370-page book.** Measured
inside the held copy: `gluing equation` **0**, `hyperbolization` **0**,
`figure-eight` **0**. Against **113 citers**, several with explicit Ch. 4 locators
(`shared-denominator-cusp-holonomy.lean:91` "§4.5 (gluing equations)";
`ManifoldVolumeBridge.lean:112` "Ch. 4"). The attribution is right; the holding is
partial, so **path 5 for the cited topic never lands in the cited directory** —
the exact failure path 5 exists to prevent, wearing a green light.

**Check `library.pages` against the locator before treating a hit as coverage**,
and grep the held copy for the cited phrase rather than for the author.

Three cheap discriminators (held-vs-registered; held-but-UNregistered;
a `-- Ref:` key resolving to nothing) — `library-and-staleness-traps.md`.

## More sections, by title

Read one when its title matches what you are about to do.

- [TRAP — grep the claim SHAPE, not only the topic](memory-traps.md#trap--grep-the-claim-shape-not-only-the-topic)
- [TRAP — `beans create` is not idempotent](memory-traps.md#trap--beans-create-is-not-idempotent)
- [TRAP — an inherited "X is unavailable" is HALF a measurement](memory-traps.md#trap--an-inherited-x-is-unavailable-is-half-a-measurement)
- [TRAP — in an UPSTREAM library, grep the statement SHAPE, not the data structure](memory-traps.md#trap--in-an-upstream-library-grep-the-statement-shape-not-the-data-structure)
- [STABLE — refutation scoping](memory-stable.md#stable--refutation-scoping)
- [TRAP — your own two halves disagreeing is a BUG, not a refutation](memory-traps.md#trap--your-own-two-halves-disagreeing-is-a-bug-not-a-refutation)
- [TRAP — a text heuristic cannot decide a question about MEANING](memory-traps.md#trap--a-text-heuristic-cannot-decide-a-question-about-meaning)
- [Resolved topics — where the answer actually lives](memory-stable.md#resolved-topics--where-the-answer-actually-lives)
- [BASELINE — re-measure, do not quote](memory-stable.md#baseline--re-measure-do-not-quote)
- [Session log](session-log.md)
