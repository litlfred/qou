---
name: corpus-grep-checklist
description: "QOU's instance of claim-status discipline: the seven corpus paths with qou's paths, counts and worked cases, the refuted (a)/(b) scope, defined residual and conditional-proved incidents, and the formalize-first precedent table."
roles: [collaborator]
input: https://litlfred.github.io/folio-assistant/cat-harness/skills/shared/target.schema.json
output: https://litlfred.github.io/bootstrap/v0/schemas/skills/shared/message.schema.json
---

# Corpus-grep checklist and claim status in QOU

> **The general rule is [`claim-status-discipline`](https://github.com/litlfred/folio-assistant-sci/blob/main/skills/content/authoring-math/claim-status-discipline.md) in folio-assistant-sci.** This file is qou's instance of it: qou's paths, counts, rulings and worked cases. Where the two differ, the general skill wins unless an owner ruling below says otherwise.

> Moved verbatim from qou `AGENTS.md` (issue #10342, 2026-11-29). Relative links are rebased to this file location.

## Literature first (owner, 2026-12-03) — STRICT

Look at the literature first, always, before deriving anything or exploring a
gap. Before the first Lean scaffold, probe or derivation:

1. Search what the corpus already holds. Start with
   `bun run folio-assistant-core/scripts/library-question-scan.ts "<question terms>"`, which re-reads the whole
   library against the new question (owner, 2026-12-04: much of it was ingested
   "for only very specific context"), then `library/*/sections/` **and**
   `library/*/ocr/` (path 5 below), and `corpus_search` (path 0) with
   `--provenance ingested`. Record a verdict for each top hit.
2. Search outside it when the held library is silent: the databases in
   [`evidence-gathering-and-provenance`](evidence-gathering-and-provenance.md)
   (arXiv, zbMATH, MathSciNet, OEIS, KnotInfo, LMFDB), and ingest what is on
   point.
3. Record what you searched and what you found, including "nothing on point",
   in a `## Literature checked` section of the audit doc (or a `Literature:`
   line in the bean or PR body). A held result is cited, not re-derived.

Checked: [`scripts/literature-first-check.py`](../../scripts/literature-first-check.py)
flags a new `docs/audits/*.md` without a literature section (advisory in
`scripts/check-sidecars.sh`; exit 1 when run directly).

## Before declaring "open" math / questions / gaps (STRICT)

Before any agent declares an item "open", "Open Math X", "TODO",
"pending derivation", "open problem", or any equivalent phrasing in
an audit doc, content block, Lean comment, or PR description — or
asserts as fact in chat that an item is open/unresolved in the
corpus — run the **corpus-grep checklist**:

0. **`corpus_search` (MCP) — run this FIRST, because every path below
   shares one blind spot.** Paths 1-6 are greps, and a grep finds prior
   work only if it used *your* words. Prior work written in different
   words is not an edge case here; it is the case that actually costs a
   session, because the grep comes back empty and reads as a clean bill.

   The knowledge graph is the structure that survives a change of
   vocabulary: a block that never says "Temperley-Lieb" but `uses` one
   that does is one hop from the query, and `corpus_search` seeds
   lexically then expands structurally across the authored corpus and
   the ingested library at once.

   ```
   corpus_search  query: "<topic>"        # 1 hop, both directions
   corpus_search  query: "<topic>", direction: "in"   # what depends on it
   ```

   **If the MCP server is not connected, use the CLI. Never skip this step.**
   `bun scripts/corpus-search.ts "<topic>" [--direction in|out] [--hops N]
   [--limit N] [--search-text] [--provenance authored|ingested]` calls the same
   function the MCP tool calls, over the same roots. It runs on the light
   platform that the SessionStart hook installs.

   The MCP server does not start by itself: call `mcp__paper-assistant__start`
   first, then RefreshMcpTools (see §"MCP servers start on demand").

   The MCP route reported "paper-assistant: Connection closed" in every
   session from at least 2026-10-12 to 2026-11-20 (bean `qou-q261`). Two causes:
   - `.mcp.json` named `folio-assistant/cat-harness/src/index.ts`, which the
     platform restructure removed. The launcher is now
     `scripts/paper-assistant-mcp.sh`.
   - The MCP server needs the full platform (`scripts/setup-folio-assistant.sh`).
     The light one has no `@modelcontextprotocol/sdk`.

   A run that reports step 0 as "unavailable" has skipped it; the CLI was
   available. The default `--limit` is 20 seeds. At that limit, "Plancherel" returned 20
   authored seeds and 0 ingested; at `--limit 200` it returned 49 ingested
   (measured 2026-11-20). Raise `--limit` before reading "no ingested hits" as
   "not held".

   Read three things in its answer. **`why`** says whether a hit MATCHED
   or was REACHED, and by which edge — a `~` prefix means the edge ran
   backwards, so that node depends on the seed rather than the reverse.
   **`seedsByProvenance`** splits authored from ingested, and the shape
   that matters is many ingested hits with no authored ones: that means
   *cite it*, not *derive it*, which is the distinction path 5 exists to
   draw. **`emptyRoots`** names a directory that exists but holds no
   graph nodes — a corpus whose `.jsonld` siblings have never been
   generated answers every query with a silence indistinguishable from
   "nobody has done this". If it is non-empty, generate them
   (`gen-block-jsonld` / `gen-library-jsonld`) before reading any absence
   as an absence.

   It does **not** replace the paths below — it seeds on labels, titles,
   kinds and tags (add `searchText: true` for companion prose), so a
   topic named only inside a proof body is still a grep's job.

1. `grep -rln <topic> docs/audits/` — owner-authorised resolutions
   typically land as audit docs; the originating source file's
   status note may lag the audit by weeks or months.
2. `grep -rln <topic> content/` (whole tree, not just the chapter
   you started in) — related conjectures/propositions cross-cut
   chapters (e.g. `brings-surface/inter-nucleon-channel-color-tube`
   answers a `mass-theory/` p/n asymmetry question).
3. `grep -rln <topic> computations/` — implemented
   Python may already realise the categorical content the source
   file says is "open" (e.g. `pn_convention="bring_color_weighted"`
   in `closed_form_tau_M.py`).
4. Check the relevant coordination ledger
   `docs/coordination/<theme>.md` — prior agents may have closed
   the item already.
5. **The library — walk three tiers, cheapest first.** The ingested
   sources are 24.7 M characters; do not grep straight into them when a
   line will do.

   ```sh
   grep -in <topic> library/INDEX.md              # ~513 briefs (527 lines); re-count, do not trust
   scripts/summarize-library.py --show <doc-id>   # ~300 tokens: is it worth opening?
   grep -rln <topic> library/<doc-id>/sections/   # the text itself
   ```

   `INDEX.md` is one line per document and is the right first read — it
   costs about as much as a single paper's abstract to scan the entire
   library. Each section file also carries a `doc_brief` in its
   front-matter, so a hit found by the third command is interpretable
   without opening anything else (contextual retrieval: a chunk in
   isolation otherwise loses what makes it mean anything).

   **One line per *work*, not per file.** The library holds 19 works more
   than once — a preprint beside its published version, or the same PDF
   ingested under two names — and Neumann–Zagier three times. The extra
   copies keep their text on disk, so a full-text grep still lands in
   them; each carries `duplicate_of` in its section front-matter naming
   the copy to prefer. **Do not read two hits on one work as two
   sources.** Adjudicated in
   [`docs/audits/library-duplicate-ledger.json`](../../docs/audits/library-duplicate-ledger.json);
   `scripts/library-find-duplicates.py` proposes, but its same-work and
   different-work score ranges overlap, so a proposal is not a verdict —
   a sequel sharing its setup sections outscores four true duplicates.

   Briefs and summaries are **extractive** — assembled from each
   document's own abstract, section titles and extracted claims, nothing
   written by a model — so a brief is only as good as the abstract it came
   from. Regenerate with `scripts/summarize-library.py --apply`; a
   hand-written summary (`narrative.drafted_by.kind` `agent` or `human`)
   survives regeneration.

   **The tier-2 summary is the `narrative` of the entry's KG node,
   `library/<doc-id>/manifest.jsonld` (since 2026-11-24).** It was
   `library/<doc-id>/summary.json`, a file the platform's library gate
   (`check:l1-complete`) does not allow in an entry. The owner ruled that
   summaries are held as library components are elsewhere in the harness
   (PR #9399), so each is now a platform narrative record: the brief, a
   blank line, then the extended summary as `text`, with `state` and
   `drafted_by` (`script` for the extractive ones, `agent` for the
   hand-written ones). Read one with
   `scripts/summarize-library.py --show <doc-id>` or
   `jq -r ".narrative[0].text" library/<doc-id>/manifest.jsonld`; grep them all
   with `grep -il <topic> library/*/manifest.jsonld` (that also matches
   titles). Audit docs dated before the move cite the old path; read them
   through this note.

   The full-text grep, for when you want it directly:
   `grep -rln <topic> library/*/sections/` — the **ingested sources**.
   An item can be open *in this corpus* and settled in a paper we
   already hold; that is a citation, not a derivation, but it changes
   what "open" means and it is the difference between deriving a result
   and re-deriving one. **576** document directories, holding **11,528**
   section files, are searchable this way (this read *"332 documents /
   7,313 sections"* until 2026-08-30 — low by 62 % — and *"542 / 10,922"*
   until 2026-09-03; the library grows, so **re-count, do not quote**).

   **Say which count you mean, or the next reader will "correct" you.**
   Three numbers describe this library and they are all different:
   `ls -d library/*/ | wc -l` gives **576** *directories* (what the grep
   above actually walks); `grep -c '^| \[' library/INDEX.md` gives **552**
   *index rows*, because the 23 known duplicate copies deliberately get no
   row of their own; and `summarize-library.py` prints that 552 as
   "documents". A grep-coverage claim wants the 576; a "how many distinct
   works do we hold" claim wants the 552. Quoting one against the other
   reads as staleness when it is a category difference.

   **🛑 And the duplicates do NOT always explain the gap — INDEX.md goes
   STALE, silently (found 2026-09-03).** On that date the index carried
   **519** rows against 576 directories, and only **23** of the 57 missing
   were marked `duplicate_of`. The other **33 were real documents with real
   sections that simply had no row** — invisible to this tier, which is the
   one the checklist tells you to read FIRST. They were not marginal: the
   volume conjecture (`0803219`), the oriented skein category
   (`arxiv-1712.08953v1`), affine-Hecke Plancherel (`arxiv-1110.6212v2`),
   knot polynomials on braid closures (`li-braid-closures`) and q-deformed
   Plancherel growth (`arxiv-2105.09342v1`) — this corpus's own subject
   matter, including the LP-Plancherel `Δ_λ` ansatz's literature.

   **So check the arithmetic before trusting tier 1** — but use the CORRECT
   invariant. This read *"`directories − index rows` should equal the duplicate
   count"* until 2026-09-07, and that is **short by the containers**: a journal
   issue carries `container: true` in its `structure.json`, gets no index line
   of its own by design, and has its constituent papers indexed separately
   (`ant-v14-n7-s` is *Algebra & Number Theory* Vol 14 No. 7 — 170 sections, no
   row, and all **ten** of its `-p01`…`-p10` children DO have rows). An agent
   applying the old form finds a gap it cannot explain and concludes the index
   is broken; I did exactly that, and wrote "`ant-v14-n7-s` carries 170 sections
   and is invisible to the tier every agent is told to read first" into a bean
   before checking the design. The invariant is

       directories − index rows  ==  duplicates + containers

   and when *that* fails the index is behind. Measured 2026-09-07 after a
   regeneration: **661 − 640 = 21 = 20 + 1**, exact.

   Both exclusions are silent, and one is silent in a worse way: `build()`
   returns `None` for a container or a duplicate with no diagnostic, so a
   directory that is neither — a genuinely un-indexed document — is
   indistinguishable from a designed exclusion without opening its
   `structure.json`. To separate them, classify the missing set by that file
   rather than by eye. The fix for a real gap is
   `python3 scripts/summarize-library.py --apply` (extractive, offline, no
   model; agent-written summaries preserved). The producer fixes it deterministically and offline —
   `python3 scripts/summarize-library.py --apply` (extractive, no model, no
   network; agent-written summaries are preserved). A clean tier-1 scan is
   evidence about the index, not about the library.

   **🛑 FOURTH TIER — `ocr/`, and the `sections/` grep above is BLIND to it
   (added 2026-08-30).** Some documents were ingested with their text in
   `library/<doc-id>/ocr/page-*.txt` and only a **stub** in `sections/`, so
   the command on the line above cannot see their mathematics at all:

   ```sh
   grep -rln <topic> library/*/ocr/     # the tier the three above miss
   ```

   Measured, not estimated: **25 of 576** directories carry an `ocr/`; ten
   of the eleven single-`sections/`-file directories hold **under 15 %** of
   their OCR bytes in `sections/`, six of them under 3 %. The worked case is
   the one that exposed it — `library/procrsoclondona92/` is **Moffatt &
   Ricca 1992, _Helicity and the Calugareanu invariant_**, whose `sections/`
   is **1,916 bytes of JSTOR download banner** against **46,511 bytes** of
   real text in `ocr/` (4.1 %). A `sections/` grep for *helicity* returns
   several other documents and **not this one** — the single most on-point
   held source for the mass/binding self-vs-mutual linking question, invisible
   to the documented path. `1992evansberger` (*A Hierarchy of Linking
   Integrals*, 2.2 %) is hidden the same way.

   So a clean `sections/` grep is **not** evidence the library lacks a topic.
   Run the `ocr/` tier before concluding a source is not held — the whole
   point of path 5 is to catch a citation, and this is exactly where the
   citations that matter have been hiding.

   This path exists only because the sources were sectioned into text.
   Before that they were 339 PDFs and grep could not see them, which is
   why the checklist historically stopped at four. Two practical notes:
   a hit's YAML front-matter names the document, section and page range,
   so it is immediately citable; and `library/<doc-id>/candidates.json`
   lists that document's extracted theorems and definitions if you want
   the claims rather than the prose.

6. **The beans** — `grep -rl <topic> beans/defs/`, **on the mount**
   (`beans/` is mounted from `cat/cat-harness/beans`; if `beans/defs` is
   missing, run `state-mount` first, or this path is an empty grep that reads
   as a clean bill). The work-plan tracker is a
   corpus in its own right (tens of thousands of files) and it is where a
   prior agent's *conclusion* most often sits before it reaches an audit
   doc or a content block. It is **not** covered by paths 1–5: `beans/`
   is not under `docs/`, `content/`, `computations/` or `library/`, and a
   coordination ledger is a different file.

   Read `status` and the whole body, not the title. A **`completed`** bean
   is the one that bites — it means the question was answered, and the
   answer may be a single sentence in the body with no artifact anywhere
   else. A **`scrapped`** bean is worth as much: it usually names the bean
   that superseded it, which is how you find the live carrier.

   History: added 2026-08-26 after one PR re-derived two results the
   corpus already held. The second was `qou-dwsh` (2026-08-03, priority
   high, `completed`), whose body states the conclusion the PR spent a
   tranche proving — *"a groupoid with inequivalent fibre objects carrying
   a 3-dim `W` whose fundamental is **not self-dual**"* — and which paths
   1–5 cannot reach, because that sentence exists nowhere but the bean.
   The trail to it ran `qou-8pl3` → `qou-8p1i` (scrapped) → `qou-dwsh`,
   i.e. through exactly the two statuses this note says to read.

7. **The block's own QA sidecar / attestation store — read it before any grep
   (owner-approved 2026-11-22, bean `qou-tv74`; updated 2026-12-30 for central
   attestations & `#21664` 5-volume split).** When the item is about a specific
   content block, inspect its central attestation file under
   `test/attestations/block-qa/folio/<paper>/<chapter>/<block>.attestations.json`
   (e.g. `<paper>` in `meqou-{foundations,geometry-and-mass,standard-model,empirics,annexes}`)
   as well as any legacy beside-the-block `<block>.qa.json`:

   ```sh
   # Central attestation store (current default):
   jq -r '.attestations[] | "\(.criterion) [\(.verdict)] \(.timestamp) (\(.reviewer)): \(.rationale // "")"' \
     test/attestations/block-qa/folio/<paper>/<chapter>/<block>.attestations.json

   # Legacy beside-the-block sidecar (if still unmigrated):
   jq -r '.criteria | to_entries[] | .key as $k | .value[]
          | select(.reviewer.kind=="agent")
          | "\($k) [\(.result)] \(.reviewed_at): \(.evidence // .notes // "")"' \
     folio/<paper>/<chapter>/<block>.qa.json
   ```

   Paths 1–6 cannot reach these verdicts. The sidecar sits under `folio/`,
   but its analysis is one escaped JSON string keyed by a criterion name
   (`trap-superlative`, `voice-branch-jargon`), not by the topic, and an
   agent verdict is filed under whichever criterion invoked it, not the one
   its content belongs to. Worked case: the sidecar of
   `unified-iterative-correction-table-data` held, under the voice criterion
   `trap-superlative`, a numerical analysis of that table's unexplained
   fourth column, written four weeks before a hunt for the table's producer
   ran paths 1–6 to completion and came back empty. Treat a verdict as a
   prior agent's analysis: check its `field_hash` against the current block
   before relying on it, since a changed block may have outdated it.

Only after **all seven** paths return empty (modulo the
originating file itself) may you declare the item open. Step 0 is not an
eighth gate — it is the step that most often stops you needing the other
seven, and an empty result from it is not by itself a licence to declare
anything, because a graph that was never generated is silently empty. The source
file's `## Status`, `Open math`, or `Phase 3 open` notes are
**not authoritative**: the corpus is the source of truth.

### Grep the claim SHAPE, not only the topic (STRICT, 2026-08-15)

The four paths above answer *"has anyone worked this topic?"*. They do
**not** answer *"does the corpus actually assert the proposition I am
about to reason from?"* — and that second question is where a whole
class of errors lives. Before writing any equivalence, identification,
or exclusion into a durable artifact, resolve the symbols to their Lean
declarations and check the **arity**:

1. **One proposition, or a family?** Read the declaration's type.
   `kappa_vanishes : ℕ → Prop` is a *level-indexed family*; there is no
   single truth value to be faithful to.
2. **Pointwise, or the universal closure?** `∀ P, v ↔ Pred P` and
   `v ↔ ∀ P, Pred P` are different claims, and the second is
   **trivially inhabited**. Refuting the first says nothing about it.
3. **Shared type, or shared instance?** A theorem fixing one `sys` and
   one `P` couples two questions *within one instance*; it says nothing
   about two legs instantiated as different values — and the other
   instance may not even satisfy the hypothesis.
4. **Set-level premise, truth-value conclusion?** "Undecidable", "not
   cut out by an ideal", "cofinite locus" are facts about sets or loci,
   logically independent of whether a scalar is equivalent to a single
   proposition.

History: four separate instances of this one conflation reached durable
artifacts in a single session (2026-08-15) — a retracted "the corpus is
inconsistent" claim, a "no scalar can be faithful to halting"
over-claim, a "q-NS blow-up witness *is* a q-Collatz divergence
witness" cross-leg identification, and a set-level-to-truth-value
inference written into a content block *while the audit doc three files
away named that exact fallacy*. Each survived a topic-grep. Recorded as
the `da-arity-conflation` criterion in
[`local/devils-advocate-watcher`](devils-advocate-watcher.md),
which carries the worked examples and the measured reason a machine
checker cannot do this for you.

**Scope note (2026-06-10):** this checklist gates *factual
corpus-status claims*. Skeptical assessments — "this looks fitted",
outside-view critique of a derivation, reception/publishability
forecasts — are not open-item declarations and are never gated by
it; see §Critical-distance license above.

Why this matters: pattern observed in PRs #1515, #1532, #1543 —
three consecutive items declared open against the source-file
status note, each found in subsequent reanalysis to be already
implemented (Track B Gap #2 in `canonical_tr_m_via_branching.py`;
α_shift A=4 in `lightNucleiForceCarrierKnot`; ρ_F derivation in
`conj:kashaev-density-equals-sdp-multiplicity`; p/n asymmetry in
`closed_form_tau_M.py::bring_color_weighted`). Post-mortem in
[`docs/audits/2026-05-31-binding-magic-A-wireup.md` §"Why was the
resolution missed?"](../../docs/audits/2026-05-31-binding-magic-A-wireup.md).

Skill cross-reference: `local/proof-gap-audit` §K codifies this
checklist for proof-gap declarations specifically.

## Before declaring "refuted" / "ruled out" / "dead end" (STRICT)

The mirror image of the "open" over-claim: an agent tests a single
parameter-free construction **alone, as the sole mechanism**, gets a
bad number, and writes "REFUTED" / "ruled out" / "dead end" /
"cannot" / "impossible" in a durable artifact (audit doc, content
block, ledger, witness `verdict`, PR description). This **over-narrows
the search** — later agents avoid an ingredient that was never
actually excluded. (Calibration audit 2026-06-23 found 6 such
over-claims live in the corpus: c_k method-class map, Bratteli /
Markov-trace H₃→H₄, signed-crossing binding, q-Bessel smoothness.)

Before writing a refutation in a durable artifact, classify the claim
into exactly one of two scopes and use the matching phrasing:

- **(a) Scope-limited negative** — "this construction, *alone*, does
  not reproduce the numbers as-is." This is what a failed numerical
  probe actually shows. Use this phrasing by default. It constrains
  *magnitudes and combinations*, not *ingredients*.
- **(b) Structural exclusion** — "this ingredient cannot appear in any
  closure." Only permitted when a **proved invariant** forbids it:
  parity / sign (e.g. a mixed-sign target vs a provably non-negative
  weight — the KL-positivity prune), a dimension / orbit-count / degree
  bound, a Lean-proved impossibility, or an entropy/precision bound.
  **Cite the invariant.** Without one, you may not write (b).

Two permanence principles that make most "(b)" claims wrong:

1. **A Lean-proved or structurally-exact piece is a permanent, correct
   contribution** even while the current *total* is inaccurate.
   "Inaccurate alone" ≠ "excluded." A proved per-bond / per-block
   factor stays valid; a missing term *adds to / re-weights* it.
2. **A compositional / additive / trace object is already many-body.**
   Showing a term is insufficient *by itself* says nothing about
   whether it belongs in a multi-term closure. In particular a
   multiplicative/trace object (e.g. `1 − ∏ᵢ fᵢ`) expands to cross
   terms — a "pairwise can't do it" argument against it is a category
   error; the probe *measures the size of the missing higher term*, it
   does not exclude the factor.

**Scope note.** As with the "open" checklist, this gates *durable
"refuted" declarations*, not chat-level skepticism. Saying "this looks
fitted" or "I doubt this closes" in chat is the Critical-distance
license and is never gated. What is gated: writing "REFUTED" /
"ruled out" in an audit doc / witness / ledger without the (a)/(b)
classification, and asserting in chat as *fact* that an ingredient is
excluded from the corpus.

When you find an existing over-claimed "(b)" in the corpus, **re-scope
it to (a)** (do not silently delete the finding — the numerical result
stands; only the scope was wrong), and note the calibration in the
commit. Worked example + the 6-item live list:
[`docs/audits/2026-06-23-interface-operator-derivation-and-4body-assembly.md` §"Calibration note"](../../docs/audits/2026-06-23-interface-operator-derivation-and-4body-assembly.md).

Skill cross-reference: `local/canonical-watcher` flags durable
refutations missing the (a)/(b) scope; `local/compute-author`
§formalize-first is the forward complement (prove the invariant that
*would* justify a (b) before running the wide search).

## Defined residual ≠ derived decomposition (STRICT, 2026-08-08)

A third member of the family with "sorry-free ≠ derived" and
"conditional-proved ≠ premise-established": **`X_resid := X − C` is a
definition, not a decomposition.** Writing a residual with `:=` and then
reasoning about it as though it were *the* bar-odd part (or *the*
anomalous part, or *the* non-perturbative part) of `X` smuggles in an
unproved identification — that `X`'s complementary part *is* `C`.

Before treating any residual as a decomposition, check all three:

1. **Is the split empirically accessible at all?** A bar-decomposition
   `X^even(q) = (X(q) + X(1/q))/2` needs `X` at **both** `q` and `1/q`.
   Every substrate anchor sits at `q ≈ 1.10998`; none supplies
   `q ≈ 0.901`. So no amount of anchor data determines a bar-split — it
   always comes from an assumed structural form. Say which form.
2. **Is the offset *forced*, or merely *in range*?** If the interesting
   feature is a sign change across two anchors, it is produced by **any**
   constant strictly between the two values. Compute that window and
   report its width before claiming the feature is evidence for your
   particular `C`. Worked case: `S_leak := c₃ + Vol(4₁)` sign-flips
   across the anchors — but so does `c₃ + V` for **every** `V` in a
   window of width 0.049, including `2 + 1/36`, `63/31`, and `e^{0.708}`
   ([`sleak_offset_genericity_check.py`](../../computations/qbeta/sleak_offset_genericity_check.py)).
   The flip restates "`c₃` differs between anchors"; it says nothing
   about `Vol(4₁)`.
3. **Does the corpus already carry a *different* split of the same
   object?** Two inequivalent "bar-even part of `X`" claims mean at most
   one is the canonical split. Grep before building on either. (Same
   worked case: `c₃`'s bar-even part is given as an exact `ℚ(√3)`
   ũ-ladder in one audit and as `−Vol(4₁)` in another; the two are not
   the same object, and a symbol-collision guard separating the two `S`s
   does **not** reconcile the two *even* parts.)

Theorems stated for a *generic* function with the residual's signs as
**hypotheses** are unaffected and remain valid — the defect is never in
that Lean, it is in the interpretive step that the residual *is* the
named part of `X`. Keep the two separate when you cite such a result.

History: added after an agent (this repo, PR #4724) built a c₃ candidate
filter on `S_leak` without checking whether the `−Vol(4₁)` identification
was derived, published it to a sibling PR, and had to retract it. The
author caught it with one question: *"this is not derived?"*. Full
retraction + the three checks worked through:
[`docs/audits/2026-08-08-hh1-outer-class-bar-parity-prune-does-not-exist.md` §RETRACTED](../../docs/audits/2026-08-08-hh1-outer-class-bar-parity-prune-does-not-exist.md).

## Conditional-proved ≠ premise-established (STRICT, 2026-07-07)

The sibling of "sorry-free ≠ derived" (registry §1): a **hypothesis-carrying
Lean lemma proves the implication, never the premise.** Do not restate a
conditional lemma's antecedent as established fact in constraint lists,
audit docs, ledgers, or chat ("a₁ bar-odd" when the Lean says "IF c₃ is
odd THEN a₁ is odd"). Rules:

1. **Constraint lists carry per-row epistemic tiers** (`proved-lean` /
   `symbolic-exact` / `conditional` + named hypothesis / `empirical` /
   `gate`). For kernel/f-map constraints the authoritative table is
   [`ck-dk-canonical-registry.md` §9](../../docs/coordination/ck-dk-canonical-registry.md)
   + JSON twin + validator (`kernel_constraints_registry_validate.py`,
   `--lint-docs --strict` for CI); update the registry, not a new scatter
   of status notes.
2. **Conditional lemmas wear their hypothesis in the name** (Mathlib `_of_`
   style) — see `local/formalizer.md` §Conditional-lemma naming.
3. **Machine-checked contradiction rule:** `parity: exactly-odd` together
   with a nonzero q=1 shadow is impossible
   (`QOU.QBeta.fixed_eval_two_mul_kills_bar_odd`) and fails the validator.
4. **Attributes do not transfer across overloaded symbols** — check registry
   §2 before asserting a property of `a₁`/`Φ₂`/`c_k`-like symbols; distinct
   objects sharing a glyph is a recurring root cause.

History: the a₁ parity-shadow incident,
[`docs/audits/2026-07-07-a1-bar-odd-parity-shadow-investigation.md`](../../docs/audits/2026-07-07-a1-bar-odd-parity-shadow-investigation.md).

## Formalize-first policy (STRICT)

For any new math or physics derivation, agents MUST begin by writing the Lean structure, class, or proof scaffold in `.lean` files. Explicitly forbidden: agents must NOT start with Python fitting scripts or prose `.md` files until the Lean axioms compile.

## Formalize-first probe discipline (STRICT — narrow the search before running it)

**Too much time is lost chasing numerical rainbows that a one-line
structural argument — or a small Lean lemma — would have eliminated up
front.** Before launching a *wide / expensive* numerical search over a
hypothesis class (candidate closed forms, a PSLQ basis, a partition /
character / root-of-unity enumeration, a recursion-kernel fit), STOP and
ask whether a **formalizable structural claim prunes the class first**:

1. **State the hypothesis class** you would probe.
2. **Find the invariant the whole class must satisfy** — parity, bar-
   symmetry, a degree / anchor bound, cross-anchor rigidity, search-space
   entropy vs available precision, a Lean-provable constraint.
3. **Formalize it** — a Lean lemma (even *conditional* / `sorry` +
   `-- Ref:` per §3b-cond), or a rigorous symbolic argument.
4. **Let the result narrow the probe** — refuted class ⇒ do not run the
   scan; constrained class ⇒ probe only the survivors; brute-enumerate
   only what formalization cannot prune.

This is the **forward** complement to the corpus-grep checklist above
(which prunes *backward* against already-known results). Worked
precedents where one structural argument killed an entire numerical
family this session: `dc_3/dq ≈ 3.84e6` impossible for smooth real `f`
(kills the real-q c_3 family, [PR #1821](https://github.com/litlfred/qou/pull/1821));
the PSLQ entropy bound `precision > n_terms·log10(2·height)` (kills the
12-constant basis, [PR #1805](https://github.com/litlfred/qou/pull/1805));
A is ~4 sig figs from `c_2..c_10` (no high-precision identification
possible, [PR #1805](https://github.com/litlfred/qou/pull/1805)).

> **Figure corrected 2026-08-22 — the conclusion is untouched.** This read
> `≈ 4.6e6` here and in five other places. That value is the **stale-c₃
> twin** of the "≈ 3 %" swing this document already corrects two sections
> up: both were computed from the pre-#1422 muon `c_3 = -2.0097` and its
> 2.88 % swing, and both should have been re-derived at the same time.
> With the live anchors (`c_3(p) = -2.0693425771`, `c_3(μ) =
> -2.0202002328`, `Δq = 1.28e-8`) three independent routes agree:
> **3.8375e6** by secant, **3.8320e6** from `2.37/u³` at `u = 0.00852`,
> and `3838404.458` recorded in `rem-qstar`'s own witness as
> `S_prime_qstar`. Reaching 4.7e6 would need `u = 0.0079595`. Since
> 3.84e6 is just as impossible for a smooth real `f` as 4.6e6, the
> **prune stands and the real-q c₃ family stays killed** — only the
> quoted magnitude was wrong.
>
> **Proton `c_3` corrected 2026-10-13 (PR #7792):** it read `-2.0693425728`,
> a typed copy no producer reproduces; the canonical extraction
> (`qbeta_ck_cache.py`, `qbeta_utils.c3_proton_extracted`) gives
> `-2.06934257711516783787971951725`, and with the typed copy the N=3
> residual it is defined to zero was 2.7e-6 ppb instead of ~0. The secant
> moves by 0.34, invisible at the precision quoted. The muon `-2.0202002328`
> is the CODATA-2018-era figure (that extraction now gives `-2.0202002350`;
> the live CODATA-2022 muon pin gives `-2.0198603119`); it is kept because
> the secant is quoted as of that pin, not re-derived here.
>
> **🛑 "five other sites" was wrong by an order of magnitude, and wrong
> about WHERE (corrected 2026-08-29, bean `qou-kt8o`).** Measured on
> `origin/main`, excluding `.beans/`: the figure appears in **43 files on
> 71 lines** that also name `c₃` on the same line, and in **88 files** by a
> file-level scan that allows the figure and the `c₃` context to sit on
> adjacent lines. Either number is ~10–20× the "five" claimed here, so do
> not treat this figure as nearly drained.
>
> **The characterisation misled more than the count.** "Audit docs and
> `local/compute-author` §precedent-table" names neither of the two places
> that actually matter. By the tight line-level measure the largest group is
> **`computations/qbeta` (20 files)** — live probes, producers and witness
> `description` fields, i.e. code that *recomputes* the stale figure rather
> than merely recording it — against 8 in `docs/audits`. And there are
> **5 `.lean` files**, which this note does not mention at all; one of them
> (`FaddeevModularDouble.lean`) carried the superseded `c₃ = -2.0097`
> itself, not just the derived slope. All 5 are fixed as of #5942.
>
> **Both spellings are the same stale value.** `4.6e6` and `4.66e6` are
> one figure: the secant `|-2.0693 - (-2.0097)|/1.28e-8 = 4.65958e6`. Its
> companion `Δc₃ = 0.0596` is a third spelling. A grep for `4.6e6` alone
> finds well under half of them.
>
> **Do not sweep the remainder blind.** Most survivors are dated audit docs
> — `qou-3nva` deliberately left those as historical records of the
> analysis, and that decision stands — or witness `description` fields,
> which cannot be corrected without re-running their producer. Several use
> `4.66e6` as the *input* to a refutation whose conclusion holds under
> `3.84e6` anyway. Re-measure the specific file you are editing, and fix at
> the producer; tracked in `qou-3nva` / `qou-kt8o`.

**Caveat:** if the formalization is harder than the probe AND the probe
is cheap and decisive, just run the probe — this rule targets
wide/expensive searches, not every one-off check. Full protocol +
precedent table:
[`.claude/skills/local/compute-author.md §3.3`](compute-author.md#formalize-first).

**Strand counts.** Strands, crossings and folds are different numbers; take the count from the word, never guess: see [`docs/coordination/strand-count-determination.md`](../../docs/coordination/strand-count-determination.md).
