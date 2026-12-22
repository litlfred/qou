# Higgs self-coupling and Higgs–gauge vertex words (2026-12-13)

Bean `qou-6pq2`, epic `qou-4iop`. Scope (a): exact construction plus Readings; nothing wired, no Derived claim.
Preregistration (committed first, `4e06aacd7`): `computations/standard_model/higgs_self_coupling_words/PREREGISTRATION.md`.
Probe: `probe.py` (Hecke helpers copied verbatim from PR #14082 so both threads use one grammar), output `probe.out.json`.
Lean: `QOU/StandardModel/HiggsVertexWordLeadingOrder.lean` (4 theorems, sorry-free, lean-direct exit 0).

## Answer first

1. **The six words exist and behave as the grammar predicts.** With leg words H = σ⁸, W = σ⁴, Z = σ⁶ (N12) placed
   as a chain on consecutive crossings of H_{k+1} (a Reading, proposed N-table row), every vertex has plain
   departure order 1 and connected order = number of legs (3 for HHH, HWW, HZZ; 4 for HHHH, HHWW, HHZZ).
   Both orderings (chain, even-first) agree. Leading connected coefficient = 2^k ∏ k_i in (q−1), i.e.
   h^k ∏ k_i (Lean `even_power_departure`, `three_leg_connected_leading`, `leading_scalar_mul`).
2. **One extra Higgs leg multiplies the leading term by 4 for every vertex** (HHHH/HHH = HHWW/HWW = HHZZ/HZZ = 4·h).
   This matches the shape of the Standard Model, where every extra Higgs leg costs the same 1/v. But here it
   follows from the chain placement and multiplicativity of leading terms; it is not a derivation.
3. **Negative (scope a): the words do not give the W/Z coupling ratio.** Reading "strength ∝ leading coefficient"
   gives g_HWW/g_HZZ = 4/9; the comparison m_W²/m_Z² (on-shell, PDG 2024) = 0.77679 misses by **−42.8 %**.
   The alternative named before the run, "∝ square root" (2/3), misses by **−14.2 %**. Both fail the 1 % rule.
   The coupling strengths still come only from the Higgs class (Conditional), not from the words.

## Table (exact, `probe.out.json`)

| vertex | legs (chain) | plain order | connected order | leading (q−1)^k coefficient |
|---|---|---|---|---|
| HHH | H H H | 1 | 3 | 512 = 8·4·4·4 |
| HHHH | H H H H | 1 | 4 | 4096 = 16·4⁴ |
| HWW | W H W | 1 | 3 | 128 = 8·2·4·2 |
| HZZ | Z H Z | 1 | 3 | 288 = 8·3·4·3 |
| HHWW | W H H W | 1 | 4 | 1024 |
| HHZZ | Z H H Z | 1 | 4 | 2304 |

## Literature
Standard Model Feynman rules (e.g. Peskin–Schroeder §21; PDG Higgs review): g_HHH = 3m_H²/v, g_HHHH = 3m_H²/v²,
g_HVV = 2m_V²/v, g_HHVV = 2m_V²/v², all from one potential; the ratio g_HWW/g_HZZ = m_W²/m_Z² is cos²θ_W.
Vertex-word grammar: PRs #14068, #14078, #14082. Recalled, not fetched (arxiv.org blocked).

## New choices (candidate N-table rows; owner consent needed before entering the table)
- Chain placement of a k-leg vertex on H_{k+1}.
- "Vertex strength ∝ leading connected coefficient" (now refuted for W/Z, so not proposed).

## Open
- The coupling values. They need the Higgs class (`HiggsPrefactorPremises`, PR #14095) and a rule that turns
  a word into a number; the simplest rule fails (item 3). Bean stays open.
