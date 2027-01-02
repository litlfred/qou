# What pays for a nuclear bond? (2027-01-02)

Bean qou-6ldx. Continues [neutral bonds from the fewest crossings](2027-01-02-neutral-bonds-from-least-action.md), which
leaves open why bonds form at all. No measured value is used, and no alternative is chosen by its number. Nothing in the
paper changes.

**Answer.** A gain decides the shape of the bonds by what it is counted on.

| The gain is counted on | Cheapest exchange | Status |
|---|---|---|
| each bond, whatever it carries | never neutral bonds on three nucleons: one loop of three strands does better | Lean |
| each crossing | the longest loops; a nucleon can have six bonds | Lean |
| each strand that changes its nucleon | below half a crossing nothing; above it every strand swaps with a strand of another nucleon, so all bonds are neutral and a nucleon has at most three | Lean |

The gain the paper already has, the logarithm of the trace, is of the second kind: it is counted on crossings. So it
does not give neutral bonds. The paper's own bond operator `e` does better: with a cost for each bond it pairs every
strand exactly once (section 3). The smallest missing premises are in section 4.

## Literature

- In the paper: `prop:bond-factor-tree-vs-cycle` (a bond that joins a fresh strand multiplies the trace by the same
  factor whichever strand it joins), `prop:binding-functional-is-the-log`, `rem:bond-log-ratio-is-a-free-energy`,
  `prop:bond-network-trace-lower-bound`. Lean `BondEnergyPerContact.two_full_bonds` (two bonds that share a strand are
  not both full). Audits: `2026-12-27-q-ilp-with-a-fixed-number-of-strands.md` section 3 (12 crossings apart, at least 16
  joined), `2026-12-27-one-strand-bond-between-nucleons.md`, `2026-12-27-contact-between-nucleons.md`.
- Outside: the bound of section 3 for bonds that share a strand is known. It is the star bound of Lieb and Mattis, stated
  as Theorem 8 of Parekh and Thompson, arXiv:2105.05698, who credit Anshu, Gosset and Morenz for its use. Lee and Parekh,
  arXiv:2401.03616, relate the same energy to matchings. No claim of novelty for the bound. The short search did not look
  for the statement with a cost for each bond.

## 1. Three ways to count a gain

An exchange is a permutation of the strands. It costs moved strands minus loops, in crossings. Lean:
`QOU/Nuclear/ExchangeGain.lean`, over any ordered commutative ring.

- **Each strand that changes its nucleon gains `b/2` crossings.** For `b ≤ 1` no exchange is cheaper than none
  (`strand_gain_small`). For `b > 1` the bound is `(1 − b)/2` for each strand, and it is reached exactly when every strand
  swaps with a strand of another nucleon (`strand_gain_eq_iff`). So neutrality, the limit of three, and the use of every
  strand come together (`strand_gain_neutral`). If no such pairing exists, for example for an odd number of strands, the
  bound is not reached and nothing is said about the minimum. A swap inside a nucleon gains nothing, as it should.
- **Each bond gains `c`.** On three nucleons one loop of three strands makes three bonds for two crossings. Three neutral
  bonds need three. So as soon as the loop gains at all, `c > 2/3`, it does better than every exchange by swaps
  (`bond_gain_loop_wins`), and its bonds are not neutral. This is the worry of the earlier note, already with three
  nucleons.
- **Each crossing gains `a > 1`.** Then more crossings are better, and one loop through all strands has the most
  (`cost_lt_card`). On seven nucleons such a loop gives every nucleon one strand to and from all six others
  (`circuit_cost`, `circuit_six_bonds`).

## 2. The gains in the paper

