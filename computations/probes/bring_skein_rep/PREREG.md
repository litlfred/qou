# Preregistration: Lean U′_q(so₃) relations and Bring's representation of the systole-torus skein algebra

Owner, 2026-12-07 17:43Z: *"Go"* (on the two open items of `bring_podles_parameter/RESULTS.md`).
Written before the representation computation; the Lean relation `rel_ab_bc` had compiled once as a
feasibility test.

## Lean (L)

In any algebra over R[T;T⁻¹] (R a commutative ring, h = T 1, q = T 2) with a Weyl system
e : ℤ³ → A, e m · e n = h^{ω(m,n)} e(m + n):
L1. the three cyclic relations h⁻¹ T_ab T_bc − h T_bc T_ab = (h⁻² − h²) T_ca (and cyclic);
L2. the Casimir −h⁻¹ T_ab T_bc T_ca + h⁻² T_ab² + h² T_bc² + h⁻² T_ca² = (h² + h⁻²) e 0 − e(2,2,2) − e(−2,−2,−2);
L3. e(2,2,2) is central;
L4. (classical Bring) in a commutative ring with φ² = φ + 1: 2(2 + 5φ)² + (12 + 20φ)² − (2 + 5φ)²(12 + 20φ) − 2 = −648 − 1050φ.
Success: no `sorry`, standard axioms, CommRing only (strangler clean).

## Representation (P)

Literature: Bonahon–Wong (Geom. Topol. 15, 2011; arXiv:1003.5250): at a root of unity the quantum torus
has finite-dimensional irreducible representations classified by central values, and the Chebyshev
homomorphism T_N(Tr_q γ) = Tr_classical γ evaluated at the N-th powers of the shears.
P1. For N ∈ {3, 5}, h a primitive 2N-th root of unity (q = h² primitive N-th), there is an
    N-dimensional representation U = αC, V = βS, W = γU⁻¹V⁻¹ (clock C, shift S) of UV = qVU, VW = qWV, WU = qUW.
P2. In it, T_N(ρ(T_ab)) is the scalar given by the classical trace formula evaluated at the central
    values of the N-th powers, and likewise for T_bc, T_ca (Chebyshev, T_N(x + x⁻¹) = x^N + x^{−N}).
P3. Choosing the central values equal to Bring's classical shears (bring_q_geodesics/bring_shears.py)
    gives T_N(ρ(T_ab)) = T_N(ρ(T_bc)) = (2 + 5φ)·I and T_N(ρ(T_ca)) = (12 + 20φ)·I, and the Casimir acts
    by [2]_q − (m^{1/N}-value + inverse) with m Bring's boundary multiplier.
Failure of P2 at N = 3 or 5 would mean my Weyl/sign conventions differ from Bonahon–Wong; report, do not tune.
Exact arithmetic only (sympy, cyclotomic reduction). No measured value.
