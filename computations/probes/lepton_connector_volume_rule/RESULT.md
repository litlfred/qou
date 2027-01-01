# Result (2026-12-29): the 2 is a covering ratio between two volume rules; the tau stays out of reach

Preregistration: `PREREGISTRATION.md`, commit 28984e792f, before any volume was computed.
Outputs: `connector_volumes.out.txt`, `random_three_braids.py` (output in the audit), `hp_check.out.txt`.

| prediction | outcome |
|---|---|
| P1 Rule T gives 4₁ for the muon connector | held: RL, m004 |
| P2 Rule T extends to every g ≥ 2 | held: trace 2g − 1, monodromy R^{2g−3}L; tau = R³L = m023, 2.98912 (already in `2026-12-15-tau-connector-bound.md`) |
| P3 one unit s and 1/ħ² cannot reach the tau for any g | held: Vol_T < 2v₈ per syllable pair (Guéritaud–Futer), observed Vol_T ↑ v₈ = 3.66386 (g = 200: 3.66338), so m_x/m_μ < 1.805 for every g computed, < 3.61 proved |
| P4 Vol_M = 2·Vol_T fails off the muon | **refuted**: Vol_M = 2·Vol_T for every g = 2..8 and for 12 random 3-braids; at g = 2..6 the difference is below 2·10⁻⁶³ (SnapPy high precision) |

P4 was refuted, and the reason is in the literature: Futer–Kalfagianni–Purcell, *Cusp areas of Farey manifolds*, IMRN 2010
(arXiv:0808.2716), §2.3 and Thm 5.2. The punctured-torus bundle M and the 4-punctured-sphere bundle N with the same word have a
common cover, the 4-punctured-torus bundle P, of degree 4 over M and 2 over N, so Vol N = 2 Vol M. The complement of a closed 3-braid
and its axis is N (σ₁ ↦ L, σ₂⁻¹ ↦ R, their Thm 5.2 proof). So the ratio 2 holds for every pseudo-Anosov 3-braid.

Measured m_τ/m_μ = 16.82 is used only here, for the comparison.
