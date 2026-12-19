---
name: section-overview
description: "How to write and review the opening narrative of every chapter and section: hook, goal, logical roadmap, conventions."
roles: [collaborator, owner]
input: https://litlfred.github.io/folio-assistant/cat-harness/skills/shared/target.schema.json
output: https://litlfred.github.io/folio-assistant/cat-harness/skills/shared/findings.schema.json
---

# Section and chapter overviews

Owner rule (2026-12-18, 21:11Z and 21:25Z): every chapter and every section
opens with a narrative intro block that says what is being developed and
gives the expository thread of results. Having an intro block is not
enough. The intro must be **semantically correct**: it must describe what
the section actually contains, in the order it contains it, with the
logical dependencies stated.

## Where the blocks go

- **Section overview.** A `prose` (or `introduction`) block, conventionally
  `<section-slug>-intro`, as the **first** entry of the section's `blocks`
  list, before the first definition or theorem.
- **Chapter thread.** `prose:<chapter>-chapter-thread`, titled "The thread
  of this chapter" ("of this appendix" for appendices). It sits directly
  after the chapter opener, or first if the chapter's first block is only
  a section intro. It walks the chapter's sections in order.
- When a block move empties, adds or reorders sections, update the
  affected section intros **and** the chapter thread in the same PR.

## The core architecture (section overview)

Keep it concise: one to three short paragraphs, about 100–250 words.
A section with one or two blocks may need only two or three sentences.

1. **Hook / motivation.** Why does this section exist? Connect it to the
   previous section, or name the concrete mathematical bottleneck the
   current tools cannot yet solve.
2. **Central goal.** State the main theorem, construction or
   classification the section builds toward, by name and with a link
   (`[…](#thm:…)`). Readers absorb lemmas faster when they know the
   destination.
3. **Local roadmap.** Trace the path from setup through computation to
   payoff, naming the milestones.
4. **Standing conventions (optional).** If the section fixes notation or
   global assumptions ("Throughout this section, $R$ is a commutative
   ring and $q \in R^\times$"), state them at the end of the overview so
   they do not clutter later statements.

## Best practices

- **No empty signposting.** Do not write "Section X studies A, and then
  Section Y proves B." State the logical dependency: "To construct A we
  first isolate its local invariants; this yields the classification B."
  A list of topics joined by "then", "next" and "follows" is empty
  signposting even when each item is accurate.
- **Balance intuition and rigour.** Use the overview for the geometric,
  physical or heuristic picture that does not belong inside a proof.
- **Introduce key objects gently.** Name the main objects in plain prose
  before their `Definition` block, so the reader has a shelf to put the
  formalism on.
- **Signal difficulty and detours.** Say when a stretch is purely
  computational or a technical lemma, and when it is a conceptual
  milestone.
- **Status honestly.** Say which results are proved, which conditional on
  named hypotheses, which conjectural, and which are comparisons with
  measurement (those live in Volume III; name them as such).
- **Notes and exercise sections** (`Notes et remarques`, `Compléments`,
  `Задачи`) still get an overview: say what the notes or exercises are
  *for* (which results they surround, which questions they answer), and
  group them by theme rather than listing every remark.
- One voice (`one-voice-style-guide`): timeless present, no internal
  history of this paper, no status-log fragments, no undefined glyphs.
  No em-dashes, no arrow chains.

## Chapter thread

Same architecture one level up: the chapter's problem, its main
result(s), and the logical path through its sections ("the knot
eigenbasis needs the Markov trace, which needs the Hecke quotient").
About 150–300 words. Name each section's role, not just its title.

## Exemplars (fair use)

Two owner-supplied textbooks serve as models of good overview writing.
Only short, attributed quotations are kept here and in the KG
(library records [`hatcher2002-algebraic-topology`](../../library/hatcher2002-algebraic-topology/referenced.json)
and [`vakil-foag-2023`](../../library/vakil-foag-2023/referenced.json); the excerpts are in
[`docs/exposition-exemplars/`](../../docs/exposition-exemplars/));
the PDFs stay in qou-private. Read the originals at the links.

- **Hatcher, *Algebraic Topology*, Chapter 1 opening** \cite{hatcher2002}
  ([author's site](https://pi.math.cornell.edu/~hatcher/AT/ATpage.html)):
  > "Algebraic topology can be roughly defined as the study of techniques
  > for forming algebraic images of topological spaces. [...] This first
  > chapter introduces one of the simplest and most important functors of
  > algebraic topology, the fundamental group, which creates an algebraic
  > image of a space from the loops in the space."

  *Why it works:* the hook names the subject's problem in one sentence,
  a single image (functors as "lanterns") carries the intuition, and the
  last sentence states the chapter's central object and what it does.
  The next subsection, "The Idea of the Fundamental Group", starts from
  two linked circles in $\mathbb{R}^3$ before any definition: "let us
  look at a few preliminary examples before giving the formal
  definitions." This is the model for our chapters on braids and knots.

- **Vakil, *The Rising Sea*, §1.1 Motivation** \cite{vakil-foag2023}
  ([author's site](https://math.stanford.edu/~vakil/216blog/)):
  > "We will be creating some new mathematical objects [...] and we
  > expect them to act like objects we have seen before. [...] I will
  > begin by telling you things you already know, and describing what is
  > essential about the examples, in a way that we can abstract a more
  > general definition."

  *Why it works:* motivation, then the approach, then a concrete
  bottleneck ("if I cut up the manifolds in one way, and you cut them up
  in another, how do we know our resulting manifolds are the 'same'?")
  that the new tool removes, with a pointer to where the argument is
  formalised. The forward reference states a logical dependency, not a
  table of contents.

Imitate the moves, not the voice: our paper keeps the timeless present
and does not address the reader in the first person.

## Review procedure

For each intro block:

1. Read the section's blocks in order (titles, statements, and enough of
   the proofs and remarks to know what is proved).
2. Check the intro against the architecture above. Flag: inaccurate
   claims (a result named that is not in the section, a status
   overstated), wrong order, empty signposting, missing goal, missing
   dependency, over length, stale cross-references after block moves.
3. Rewrite in place. Keep existing `:refterm[…]{#…}` and `[…](#label)`
   links that are still correct; add links to the section's main
   results. Do not change labels or any non-intro block.
4. Regenerate: `bash scripts/gen-block-jsonld.sh` then
   `bash scripts/gen-block-jsonld.sh --check` (KG gate), and
   `bun folio-assistant-core/scripts/build-glossary.ts folio/quantum-observable-universe`
   if `:refterm` usage changed.
