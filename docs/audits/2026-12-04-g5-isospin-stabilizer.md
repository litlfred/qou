# G5: the maximal-stabilizer argument does not fix the isospin state (findings)

Issue #11207. Preregistration: `docs/audits/2026-12-04-g5-isospin-stabilizer-preregistration.md`
(committed before the probe ran). Probe:
`computations/probes/g5_isospin_stabilizer/g5_isospin_stabilizer_probe.py` (exact sympy, no
floats, no measured values in the computation). Lean: `QOU/Nuclear/IsospinStabilizerG5.lean`.

## Verdict

**Negative, scope (a) for the selection rule, scope (b) for two structural ties.** Maximal
stabilizer gives criticality (Michel 1971, Palais 1979), never the ground state. In the p-shell it
selects no isospin that Wigner's most-symmetric spatial diagram plus Pauli has not already
selected, and where it could have said something new it gets the spin wrong. G5 stays where PRs
#11188 / #11199 left it: conditional on the exchange sign (`SpinReadingPShellPair`, no instance).

## Results (all five preregistered predictions held)

| | finding | label |
|---|---|---|
| P1 | At `T_z ≠ 0` the isospin factor's projective stabilizer is `U(1)` for every `T`. The isospin factor cannot discriminate `T` for any `N ≠ Z` nucleus. | Derived (standard SU(2) fact) |
| P2 | Odd `A`: every allowed state ties at `U(1) × U(1)`. | Derived |
| P3 | Odd-odd `N = Z` (A = 2, 6, 10, 14), Wigner's `f`: the allowed channels are `(S,T) = (1,0)` and `(0,1)`, both with stabilizer `N(U1) × SU(2)` up to the swap. Tie. This is exactly the spin/flavour swap of PR #11199, so breaking it IS gap A. | Derived (scope b: the tie is the spin–isospin swap) |
| P4 | Even-even `N = Z` (A = 4, 8, 12, 16): `(0,0)` is the only allowed channel, `T = 0`. | Reading (rests on Wigner's `f`, i.e. on an attractive spatial-exchange sign) |
| P5 | Even `A`, `T_z ≠ 0` (10 isobars): unique `T = |T_z|` in all 10, but the allowed set in Wigner's `f` already has a single `T` in every one. | Reading |

Counts, Wigner's `f`: 30 isobars; 26 have a unique `T`, all `T = |T_z|`; **in 0 of 30 does the
stabilizer remove a `T` that `f` + Pauli left in.** The four non-unique cases are the P3 ties.

Without Wigner's ordering (all Pauli-allowed `f` together), the rule does say something new, and it
is wrong:

* `N = Z` odd-odd (²H, ⁶Li, ¹⁰B, ¹⁴N): it selects `(S,T) = (0,0)` with full `SU(2) × SU(2)`
  stabilizer, carried by a less symmetric spatial diagram (²H, ⁶Li: `[1,1]`). The `T = 0` is
  right; the spin `S = 0` is wrong for all four (their ground states are `S = 1` dominated). So as a
  selection rule it is refuted, scope (a): the stabilizer alone, without an energy sign.
* `T_z ≠ 0`: 10 isobars tie between `T = |T_z|` and higher `T` (e.g. ¹⁰Be: `2T ∈ {2,4,6}`).

## What the Lean proves (`IsospinStabilizerG5.lean`, generic commutative ring)

* `tensorAct_singlet`: `g ⊗ g` multiplies the singlet by `det g`; `singlet_fixed_of_det_one`: every
  `SL₂` element fixes it. `tripletPP_not_fixed`: `|pp⟩` is not fixed by all of `SL₂`.
* `invariantH_comm`: `H(a,b) = a + bP` commutes with every `g ⊗ g`.
* `invariantH_singlet`, `invariantH_triplet`: singlet and `|pp⟩` are eigenvectors of every
  `H(a,b)`, eigenvalues `a − b`, `a + b` (the criticality).
* `singlet_lower_iff`, and its operator form `invariantH_singlet_below_iff`: singlet below triplet iff `0 < b`; `both_orders_occur`. The order is the sign
  of the exchange coupling, not a symmetry fact.

No conjecture class is added and no ACCURACY row becomes Conditional: nothing here is wired.

## Where this leaves G5

The only premise that moves G5 is still the sign of the exchange coupling on the s-wave pair, i.e.
which of `(1,0)` and `(0,1)` gets the larger weight (P3). PR #11199 found no identity junction word
up to 10 vertices that is right under both readings; this test shows symmetry cannot supply the
sign either. Wigner 1937 and Franzini–Radicati 1963 already state `T = |T_z|` as a consequence of
an attractive spatial force, with the symmetry-energy coefficient fitted; nothing here improves on
that.

## Literature

Michel, C. R. Acad. Sci. Paris 272 (1971) 433–436; Palais, Comm. Math. Phys. 69 (1979) 19–30;
Wigner, Phys. Rev. 51 (1937) 106 (`wigner1937`); Franzini & Radicati, Phys. Lett. 6 (1963) 322.
Library grep for Michel / Palais / supermultiplet: no holdings.
