# How strong is the neutron-proton pair near the Fermi level?

Bean `qou-f3mi`. `prop:wigner-term-range-active-orbitals` says: if each shared orbital adds a fixed energy, a Wigner term that acts only near `N = Z` needs a strength that follows the Fermi level. This note asks where such a strength could come from.

**Answer.**

1. The strength does not have to follow the Fermi level. If a pair may move from one orbital to another and back, **exclusion alone** makes the pair energy largest at `N = Z`, with one strength for all orbitals and any list of levels. Proved.
2. For a contact force and waves, the strength is the same for all orbitals. Proved.
3. The isospin energy of one braid word gives no strength for each orbital. Proved.
4. The size of the strength, the levels and the validity of second order are not derived.

Lean: `folio/quantum-observable-universe/lean/QOU/Nuclear/PairBlockingWigner.lean`, over an (ordered) commutative ring, no measured value. No paper text and no scored value was changed.

## 1. Setting

Protons fill the orbitals below `z` and neutrons those below `n`, two of each in an orbital, with `z ≤ n`. There are `M` orbitals. A neutron-proton pair sits in one orbital. The force moves it from orbital `i` to orbital `j` with the strength `g`. To second order this releases

    w(i,j) = g² / (ε_j - ε_i),

up to a common factor. The pair must start in an orbital that is full of both kinds, `i < z`. It must go to one that is empty of both, `j ≥ n`. The orbitals between `z` and `n` are full of neutrons and are of no use at either end. The total is

    S(z, n) = Σ_{i<z} Σ_{n≤j<M} w(i,j).

## 2. The energy is concentrated at `N = Z`

On an isobar, one step towards `N = Z` takes `(z, n+1)` to `(z+1, n)`. It releases (`gain_step`)

    Σ_{n≤j<M} w(z,j) + Σ_{i<z} w(i,n).

- Every step releases energy (`step_pos`).
- The steps **grow** towards `N = Z` (`step_mono`, `step_strict`). The growth from one step to the next is at least the two weights of the closest new moves.
- This needs only that a smaller gap gives a larger weight. Weights from any increasing list of levels have this property (`weight_mono`).

By the symmetry between protons and neutrons, the energy rises on both sides, so it has a cusp at `N = Z`. For `M = 40` equally spaced orbitals, half of them full, the steps are

| Step in `N - Z` | 4 to 0 | 8 to 4 | 12 to 8 | 16 to 12 | 20 to 16 |
|---|---|---|---|---|---|
| Relative size | 1 | 0.64 | 0.49 | 0.39 | 0.32 |

So the term has no sharp end. It fades, and its width follows from the levels. It is not a further number.

This does not contradict the proposition in the paper. There each shared orbital counts for itself, and the energy depends on `min(z, n)` only. Here it depends on both `z` and `n`.

## 3. One strength for all orbitals

Take orbitals `φ` with partners `φ'` such that `φ φ' = 1` at every place. Waves on a finite lattice with periodic edges are of this kind, with the opposite wave as partner. A contact force of strength `g₀` for each place then has the same matrix element between any two pairs, the number of places times `g₀` (`uniform_element`). With normalised waves this is `g₀` divided by the number of places. For the orbitals of a finite nucleus the strengths differ.

## 4. The isospin energy of one word is of another kind

The energy thread has adopted one braid word for a bound nucleus, with an energy that depends on the total isospin only. Its step on an isobar depends on `N - Z` and not on the orbital. An energy for each shared orbital gives the opposite: a step that depends on `z` only. The two agree only if all steps are equal, and for `q > 0`, `q ≠ 1` they are not (`isospin_step_ne`). The difference is `(q - 1/q)² (q + 1/q)(q⁴ + q⁻⁴)`.

That energy also grows with `T(T+1)` and faster, so its steps are **smaller** near `N = Z`. By itself it has a linear part in `|N - Z|`, but its steps do not grow towards `N = Z`.

## 5. What is still open

- **The strength `g`.** In the energy chain, touching nucleons of isospin 0 release `6 + u` and those of isospin 1 release `u - 2`, in units of `(q-1)²` near `q = 1`. This holds as a force with a range only under the cluster rule, which is not adopted. `u` has no derived value.
- **The levels.** They need the energy of motion `K`, which is not derived either. Second order gives a size `g²/K`, so only that combination matters.
- **Second order.** It is right for `g` small against the level spacing. A strong pair force needs a full solution. On one shell with equal levels this is known: the energy contains `T(T+1)` (`prop:isovector-pairing-isospin-energy`).
- **Other moves.** Two nucleons can also move to two different orbitals. Then protons and neutrons are blocked separately, and the argument above does not apply. Pairs of like nucleons are also separate. Their energy is a function of `z` plus one of `n`, and this gives no cusp.

No comparison with measured values was made. Without `g` and the levels there is nothing derived to compare, and choosing them by the error would be a fit.

## 6. Literature

The idea is known in nuclear physics. Satuła, Dean, Gary, Mizutori and Nazarewicz (arXiv:nucl-th/9702054) trace the Wigner term to the isospin-0 part of the force and speak of the phase space for scattering neutron-proton pairs in identical orbits. Satuła and Wyss (arXiv:nucl-th/9608041) suggest isospin-0 pairing as its origin, in a mean-field model. Both were looked at on 27 December. I did not find the statement of section 2, for arbitrary levels, but the search was short.
