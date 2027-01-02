# The action of whole braids for two to five nucleons (2027-01-02)

Bean qou-6ldx. Continues [the least-action passing rule](2027-01-02-least-action-passing-rule.md) and uses the weight of the note `2027-01-02-spin-from-the-action` (branch `claude/spin-from-the-action-2027-01-02`).
Research only: no page, definition or number changes. No measured value is used.

## Plan, written before the first run

**Words.** Nucleon `a` has the strands `3a, 3a+1, 3a+2` and its own word `(s s'⁻¹)³`. Nucleons stand in a row. Crossings are inserted only between neighbours, on the last strand of one and the first of the next. They may stand between any letters of the nucleon words.

- A junction has two inserted crossings with any signs, as in the 256 words for two nucleons. For three nucleons also one crossing in each of two junctions.
- Only inserted crossings are counted, called `n`.

**Value.** `V(w) = q^(−e/3) · colour(w) · isospin(w) · spin(w)`, with `e` the writhe, colour the character of the block `(A,A,A)`, isospin and spin the characters of the two-row blocks of total isospin and spin. Spin is read on the mirror word (*inverse*) and also on the word itself (*same*). Both are reported. `R(w) = V(w)/V(nucleons without inserted crossings)`, for the same totals. This is the trace over all states, not projected on nucleons.

**Totals.** Deuteron kind: spin 1, isospin 0. Two neutrons: 0, 1. Three nucleons: ½, ½. Four: 0, 0. Five: ½, ½.

**Choices, all reported, none selected by the result.**

| Choice | Options |
|---|---|
| Order of comparison | crossings first; or a price `t > 0` for each inserted crossing |
| Trace | cost: least `tⁿR`; weight: largest `t⁻ⁿR` |
| Signs | all; or only positive inserted crossings |
| Loops | without and with one factor `1/[2]` for each component, for isospin and for spin |
| Rows | only words whose rows are not negative: colour `(A,A,A)` and all two-row blocks, for isospin and for spin |

**Questions.** For which `t` does a deuteron form and two neutrons do not? For those `t`: does a third nucleon add to a deuteron, does a fourth give more than two deuterons, does a fifth add to four? Nucleons in separate pieces have the product of the values of the pieces.

**Values of q.** 1.05, 1.11, 1.16. Floating point.

**Added after the first run** (three nucleons, `q = 1.11`, and the exact values at `q = 1`), before any run with four nucleons: one swap in each junction passes the rows for three nucleons, so for four and five nucleons also one crossing in each junction is used. Also added: three and four neutrons, with spin ½ and 0, because two neutrons
unbound does not say that more neutrons are. These were not in the plan.
