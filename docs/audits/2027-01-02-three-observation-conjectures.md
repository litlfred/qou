# Three conjectures in the observations chapter (2027-01-02)

After the owner's "keep deriving. formalize and close gaps" (2027-01-02 01:19:56Z). No measured value is used, and no
alternative is preferred by its miss. The rule of 2027-01-01 applies: a choice becomes a definition, a reading a remark.

| Conjecture | Verdict | Proved now | Left over |
|---|---|---|---|
| `closes-only-on-zero-weight` | A definition | The cells with an invariant state are the empty and the complete one (already `prop:invariant-cell-empty-or-full`). With spin alone a pair closes | Which symmetry group decides |
| `layer-spacing-law` | A definition (a choice) | What the law says: 12a grows by the same amount from layer to layer. Every pair of constants has a ladder | The two constants |
| `n-v-leading-order-derivation` | A remark (a selected closed form) | For every prefactor there is exactly one depth that fits within one factor q | Both integers, 120 and 90 |

## 1. Bond loops close only on a singlet

The page never says what it means that the loops of a cell close. If a cell closes when its antisymmetric state is fixed
by all maps of determinant one, the statement is already proved on main, and `closesOnlyOnZeroWeight_invariant` is an
instance of the Lean class. So nothing is left to conjecture: the sentence defines when a cell closes.

The choice sits in the group. With SU(4) only the complete quartet closes. Spin rotations alone mix p↑ with p↓ and fix
the state of that pair (`BraidKnotOctonion.ExteriorPair.pair_fixed`), so with that group two nucleons would close.

The reading that a closed cell changes the share of its bonds stays where it is, in `conj:quartet-bonds-close-loop`.

## 2. The layer-spacing law

`exists_layerSpacingLaw_iff`: some constants c₀, w satisfy the law exactly when (n + 2)ω_n grows by the same amount from
each layer to the next. So the law restricts the ladder from the third layer on, and it does not say what ω is.
`layerSpacing_exists`: when every n + 2 is invertible, each pair (c₀, w) has such a ladder.

No premise on main gives the law. The Fermi-spacing definition forces w = 0
(`PauliLadderSpacingFreedom.layer_width_eq_zero`), while the instance that was scored has c₀ = 0 and w ≠ 0. On one
ladder the two exclude each other, so the law is an alternative choice. No row of the accuracy tables uses it today.

## 3. The closed form N_v = 120 q⁹⁰

Given v = 40 q⁹⁰(1 + e) m, the count N = 3v/m is 120 q⁹⁰(1 + e), for every e (`n_v_leading_order`). The Lean no longer
carries the bound 6/1000 on e, which came from the measured value.

`depth_exists_unique`: for q > 1, every prefactor c > 0 and every count N ≥ c there is exactly one depth n with
c qⁿ ≤ N < c qⁿ⁺¹. So a depth that fits within one factor q exists for every prefactor, and the fit of one pair of
integers does not support that pair. The depth 90 is already recorded as a selected value, and the symmetric-group
action on the trace does not select 120 (`prop:trace-fixing-symmetric-group-action`).

The page also says that the closed form is "optimal among non-circular closed forms". Nothing on main supports that
sentence, and it is a statement about fit.

## Literature

The exterior powers of the fundamental of SU(4) and their invariants are textbook (Fulton and Harris, Representation
Theory, §15). The spin–isospin group is Wigner's (Phys. Rev. 51 (1937) 106). Nothing is claimed as new mathematics.
