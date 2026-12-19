# Charge-only insertions cannot give the nucleon M-term (bean qou-qcov)

Date: 2026-12-19. Bean: `qou-qcov`. Lean: `QOU/BraidsAndKnots/ChargeDiagonalCovariantScalar.lean` (sorry-free, ring-level, library sweep green).

## Question

Bean `qou-qcov` asks for a braid-covariant electromagnetic insertion on the nucleon weight spaces whose
`M`-coefficient `b` is nonzero and derived. The commutant of the crossing action is `span{1, M}`
(`NucleonQEDCovariance.commutant_A_iff`). The all-pairs Coulomb insertion gives `b = 0`
(`E_QPair_Mcoeff_zero`), and the strand-labelled first-order class gives only the coloured writhe
(`CrossingCovariantQED`). The bean suggested trying non-pairwise operators, for example `μ̄(123)·Q₁Q₂Q₃`.

## Literature

In the constituent quark model the electromagnetic mass splitting has two parts (De Rújula, Georgi,
Glashow, Phys. Rev. D 12 (1975) 147): a Coulomb term `Σ QᵢQⱼ⟨1/rᵢⱼ⟩` and a magnetic term
`Σ QᵢQⱼ σᵢ·σⱼ / (mᵢmⱼ)`. Only the magnetic term separates the symmetric and mixed-symmetry spin-flavour
states; the Coulomb term is a symmetric function of the charges. The paper is not held in `library/`.

## Result (scope b)

1. For a covariant insertion `O = a • 1 + b • M`, the coefficient `b` equals the entry `O 1 2`,
   because the `(1,2)` entry of `M` is `1` and that of `1` is `0`. That entry is the amplitude that
   moves the odd flavour from position 3 to position 2. The Lean states this in an arbitrary ring,
   with scalars entering through a ring hom and the entry as an additive coordinate map
   (`Mcoeff_eq_offdiag`). The ring form keeps the file free of `Matrix`, which the strangler
   ratchets require of a new module.
2. Any insertion built only from the position charges `Q₁, Q₂, Q₃` (any polynomial in them: pairwise,
   `Q₁Q₂Q₃`, or any higher order) is diagonal in the position basis, so its `(1,2)` entry is `0`.
   With `commutant_A_iff` / `commutant_B_iff` it is the scalar `a • 1` on both weight spaces
   (`scalar_of_offdiag_zero`), and it contributes only `a · tr X` to every trace.

The invariant is that `M` has a nonzero off-diagonal entry. So the non-pairwise charge route is
closed for every body order, not only for the candidates tried so far. The `μ̄(123)·Q₁Q₂Q₃`
candidate is diagonal, so on its own it gives `b = 0`. The `μ̄` factor is a scalar attached to the
word. It does not change this.

## What remains open (scope a)

A nonzero `b` needs an insertion that moves flavour between positions. The magnetic term in the
literature does this through the spin operators `σᵢ·σⱼ`. The weight spaces here carry flavour only, so
the spin version is not in this model as stated. Two routes remain, and neither is derived:

- Put a spin factor on the strands, so that the weight space becomes a spin-flavour space, and use
  the magnetic term.
- Use a flavour-exchange operator from the `U_q(gl₂)` side of Schur–Weyl duality. Its Casimir commutes
  with the Hecke action and separates the `(3)` line from the `(2,1)` plane, so it has `b ≠ 0`. It is
  not an electromagnetic insertion, though, and the scale `c_em` is still underived.

The bean stays open.
