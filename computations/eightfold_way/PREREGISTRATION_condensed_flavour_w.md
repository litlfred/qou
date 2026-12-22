# Preregistration: a flavour W as a local module of a Frobenius algebra in quantum SU(2)

Date: 2026-12-19. Written before the probe first runs.
Probe: `computations/eightfold_way/condensed_flavour_w_local_modules_probe.py`.

## Question (owner, 2026-12-19)

SU_q(2) and the q-Bring surface share the cover S³ ⊃ 2I. Work there: use the
Frobenius structure (a commutative special Frobenius algebra A in the braided
category) and pull back to the braided vacuum (the local modules Rep⁰A). What
fundamental object is needed for the flavour W?

The flavour datum asks for an object W with Λ³W ≅ 𝟙 and Hom(𝟙, W ⊗ W) = 0. Every
simple object of quantum SU(2) is self-dual, which is why no summand of V^{⊗n}
qualifies. A local module of A is not a summand of V^{⊗n}, so the obstruction does
not apply to it.

## Setup

SU(2)_k modular data at a root of unity, labels j = 0..k:
S_ab = sqrt(2/(k+2)) sin(π(a+1)(b+1)/(k+2)), h_j = j(j+2)/(4(k+2)), c = 3k/(k+2).
Algebras (Kirillov–Ostrik 2002): D-type A = L₀ ⊕ L_k for 4 | k; E₆ at k = 10;
E₈ at k = 28. The D-type local modules are the orbits of the simple current L_k
on even labels, and the fixed point L_{k/2} splits into two (f₊, f₋). Its
resolved S-entries are solved from unitarity, S symmetric and (ST)³ = S².
Duality is read off C = S², no measured input. Method note (added after first run, predictions unchanged): the first implementation used mpmath at 50 dps; the strangler nonexact-compute ratchet flagged it, so the probe was rewritten in exact arithmetic in Q(ζ_L), L = 8(k+2), square roots via Gauss sums.

## Predictions

- **P1.** k = 4: Rep⁰A has three simple objects, all of dimension 1. C swaps f₊ and
  f₋ (a non-self-dual pair), h(f±) = 1/3, and the fusion is ℤ/3. This is SU(3)₁.
  Both f± restrict to L₂ = Sym²V, of classical dimension 3.
- **P2.** D-type at k = 4n for n = 1..6: the pair f± is non-self-dual iff n is odd.
  This is my expectation, not a known result I can cite; I will report it either
  way.
- **P3.** E₆ (k = 10) and E₈ (k = 28): every local module is self-dual. The check is
  the rank and the quantum dimensions of the local modules (rank 2 for E₈ forces
  self-duality; rank 3 with a non-invertible object forces it for E₆).

## What would count against

- P1 fails if C fixes f₊ at k = 4, or if no phase satisfies (ST)³ = S² there.
- P2 is open; either parity pattern is a result.
- P3 fails if E₆ or E₈ gives a non-self-dual local module.

## Scope

This answers whether a non-self-dual W exists in a condensation of the V-category
at a root of unity. It does not put that W at the real q₀, and it does not derive
the level k. Both are named choices if the route is adopted.
