# Preregistration: why level 4, and does the D₄ condensation have a real-q₀ analogue?

Date: 2026-12-19. Written before the probe `flavour_level_four_probe.py` first runs.
Follows PR 16010 (`docs/audits/2026-12-19-flavour-w-as-a-local-module.md`). That PR found that
the local modules of L₀ ⊕ L₄ in SU(2)₄ give SU(3)₁, with W as the non-self-dual pair. It chose
level 4 by asking for a restriction of dimension 3, so the level was selected, not derived.

## Literature (read first)

- Conformal embedding SU(2)₄ ⊂ SU(3)₁: Schellekens–Warner, Phys. Rev. D 34 (1986) 3092;
  Bais–Bouwknegt, Nucl. Phys. B 279 (1987) 561; Di Francesco–Mathieu–Sénéchal, *Conformal Field
  Theory* (1997), §17.7. This is the SU(2) inside SU(3) through the spin-1 representation, with
  embedding index 4. It is cited, not formalised.
- Dynkin index of the spin-j representation of su(2), normalised so that I(½) = 1:
  I(j) = (2/3)·j(j+1)(2j+1). Dynkin, *Semisimple subalgebras of semisimple Lie algebras* (1952).
  At level ℓ, SU(3) restricts to SU(2) at level (embedding index)·ℓ.
- Kirillov–Ostrik (2002) Thm 6.1 and the simple-current criterion (corpus
  `docs/audits/2026-12-04-kirillov-ostrik-ade.md`, K1): 1 ⊕ g is étale iff g ⊗ g ≅ 1, dim g = 1 and θ_g = 1.
  Every summand of a connected étale algebra has trivial twist.
- Corpus: `docs/audits/2026-05-24-rt-level-selection-bring-genus-or-embedding-max.md` proposes
  k = 4 from Bring's genus. That is a numerical coincidence, not a derivation, and is not tested here.

## Question A: the level

Inputs, none measured:
- dim W = 3 (N34);
- W restricts to an irreducible representation of the weak su(2) (W = Sym²V);
- the condensation is conformal: the local modules are all of SU(3)_ℓ, with no extra sector.
  Equivalently the central charges agree.

Predictions:
- A1. I(1) = 4. The 3-dimensional su(2) representations have indices 4 (spin 1),
  1 (spin ½ ⊕ 0) and 0 (three trivials). Only spin 1 is irreducible.
- A2. SU(3)_ℓ restricts along spin 1 to SU(2) at level k = 4ℓ.
- A3. c(SU(2)_{4ℓ}) = 12ℓ/(4ℓ+2) equals c(SU(3)_ℓ) = 8ℓ/(ℓ+3) for a positive integer ℓ iff ℓ = 1.
  So conformality forces k = 4.
- A4 (consistency with PR 16010). D-type levels k = 4n give a non-self-dual pair iff n is odd.
  Only n = 1 is conformal into SU(3)_n.

What this does not derive: the identification W = Sym²V is an input. A2 and A3 turn
"restriction of dimension 3" into "irreducible plus conformal". The level then follows; it is not chosen.

## Question B: a real-q₀ analogue

At real q > 1, Rep U_q(sl₂) is semisimple with simples L_j, j ≥ 0, where
dim L_j = [j+1]_q and θ_j = q^{j(j+2)/2}.

Predictions:
- B1. For every j ≥ 1 and real q > 1: θ_j² = q^{j(j+2)} > 1, so θ_j ≠ 1.
  Hence no L_j with j ≥ 1 can be a summand of a connected étale algebra, and the only one is 1.
- B2. For every j ≥ 1 and real q > 0: [j+1]_q ≥ j+1 > 1. So no L_j is invertible and there is no
  simple current.
- B3 (scope b). By B1 the D₄ condensation has no analogue at real q₀. The invariant is twist
  growth θ_j² = q^{j(j+2)} > 1. This excludes condensation in the semisimple category at real q.
  It does not exclude every way of reaching W at real q₀. For example, specialising from the
  cyclotomic field is untouched.

Method: exact rational and integer arithmetic (Fraction). B1 and B2 are checked symbolically
in q and at sample rationals q = 11/10, 3/2, 2. No float, no mpmath, no measured value.
