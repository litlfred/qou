# The unpaired proton and neutron when touching nucleons are one word (2026-12-27)

Issue #18350, beans `qou-o16c`, `qou-r6r0`, `qou-8d6i`. No measured value is used. `p = q⁻¹`, `d = q + p`.
Files that are not in the repository are marked *project file*.

**Verdict.** With the rule litlfred adopted on 2026-12-27, 10:41 UTC (each connected cluster of touching nucleons is one word, for the first-principles derivation only), an unpaired proton
and neutron get **no pull of their own**. What comes out is an extra gain at `N = Z`, of size `(q − q⁻¹)²`, the same for odd-odd and even-even nuclei.

## Inputs, none derived here
1. The rule above. A cluster has energy `c f(2T)`, `f(n) = qⁿ⁺¹ + q⁻ⁿ⁻¹ − d`, with `c > 0` (first-principles chain, sections 5ac and 5af, *project file*).
2. A plain attraction between places, blind to isospin and label.
3. For the plain part only: `q = 1`, exclusion between nucleons with two labels, levels filled in order, first order.
4. The nucleus is one connected cluster, in the least isospin `T = |N − Z|/2`. Exclusion allows that isospin in every filling used here.

## Isospin part, for every q
The joint gain of the last proton and neutron is the double difference of the binding in `N` and `Z`. Lean: `OneWordUnpairedPair.lean`, commutative ring.

| Excess `\|N − Z\|` | Gain, in units of `c` | Theorem |
|---|---|---|
| `m ≥ 1` | `(d − 2)(qᵐ⁺¹ + q⁻ᵐ⁻¹)` | `gain_succ` |
| 0 | the same expression at `m = 0`, plus `(q − q⁻¹)²` | `gain_zero` |

It has no argument for whether `N` and `Z` are odd. It is positive for every `q > 0` other than 1 (`gain_pos`).

## Plain part, by hand
Let the last proton and the last neutron be in different orbitals. They are different particles, and the plain attraction does not change isospin, so there is no exchange term between them. Their gain is the direct integral,
with either total label and in every parity of `N` and `Z`. So the plain part adds no odd-odd term.

**The two labels stay level, to all orders (by hand).** The plain attraction and the energy of motion do not read the label, so protons and neutrons can have their labels turned separately. On states of least isospin with `N ≠ Z`
the isospin energy is one constant while the nucleus stays connected. This takes for granted that exclusion allows both labels when the nucleons are in several places. So an unpaired proton and neutron with total label 0 and with total label 1 have the same energy. At `N = Z` this fails: label 1 goes with isospin 0 and label 0 with isospin 1
when the two are in one orbital.

## Beyond first order: a small exact test, not a proof
`second_order_check.py` (*project file*): four kinds of nucleon on an open chain of 6 or 7 places, motion 1, an attraction `u` blind to the kind (in one place, or between neighbours), with or without a trap. Exact lowest levels for 2 or 4 neutrons
plus a last pair. Not preregistered, double precision, one dimension. `S` = gain in odd-odd plus gain in even-even minus the two gains in odd mass number, for one pair of orbitals.

* `S` has no part linear in `u`, which agrees with the first-order result.
* From `u = 0.1` to `0.4`, `S/u²` lies between −0.002 and +0.0045, and its sign depends on the size, the trap and the attraction. `S` is then at most about 1.2 % of the gain itself. At `u = 1` it is positive in all four cases, about 7 to 18 % of the gain.
* The odd-odd gain alone against the mean of the two odd ones also changes sign between cases.

So second order gives no pull with a fixed sign for `N ≠ Z` in this model. This does not cover three dimensions or a cluster that breaks apart.

## What this replaces
`2026-12-27-one-strand-bond-between-nucleons.md` found an extra pull `g b K/2` from the exchange of orbits. It needs an isospin energy that depends on the distance between the two nucleons. Under the cluster rule that happens only when the cluster
breaks apart. In a nucleus that stays connected, the isospin energy sees the total isospin only, and that pull is zero. It stays valid for the earlier assumption, a bond of its own for each pair, which the rule replaces.

## What is left
* Second order: fluctuations in which the cluster breaks, or nucleons change orbital. The shell closure thread found that such pair moves gain most at `N = Z`. For `N ≠ Z` the small test above shows no fixed sign. They do not split the two labels while the nucleus stays connected.
* The scale: `c` against the plain strength and the energy of motion. All open in the first-principles chain.
* If neither second order nor the cluster edge gives a pull for `N ≠ Z`, one needs an energy that reads the label of the pair. Nothing in the chain has one, and that thread now lists it as a missing statement.

## Literature
Not searched for this note. A cusp at `N = Z` is known as the Wigner energy; the name is used only for orientation.
