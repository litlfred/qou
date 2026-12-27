# What a fixed inner state gives for the symmetry and pairing terms (2026-12-27)

Beans `qou-o16c`, `qou-r6r0`; issue #18350. Conditional. No measured value is used or compared. `d = [2]`, `e = q − σ`.

## Literature first

At `q = 1` an operator `a + b E` between nucleons, with `E = 1 − P_τ` and `P_τ` the exchange of isospins, is a mixture of an ordinary and an isospin-exchange (Heisenberg) force.
That such a force gives a term in `T(T+1)` is textbook. Neergård, *Pairing theory of the symmetry energy* (arXiv 0905.4095), and *Interpretation of the Wigner energy as due to
RPA correlations* (nucl-th/0201009) came up in a search on it; I did not read them.

## Inputs, none derived here

1. The two inner channels of each nucleon have equal weight and there is no interference between them. The thread "Derive a spin independent of isospin" gets this from
   a second label on each strand and exchange invariance. The averages 2/3 and 4/9, withdrawn on 26 December, return only under this input.
2. One bond per pair joins the facing strands, at first order.
3. The bond is an energy `−g V e` with `g > 0`. The action does not supply it.
4. For pairing only: nucleons exclude each other, `q = 1`, and each nucleon has an aether factor of its own. In one shared aether the label equals isospin.

## 1. Order of the two isospins, for every `q`

`QOU/Nuclear/BondIsospinOrder.lean`, commutative ring, `u (d² − 1) = 1`. Under input 1 the mean values follow from the four cells of `TwoNucleonBondCompression`:

* isospin 0: `d³/(4(d² − 1))` (`sum_zero`);
* isospin 1: `d(3d² − 4)/(4(d² − 1)²)` (`sum_one`);
* the difference is `d(d² − 2)²/(4(d² − 1)²)`, never negative for `d ≥ 0` (`order`, `sumOne_le_sumZero`).

The first two were found by the unpaired-pair thread by interpolation at six values of `q`. They are now proved for all.

## 2. Symmetry term

Let a pair of isospin 1 have value `a` and `E` the coefficient `b`. At `q = 1`, `a = 4/9`, `b = 1/9`. If all pairs have the same distance factor `D`, then for every state of total isospin `T`

`Σ (a + b E) = (a + b/2) A(A − 1)/2 + b (3A/4 − T(T + 1))`.

This is an identity of operators (checked numerically for 2 to 5 nucleons) and needs no exclusion. With input 3 it is an energy `+g b D T(T + 1)`: **positive, so it favours equal numbers.**
Counting pairs instead (`pair_sum`) gives the same in `(N − Z)²`.

So the sign that the Hamiltonian leaves open (`2026-12-26-two-nucleon-hamiltonian-levels.md`) is fixed for the *bond*, given inputs 1 to 3. The two are different operators. `L₂ − L₀` without the matter term puts isospin 1 lower, and the bond
puts isospin 0 lower. They cannot both be the whole energy with that sign.

With exclusion there is also an exchange part. Averaged over the second label it subtracts `a K/2` for a like pair and adds `b K/2` for an unlike one, so it has the same sign for equal `K`.
How `K` changes with `N − Z` is not worked out.

## 3. Pairing

The unlike pair gains `b K/2` from exchange (that thread's result; I recomputed the factor by summing over labels). Two like nucleons in one level have isospin 1 and value `a`, which is what every like pair in different labels has. So at first order the bond
gives no *extra* energy to a like pair beyond the count of pairs in one level. A like-nucleon pairing strength needs second order or the orbits, and does not follow.

## 4. What is still missing

* `g`, the energy of one bond, and `V`, its dependence on distance. Without them there is a sign and a form but no number.
* A reason for input 1 inside the paper's own postulates, and exclusion between nucleons at `q` not 1.
* Whether bond energies, which are net of motion by the ruling of 2026-12-24, already include part of this term.

No symmetry energy or pairing strength in MeV follows, and none is proposed.
