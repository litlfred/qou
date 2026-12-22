# The photon mode norm 1/(2 omega) as a ring identity (preregistration)

2026-12-15, 11:55Z. Written and committed before any probe code or Lean for this item exists.
Structural-gaps dossier, gap 4 ("Photon mode norm 1/(2 omega)"), thread "Prove the photon mode
norm 1/(2ω)". Claim 3 of `computations/probes/lamb_photon_mode_lattice/FINDINGS.md` (PR 14420).
Tracking bean `qou-joo1` (the conjecture that supplies the mode lattice).

## Literature (first)
- One oscillator, H = (P^2 + omega^2 Q^2)/2 with [Q, P] = i (hbar = 1): the ladder operator
  a = (omega Q + i P)/sqrt(2 omega) has [a, a^dagger] = 1, the Fock vacuum is a|0> = 0, and
  <0|Q^2|0> = 1/(2 omega), <0|P^2|0> = omega/2, <0|H|0> = omega/2 (Dirac, Principles of Quantum
  Mechanics, sec. 34; Sakurai, Modern QM, sec. 2.3). Textbook; not new.
- Bethe 1947 (Phys. Rev. 72, 339): the vector potential of a mode carries 1/sqrt(2 omega V), so the
  squared dipole coupling carries 1/(2 omega); with the transverse sum and the 3D mode measure this
  gives 2 alpha/(3 pi) = 4 pi alpha x 4 pi/(2 pi)^3 x 1/2 x 2/3.
- Weyl law through the heat kernel: int d^3k/(2 pi)^3 e^{-t k^2} = (4 pi t)^{-3/2}; the
  converse direction (heat-kernel asymptotics give the density of states) is the Karamata
  (Hardy–Littlewood) Tauberian theorem (e.g. arXiv:2504.15551). Corpus: PR 14465 proves the
  lattice local CLT t^{d/2} K_{Z^d}(t;0,0) -> (4 pi)^{-d/2}.
- Corpus grep: no existing Lean for the canonical commutation relation, a Fock vacuum, or a
  vacuum variance (grep of `lean/QOU` for annihilation/creation/ladder/zero-point, 2026-12-15).

## Statement under test (ring-first)
A any ring, R a commutative ring, A an R-algebra; Q, P in A with QP - PQ = i (i in R, i^2 = -1);
omega in R. Write a := omega Q + i P and a* := omega Q - i P (the ladder operators times
sqrt(2 omega), so no square root appears). A vacuum is an R-linear phi: A -> R with phi(1) = 1,
phi(x a) = 0 and phi(a* x) = 0 for all x. No order, no square root, no division, no q.

## Predictions
P1 (variance, cleared). 4 omega^2 phi(Q^2) = 2 omega, for every such (R, A, phi): no hypothesis on
   omega. Hence 2 omega phi(Q^2) = 1 whenever 2 omega is a non-zero-divisor.
P2 (companions). 4 phi(P^2) = 2 omega and 4 phi(H2) = 4 omega with H2 := P^2 + omega^2 Q^2 = 2H;
   so phi(H) = omega/2 when 2 is invertible.
P3 (ladder algebra). a a* - a* a = 2 omega exactly, and a* a = H2 - omega.
P4 (assembly). With e^2 = 4 pi alpha, 3T = 2 (transverse trace, `three_avg_zz`), 2 omega N = 1
   (P1) and 2 pi^2 rho = omega^2 (the 3D mode density 4 pi omega^2/(2 pi)^3), the product
   G0 := e^2 T rho N satisfies 4 pi omega (3 pi G0 - 2 alpha omega) = 0, hence 3 pi G0 = 2 alpha omega
   when 4 pi omega is a non-zero-divisor. Dropping N (setting N = 1) gives 4 alpha/(3 pi) per
   unit omega times omega, i.e. the factor 2 error noted in the PR 14420 FINDINGS.
P5 (density bridge, archimedean, Transcendental). int_0^inf (omega^2/(2 pi^2)) e^{-t omega^2}
   d omega = (4 pi t)^{-3/2} for t > 0: the density rho of P4 has exactly the heat-kernel
   coefficient of PR 14465 at d = 3. The converse (lattice heat-kernel limit => rho at small
   omega) is the Karamata step and stays a named premise, not proved here.

## Check
Exact sympy: P1–P3 in the Weyl algebra (normal ordering by [a, a*] = 2 omega, symbolic omega),
and on truncated Fock matrices (the vacuum entry is exact for any truncation >= 3).
P4 by polynomial identity. P5 by symbolic integration. Lean: P1–P4 ring-first in
`QOU/StandardModel/PhotonModeNorm.lean`, P5 in `QOU/Transcendental/StandardModel/`.
Nothing wired; no paper block changes; no measured value anywhere.
