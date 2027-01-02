# Every pair meets once: what the torus knot T(t, 2t-1) exchanges, and at what cost

Date: 2027-01-02. Status: research note, draft. Work item `qou-vwl3`. No page text, no definition, no comparison with a measured value.

Owner, 2027-01-02, relayed by the swarm manager: *"and need to use torus knots computational mininial needs for maximum info transfer in general"* and *"prove for general model in QOU, not just SM"*.

## 1. Rules, written before the calculation

- **P1. Count.** For strands of degrees `t-1` and `t`, `N = 2t-1` letters, lines counted as 1: the pairs of letters, the steps between letters and the genera are treated for all `t`, in Lean.
- **P2. Map or count.** A crossing "stands for a pair" only if the pair can be read off the knot diagram: cut the thread at places the diagram itself names, and see which two pieces meet. If that works, a second question follows: are the pieces the *letters* of `V` and `W`? This counts only if the pieces can be told apart as `V` and `W` letters by the knot or by an axiom.
- **P3. The rule "most information for least computation".** *Exchanged:* each pair of pieces meets, once is enough. *Paid:* one unit per crossing. The rule is used as it stands: whatever meets all pairs at the least cost is admitted. Then I ask whether the torus knot is the only one. Controls: other torus knots with as many crossings as pairs, for all `N` up to 40; for `N = 5` all positive braid words with ten letters on 3 and on 5 strands; and other signs of the crossings.
- **P4. Neighbouring degrees.** Does the rule need them? Decided for two strands of any degrees.
- **P5. Compare** with the count of pairs of strands (`2027-01-02-least-action-and-pairs-of-strands.md`) and with the sum over linked loops, whose general form is `[4t-3][4t-2]`. Agreement at `t = 3` is called a reason only if an axiom asks for both.
- **P6.** No bracket `[n]` without a reason for the spacing `q^2`. No result is preferred because it gives 9 and 10.

*Known before these rules:* the manager's three counts and the idea of the rows; the target 9 and 10; and, in my head, that the thread of the usual diagram of `T(p,m)` falls into `m` pieces, and that two pieces meet according to their distance mod `m`. From a search result, seen before the rules: the petal number of `T(t, 2t-1)` is `4t-3`. Open to me: the controls in P3.
