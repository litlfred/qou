# The 1/N_c^2 two-body operator cannot fix the magnetic/axial ratio by symmetry

Follows `2026-12-05-shared-coupling-ledger.md` (G gap 5.2 % inside the 1/N_c^2 band). Date 2026-12-05.
Not Lean-checked; the argument is representation-theoretic and short.

## Literature (read first)
Dashen, Jenkins, Manohar, hep-ph/9405431 and hep-ph/9406209: the isovector moment and the axial
coupling are built from the same spin-flavour operators (one-body `G`, then 2- and 3-body terms
such as `{J^2, G}`, suppressed by 1/N_c and 1/N_c^2), each with its own unknown coefficient.

## Argument
1. In the ground-state spin-flavour space the nucleon is the unique `(1/2,1/2)` multiplet
   (multiplicity one; the same holds in the `U_q(su_2) x U_q(su_2)` setting).
2. By Wigner-Eckart, every rank-`(1,1)` operator, whatever its body number, has ONE reduced
   matrix element on that multiplet. On the nucleon, `J^2 = 3/4` is fixed, so `{J^2, G}` and the
   other 2/3-body terms act as number multiples of the same structure.
3. So the isovector magnetic and the axial operators differ on the nucleon only by their
   reduced elements `c_mag`, `c_ax`. Symmetry gives `c_mag/c_ax = 1` at N_c -> infinity and
   nothing at 1/N_c^2: the observed ratio 1.0522 (needed G gap) is a dynamical number.

## Verdict (scope-(b), invariant: multiplicity one + Wigner-Eckart)
No two-body (or three-body) spin-flavour operator can derive the gap; adding one only adds a free
coefficient, which would be a fit. Only a dynamical derivation of `c_mag/c_ax` would do, and the
corpus has none. `SharedGWithinLargeNcBand` is therefore the strongest honest hypothesis, and the
ratio stays an open input. Caveat: excited `(1/2,1/2)` states mixing (Roper-type) breaks
multiplicity one outside the ground-state space.
