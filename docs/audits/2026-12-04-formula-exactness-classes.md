# Which headline formulas are exact q-objects? (polynomial / rational / algebraic / transcendental)

Date 2026-12-04. Owner: "would this let us turn formulas into exact, know that they are polynomial,
and all on q-tetrahedra?" and "improve accuracy / compute speed?".
Source read: `computations/master_atlas_jacobian_80dps.py` (the scorecard's evaluator) and
`computations/qbeta_e0.py`. Companion: `QOU/MassTheory/RacahSumIntegrality.lean` (q-6j Racah
sums are integer polynomials), `docs/audits/2026-12-04-q-ilp-partition-function.md`.

## Literature

- Kirillov–Reshetikhin (1989): Racah–Wigner form of the quantum 6j symbol.
- Kashaev invariant / Habiro ring: ⟨4₁⟩_N = Σ_{n<N} |(ζ_N; ζ_N)_n|², a finite q-sum
  (Kashaev 1997; Habiro 2008); its growth rate is vol(4₁) = 2 × (regular ideal tetrahedron).
- Costantino, arXiv:math/0611399: 6j asymptotics and hyperbolic tetrahedra.

## Classes

P = Laurent polynomial in ℤ[q,q⁻¹]; R = rational in ℚ(q); A = algebraic over ℚ(q) (root of a
polynomial with coefficients in R); T = involves a transcendental constant or function.

| Quantity (evaluator) | Formula | Class | Transcendental part |
|---|---|---|---|
| h, ħ_q, Coulomb cell c = q₀² | q − q⁻¹, 1 − q⁻¹, q² | P | — |
| electron m_e/unit | [4]/q³ | P | — |
| Markov weight z | q³/(q²+1) | R | — |
| Convention D pair mass | (q³μ_a + q⁻¹μ_b)/(q²+1) | R | — |
| tower unit E₀ (`qbeta_e0.canonical`) | (q⁴+1)/(q²(q²−1)) / (1 − ħ_q²) | R | — |
| Q_β flavour factor ε | (q²−1)·poly₁₂/(q⁴(q²+1)³) | R | — |
| proton ratio Φ_p (fixes q₀) | 2(vol(4₁)/ħ_q²)·tr_Bor·[3]!/q³ − 12 | R × T | vol(4₁) |
| α_EM⁻¹ Form B | root of H h² a³ − H a² − T a + 1, T = q[9][10] + 8/(12π), H = [2]/(8π) | A over ℚ(q, π) | π |
| α_EM⁻¹ Form C | Form B + H(ζ(3) − Li₃(q⁻²))/(8π) | T | π, ζ(3), Li₃ |
| α_EM⁻¹ Seifert | bare·(1 + d/(1 − dκ)), κ = q⁸/(Δ_{T(2,9)}Δ_{T(3,5)}) | R × T | π² |
| N_v (electroweak) | cubic root, T_EW = q[4][6][8][2]/2 + 1/π | A over ℚ(q, π) | π |
| m_K/m_π | √([3][4] + (α/π)(1 + log(1+ħ_q))) | T | π, log |
| β⁻ transfer-matrix Q | Δ log|P_N(q)| / log q · ħ_q m_e/3, P_N polynomial in h, z | T | log (a log_q of a ratio of R) |
| VSEPR angles (NH₃, H₂O, C₂H₄) | stationary points of q-weighted trig energies | A (after c = cos) | none in the model; acos only for degrees |
| α-decay WKB | Gamow integral | T | exp, √, log |

## Findings

1. **The q-core is already exact.** Every quantity built from braid words and traces alone
   (m_e, h, ħ_q, z, Convention D, E₀, ε) is P or R. They can be carried symbolically in
   ℤ[q,q⁻¹] or ℚ(q) with q₀ entering only at the last step, as the q-ILP probe and the
   Racah lemma do.
2. **Every transcendental in the headline numbers comes from one of four places:** vol(4₁)
   in Φ_p, π in the α_EM / N_v "Schwinger" terms, ζ(3)/Li₃ in Form C, and logs in m_K/m_π,
   β and WKB. Under the owner's rule these belong in `QOU/Transcendental/`.
3. **q-tetrahedral lead (needs the owner's tap, core parameter).** vol(4₁) is the volume of two
   regular ideal tetrahedra and is the growth rate of the Kashaev invariant
   Σ_n |(q;q)_n|², a finite q-tetrahedral sum. So the one transcendental that fixes q₀ has
   an exact q-polynomial source. Replacing vol(4₁) by it would change the q₀ pin, so this is
   recorded only, not done.
4. **Speed and accuracy fix, no tap needed (precision increase).** The VSEPR angles are found by
   `findroot` on a central finite difference with step 1e-32. After c = cos α the
   stationarity condition is algebraic over ℚ(q), so the angle can be computed as an exact
   algebraic root, with no finite-difference error. Same for the α_EM and N_v cubics, which
   are already solved as exact cubic roots by Newton iteration and could be certified with
   arb balls.

No production number changes in this audit.
