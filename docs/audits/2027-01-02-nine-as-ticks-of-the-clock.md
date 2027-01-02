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

The rules were committed in 0dce1d5529.

## 2. Answer

**Selected, not derived. It is the best of the readings so far**, because the step q^6 is a value of T and not put in. T1 holds. T2, T3, T5 and T6 fail, and T4 is a choice.

The owner's correction is right for ticks: n -> T^n leads from one value to the next, from T^n to T^(n+1). My sentence holds only for channels: T commutes with every morphism, so it moves no state from one channel to another.
This removes one failure of the gear. Ticks of one object all have the same colour, so "10, 8 and 1 colours" is no objection here.

## 3. What holds

- **T1.** T on the adjoint of W is q^(2r). A second time operator for the same braiding differs by a factor that multiplies over tensor products (`prop:categorical-time-calculus`, item 6). On W it is a number c, on W* then 1/c, and on the adjoint, which lies in W x W*, it is 1. So this value has no freedom once the braiding is fixed. The reversed braiding gives q^(-2r), so the direction is a choice.
  It is also the ratio of the two values of the meeting of W with W*, adjoint against vacuum.
- **The count.** [r] (1 + T + ... + T^(N-1)) = q^(r(N-1)) [rN], for all r and N. N need not equal r. For r = N = 3 this is q^6 [9].

## 4. What fails

*T2, quarks.* The page on the quark says: "No crossing of a braid word carries the generation index, and neither does the label W x F; it is recorded on the strand." The index is that of the lepton from which the quark descends. So no quark generation is a tick of a colour object.

*T2, leptons.* Consecutive generations differ by s_0^2. That is the meeting of two weak strands, not one turn T of one object. Its values are q^2 and q^-2.
The step from one generation to the next tends to q^2. The q^4 is the ratio of the two values, not the step.

*Two ways to general degree.* For the weak strand, V and its dual V* are isomorphic, so "V meets V" and "V meets V*" are the same. For W they differ: W with W has the ratio q^4 for every r, W with W* has q^(2r). The book's word gives the first. The reading needs the second.

*T3.* The trace [r] belongs to W, the tick to the adjoint. A strand W in a loop ticks by its own T, which is q^((r^2-1)/r), so q^(8/3) for r = 3. This is never q^(2r). If the adjoint itself is traced, the count is [r-1][r+1], so [2][4] for r = 3, and not [3].

*T4.* The sum over ticks is the trace of diag(1, T, T^2) on three copies. One can write it, but the book has no rule that puts it into the loop of a photon. Symmetric ticks -1, 0, 1 give [9] without the power q^6. So that power is also a choice.

*T5.* The clock runs over all integers. That there are three generations is axiom S2. The owner accepts this (2027-01-02), so it is no objection, only an input.

Physics and the equal weights are treated in `2027-01-02-nine-as-a-body-of-weak-strands.md`: they speak against this reading.

*T6.* One more tick adds r, so it leads from 9 to 12 and not to 10. The power q^(r(N-1)) is q^6 here, and it is q for no r > 1 and N > 1. So it is not the missing factor.

*The whole sum.* Take all strands of one family, the neutrino of the lepton doublet included (the rule in section 1 says "charged"; with charged ones only the sum is 42). Let colour tick by q^6, also in the quark doublet, which could as well tick with V by q^4. Let the weak doublet alone tick by q^4, and a strand without V and W not at all:
[2][9] for the quark doublet, 2 [9] for the two antiquark singlets, [6] for the lepton doublet, 3 for the charged singlet, up to powers of q. At q = 1 this is 45 = 15 x 3.
The [9] is the part of one colour strand. To keep only that part is a choice.

## 5. What would close it

A rule of the book in which a quark generation is one meeting of its colour strand with the dual strand, for example through a gluon. That replaces "recorded on the strand". It would give T2, and perhaps T3. T4 to T6 would remain.

## 6. Limits

Script: `scripts/clock_ticks_check.py`, exact, r = 2 to 7 and N up to 6. The value q^((l, l + 2 rho)) of T is standard, cited from memory. General statements by hand, not in Lean. Pages read: `def:categorical-time`, `prop:categorical-time-calculus`, `prop:generation-twist-trace`, `prop:lepton-connector-monodromy`, `def:quark`, `prop:quark-word-mass-determinant`. Text search found no sum over generations as ticks.
