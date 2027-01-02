# How does a turn become an energy?

**Thread:** Find what pays for a nuclear bond. **Date:** 2027-01-02. **Before this:** `2027-01-02-what-tells-two-neutrons-from-the-deuteron.md` ("the split note"). Notes and Lean only: no page, number or named choice changes.

## 1. Plan and criterion (written before the work)

**Question.** A joined piece has a turn t, a power of q. Which function f(t) is its energy above the vacuum? The split note used several, and they disagree on which of the deuteron and two neutrons is favoured. Does the paper fix f, or is it free?

**What counts as fixed.** f follows, up to the unit, from statements already in the paper: the clock, the time difference and the Reeb step, the categorical Hamiltonian and action, the trace, and the rule that turns a trace ratio into an energy. Each statement that is used is named.

**What counts as free.** Two functions that satisfy all of these statements and order the two pairs differently.

**Not used to decide:** which nuclei bind under a given f. This was known for several f before this note, so the choice is made by the statements above only. Everything that comes out is reported, also if it removes the split.

**Candidates in the paper.**

- *Forward difference* t − 1: the time difference `d_T = T − id`, and the Reeb derivation.
- *Backward difference* 1 − 1/t: the form of ħ_q = 1 − q⁻¹.
- *Square* (t − 1)²: the Hamiltonian is quadratic in the Reeb term.
- *Rotational term* [j][j + 1]ħ_q of `def:q-energy`.
- *Logarithm,* that is the exponent: `prop:binding-functional-is-the-log`, because energies of independent pieces add and trace ratios multiply.

**Questions.** (1) Which of these are energies that add over independent pieces? (2) Does adding fix f? (3) Is such an energy never below the vacuum? (4) What does each candidate give for two to five nucleons?
