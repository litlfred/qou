# Is 9 colour counted over the ticks of the clock?

Date: 2027-01-02. Status: research note, draft. Work item `qou-vwl3`. No page text, no measured value.
It continues `2027-01-02-nine-as-a-gear-with-carry.md`.

Owner, 2027-01-02, on the sentence that no operation in the book takes a state from one value to the next: "yes it does T the time".

Words of the book (`def:categorical-time`): one *turn* of X is its time operator T_X; the *clock* is n -> T^n; the *meeting time* of X and Y is their double braiding.

The calculation under test (swarm manager): T on the adjoint of a strand of degree r is q^(2r). Adding N ticks gives q^(r(N-1)) [N]_(q^r). Times the trace [r] of one strand this is [rN], up to that power.

## 1. Rules, fixed before the checks

It is **derived** only if all hold, for general r and N:

- **T1.** The step q^(2r) is a value of T that does not depend on a normalisation.
- **T2.** The book says that a generation, of quarks and of leptons, is a tick of that object.
- **T3.** The object that ticks is the one whose trace [r] is taken, or a rule joins the two.
- **T4.** A rule adds the ticks, each with weight 1.
- **T5.** The clock stops after N ticks by the axioms.
- **T6.** The same rule gives [rN + 1] and the factor q.

The power q^(r(N-1)) is reported, not chosen. T2 is tested on the book's own words for leptons and quarks, and no charged strand is left out of the sum.

Known before this commit: the calculation above, and the value q^(2r) from the checker. The general formulas for T on W were worked out by hand while writing the rules.
