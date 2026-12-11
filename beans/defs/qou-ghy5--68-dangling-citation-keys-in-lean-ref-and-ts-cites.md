---
# qou-ghy5
$schema: bean/1.0.0
title: '68 dangling citation keys in .lean -- Ref: and .ts cites[] — neither path is checked'
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-21T15:54:24Z
updated_at: 2026-11-28T23:31:27Z
parent: qou-mub3
---

MEASURED 2026-08-21 (found while draining the library registration backlog, bean qou-kqbk).

Three citation paths exist; only one is checked.

  .md  \cite{}      0 dangling   <- this is what the existing gate measures
  .lean -- Ref: []  40 dangling
  .ts  cites: []    28 dangling
                    68 distinct keys total

Excluded from that count, correctly: the `manuscript` sentinel, which
AGENTS.md §1 explicitly sanctions ('If no published reference exists, use
[manuscript] and cite chapter/section') and which is used 3,532 times, plus
9 keys that are CONTENT BLOCK LABELS sitting where a citation key belongs
(conj:jet-filtered-knot-factor, thm:jones-markov-trace, def:descent-involution,
...) — those are a separate defect and want a different fix.

Why this matters for .lean specifically: AGENTS.md §1 states 'The [key] must
match an entry in content/schema/references.ts exactly (case-sensitive)' and
'A sorry without -- Ref: is always a review failure'. 40 sorries carry a
citation that resolves to nothing, which reads as cited and is not.

Sample of the real ones: bethe1936, lusztig1989, macdonald1995symmetric,
fulton-harris, khovanov-lauda2009, kontsevich-soibelman2008, faddeev1996,
hewitt-ross1979, pontryagin1934, ohtsuki2002, dimofte-gaiotto-gukov2014.
Most are well-known works, so most are a bibliography entry away from
resolving — this is a drain, not a research task.

Full list: reproduce with the three greps above; not pasted here to keep the
bean readable.

NOT fixed in qou-kqbk: adding ~68 entries is its own tranche, and that branch
was scoped to registering library documents.

CORRECTION 2026-08-21 — my own count above was WRONG, and over-reported.

The bean says '68 dangling citation keys ... 40 in .lean -- Ref: [], 28 in
.ts cites: []'. That was a raw 'key not in references.ts' count, and it
counted four conventions that legitimately put something other than a
bibliography id in the brackets. Three are documented in AGENTS.md and one is
undocumented but in live use:

  * [manuscript] — AGENTS.md §1, 3,527 sites.
  * a cross-paper block label, paper-dir:label — the Cross-paper references
    table. 6 sites.
  * a same-paper block label, bare — same table. 12 sites.
  * [tag] <in-repo-path> — the [manuscript] shape generalised, tag naming
    the kind and the path saying where:
        -- Ref: [audit] docs/audits/2026-06-09-metallic-q-csc-phase-synthesis.md
        -- Ref: [probe] computations/metallic_q_symbolic_galois_proofs.py
        -- Ref: [metallichierarchy] QOU.AlgebraicSubstrate.MetallicHierarchy
    10 sites. Undocumented, but it resolves.

Measured correctly: of 7,810 citation sites across all three paths, **69
resolve to nothing, over 48 distinct keys** — 24 distinct on lean-ref and 25
on ts-cites. Not 68 keys.

The .md \cite{} path remains clean at 0, which is the only path the content
pipeline checks — that part of the original measurement stands.

WHAT LANDED (this branch):
  * scripts/check-citation-keys.py — resolves all three paths with the four
    conventions encoded, --strict for a gate. The unchecked paths are now
    checkable, which is the durable half of this bean.
  * 11 keys repointed (24 sites): 6 punctuation-only, 5 where the extra token
    is the target's own title. No similarity threshold — measured here,
    zagier2007/zagier2010 score 0.78 and are different papers.
  * prop:jet-convergence-classical-limit -> conj: (2 sites). The block is a
    conjecture and was cited as a proposition, inside conditional Prop
    classes that axiomatise it — the §3b conjectural-propagation slip, which
    reads to a reviewer as proved backing.

REMAINING: 69 sites / 48 keys, each needing the citing block read to decide
which work is meant. Roughly half are classics absent from the bibliography
(bethe1936, serre1977, voisin2002, pontryagin1934, weizsacker1935); the rest
are ambiguous against an existing author (garoufalidis2020 scores 0.97
against three different entries).

AMENDMENT: the correction above says '69 resolve to nothing, over 48 distinct
keys'. The union is **49**, not 48 — 24 on lean-ref plus 25 on ts-cites, with
no key appearing on both paths, so the two add rather than overlap. The 69
site count and the per-path figures are right; only the union was mis-added.

PROGRESS 2026-08-21 (PR #5384): 69 -> 66 sites.

Landed: check-citation-keys.py (the durable half — the two unchecked paths
are now checkable, --strict for a gate); 14 keys repointed over 29 sites; 10
author lists filled on fallback-id entries; one entry renamed so a proof's
citation resolves without editing the proof.

REMAINING 66 sites / ~46 keys, in two groups:

  (a) classics absent from the bibliography — bethe1936, serre1977 (6 sites),
      voisin2002, pontryagin1934, weizsacker1935, lefschetz1926, aitken1956,
      prasad1973, wielenberg1978, shirshov1962, bokut1978, macdonald1971,
      lusztig1989, tate1950, hewitt-ready1979, turaev-viro1992, pachner1991.
      These need an ENTRY, and the metadata cannot be verified from here:
      arxiv.org is 403 and none of them is in library/. Writing a CSL entry
      from memory is the thing this repo's discipline forbids, so they want
      either a copy uploaded or an owner willing to accept unverified
      metadata explicitly marked as such.

  (b) ambiguous against an existing author — garoufalidis2020 scores 0.97
      against THREE different entries; faddeev1996 against two; murakami1996,
      murakami2013, frenkel2020, zagier2007, ohtsuki2002, bridgeland2007,
      sauzin2014, rsz2013, costin2020 similar. Each needs the citing block
      read to see which result is being invoked. Doable here, one at a time;
      not mechanical.

Also filed from this work: qou-3vgs (run-validate reports Valid on a
references.ts that does not parse — confirmed by controlled test).

EGRESS 2026-08-21/22: the owner opened arxiv / Google Scholar / Semantic
Scholar, but THIS session cannot reach them. Every request returns
'Tunnel connection failed: 403 Forbidden' and the proxy's own status endpoint
records 'connect_rejected' for export.arxiv.org:443, api.crossref.org:443 and
api.semanticscholar.org:443 — a policy denial, not TLS or transport. Nine
hosts probed (apex and subdomain), all refused. /root/.ccr/README.md says the
policy is fixed 'for this session' and to report the blocked host rather than
route around it. A NEW session in that environment should pick it up.

READY FOR THAT SESSION: scripts/enrich-dangling-citations.py. Queries arXiv,
Crossref and Semantic Scholar, writes docs/audits/citation-candidates.json for
adjudication, never touches references.ts. Verified end to end against the
live proxy — tier selection, identifier extraction, request and failure
handling all work; only the CONNECT is refused.

Tiering of the 40 remaining keys, and the confidences are NOT comparable:

   6  identifier  arXiv id or DOI in the citing comment -> exact lookup.
                  Apply with light review.
   8  title       a work named but no id. TWO are descriptions rather than
                  titles (murakami2013 -> 'deformed 4₁ asymptotic
                  (theorem-grade regime)'; wielenberg1978 -> 'the Whitehead
                  complement is a single regular'), so this tier needs real
                  review.
  26  search      nothing in the comment, because a cites: [] array has no
                  room for one. Only the key remains, and the key is a
                  CONVENTION not data: 'lusztig1989' means 'something by
                  Lusztig around 1989', and Lusztig published a great deal in
                  1989. Read the citing block before accepting any hit.

Run: scripts/enrich-dangling-citations.py --tier identifier   (start there)


---

## 2026-08-23 — drained 40 -> 16 keys / 54 -> 17 sites (branch claude/rag-document-ingestion-options-orasrw)

Measured with `scripts/check-citation-keys.py`, before and after, not estimated:

| | keys | sites | references.ts entries |
|---|---|---|---|
| before | 40 | 54 | 739 |
| after  | 16 | 17 | 760 |

Sites fall by 37, one more than the 36 resolved: `adelic-tate-squeeze.ts`
cited both `tate1950` and `tate1967` for the same work, so the retarget
deduplicated it.

### The blocker recorded on this bean was real but was only ONE route

Egress is still closed — re-probed this session, all four hosts answer
`connect_rejected` (gateway 403 to CONNECT):
`export.arxiv.org`, `api.crossref.org`, `api.semanticscholar.org`, `arxiv.org`.
So `scripts/enrich-dangling-citations.py` still cannot run, and this bean
should NOT be re-blocked on that alone.

**What actually worked needed no network at all: read the citing site.**
Six keys carry an identifier the author wrote beside the citation —

    sauzin2014         arXiv 1405.0356           (identical at all 5 sites)
    beasleywitten2005  10.4310/jdg/1143593746    (identical at all 3 sites)
    voisin2002         10.1017/CBO9780511615344  (identical at both sites)
    bridgeland2007     10.4007/annals.2007.166.317
    frenkel2020        arXiv 2007.11786
    koroteev-zeitlin2022  arXiv 2108.01557

and eight more carry a verbatim title or author string. The Annals DOI is
the nicest case: its scheme is `annals.<year>.<volume>.<first-page>`, so
Bridgeland's year and volume are *decoded from the author-written string*
rather than recalled.

Three keys needed no entry at all — the work was already in references.ts
under another id, established by positive evidence and not name similarity:

* `zagier2007` -> `zagier-dilogarithm` — the citing site names its local copy
  `library/zagier-the-dilogarithm-function/…pdf`, which is byte-for-byte the
  existing entry's `library.pdf`. Identity by the file on disk.
* `tate1950` -> `tate1967` — the existing entry's own note already reads
  "Tate's thesis (Princeton 1950)". The corpus had made the identification.
* `suslin1990` -> `suslin1991` — one canonical Suslin Bloch-group paper,
  Steklov vol 183, the usual Russian-original / English-translation offset.
  Weakest of the three, recorded as such.

The library (Route 2) turned out to be the *weakest* of the three routes here,
not the strongest: none of the six author-cited arXiv ids is in `library/`.
It did settle one thing decisively — see `ggmw2020` below.

### 16 keys deliberately NOT resolved — each is a guess I declined to make

Not a failure list; these are the ones where inventing a field would have
been the only way to close them.

* `frenkel2020`, `koroteev-zeitlin2022` — arXiv ids known (above) and written
  at `Mathlib/QOper.lean:21-22`, but both sit in the same q-Opers/QQ-systems
  series and I could not tell which paper is which without the listing. One
  lookup each closes them.
* `ggmw2020` — the citing site expands it as "Gukov-Garoufalidis-Marino-Wheeler
  (2020), eq (161)". The corpus holds `garoufalidis-gu-marino2021` =
  arXiv 2007.10190 "The resurgent structure of quantum knot invariants",
  which is Garoufalidis-Gu-Marino: **GGM, three authors, and already keyed**.
  So the site's own expansion looks garbled (Gukov vs Gu) and points at either
  that GGM paper or a four-author GGMW sequel. Genuinely ambiguous — the eq
  (161) cross-check would settle it in a minute with the PDF open.
* `dimofte-gaiotto-gukov2014` — likely the journal version of the corpus's
  `dimofte-gaiotto2011` (arXiv 1108.4389, "Gauge theories labelled by
  three-manifolds"), whose entry lists only two authors, plausibly a PDF
  extraction artefact. Retargeting would have asserted an arXiv-to-journal
  identity I could not check. Left dangling on purpose.
* `faddeev1996` (2 sites) — four Faddeev entries already exist
  (`faddeev1994`, `faddeev1995`, `faddeev_kashaev1994`,
  `faddeev-kashaev-volkov2000`). Picking one would be a coin flip.
* `terashima-yamazaki2011` — distinct from the existing
  `terashima-yamazaki2013` (arXiv 1202.4698); needs the 2011 paper's id.
* `wielenberg1978` — two different Wielenberg 1978 papers could carry the
  "Whitehead complement = one regular ideal octahedron" fact.
* `murakami1996`, `murakami2013` — ten Murakami entries exist; the site's
  descriptions ("Kauffman bracket = Hecke Markov trace"; "deformed 4_1
  asymptotic") do not pin a year to a paper.
* `bokut1978`, `champanerkar-kofman-mullen2008`, `feigin-hashizume2009`,
  `frenkel-reshetikhin2002`, `kashaev-tirkkonen2014`, `lusztig1989`,
  `macdonald1971` — no identifier at the site and several plausible works each.
  `feigin-hashizume2009` in particular names two authors of what is probably a
  five-author paper.

### Discipline applied to the 21 entries that WERE written

* `page` omitted on all 21. A page range is the field that cannot be checked
  here and a wrong one is worse than none.
* No DOI/URL/arXiv id written unless the corpus already contained it.
* `costin2020` carries **no `issued`**: the citing site gives title and chapter,
  but the key says 2020 while the book's standard edition is not 2020. Rather
  than overwrite the author's key, the field is left out and the note says why.
* `bethe1936` records Bacher as second author — the key names only Bethe, but
  the work is Bethe-Bacher.

### Side finding worth its own bean

`bun run scripts/run-validate.ts folio/quantum-observable-universe` prints:

    ℹ [(bibliography)]: no reference registry configured — cites-resolve did
      not run, so cites[] entries were NOT validated against references

So the official validate does not check citation keys **at all** — it exits 0
on a corpus with 54 dangling keys. `check-citation-keys.py` is the only gate,
and it is not wired into anything. Wiring `--strict` in would stop this
backlog regrowing. (Validate's other 32 issues are pre-existing and touch none
of the files changed here.)

Commits: `13617cfa5a` (21 entries), `8170180ca5` (4 retargets), on
`claude/rag-document-ingestion-options-orasrw` / PR #5502.


## Re-measured 2026-09-06 — 68 → 11, and the gate that would catch the rest CANNOT RUN

Found by `scripts/bean-staleness-triage.py` (8th of 284 artifact beans).

### The count drained hard

| path | bean (2026-08-21) | measured 2026-09-06 |
|---|---|---|
| `.md \cite{}` | 0 | 0 |
| `.lean -- Ref: []` | 40 | **8 distinct keys, 38 sites** |
| `.ts cites: []` | 28 | **3 distinct keys** |
| distinct total | 68 | **11** |

Method: keys from `ref("…")` / `id: "…"` in `content/schema/references.ts`
(**827** declared), minus the `manuscript` sentinel and unprefixed block labels,
matched against `-- Ref: [key]` and `cites: [...]`.

**Two of the eight `.lean` ones are not citation keys at all** —
`unital-groebner-bases:def:groebner-basis` and
`unital-groebner-bases:thm:ugb-main-theorem` are **cross-paper block labels**,
the separate defect this bean already carves out. So the real dangling-citation
population is **9**:

- `.lean` — `hatcher2002`, `humphreys1990`, `kassel1995quantum`, `litlfred2025`,
  `matsumoto1964`, `ohtsuki2016-52`
- `.ts` — `bokut1978`, `faddeev1996`, `milnor1950`

Most are recognisable standard works, but I have **not** added them: typing
bibliographic metadata from memory into `references.ts` is exactly the kind of
unverified content the citation rules exist to prevent, and a wrong citation is
worse than a missing one. They want a source check, not a guess.

### 🔴 "Neither path is checked" is STALE — but the truth is worse

`scripts/run-validate-references.ts` **does** cover the Lean path; its own
output reaches *"Cross-checking Lean -- Ref: citations…"*. **And it cannot
complete, by construction, in this repo.**

```
Cross-checking Lean -- Ref: citations...
error: 5 papers found (bach2013-double-slit, fred2005-formal-groups,
       quantum-observable-universe, unital-groebner-bases, visualizer)
       — name one explicitly.
  at requirePaper (folio-assistant/content/pipeline/repo-root.ts:118)
  at folio-assistant/content/pipeline/validate-references.ts:130
  at requestImportModule
```

**No invocation can avoid this.** `requirePaper(explicit?, repoRoot?)` takes the
paper as a **function argument** — it reads no `process.argv` and no env var —
and `validate-references.ts:130` calls it as bare `requirePaper()` at module
scope:

```ts
const leanArchiveDir = join(REPO_ROOT, "content", requirePaper(), "lean");
```

So the check dies at import, before argument handling, and it dies **exactly at
the step this bean is about**. That is why 9 dangling keys persist despite a
gate existing.

**The wrapper's own recipe is stale too.** Its docstring says to pass
`--paper quantum-observable-universe` and cites the blocker at
`validate-references.ts:133`; the live line is **:130** and `--paper` does not
help. The platform moved under the wrapper.

**The fix is one line in `folio-assistant`** — pass the paper into
`requirePaper()`, or have it fall back to argv/env — and that is the platform
repo, not this one. Recorded here rather than attempted.

### Two wrong turns of mine, for the next agent

I ran the validator with the paper **positionally** first (wrong), then with
`--paper` on the strength of the wrapper's docstring (also wrong, because the
docstring is stale). Both fail identically. Read `requirePaper`'s signature
before trusting any documented invocation of it.


## 2026-09-06 (later) — 9 → 8 keys, 48 → 16 sites, by retiring a fabricated DOI

`litlfred2025` was **not** a missing bibliography entry. Its 32 sites, in
`tools/hecke-engine/`, all read

    -- Ref: [litlfred2025] https://doi.org/10.xxxx/qou

`10.xxxx` is a literal placeholder. The citation is a **self-citation to this
manuscript**, which AGENTS.md §1 already provides `[manuscript]` for, so
registering `litlfred2025` would have meant writing a fabricated identifier
into `references.ts` in order to make a gate go green.

Fixed at the producer as well as the output — the string is `println!`-ed by
the Rust generators, so editing only the `.lean` files would have regrown on
the next run:

| | sites |
|---|---|
| `src/bin/v6.rs`, `src/bin/v8.rs` — live generators | 2 |
| `src/archive/v3,v4,v7.rs` — dead (no `[[bin]]` path points there) | 7 |
| `witness-*.lean` — emitted output, 22 files | 23 |

Measured with `scripts/check-citation-keys.py` before and after:
**9 → 8 distinct keys, 48 → 16 sites.** Commit `153acfeb5a`.

### The remaining 8, and what each actually needs

    4  lean-ref   kassel1995quantum
    4  md+ts      milnor1950
    2  ts-cites   faddeev1996
    2  lean-ref   humphreys1990
    1  ts-cites   bokut1978
    1  lean-ref   hatcher2002
    1  lean-ref   matsumoto1964
    1  lean-ref   ohtsuki2016-52

**Two carry an identifier the author wrote beside the citation** — the route
that worked in the 2026-08-23 tranche:

* `ohtsuki2016-52` → `doi:10.4171/QT/83`. Prefix `10.4171` is EMS Press and
  `/QT/` is *Quantum Topology*, so journal and publisher **decode** from the
  string; the citing prose names Ohtsuki–Takata Prop. 4.9 / Assumption 4.8.
  One lookup closes it. Not written from memory here.
* `matsumoto1964` → `DOI 10.1090/S0002-9904-1964-11211-9`. The AMS legacy
  scheme is `10.1090/S<ISSN>-<year>-<id>`, and `0002-9904` is the **Bulletin
  of the AMS**. So the author-written DOI decodes to *Bull. AMS, 1964* —
  which is **not** where the paper usually cited as "Matsumoto 1964" for the
  word/exchange property appeared (*C. R. Acad. Sci. Paris* 258). Either it is
  a different Matsumoto item or the DOI at the site is wrong. Flagging rather
  than guessing: one lookup separates the two, and picking either from here
  would assert something unchecked.

`hatcher2002` (§4.D, Gysin sequence), `humphreys1990` (§7.1/§7.4),
`kassel1995quantum` (§X, §XIV) are standard books cited by section, so each is
one entry away — but typing the ISBN/edition from memory is what these rules
exist to prevent. `bokut1978`, `faddeev1996`, `milnor1950` remain ambiguous
against multiple works by the same author, as recorded above.

**Egress re-probed this session and is still closed** — `api.crossref.org`,
`export.arxiv.org`, `api.semanticscholar.org` all return `000` (no
connection). `scripts/enrich-dangling-citations.py` still cannot run.

**The `requirePaper()` blocker recorded above is unchanged**; it is a one-line
fix in `folio-assistant` and outside this repo's scope.



## Claim reset 2026-10-04

Was in-progress with no bean update since 2026-09-06 and no main commit naming it since 2026-09-20 (owner decision 3). Re-claim with `bun run beans:claim` if you pick it up.

## Merge Resolution (2026-11-28)
- Closed on `origin/main` via PR #10201 (`check-citation-keys.py --strict` driven 70 -> 0 across all 11,280 sites) (`c8098e80d022952c7c4890fb633afa0a52aa61fc`).
