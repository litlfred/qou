---
name: plain-voice
roles: [reader, collaborator, owner]
user_invocable: true
description: >-
  Plain, intuition-first explainer voice for reader-facing summaries (chapter
  intros, key-results lists, abstracts): picture first, short sentences, every
  technical term explained in words the first time it appears, and every
  caveat kept exactly as strong as in the formal text. Use when asked to make
  text "less jargony", "plainer", "PBS Spacetime voice", "explainer voice",
  or to check jargon density. Pairs with one-voice-style-guide (the scholarly
  voice of the body), which still governs everything not tagged plain-voice.
triggers:
  - "too jargony"
  - "plain voice"
  - "PBS Spacetime voice"
  - "explainer voice"
  - "jargon density"
input: https://litlfred.github.io/folio-assistant/cat-harness/skills/shared/target.schema.json
output: https://litlfred.github.io/folio-assistant/cat-harness/skills/shared/findings.schema.json
---

# Plain voice

**Input:** one content block (`.md`), or every block whose `.ts` carries the
tag `"plain-voice"`. **Output:** findings, one per defect, each naming the
paragraph, the sentence, the criterion and the fix
(`scripts/plain-voice-jargon-check.py --json`), plus the agent's own pass on
the judgement items below.

## Scope

Plain voice is an **opt-in register** for the few blocks a general reader
meets first: the key-results list, chapter intros, abstracts. A block opts in
with the tag `"plain-voice"` on its `.ts`. The body of the monograph keeps the
scholarly voice of `one-voice-style-guide`.

## The voice (owner, 2026-12-04: "PBS Spacetime voice")

1. **Picture first, symbol second.** Say what a thing does before naming it:
   "three rings locked together although no two of them are linked", then
   "Borromean".
2. **Explain every term the first time.** A short gloss in parentheses, after
   a colon, or in the sentence before. A link to the defining block also
   counts.
3. **Short sentences.** One point each; no sentence above 35 words.
4. **Never start a sentence with a symbol.**
5. **Order results by how well they hold:** what works, what works with a
   caveat, what does not work yet, what is Conditional.

## What plain voice must never change (STRICT)

- **Numbers.** Every figure stays a Liquid reference to the same witness
  field; none is retyped, rounded differently or dropped.
- **Status words.** proved, Derived, Conditional, conditional, selected,
  Reading, still open, not a prediction: each keeps its strength. Plain words
  may add a caveat ("not everything works"); they never remove or soften one,
  and never turn Conditional into Derived.
- **Links.** Every cross-reference stays, with the same target.
- **Empirical claims.** No new comparison with experiment and no stronger one.
  An analogy is a picture, not a claim ("like the two faces of a coin").
- **Modelling choices** stay named as choices.

A rewrite is checked mechanically before review: same sorted list of Liquid
references, same sorted list of link targets, and the status words above
counted before and after (a count may only rise).

## Mechanical check

```sh
python3 scripts/plain-voice-jargon-check.py <block.md>   # or no args: all tagged blocks
python3 scripts/plain-voice-jargon-check.py --json --strict <block.md>
```

| criterion | severity | fires on | fix |
|---|---|---|---|
| `plain-gloss` | major | first use of a listed term with no explanation beside it | add a gloss, or say what it does first |
| `plain-density` | major | more than 2 unexplained terms per 100 words in a paragraph | explain or cut some |
| `plain-sentence` | minor | a sentence over 35 words | split it |
| `plain-symbol-lead` | minor | a sentence starting with math | open with a word |

The term list and per-block waivers live in
`scripts/data/plain-voice-jargon.json`. A waiver names the term and the
reason (for example, a term that is itself the name of a caveat); waivers
are reviewed like any content change. The check measures, it does not judge
tone: the agent still reads the block against the five voice rules.

## Translations

A changed plain-voice block changes its gettext segments. Re-translate every
changed segment in every locale under `translations/`, and run the blind
round trip (back-translate without seeing the English, then adjudicate) as for
any agent-written content; record it in `translations/qa/roundtrip/`.
