# Preregistration: two-sided blocked-BCS Q_beta- (bean qou-ik28, follow-up)

Written 2026-12-13, before any run of the arms below. It follows the scope-(a) negative
in `docs/audits/2026-12-13-blocked-quasiparticle-qbeta.md` (arms B1/B2), where only the odd
species was made microscopic and the even species kept the smooth four-parity cost.

## Hypothesis

The B1/B2 loss came from shell structure entering one side of Q only. If every species,
even or odd, takes its pairing term from the same window BCS, shell bumps should largely
cancel between parent and daughter.

## Definition (no fitted numbers)

For a species count M >= 3 at mass number A, take the window of 21 levels of the model's own
spectrum (`unit_doublets_98`, hw(A) (e0 + beta2 q_split); beta2 = 0 for spherical) centred at
c = (M-1)//2, as in B1/B2. E(n) is the window energy: constant-G BCS for even n, and for odd
n the lowest blocked-quasiparticle energy over the four levels nearest the Fermi level. Then

    Delta3(M) = (-1)^(M+1) [ E(M) - (E(M-1) + E(M+1)) / 2 ]

(Satula-Dobaczewski-Nazarewicz 1998). For odd M this reproduces the B1/B2 staggering exactly.
G is the model's `get_ln_sph(M_even, A)["g_pair"]`, with M_even = M for even M and M-1 for
odd M, as in B1/B2.

The smooth four-parity model splits as +pu/2 per even species and -pu/2 per odd species.
The two-sided arms replace each species' term:

    even M: correction (Delta3(M) - pu) / 2
    odd M:  correction (pu - Delta3(M)) / 2

Applied to bindings and to the Q_beta parent and daughter, as in B1/B2 (Q_beta uses the
shared-core midpoint beta2).

## Arms

- B0: control, the #13354 arm_1 model (unchanged).
- B3: two-sided, spherical levels.
- B4: two-sided, Nilsson-split levels at the model's beta2.

## Criteria (stated now)

- P1: the 1,009-transition median |dQ| for B3 or B4 falls below B0 (444.540 keV).
- P2: the odd-A and ee->oo class medians both fall below B0.
- Target: below 200 keV (bean qou-ik28).
- No collateral: the binding median (2,548) rises by at most 0.05 percentage points.

fitted_parameters = 0, selected = "none". Inherits the model's named choices (D_N = 11/500,
the N50 choice; A_ref = 150, the N52 choice). Scope (a) whatever the outcome.
