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

## Follow-up 2: the inner sum obeys an exact cyclic recurrence
File `QOU/Transcendental/MassTheory/FiveTwoInnerRecurrence.lean` (sorry-free).
- F(y) = Σ_{j<N} y^j/(ζ;ζ)_j² satisfies (1−y)F(y) − 2F(ζy) + F(ζ²y) = −1/N² on y^N = 1 (`innerF_rec`).
- O_N = N²ζ Σ_i (F(ζ^{−i}) − T_i)/(ζ;ζ)_i (`ohtsukiSum_eq_innerF`).
- Transfer-matrix roots factor: |λ±| = 1/(2 sin(πi/2N)), 1/(2 cos(πi/2N)); so F should follow the level-2N horn product.
  Measured K_N = max_i |F(ζ^{−i})|·∏_{k≤i}2 sin(πk/2N) = 1.014, 1.047, 1.003, 1.002 (N = 30…240).
- Conditional on that horn law (`norm_ohtsukiSum_le_of_innerF`), the rate drops to max_a (2Λ(πa/2)+Λ(πa))/π = 0.45876, saddle 4 sin(πa/2) sin(πa) = 1. True value 0.45011; the remaining 0.0087 is cancellation in the outer i-sum.
- Open: prove the horn law for F (transfer matrix tracking + an a priori bound on F(1); |F(1)| → 1 numerically). Elementary: no complex dilogarithm needed.

## Follow-up 3: horn law from two boundary values, explicit loss
File `QOU/Transcendental/MassTheory/FiveTwoInnerGronwall.lean` (sorry-free).
- Substitution R_i = F(ζ^{−i})·(p;p)_i, p = e^{−iπ/N}, gives a neutral recurrence (`Rseq_rec`).
- `horn_law_const_loss`: for i ≤ N/3, |F_i|·σ_i ≤ e^{5π/6}(|R₁| + 1.5|R₁−R₀| + 2.5·i·B_N). Constant loss e^{5π/6} < 14 (Carl asked for exact loss, 2:59 PM).
- `horn_law_first_half`: up to N/2 with loss (1+√(π/N))^{2i} ≤ e^{√(πN)} (turning point).
- Literature/library: Lovejoy–Osburn (double twist knots, KZ series) and Hikami (torus links, math-ph/0305039, math-ph/0406042) do not evaluate Σ_j 1/(q)_j² at roots of unity. The convolution F(1) = (1/N)Σ_k e(q^k)e(q^{−k}) through the cyclic q-exponential has terms of rate 0.16, so it gives no a priori bound.
- Open: |F(1)|, |F(ζ)| ≤ e^{o(N)} (measured ≈ 1 and N^{−1/2}), and the mirror half N/2 ≤ i < N.

## Follow-up 4: mirror half (Carl "next", 3:21 PM)
File `QOU/Transcendental/MassTheory/FiveTwoInnerMirror.lean` (sorry-free).
- G_2 = 2G_1 − 1/N² from the y = 1 equation; U_k = F(ζ^{k+1})/Π_{k+1}, Π_j = ∏_{1≤m<j}(1+s^m), s = e^{iπ/N}: mirror neutral recurrence (`mirror_quot_rec` in `QOU/Core/FiveTwoGronwallDiscrete.lean`, over a commutative domain; formerly `Useq_rec`).
- `horn_law_mirror_const_loss`: |F(ζ^{n+2})| ≤ |Π_{n+2}|·e^{5π/6}(|U₁| + 1.5|U₁−U₀| + 2.5n/N²) for 3(n+1) ≤ N, from F(ζ) alone.
- Coverage now: i ≤ N/3 and i ≥ 2N/3 with constant loss e^{5π/6}; N/3 ≤ i ≤ N/2 with e^{√(πN)}. The band N/2 ≤ i ≤ 2N/3 needs the neutral mirror (same Gronwall, κ = 1); it contributes at rate ≤ 0.2916, below 0.4588.
- Open: the boundary lemma |F(1)|, |F(ζ)| ≤ e^{o(N)}.