| Gain | Counted on | Why |
|---|---|---|
| Logarithm of the trace, `B = −α log t` | crossings | each crossing that joins a new strand multiplies the trace by the same factor, whichever strand it joins. So the trace sees neither which nucleon a strand belongs to nor whether it already has a bond |
| The same, with the bond `e` in place of a crossing | bonds | the same theorem; the factor is the same for each bond of a tree |
| Energy per contact (`min(3, d)` bonds, production) | bonds | the limit of three is put in, not derived |
| Face and tetrahedron weights | groups of contacts | added to the bonds of a triangle; they do not tell a loop from swaps |
| Value of the bond `e` between two nucleons with fixed inner state | contacts | `a + bE` with `a`, `b` the same for every contact |
| Value of the bond `e` on two free strands | pairs of strands | section 3 |
| Action placed before crossings | not a gain of this kind | it prefers linked loops, and binds two neutrons as well (audit of 27 December) |

The rows of this table are read from the paper and the audits; only section 1 and section 3 have Lean proofs here. The
trace statement is for bonds that form a tree. A bond that closes a cycle has an extra term.

There is also a clash of sign. As a weight, each crossing counts `z < 1`, and short loops win. As a binding energy the
same factor counts `−log z > 0`, and long loops win. The argument for pairs from the weight `z` can therefore not be used
together with the logarithm as the binding energy.

## 3. The bond operator with a cost for each bond

Lean: `QOU/Nuclear/BondPairsStrands.lean`, at `q = 1`, over any ordered commutative ring. Strands have two states
(isospin). The bond is `e = 1 −` exchange, with value 2 on a pair of lowest spin. Let each bond gain `g` times the value of
`e` and cost `k`.

1. `n` bonds on one strand have total value at most `n + 1`, not `2n` (`star_le`). So the first bond of a strand is worth
   2, and each further one at most 1.
2. **For `g ≤ k ≤ 2g` no set of bonds, in any state, has lower energy than `(k − 2g)/2` for each strand**
   (`energy_ge`). Strands paired into pairs of lowest spin reach this (`pairs_reach`).
3. **For `g < k < 2g` every state that reaches it has exactly one bond on each strand** (`one_bond_each`).
4. The lower end is sharp: for `k < g` a ring of four strands with two bonds each does better (`ring_lt`). For `k > 2g`
   no bond pays.

*Why.* Count each bond from both ends. A strand with `n` bonds then gains at most `g(n + 1)` and pays `kn`. For `k > g`
that is best at `n = 1`.

So one bond for each strand need not be assumed. A nucleon with three free strands then has at most three bonds, and the
gain grows with the number of strand pairs, as section 1 requires. This is the third row of the first table, with an
energy from an operator the paper has.

**With the inner state of the nucleon fixed it fails.** There the bond acts on two nucleons as `a + bE`, with values 2/3
and 4/9 at `q = 1`, so `a = 4/9`, `b = 1/9`. The same theorem, with nucleons in the place of strands, `k − ag` for `k` and
`bg` for `g`, gives exactly one bond for each *nucleon* when `5g/9 < k < 6g/9`. This window does not meet `g < k < 2g`. So
the limit of three needs strands that are free to pair outside the nucleon.

## 4. What is still missing

1. **A cost for each bond between `g` and `2g`.** The crossings give a cost, but the paper does not fix `g` against it.
   This is one inequality, not a number to fit.
2. **That a strand is free to pair.** What it costs to open the nucleon is not counted. It adds to the energy side and can
   only make bonds harder.
3. **Which pairs.** The theorem does not stop two strands of one nucleon from pairing with each other. If that is allowed,
   the nucleon does this first. The bonds must be restricted to different nucleons, or the inner energy of the nucleon
   must be part of the count.
4. **General `q`.** Section 3 is at `q = 1`. There a bond joins any two strands. For `q ≠ 1` a bond between strands that
   are not neighbours depends on a choice of over or under.
5. **Two neutrons.** The pairing is by isospin of strands, so it does not by itself separate the deuteron from two
   neutrons.

Premises 1 to 3 together replace two assumptions of the bond limit: that each strand has one bond, and that all strands
are used when a full pairing exists. They do not give the even split `min(1, 3/d)`.
