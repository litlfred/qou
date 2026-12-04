# 5₂ horn split: phase × amplitude, and an unconditional upper bound (Dec 4 2026)

Lean: `QOU/Transcendental/MassTheory/FiveTwoHornSplit.lean` (sorry-free, axioms: propext, Classical.choice, Quot.sound).
Probe: `computations/probes/five_two_horn_split/probe.py`.
Brief: horn survey item 3 (`/mnt/project-files/horn-survey-2026-12-04/survey.md`).

## Literature first
- Ohtsuki, *On the asymptotic expansion of the Kashaev invariant of the 5₂ knot*, Quantum Topol. 7 (2016): eq. (7) is the double sum used here; his Theorem 1.1 is the cited `OhtsukiAsymptotic` class.
- Kashaev / Garoufalidis–Lê: for 4₁ the terms are positive and the horn modulus is the whole story; for 5₂ the terms carry phases.
- In-repo: `kashaev_log_sum_asymptotic` (O(1/N²) horn asymptotic), `KashaevArgmax` (unimodality of the 4₁ terms).

## Results
1. `qPochZ_polar`: (ζ;ζ)_n = (−i)ⁿ w^{n(n+1)} ∏_{j≤n} 2 sin(jπ/N), w = e^{iπ/2N}.
2. `ohtsukiTerm_eq`, `ohtsukiSum_eq`: each term = i^{i+2j} w^{Φ(i,j)} · N²/(S_i S_j²), Φ = 4 − 4ij − i(i+1) − 2j(j+1).
   Phase is an explicit root of unity; amplitude is a positive horn product with S_k² = kashaevProd N k (the 4₁ term).
3. `kashaevProd_ge_min`: kashaevProd N k ≥ kashaevProd N ⌊N/6⌋ for all k < N.
4. `norm_ohtsukiSum_le`: |O_N| ≤ N⁴/s_N³ at every N. `norm_ohtsukiSum_le_rate`: ≤ N⁴ exp((3N/π)Λ(π/6) − (3/2)(log(2N sin θ_N) + (π/6N)cot θ_N) + (3/2)err_N), err_N = O(1/N²) explicit.
5. `Lob_le_Lob_pi_div_six`: Λ increasing on (0, π/6].

## Impact
- The Ohtsuki residual is now a pure phase statement: steepest descent of Σ i^{i+2j} w^{Φ} A_{ij} with explicit positive A_{ij}.
- Unconditional rate bound 3Λ(π/6)/π = 3Vol(4₁)/(4π) = 0.48460 per N, vs Ohtsuki's Vol(5₂)/2π = 0.45011. The 0.0345 gap is the phase cancellation.
- Not done: O_N = Masbaum-form J_N(5₂; ζ) (Ohtsuki's identity, cited); `OhtsukiAsymptotic` itself.

## Numerics (probe)
| N | log|O_N|/N | log(bound)/N |
|---|---|---|
| 24 | 0.632 | 0.813 |
| 96 | 0.517 | 0.603 |
| 160 | 0.495 | 0.564 |
Polar form and phase split agree with direct evaluation to < 1e-80.

## Follow-up: where the cancellation lives (Dec 4, later)
- `sinProd_reflect`: S_i·S_{N−1−i} = N, so `ohtsukiAmp_reflect`: N²/(S_i S_j²) = S_{N−1−i}·S_{N−1−j}²/N (amplitudes are 4₁ horn terms read backwards).
- Masbaum form is worse for modulus bounds: max-term rate of the outer sum ≈ 0.95 (`masbaum_rate.py`; inner Σ_k|[n,k]| gives 0.612). So the q-binomial horn route does not beat 0.4846.
- Ohtsuki form, summing over j first (V_i = Σ_j ζ^{−ij}/(ζ)_j², then max_i |V_i/(ζ)_i|): measured rate ≈ 0.454–0.456 from N = 150, 300, 600 (`inner_sum_rate.py`), against termwise 0.4846 and true 0.4501. Almost all the cancellation is in the one-variable j-sum.
- After reflection, V_i is a 4₁-amplitude sum Σ_{m≥i} (−1)^m w^{4im−2m(m+1)} S_m² with a linear-in-m phase drift over the √N-wide 4₁ peak. Summation by parts only removes polynomial factors; the exponential gain needs a contour shift, i.e. the horn asymptotic at complex angle (complex dilogarithm). That is the next analytic step, and it is one-dimensional.
