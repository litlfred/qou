# Pass 9C outcome (against PREREGISTRATION.md)

Probe `probe.py` (sympy exact; mpmath 60 dps for comparison numbers only), output `result.json`.
Lean `QOU/Nuclear/NeutronE0Conservation.lean`, generic `CommRing`, `q*qi = 1`; verified with
`LEAN_VERIFY_NO_SORRY=1 scripts/lean-verify.sh` (exit 0, sorry-free).

| test | prediction | outcome |
|---|---|---|
| I1 | tr V = −1 − h², det V = 1 | held (`trace_vertex'`, `det_vertex`, `vertex_cayley_hamilton`) |
| I2 | 2 − tr V³ = 4sin²(δ/2) is polynomial in h and equals the word correction h⁴[3] | held: h⁴(3+h²) = h⁴[3] = P²(P+4)²[3] (`over_rotation_deficit`, `three_eq`, `deficit_pressure`) |
| I3 | δ not rational in q; ord δ = 2, ord E₀/m_e = −1 | held: δ/h² → √3 at q → 1; ord(4sin²) = 4 |
| I4 | no listed candidate equals E₀ | held; ratios to E₀_tower at q₀ (comparison only): m_eδ 0.0092, m_eδ/P 0.846, m_e/δ 1.585, m_eℏ/δ 0.157, m_e·4sin²/P 0.064, m_e/4sin² 20.8 |
| C1 | 3(P/2)·w·m_e vanishes at q = 1 for every Dirac weight | held (orders 2, 3, 4; ratios to E₀_tower 2e−5 to 2e−3) |
| C2 | needed unit has a triple pole | held: U = 2/(3(q−1)³) (`needed_unit`) |
| T1 | V has spectral radius 1 in every irrep | held: V = 1 on both 1-dim reps; elliptic on 2-dim while h² ≤ 1 (discriminant (h²−1)(h²+3), i.e. q ≤ golden ratio) |
| T2 | 1 − ℏ² = q⁻² + 2q⁻¹ℏ; truncations exact | held (`tower_down_weights`, `tower_renewal_partial`) |

Verdict: no piece of E₀ is newly derived from the β vertex. 1/(q(q−1)) stays as before (= q⁻¹ℏ/P,
proved earlier; the pressure is in the denominator, not a release factor). The tower factor is
re-expressed exactly as 1/(X² + mixed 𝒟² weights) with a renewal reading, still conditional on a
V-cycle being a 𝒟² step (V alone has no decay ratio). The m_e unit stays CAL-1 + U-1. The same
order argument holds for the U-1 unit m_e/f (f has a simple zero at q = 1).
