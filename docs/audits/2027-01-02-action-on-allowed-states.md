# The action on the states that exclusion allows, for q other than 1

Date: 2027-01-02. Status: research note. Thread "Find what pays for a nuclear bond". It continues `2027-01-02-whole-braid-action.md`. No page text, definition or number changes, and no measured value is used.

## 1. Plan, written before the computation

**Question.** At q = 1 swaps are cheap only through states that exclusion forbids. Does a bond remain at q other than 1 when only allowed states are counted, and separate pieces multiply?

**What "allowed" can mean.** `2027-01-02-one-factor-exchange.md` (branch `claude/one-factor-exchange-2027-01-02`) shows that two wishes exclude each other for q > 0, q not 1. Both are tried.

- **A. Separate symmetries.** The crossing of two quarks is the product of the crossings of colour, isospin and spin. A pair is allowed when it lies in a sector antisymmetric as a whole: AAA, ASS, SAS, SSA. A state of n quarks is allowed when it lies in the largest subspace that all crossings keep and in which every neighbouring pair is allowed. Spin is tried in both directions (ratio q^-2 and q^2).
- **B. One factor.** One strand of rank 12 with its standard crossing. Allowed states are those where every crossing acts by the antisymmetric factor.

**Value.** The mean of the word over the allowed states of a connected piece; pieces multiply. The count of states is also reported without division. Trace as cost and as weight are both read. A crossing has any price from zero up, or crossings are counted first. All signs of crossings are allowed, and positive ones only is the second case.

**What I expect, before the computation.** In B every crossing is a number, so a word is seen only through its number of crossings counted with sign. In A I expect the same, because all allowed factors have one sign: two positive self-adjoint operators with the braid relation should be equal. If so, no word gains more by joining nucleons than by the same crossings inside one nucleon.

**To compute.** In A, the number of allowed states of three and of six quarks at q other than 1, in exact arithmetic, for each choice of spin direction. Nothing is chosen by how the pattern comes out.
