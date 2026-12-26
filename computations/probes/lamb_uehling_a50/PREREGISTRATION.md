# Lamb shift, vacuum-polarisation term 5π/48 at order α(Zα)⁵: preregistration

2026-12-26, written before any probe code or Lean for this step. Thread "Close the Lamb shift and
Balmer accuracy gap". Owner card tap 2026-12-26 12:09:43Z (card
`cmsg_011bkBLBMGfXd4kzKFRJBWKu9G81WjHo1YAHvQf2qVnvey`), option verbatim *"Math PR: derive the
5π/48 term"*. No paper text in this step (owner ruling 2026-12-14: Lamb results do not enter the
paper yet).

## Literature first

- E. A. Uehling, Phys. Rev. 48 (1935) 55: the one-loop pair correction to the Coulomb potential.
- M. Baranger, F. J. Dyson, E. E. Salpeter, Phys. Rev. 88 (1952) 680: the α(Zα)⁵ correction to
  the hydrogen Lamb shift; the Uehling part is 5π/48 in units α(Zα)⁵ m/(π n³).
- M. I. Eides, H. Grotch, V. A. Shelyuto, Phys. Rep. 342 (2001) 63, §3.3 (Table 3): the
  correction "5π/48" from the Uehling potential with the Schrödinger–Coulomb wave function.
- P. J. Mohr et al., CODATA 2022, Rev. Mod. Phys. 97 (2025) 025002, eq. (39) (held as
  `library/revmodphys97025002pdf`, section 027): V₅₀ = (5π/48) δ_{l0}.
- T. Kato, Commun. Pure Appl. Math. 10 (1957) 151: the cusp condition ψ′(0) = −Z α m_r ψ(0)
  for an S state of the Coulomb problem.

Standard route. The Uehling potential in spectral form is
V_U(r) = −(Zα/r)(2α/3π) ∫₁^∞ du e^{−2mur} w(u)/u²,  w(u) = (1 + 1/(2u²)) √(u² − 1).
Its expectation value in an S state with density |ψ(r)|² = |ψ(0)|² (1 − 2Zαm r + O(r²)) has
two leading terms. The constant term gives the contact piece −4/15 (the −1/5 of the Bethe unit,
already in `QOU/StandardModel/LambUehling.lean`). The linear (cusp) term gives the next order.

## What this step does and does not claim

It is **conditional**, on the same premises as the −1/5 step plus one more:

- U-a (spectral form) and U-b (spin-½ pair weight), as in `../lamb_uehling/PREREGISTRATION.md`;
  together they give the Uehling spectral weight w(u) above (u = √s/2m).
- U-c (S-state density at the origin), ⟨δ³(r)⟩ = (Zαm)³/(π n³).
- U-d (Kato cusp, new). For an S state the density's linear term is −2Zαm r |ψ(0)|²; the probe
  checks it on the exact 1S, 2S and 3S Coulomb functions, and the P states have no such term.

It does **not** derive the self-energy coefficient (139/32 − 2 ln 2)π (a virtual-photon loop
under the 2026-11-16 ruling), nor any (Zα)⁶ term.

## Statements to prove in Lean (ring-first, no division, no fractions)

L1 (radial moments). The certificate for ∫₀^∞ r^k e^{−ar} dr is not polynomial; the two moments
used (k = 1: 1/a², k = 2: 2/a³) enter the chain as named equations, as the FTC step did before.
L2 (two angular integrals, ring-first). With s = sin θ, c = cos θ, s² + c² = 1, and a derivation
D with D θ = 1, D s = c, D c = −s:
  D(4θ − 4(s c³ − s³ c)) = 32 s² c²,
  D(24θ − 12(s c³ − s³ c) − 64 s³ c³) = 384 s⁴ c².
At θ = π/2 (s = 1, c = 0) the brackets are 2π and 12π, at θ = 0 they are 0. So
∫₀¹ s²√(1 − s²) ds = π/16 and ∫₀¹ s⁴√(1 − s²) ds = π/32 (substitution s = sin θ).
L3 (the u-integral). Under u = 1/s, w(u)/u⁵ du becomes (1 + s²/2) s² √(1 − s²) ds, so
J = π/16 + (1/2)(π/32) = 5π/64; as a ring statement, from 16 A = π, 32 B = π, J = A + B/2:
64 J = 5π (with 2 J = 2A + B to stay division-free).
L4 (the chain). The cusp term is ΔE₅ = (2/3π)·(2π)·J = (4/3) J in units α(Zα)⁵ m/(π n³), i.e.
3 ΔE₅ = 4 J; with 64 J = 5π this gives 48 ΔE₅ = 5π.

## Predictions

P1. L2–L4 compile with axioms at most propext, Classical.choice, Quot.sound; no sorry.
P2 (exact probe, sympy). J = 5π/64 exactly; the contact moment ∫ w/u⁴ = 2/5 reproduces −4/15
(the existing −1/5); the coefficient of the (Zα)⁵ term is exactly 5π/48 for 1S, 2S and 3S from
the exact Coulomb densities, and exactly 0 for 2P.
P3 (size). For 2S₁/₂ − 2P₁/₂ in hydrogen the term is +0.2425 MHz (± 0.0005 from reduced-mass
and unit conventions), moving the repo-derived Lamb shift from 1050.56 to about 1050.80 MHz
against 1057.845(9) MHz. The gap shrinks from −7.29 to about −7.04 MHz.
P4 (what stays open). U-a, U-b, U-c, U-d are not derived here. The self-energy (Zα)⁵ term
(+6.89 MHz) stays the largest missing piece.

Falsifiers: J ≠ 5π/64 exactly; a nonzero (Zα)⁵ coefficient for 2P; an S-state coefficient that
depends on n.
