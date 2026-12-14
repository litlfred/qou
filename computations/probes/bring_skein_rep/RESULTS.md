# Results: Lean U′_q(so₃) relations and Bring's representation of the systole-torus skein algebra

Owner 2026-12-07 17:43Z: *"Go"*. Preregistration: `PREREG.md`. Exact; no measured value.

## Lean (L1–L4): all proved

File `folio/quantum-observable-universe/lean/QOU/BringsSurface/BringSystoleTorusSkein.lean`
(namespace `QOU.BringSystoleSkein`), lean-direct, no `sorry`, axioms `propext`, `Classical.choice`,
`Quot.sound` only. Scalars R[T;T⁻¹] over any commutative ring R, h = T 1. A `WeylSystem` is any
e : ℤ³ → A with e m · e n = h^{ω(m,n)} e(m + n).

| Statement | Lean |
|---|---|
| h⁻¹ T_ab T_bc − h T_bc T_ab = (h⁻² − h²) T_ca, and the two cyclic versions | `rel_ab_bc`, `rel_bc_ca`, `rel_ca_ab` |
| −h⁻¹ T_ab T_bc T_ca + h⁻² T_ab² + h² T_bc² + h⁻² T_ca² = (h² + h⁻²) e 0 − e(2,2,2) − e(−2,−2,−2) | `casimir` |
| e(2,2,2) commutes with every e m | `boundary_central` |
| Bring at q = 1: 2(2 + 5φ)² + (12 + 20φ)² − (2 + 5φ)²(12 + 20φ) − 2 = −648 − 1050φ when φ² = φ + 1 | `bring_fricke` |

The theorems hold in every Weyl system. That a faithful one exists (the twisted group algebra of ℤ³)
is standard and not formalised here; the representations below are explicit nonzero instances at
roots of unity.

## Representation (P1–P3): all confirmed for N = 3 and N = 5

`rep.py`, output `rep_out.txt`. h a primitive 2N-th root of unity (q = h²), clock C, shift S,
U = αC, V = βS, W = γU⁻¹V⁻¹ (N × N).

- **P1.** UV = qVU, VW = qWV, WU = qUW hold exactly.
- **P2.** Chebyshev (Bonahon–Wong): T_N(ρ(T_ab)), T_N(ρ(T_bc)), T_N(ρ(T_ca)) are scalars, equal to the
  classical shear traces evaluated at the central values of the N-th powers, identically in α, β, γ.
  The Casimir acts by the scalar [2]_q − (M + M⁻¹), M the value of e(2,2,2).
- **P3.** The central values are e(N,0,0) = α^N, e(0,N,0) = β^N, e(0,0,N) = γ^N/(αβ)^N and
  e(2N,2N,2N) = γ^{2N}. Every triple is attained, so setting them to Bring's classical square-root shears
  (u, v, w) of `bring_q_geodesics/bring_shears.py` gives an irreducible N-dimensional representation in which
  **T_N(ρ(T_ab)) = T_N(ρ(T_bc)) = −(2 + 5φ)·I, T_N(ρ(T_ca)) = −(12 + 20φ)·I** (corrected, see below), and the boundary satisfies
  γ^{2N} = (uvw)² = m with m² − (648 + 1050φ)m + 1 = 0. This is Bring's representation: the
  Casimir value is fixed by an N-th root of Bring's boundary multiplier.

Deviation from the preregistration: the first run used U = αS, V = βC, which gives UV = q⁻¹VU (shift
direction). P1 failed and I corrected it to U = αC, V = βS before reading P2/P3. PREREG.md was edited to
match; this note records the change.

## Correction (2026-12-07, after PR #13031 merged)

The first version of P3 (and of `rem:bring-systole-torus-skein`) said +(2 + 5φ)·I. That was read off P2 without
an explicit check. P2 is right: it compares with the central values of the two-letter monomials. But for odd N,
e(N,N,0) = h^{−N²} e(N,0,0) e(0,N,0) = −xy, because h^{N²} = −1. The explicit check now in `rep.py`
(lines "P3 T_N(rho(T_..))", all True for N = 3, 5, exact) gives
T_N(ρ(T_ef)) = −(x_e x_f + 1/(x_e x_f) + x_f/x_e)·I in the single-letter central values x, y, z.
So with x, y, z = u, v, w the values are −(2 + 5φ), −(2 + 5φ), −(12 + 20φ). This is the Kauffman bracket
sign (A = −1 sends a curve to −tr). No sign choice of x, y, z makes all three positive: that would need
εη = ηζ = ζε = −1 together with η = −ε, ζ = −η, ζ = −ε. Since T_N is odd, −ρ(T) carries the plus signs.
A 40-digit numerical check with the actual 5 × 5 matrices at Bring's shears agrees (all eigenvalues of
ρ(T_ab) have T_5 = −10.0901699… = −(2 + 5φ)).

## Not shown

- Representations at generic q (infinite-dimensional; not constructed).
- The link to the equatorial Podleś sphere stays at the level of `bring_podles_parameter` (structure
  constants), with σ = 0 ↔ equator cited.
- No identification of q with q₀ or the corpus Hecke q.
