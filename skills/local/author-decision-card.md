---
name: author-decision-card
description: "Put one decision to the paper's author or editor as a structured card: what is decided, blast radius as links, default if unanswered, a recommendation marked as judgement, and per option what it means, gains, costs, risks and commits to, with every claim labelled Derived / Conditional / Open / Reading / Negative / Measured comparison. A JSON schema (schemas/decision-card/) and a checker (scripts/check-decision-card.py) are part of the skill. Use before every request_decision card, AskUserQuestion, or any ask that hands the owner a choice about the paper."
roles: [reader, collaborator, owner]
input: https://litlfred.github.io/folio-assistant/cat-harness/skills/shared/target.schema.json
output: https://litlfred.github.io/folio-assistant/cat-harness/skills/shared/change-set.schema.json
---

# Author decision card

Owner, 2026-12-03 (issue [#11092](https://github.com/litlfred/qou/issues/11092)):
*"cards here w/ context, pros, cons, options recommnedations. (that shouldbe a skill in
the KG to present information to author/editor in structured format)"*, and two minutes
later: *"this needs a scheam as part of skill, as part of reqeust for input process in
authoring process. assets shoud be links (not just named), jargon should be kept out,
clear context."*

This is the qou form of the **request-for-input step** of the authoring process. The
general procedure is cat-harness
[`ask-the-person`](https://github.com/litlfred/cat-harness/blob/main/skills/conduct/conduct-core/ask-the-person.md)
(process `Process_AskThePerson`), with the rule in `interaction-modality` and the
comparison in `decision-comparison`. This skill adds what a mathematics paper needs on
top: links for every asset, a blast radius, claim labels, and a schema that a script
checks.

## The contract

| Piece | Path |
|---|---|
| Schema | [`schemas/decision-card/decision-card.schema.json`](../../schemas/decision-card/decision-card.schema.json) (`decision-card/v1`) |
| Worked example | [`schemas/decision-card/examples/koide.json`](../../schemas/decision-card/examples/koide.json) |
| Checker and renderer | [`scripts/check-decision-card.py`](../../scripts/check-decision-card.py) |

The schema is a superset of the cat-harness `ask-the-person` input. The checker maps a
card onto that input and validates it against the cat-harness schema whenever the
platform is mounted (`scripts/mount-platform-lite.sh`), so a card that passes here also
satisfies the general request-for-input contract.

| Card field | Owner's words | ask-the-person field |
|---|---|---|
| `title`, `decides` | "What is being decided" | `decides` |
| `context` | "clear context" | `context` |
| `blastRadius.assets[]` (links), `summary`, `numbersMove` | "Blast radius" | folded into `context` |
| `ifUnanswered` | "Default if unanswered" | `ifSilent` |
| `recommendation.option`, `.judgement` | "Recommendation (judgement)" | `recommends`, `because` |
| `options[].means` | "What it means" | `does` |
| `options[].gains` | "pros" | `pro` |
| `options[].costs`, `.risks` | "What it costs", "What it risks", "cons" | `con` |
| `options[].commitsTo` | "What it commits to" | `downstream` |
| `options[].status`, `.conditionalOn` | Conditional / Derived labels | (qou only) |
| `options[].cardLine` | the tap-card line | (rendered) |
| `claims[]` | the statements the decision rests on | (qou only) |
| `glossary` | "jargon should be kept out" | `glossary` |
| `selection` (`mode`, `exclusive`, `text`, `backupOrder`) | multi-select; which options exclude which (owner, 2026-12-06) | (qou only; rendered) |
| `question`, `reversible`, `othersPending` | | same |
| `branch` | commands from `~/space_cats` | (qou only) |

**After the answer.** The card is the question; the answer is a decision record. Write it to the decision log in the same turn ([`decision-log`](decision-log.md)): the card id as source, every option, the chosen one marked, `authority: own-tap`.

## Steps

0. **Check the decision is still open.** Read
   [`owner-rulings.md`](../../docs/coordination/owner-rulings.md) and grep the corpus
   ([`corpus-grep-checklist`](corpus-grep-checklist.md)). A card about something already
   ruled or already done wastes a tap. The worked example below is one: by the time it
   was written into this skill, main already carried its option A theorems and the
   owner had ruled the tau ratio Derived (2026-12-01).
1. **A card about a content PR carries its staging preview** (qou-uipv,
   owner card 2026-12-11): the PR has the `preview` label, and its review
   page, `https://litlfred.github.io/qou/branches/<slug>/en/review/`, is the
   first `blastRadius.assets[]` link and is linked in the thread post beside
   the card. Wait for the preview to build first ([`kg-update`](kg-update.md)
   §Preview label).
1. **Write the card as JSON** to the schema, in your scratch space or in
   `/mnt/project-files/<topic>/` if another thread needs it.
2. **Run the checker** until it passes:

   ```sh
   python3 scripts/check-decision-card.py card.json
   ```

3. **Emit the full 6-part prose mirror AND the structured tap-card tool call ATOMICALLY in the SAME turn (`STRICT`, `2026-12-16`):**
   Render the full prose mirror (`python3 scripts/check-decision-card.py card.json --prose`: decision lead, expanded identifiers/glossary, per-option *What it means / What it gains / What it costs / What it risks / What it commits to*, explicit *Default if unanswered*, concrete *Blast radius* links, and *Recommendation* marked as judgement) as plain chat markdown **immediately above** the `AskUserQuestion` / `ask_question` tool call **in the exact same assistant turn**:
   - **NEVER split across two turns** (never output the prose mirror in turn $N$ saying *"posting the card next"* or deferring the tool call to turn $N+1$ — ending turn $N$ without the structured tool call drops the tap UI and forces a physically-disabled owner to type a reply).
   - **NEVER call `AskUserQuestion` / `ask_question` without the full prose mirror immediately above it in the same turn** (an answered or dismissed tap UI collapses to the chosen label; only the chat prose mirror preserves LaTeX math, commit-pinned links, costs, and blast radius in the durable transcript).
4. **Configure the structured tap-card call** from `--card` (question prefixed with `🟡`, options with tight 1-line label and consequence in the exact same order as the prose mirror, recommended option first, reason). Never ask for a typed reply. Where the payload says `multiSelect: true`, pass `multiSelect: true` / `is_multi_select: true` (the default whenever options are not strictly mutually exclusive), so the owner can tap several options in one go.
5. **If you are a thread, not the one talking with the owner,** also hand the card to
   the coordinator (`message_coordinator` with the prose and the card JSON) so the
   owner sees it where they are. Your own thread is never the only copy.
6. **Try the others as backups** (owner, 2026-12-06, verbatim: *"In all of the questions
   where there were options, the siblings should try the others as backups as well. Next
   time siblings should use multi-select where possible."*). After the owner answers, do
   what they picked first. Then try every remaining option that the picks do not exclude
   (per `selection.exclusive`), in `selection.backupOrder` (default: recommended first,
   then letter order), unless the owner left one out. Each backup runs as a labelled
   attempt: in its own PR or its own commit, clearly marked as a backup, never merged in
   place of the pick. Report each result, positive or negative, with the evidence, in
   the thread. A backup that fails is a Negative result worth recording, not an error.
   An irreversible option is never tried as a backup without the owner's answer, and
   the default on silence still takes one option only; backups apply only after an
   answer. Nothing is deleted: a backup that is not used stays on its branch or in
   [`fsh-guts`](fsh-guts-recycle-bin.md).
7. **Record the answer.** A ruling becomes a dated row, verbatim, in
   [`owner-rulings.md`](../../docs/coordination/owner-rulings.md) in the same turn.

## The rules, and what the checker enforces

| Rule | Why | Checked by |
|---|---|---|
| Every asset (file, block, Lean declaration, PR, issue, bean, thread, audit, artifact) is a **link**, never only a name. | The owner reads on a phone and taps. A name costs a search; a link costs nothing. | schema (`url` is `https://`); checker flags bare paths, bean ids, block labels, PR numbers and code identifiers in the prose |
| GitHub file links use a **short commit sha**, under 150 characters. | Branch links move; GitHub mangles links of 150 characters or more in PR bodies. | checker |
| **Plain words.** Name a thing in the prose by what it is ("the Koide Lean file"); put its identifier only in the link label or the glossary. Expand every symbol on first use. | Someone who read none of the thread must be able to answer. | checker (jargon patterns), glossary |
| **Default if unanswered is always stated**, as an option letter or as "nothing changes". If the step cannot be undone, silence takes no option and the work waits. | Silence must never block reversible work, and must never trigger irreversible work. | schema (required), checker |
| **Exactly one Recommended option**, shown first, with a one-line judgement marked as yours ("My judgement: ..."). A combination of steps is written as its own option. | A card tool marks one option; a reader who does not want to decide takes the first. | schema, checker |
| Each option gives **means, gains, costs, risks, commits to**. Costs are concrete (files, lines, time, compute). | The owner compares rows, not adjectives. | schema |
| **Multi-select by default; say which options exclude each other.** Options that can be combined make the card multi-select (`selection.mode: multi`); the card lists the groups of options that rule each other out (`selection.exclusive`) and says why in plain words (`selection.text`). Only when every option excludes every other is the card `single`. The recommendation stays one letter (the card tool marks one); a combination is still its own option. | The owner taps; one tap per wanted option is cheaper than a typed "A and C", and the untried alternatives are the backups if the pick fails. | schema (required), checker (mode matches the pairs; letters exist), renderer (`multiSelect`, prose line) |
| **Every claim is labelled.** Derived (needs an evidence link: Lean declaration or proof), Conditional (needs links to what it is conditional on), Open (not yet proved), Reading (an interpretation), Negative (needs evidence and scope), Measured comparison (a number against experiment). A named choice written into a definition is still Conditional on that choice. | Speculation must never read as derived; measured values never enter a formal proof. | schema, checker (missing links; "is derived" wording under a non-Derived label) |
| **Numbers that move** are stated: which rows of the accuracy table or dashboard change, or "none". | That is what a referee reads. | schema |
| **Tap-card limits:** label at most 40 bytes, card line at most 200 bytes, judgement at most 200 bytes, question about twelve words, plain text. | The card tool cuts longer text. | checker |
| Branch commands are relative to `~/space_cats`: `reset; cd ~/space_cats/qou && git fetch && git switch <branch> && git pull`. | The owner's checkout layout. | renderer (`branch`) |

## Worked example: the owner's Koide card

The owner gave this card as the model. Its JSON form is
[`koide.json`](../../schemas/decision-card/examples/koide.json); its prose mirror is
`--prose` on that file. Four changes the schema forced, each a defect the checker now
catches:

1. **The recommendation pointed at two options, and at the wrong one.** The original
   recommended "Option 1 + Option 3" in one place and labelled Option 2 "Recommended
   with Option 1" in another. Option 3 would make the ratio Derived, which the
   recommendation's own text ("keep m_τ/m_e honestly Conditional") rules out, so the
   intended pair was 1 + 2. In the card, that pair is option A, the one Recommended
   option.
2. **The default became an option** (D, "Change nothing"), so the tap card shows it.
3. **Paths became links** at a commit sha, and the eleven wording sites link the audit
   table's lines.
4. **Jargon was glossed or removed:** "N14", "KMS", "τ" (the fibre functor, not the tau
   lepton) and the quantum integers are in the glossary; Lean names appear only as link
   labels. The statement still to be proved is labelled Open, not Derived; the CODATA
   agreement is a Measured comparison.

## How current cards fall short (checked 2026-12-03)

The bond-letter card in thread "Close the open binding gaps" (20:35Z) asked *"Junction-only
alone keeps V(2)3; add a condition so the bond letter carries exchange?"* with three
one-line options. Against this skill:

- The question is jargon: "junction-only", "V(2)3", "exchange", "reading 3" and "B10" are
  undefined on the card.
- No default is stated on the card (only in an earlier message), and no blast radius.
- Options carry one consequence each: no costs, risks, gains or commitments.
- No links: the audit, the PR and the Lean class are named elsewhere in the thread, not
  on the card.
- The prose came **after** the card (20:35:59 against 20:35:51), and covered results
  rather than the choice.
- Claim labels were good in the surrounding prose (Conditional, "labelled consequence")
  but absent from the card.

The recommendation reason was clear and one line, which this skill keeps.
