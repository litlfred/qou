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

## Follow-up 5: the two boundary values are strange functions (Dec 11)
File `QOU/BraidsAndKnots/StrangeFineRootOfUnity.lean` (sorry-free, ring-first: `CommRing R`, ζt = 1, ζ^N = 1, no division).
Write a_n = (ζ;ζ)_n and b_n = (ζ⁻¹;ζ⁻¹)_n. Reflection gives 1/a_j = conj(a_{N−1−j})/N, so
F(ζ) = N⁻²·conj(Σ ζ^{n+1}a_n²) and F(1) = N⁻²·conj(Σ a_n²).
- `bopr_root_of_unity`: Σ_{n<N} ζ^{n+1}a_n² = Σ_{n<N} b_n. This is Bryson–Ono–Pitman–Rhoades, PNAS 109 (2012), Thm 1.1 (U(−1;ζ) = F(ζ⁻¹)), proved by their polynomial method. Hence F(ζ) = F_KZ(ζ)/N², where F_KZ = Σ(q;q)_n is Kontsevich's strange function. Its growth |F_KZ(e^{2πi/N})| ~ N^{3/2} is Zagier's theorem (Topology 40 (2001); constant 1 by Hikami math/0303250 eq. (75), m = 1). So |F(ζ)| = O(N^{−1/2}), which matches the measured |F(ζ)|·√N → 1. This holds modulo that cited result.
- `fine_root_of_unity` (new): Σ_{n<N} a_n² = Σ_{n<N} Ψ_n b_n, with Ψ_n = Σ_{c≤n}(−1)^c ζ^{c(c+1)/2} (partial false theta). It is a root-of-unity form of Fine's identity Σ q^{n²+n}/(q)_n² = (q)_∞⁻¹Σ(−1)^n q^{n(n+1)/2}; the formal identity was checked to O(q⁴⁰). Proof: the same polynomial method with weights Ψ_n, plus the Newton interpolation of 1/x at the nodes ζ^{−j} (`newton_inv`).
- Exact check (`boundary_strange.py`, integer arithmetic in Z[x]/Φ_N): both identities hold for N = 2..40. Measured (floating-point, outside the probe) Σa_n² ≈ i·N²·e^{−iπN/6} and Σa_n² = F_KZ(ζ)²/N + O(N^{3/2}).
- Literature: Hikami math/0303250 and math-ph/0305039 treat Σ(q)_n and torus links. The T(2,4) Kashaev invariant is N·Σ_{c<N}(−1)^cζ^{c(c+1)/2} = N·Ψ_{N−1}, the same false theta. Neither paper treats Σ(q)_n². Chen–Zhu arXiv 2307.13670 treat twist-knot colored Jones asymptotics by saddle point.
- Open: a growth bound for Σ_n Ψ_n b_n (polynomial is expected, ≈ N²). It is a linear strange-type sum, a false-theta-weighted Kontsevich–Zagier sum, so the natural route is a strange identity / Eichler integral as in Zagier and Hikami. Elementary summation by parts fails: the step ratio r = (1−ζ^k)² has |1−r| ≥ 1, but a complex saddle at ζ^k = 2 limits the gain to e^{−0.11N} against term growth e^{0.32N}.

## Follow-up 6: boundary lemma reduced to two named growth statements (Dec 11)
- `QOU/BraidsAndKnots/StrangeFineRootOfUnity.lean` (ring-first, no division): `apoch_reflect` (a_j·b_{N−1−j} = a_{N−1}), `inner_at_zeta` (N²·Σ ζ^j c_j² = Σ a_n where c_j a_j = 1), `inner_at_one` (N²·Σ c_j² = Σ b_m²).
- `QOU/Transcendental/MassTheory/FiveTwoBoundaryStrange/Identities.lean`, `innerF_boundary_strange`: F(ζ) = (Σ_{n<N}(ζ;ζ)_n)/N² exactly, and |F(1)| = |Σ_{n<N}(ζ;ζ)_n²|/N², both at ζ = e^{2πi/N}.
- `QOU/Transcendental/MassTheory/FiveTwoBoundaryStrange.lean`, `innerF_boundary_poly`: both boundary values grow at most polynomially, under two named hypotheses.
  - `KontsevichZagierPolyGrowth` is cited (Zagier, Topology 40 (2001)).
    (2026-12-22, bean qou-kzs1: now proved, as `kontsevichZagier_polyGrowth`, with |Σ(ζ;ζ)_n| ≤ 4N². The finite strange identity 2Σ_{n<N}(ζ;ζ)_n = −Σ_{k<N} e_k(3k − (3k+2)ζ^{2k+1}), |e_k| = 1, comes from iterating a three-term functional equation N times; `MathlibExt/StrangeSumRootOfUnity.lean`.)
  - `SquareStrangePolyGrowth` is a conjecture, tracked by bean qou-sq52.
- Measured (floating point, not in any proof): Σ(ζ;ζ)_n² = K²/N + ½·conj K + O(√N), where K = Σ(ζ;ζ)_n. The recurrence at y = ζ⁻¹ makes the ½·conj K term exact: S = (1 + conj K)/2 − (1−ζ⁻¹)G(ζ⁻¹)/2, with G(y) = Σyⁿ(ζ;ζ)_n².
