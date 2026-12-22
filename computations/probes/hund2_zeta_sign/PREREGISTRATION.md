# Preregistration: deriving Hund's second rule and the spin-orbit sign (bean qou-zf2b)

Written 2026-12-19, before the probe exists. This is a derivation probe, not a
new benchmark route. It changes no bar and no scored count of zf2b. If it
succeeds, a later preregistration may add a route whose H2 status is
Conditional or derived instead of Selected input.

## Literature first

- Term energies of l^N within one configuration, as linear forms in the Slater
  integrals F^k, are classical: E. U. Condon and G. H. Shortley, *The Theory of
  Atomic Spectra* (1935), ch. 7 and tables; J. C. Slater, *Quantum Theory of
  Atomic Structure* vol. 2 (1960); G. Racah, Phys. Rev. 62, 438 (1942). For d^2
  the standard forms are E(3F) = F0 - 8F2 - 9F4 and E(3P) = F0 + 7F2 - 84F4,
  with F2 = F^2/49 and F4 = F^4/441.
- That Hund's second rule is not a theorem in general, and holds for p and d
  shells when the F^k ratios lie in the physical range, is the standard reading
  (Condon and Shortley; Slater 1960; also the review in
  R. D. Cowan, *The Theory of Atomic Structure and Spectra* (1981), §4 and §12).
- The sign of the one-electron spin-orbit constant: in the Pauli reduction of
  the Dirac equation, zeta_nl = (1/(2 m^2 c^2)) <(1/r) dV/dr>, which is positive
  when V increases with r (Cowan §10; Condon and Shortley ch. 5).
- Corpus: `computations/p_shell_term_ratio.py` (prop:p-shell-term-ratio) already
  builds determinant Coulomb matrices from Gaunt coefficients and Slater
  integrals with hydrogenic (Fock) orbitals; this probe reuses that method. The
  corpus has no atomic spin-orbit term (grep 2026-12-19: no Thomas, Pauli
  reduction or dV/dr block on atoms).

## Question 1: Hund's second rule from the Coulomb kernel

**Claim to test.** Within one configuration l^N (first order in the electron
repulsion), for l = 1, 2 and every N, the largest-L term among the largest-S
terms is the lowest of the largest-S terms, for every radial function, using
only that the interaction is the Coulomb kernel 1/r12 (the corpus's Green
function in d = 3).

**Method.**
1. Diagonalise the l^N electron repulsion exactly on the Slater determinants
   with M_L = L, M_S = S, using Gaunt coefficients (sympy, exact). Each term
   energy is a linear form in F^0, F^2, ..., F^{2l}.
2. For each pair (H2 term, other largest-S term), write the difference as a
   linear form and find the condition on the F^k for H2 to hold.
3. Test that condition against an inequality that holds for every radial
   function: for k' > k, the kernel ratio (r</r>)^k is pointwise decreasing in
   k, so F^{k'} <= F^k, and F^k > 0. State any extra inequality needed.
4. Check with hydrogenic 3d and 2p radial functions (exact rationals).

**Outcomes, fixed in advance.**
- (a) Derived: every needed condition follows from F^{k'} <= F^k and F^k > 0.
  Then H2 becomes Conditional only on "one configuration, first order", for
  the shells covered.
- (b) Narrowed: some condition needs more than that (a stated ratio bound).
  Report the bound and how much room hydrogenic orbitals leave.
- (c) Fails: some condition contradicts the kernel inequality. Report it.

## Question 2: the sign of zeta_nl

**Claim to test.** For a central potential V(r) produced by the nuclear charge
and any spherically symmetric electron density with total charge less than Z
inside every finite radius, dV/dr > 0 for all r > 0 (Gauss's law, with the
corpus's 1/r Green function). Exact check on hydrogenic densities.

**What this cannot do.** The step from dV/dr > 0 to zeta_nl > 0 uses the Pauli
reduction coefficient 1/(2 m^2 c^2) > 0, which is not in QOU. So the best
possible outcome here is that H-zeta narrows to "the spin-orbit term is the
Pauli term", not that it is derived. Reported either way.

## Rules

No measured value enters. Exact arithmetic only (sympy rationals, Fraction).
No fit. Every outcome is reported.
