# What the symmetry energy rests on: proved links and assumptions (2026-12-24)

Beans `qou-o16c`, `qou-r6r0`; issue #18350. Written after the owner's message of 2026-12-24, 07:39:36Z: *"I don't understand where you are guessing terms
from. This all seems haphazard of looking for where to fix terms, finding new ones etc. Rather this all should be derived. You are not starting from
first principles."*

**Verdict: the symmetry energy is not derived.** Four calculations gave 15.9, 16.9, 20.2 and 32.6 MeV from the same bond weights. They differ only in the
rule for which nucleons share a bond and with which shape. The model has no operator that fixes this rule, so each value rests on a choice. No
further variants will be tried. The work continues on the operator.

## Assumptions behind each value

| # | Assumption | 15.9 | 16.9 | 32.6 | Status |
|---|---|---|---|---|---|
| A1 | Bond energies already contain the motion | yes | yes | yes | owner's ruling, working conjecture |
| A2 | Nucleons fill free levels of a uniform gas, mass and Pauli rule as for free particles | yes | yes | yes | classical input, `conj:pauli-ladder-fermi-spacing` |
| A3 | Density of `r₀ = 1.172 fm`, one nucleon per site of spacing `3λ̄_π/2` | yes | yes | yes | working value; the mean-separation reading was rejected (07:25Z) |
| A4 | Pion and nucleon masses set the scale | yes | yes | yes | measured inputs |
| A5 | Pair weights `w_pn`, `w_like` from the braid trace are energies of neighbours, share `1/[2]` | yes | yes | yes | trace computed; its reading as an energy and the share are premises (`conj:bond-share-is-contact-count`) |
| A6 | Triangle and tetrahedron weights `w_face`, `w_tet` | yes | yes | yes | not derived |
| A7 | Triangles count with both kinds of nucleon, tetrahedra with two and two | yes | yes | no | production's rule, not derived |
| A8 | The motion at `N = Z` is shared equally by all pairs | total only | yes | touching pairs | follows for filled levels; which pairs count is a premise |
| A9 | First order: the attraction does not distort the filled levels | yes | yes | yes | approximation, size unknown |
| A10 | Bond law `−V₀ e^{−2r/λ̄_π}` acts at all distances | yes | no | no | premise B1 |
| A11 | Bonds ignore spin | yes | yes | no | production's counting, not derived |
| A12 | Bonds act only on nucleons alike in space, the same for cells | no | no | yes | reading of #13407, extended to cells without proof |
| A13 | Hinges and octahedra do not depend on `N − Z` | yes | yes | yes | not derived |

## What is proved

| Statement | Lean, any commutative ring unless noted |
|---|---|
| A uniform mixture depends on `N − Z` only through `(p − a)(N − Z)²` | `NetBondSymmetryTerm.mixture_energy` |
| Equal shares of motion leave that part unchanged; unequal shares add their difference | `uniform_share`, `unequal_share` |
| Letting the density adjust changes only the fourth order in `(N − Z)/A` | `relaxed_energy` |
| Filled, equally spaced levels give `D²` and no part linear in `D` | `PauliKineticSymmetryShape` |
| Two edge classes fix the two channel strengths, given contact states | `SpinIsospinEdgeChannelSplit.channel_split` |
| Averages over placements at fixed isospin replace `N` by `N + 1` | `IsospinSectorBondCount` |
| Tilted isospin: motion is never raised by the tilt | `CantedHopOverlap.motion_never_raises` (ordered) |

These are bookkeeping. None of them fixes an energy.

## An error in the pair weights that every value above uses

The ratio `w_like/w_pn = 0.788` is the source of the pair part. It comes from the braid word of two nucleons on six strands, each carrying a flavour
doublet, and an average over all states with the flavour of `pn` or `pp`. **Most of these states are not two nucleons.** Three doublets also form an
isospin 3/2 state, which is not a nucleon.

| | `pn` states | `pp` states | `pn` weight | `pp` weight | Ratio |
|---|---|---|---|---|---|
| All flavour states (production) | 20 | 15 | 0.0013557 | 0.0010684 | 0.788 |
| Both nucleons isospin doublets | 8 | 4 | 0.0002478 | 0.0010925 | 4.41 |

With the second set and a single nucleon also taken as a doublet, like bonds are the stronger ones, and the isospin 0 part of the pair has a negative
weight, −0.000598: it does not bind. So the order "unlike binds more than like", on which a symmetry energy from the bonds rests, comes from states that two
nucleons cannot be in. The probe `computations/probes/pair_word_two_nucleon_states/` rebuilds production's two weights to 11 digits by an independent
route before it restricts the states. It was a check for an error, so it was not preregistered. Double precision.

Limits: the word carries nucleons partly out of the doublet states (4.5 % of the norm), and the weight is a function of a trace and a squared norm, not
the energy of a state. So the second row is not a better weight. It shows that the present one does not describe two nucleons.

## What production's pair word fixes

**Correction, 2026-12-24.** This section and the error above are about the word production still computes with, `(σ₀σ₁⁻¹)³` on three pairs of strands
(`w_p2_chain`). They are not about the ruled bond `e = q − σ` (owner card 2026-12-07). For the ruled bond on two nucleons, and for the action's main term,
see [`2026-12-24-two-nucleon-bond-operator.md`](2026-12-24-two-nucleon-bond-operator.md).


- **Flavour:** yes, through the trace above, with the error just named.
- **Spin:** absent. The word acts on flavour only, so it says nothing about spin 0 against spin 1 (A11, A12).
- **Position:** absent. It has no distance and no motion (A8, A10).
- **Energy:** the weight is a nonlinear readout of traces. It is not an operator whose lowest value could be taken, so channel strengths and shares
  (A5, A12) cannot be read from it.

## The last variant, recorded as a failed test

`contact.py` (rule A12) gives 32.6 MeV in uniform matter and 23.6 MeV with pairs only. Its predictions L1 to L3 held, but they were not blind. Scored with
the rest of production unchanged (`score.py`):

| Symmetry term | Binding % | Beta % | Alpha % | Mean residual, A ≥ 200 (MeV) |
|---|---|---|---|---|
| Production | 0.54 | 12.0 | 17.9 | −30 |
| 16.9 MeV, spin ignored | 1.90 | 51.4 | 16.2 | −64 |
| Touching, pairs only | 0.59 | 56.1 | 22.2 | −8 |
| Touching, all cells | 2.31 | 173.6 | 37.2 | +57 |

S1 (beta below 30.4 %) failed. S2 and S3 held. No row is proposed for use.

## Pairing

The strengths 0.50 and 0.45 MeV rest on A1 to A6, on free sharing of a site, and on pairs being added to a filled sea. The like-nucleon bonds enter the
bulk through the average over filled levels, and pairing through scattering between levels. These are different matrix elements of one bond, so that
sum does not count a bond twice. Adding production's `3 w_tet/√A` on top would. No pairing strength is derived.

## The missing link

One operator on the states of `A` nucleons, obtained from the paper's postulates, whose lowest energy as a function of `N` and `Z` is the binding energy. It
has to settle, and not assume:

1. the motion of a nucleon (A2, A4) and the density (A3);
2. how the bond acts on spin, isospin and position of a pair (A5, A8, A10, A11, A12);
3. whether triangles and larger cells have an energy of their own, or only repeat pairs (A6, A7, A13).

Item 2 comes first for the symmetry energy. Production's pair word cannot supply it, because it has no spin and no position. With a pair operator on two
nucleons known, the like and unlike parts follow by calculation, and A8 and A11 or A12 are decided.
