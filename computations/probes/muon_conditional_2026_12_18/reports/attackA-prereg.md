# Attack A preregistration: twisted-torsion growth functional for Vol(4₁)/ħ_q²

Written 2026-12-18, **before** any quantity was evaluated at q₀ and before any torsion was computed.
(Disclosure: the value ħ_{q₀} = 1 − 1/q₀ ≈ 0.0991, so 1/ħ_{q₀} ≈ 10.09, is known from the brief's arithmetic; nothing else at q₀ has been computed.)

## Literature fixed before computing (what the probe relies on)

- Menal-Ferrer–Porti (J. Topol. 2014, arXiv:1110.3718), Thm 7.1: for ρ_N = Sym^{N−1}∘hol, lim log|T_N(M)|/N² = −Vol(M)/(4π) (odd N; even N for acyclic spin structures). No subleading terms stated.
- Müller (arXiv:1003.5168, 2012), closed M: log|τ(ρ_{2k+1})/τ(ρ_5)| = Σ_{j=3}^{k} log|R_{2j}(j)| − (1/π)Vol·(k(k+1) − 6); the Ruelle-zeta sum converges, its tail is exponentially small in k.
- Park (Geom. Topol. 23 (2019), arXiv:1712.08270), cusped M, **exact**: 1/|T(M, Sym^{2(n−1)}, {m_i})·∏η(τ_i)²| = |exp((1/π)(n² − n + 1/6)·V(M))·F_n(M)|, F_n = ∏_{[γ]}∏_{m≥n}(1 − q_γ^m) (Zograf tail, exponentially small in n). With N = 2n − 1 = dim: (1/π)(n² − n + 1/6) = (N² − 1)/(4π) + 1/(6π). (Coefficient as read from the abstract/theorem via fetch; the probe re-derives the polynomial part from exact data and flags any mismatch.)
- Bénard–Dubois–Heusener–Porti (arXiv:1912.12946): same limit for twisted Alexander polynomials at any |ζ| = 1, both spin lifts. Goda (Proc. Japan Acad. 2017): knot-exterior case. Aso (arXiv:2609.29124): second difference (π/2)·log(A_{N−2}A_{N+2}/A_N²) → Vol + i·2π²CS, numerical evidence incl. 4₁.

**Expected structure (from Park/Müller, to be checked on exact data):** −log|T_N| = Vol·(N² − 1)/(4π) + c + ε(N), c a constant (η of the cusp shape, normalisation), ε(N) = O(e^{−ℓ₀ N/2}) with ℓ₀ the shortest geodesic length. **No linear term in N.**

## The functional (fixed)

T_N := Wada/twisted torsion of the 4₁ exterior for ρ_N = Sym^{N−1}∘(SL₂ lift of the discrete faithful holonomy over ℚ(ζ₆)), **N even** (acyclic), computed by Fox calculus on the 2-generator 1-relator presentation, dividing by det(ρ_N(z) − 1) for a loxodromic generator z. Both spin lifts are computed (lift + : tr ρ(meridian) = +2; lift − : = −2, i.e. the twisted Alexander function at t = −1). L_N := −log|T_N|.

## Candidate identifications N ↔ ħ (at most 4; fixed now; none will be selected by its miss)

| id | identification | functional M(ħ) | structural reason |
|---|---|---|---|
| C1 | N = 1/ħ_q | M₁ = 4π·L_N (polynomial part continued in N) | N is the representation dimension = 2j+1; 1/ħ is the semiclassical quantum number; 4π is the MFP normalisation making the leading term exactly Vol/ħ² |
| C2 | N − 1 = 1/ħ_q (Müller's Sym^m index m) | M₂ = 4π·L_{m+1} | Müller indexes by m = 2j (highest weight), not dimension |
| C3 | N = 1/ħ_q, second-difference (Aso/Goda) | M₃ = Q_N/ħ², Q_N = (π/2)(L_{N−2} − 2L_N + L_{N+2}), at the even N nearest 1/ħ_q | the second difference kills every polynomial-in-N term below N², so the correction is the exp-small Ruelle/Zograf remainder only — this is exactly the brief's "exp-small instead of power of ħ" hypothesis |
| C4 | N = 2π/ħ_q (Kashaev/volume-conjecture convention q = e^{2πi/N}) | M₄ = (4π)(ħ/2π)²·L_N/ħ² = L_N/π | the root-of-unity chart of the quantum invariants |

Each M_i equals Vol/ħ² + (correction); the relative correction δ_i := (M_i − Vol/ħ²)/(Vol/ħ²) is **derived** from the exact torsion data via the known structure (polynomial part + exp-small remainder); no coefficient is fitted, no candidate is chosen by its value at q₀.

## Pass criterion (fixed)

Target (comparison only; CODATA enters only here): the relative correction needed at the proton pin q₀ = 1.1099785827513808076 is δ* = −2.112×10⁻⁷ (σ_exp ≈ 0.22×10⁻⁷ from 211 ppb = 9.5σ).

A candidate **passes** iff (i) its leading term is exactly Vol/ħ_q² with no inserted factor beyond those in the table, (ii) δ_i is fully derived (the torsion's own constant / remainder, nothing tuned), (iii) |δ_i − δ*| ≤ 1σ_exp = 0.22×10⁻⁷, same sign. Anything else is a **fail**, reported with its size. If C3's δ depends on how the integer-only remainder is read at non-integer 1/ħ, it is reported at both bracketing even N and passes only if both do.

Scope labels: (a) = exact statement about the torsion of 4₁ (math); (b) = physics reading of N ↔ ħ.
