# 4₁: the ε-jet, the optimal truncation remainder, and the sharp band as an ε-jet cut

Dec 18 2026. Lean: `QOU/Core/FourOneEpsJet.lean`, `QOU/Transcendental/BraidKnotOctonion/KashaevEpsJetCut.lean`.
Scripts in `computations/probes/fourone_eps_jet/`: `jetfast.py` (jet), `phi0.py` (trivial series), `rich.py` (large order), `trunc3.py` (remainder test).
Data: `jet60.txt` (a_0..a_60), `phi0.txt` (b_0..b_40).

Notation: q = e^{2πi/N}, h = 2π/N, V = Vol(4₁) = 2 Cl₂(π/3),
⟨4₁⟩_N = J_N = Σ_{k=0}^{N−1} ∏_{j=1}^{k} |1 − q^j|² = Σ_k ∏_j 4 sin²(πj/N).

## 1. The ε-jet (algebraic part)

**Algorithm (all algebraic over ℚ(√3)).** Write S(k) = Σ_{j≤k} g(j/N), g(x) = 2 log(2 sin πx).

1. Euler–Maclaurin: S(k) = C(N) + F(k/N), F(x) = N∫₀ˣg + g(x)/2 + Σ_m B_{2m}/(2m)! N^{1−2m} g^{(2m−1)}(x).
2. The k-free constant C(N) is fixed algebraically by the reflection identity S(k) + S(N−1−k) = 2 log N
   (from ∏_{j=1}^{N−1} 2 sin(πj/N) = N) at the midpoint: C = log N − F(½ − 1/(2N)).
3. The saddle is x₀ = 5/6 (g(x₀) = 0). All derivatives are g^{(j)}(x) = 2π^j P_j(cot πx) with
   P₁ = c, P_{j+1} = −(1 + c²) P_j′. At x₀: cot = −√3; at ½: cot = 0. So every Taylor datum lies in π^j·ℤ[√3]/j!.
4. Gaussian sum over k with weight e^{−π√3 v²/N} and Wick moments; the π's cancel against N, leaving a series in h.

Result: J_N ≍ 3^{−1/4} N^{3/2} e^{NV/2π} Φ₁(h), Φ₁(h) = Σ a_n hⁿ, with
a_n ∈ ℚ for n even and a_n ∈ ℚ·√3 for n odd (amphichiral parity):

| n | a_n |
|---|---|
| 0 | 1 |
| 1 | 11√3/216 |
| 2 | 697/31104 |
| 3 | 724351√3/100776960 |
| 4 | 278392949/29023764480 |
| 5 | 244284791741√3/43883931893760 |
| 6 | 1140363907117019/94789292890521600 |

Checks:
* n ≤ 4 agree with the published Garoufalidis–Zagier series (11/(72√3), 697/(2(72√3)²), 724351/(30(72√3)³), 278392949/(120(72√3)⁴)).
* The log-jet log Φ₁ reproduces the repo's hard-coded table `omega41Quad` (QOU/Core/AllOrdersSaddleAndGenericKnotCuts.lean) for k = 1..8 exactly, and extends it:
  ω₉/π⁹ = 860118209659√3/49718962755, ω₁₀/π¹⁰ = 48187226692/358722675.
  So the table there is now *derived* (by this algorithm), not just encoded.
* Computed exactly to n = 60 in about a minute (pure ℚ(√3) arithmetic).

**Why not the AJ recursion.** At the Kashaev point x = q^N = 1 the AJ/WKB recursion degenerates (noted Dec 4). The Euler–Maclaurin + Wick route above is the WKB expansion of the state sum itself and needs no AJ input; AJ would only re-check it.

## 2. The trivial-connection series (new piece the remainder needs)

The same state sum has a second, k-near-0 contribution: the formal expansion of the Habiro series at q = e^{ih},
Φ₀(h) = Σ_{k≥0} ∏_{j≤k} (2 − 2 cos jh) = Σ b_m h^{2m}, b_m ∈ ℚ, each term O(h^{2k}) so it is a well-defined formal power series:

b = 1, 1, 47/12, 12361/360, 10771487/20160, 23554574521/1814400, …

Without Φ₀ the optimally truncated Φ₁ leaves an absolute error that tends to 1 (measured: 1.157 at N = 20, 1.0115 at N = 60, matching 1 + h² + 47h⁴/12).

## 3. Large order and the Stokes constant (Gevrey-1 data)

From the exact a_n (Richardson extrapolation to n = 60):

a_n · (2V)ⁿ / Γ(n) → 3/(2π) (agreement to 1e−22),

and the full form a_n = (3/2π) Σ_k (−1)^k a_k Γ(n−k) (2V)^{k−n} + O(Γ(n)/(4V)ⁿ) holds with relative error 2.5e−7 (n = 20), 1.7e−13 (n = 40), 1.3e−19 (n = 60).

So the Borel singularity of Φ₁ nearest the origin is at 2V on the positive real axis, it is the conjugate saddle Φ₁(−h), and the Stokes constant is 3. This matches the ±3 Stokes constants of Garoufalidis–Gu–Mariño (arXiv:2007.10190, §"4₁" Stokes matrices S^±(0)); here it is re-derived from the exact coefficients. The next singularity is at 4V. Φ₁ does not see Φ₀ (no singularity at V); Φ₀ grows like Γ(2m + ·)/V^{2m}, so it sees ±V.

## 4. Optimal truncation remainder (measured, N = 12..60)

Truncate Φ₁ at its smallest term (n₁ ≈ 2V/h = NV/π) and Φ₀ at its smallest term. Then

|J_N − 3^{−1/4}N^{3/2}e^{NV/2π} Σ_{n<n₁} a_n hⁿ − Σ_{m<n₀} b_m h^{2m}| ≤ C · 3^{−1/4} N^{3/2} e^{−NV/2π}

with C ≤ 1 at every N tested (C = 0.48, 0.13, 0.20, …, 0.92 at N = 60; it oscillates in sign).
Both smallest terms are about 0.2 of that same scale. So:

* the remainder is the size of the conjugate saddle (relative error e^{−NV/π}, i.e. e^{−2V/h});
* both series truncate optimally at the same scale, as resurgence predicts (Φ₁'s Borel radius 2V, Φ₀'s radius V with the extra N^{3/2}).

This is measured, not proved. The proof route is the standard superasymptotic bound from the Borel transform (Dingle/Berry–Howls form, cf. GGM), which needs the analytic continuation of the Borel transform: archimedean.

## 5. The sharp band as an ε-jet cut (proposed statement)

For every N and every n ≤ n₁(N), the cut on log J_N:

centre = log(3^{−1/4}N^{3/2}) + NV/2π + log Σ_{k<n} a_k h^k,
width = |a_n| hⁿ + (relative Φ₀ part) + e^{−NV/π}-scale term.

At N = 60 this is width ≈ 1e−17 relative, vs. KashaevSharpBand's O(1) width and KashaevConstantCut's U < 1 only from N ≈ 10⁷. Every number in the centre except V and log is in ℚ(√3)[h].

## 6. Proposed Lean (needs Carl's card before any PR)

Core (no ℝ, over ℚ(√3) = `QuadThree ℚ`):
1. `FourOneEpsJetAlgorithm`: the P_j(c) recursion, the Euler–Maclaurin/Wick algorithm as a function `epsJet : ℕ → QuadThree ℚ`; theorem: its log-jet equals `omega41Quad k` for k = 1..8 (turns the encoded table into a derived one), and a_n for n ≤ 6 as above.
2. `FourOneTrivialSeries`: Φ₀ as a `PowerSeries ℚ` (well-defined Habiro expansion), b₀..b₄.
3. `EpsJetStagedCut`: packaging of a jet + remainder envelope as a `StagedCut`, with monotone refinement lemmas.

Transcendental (one archimedean step):
4. Named hypothesis `KashaevOptimalTruncation41` (the §4 bound with an explicit C), and the theorem that it gives the §5 cut. No number in any formal proof comes from the measurements; C is a parameter of the hypothesis.

Open after this: a proof of the remainder bound (Borel continuation), and whether GZ's quantum-modularity proof for 4₁ (arXiv:2111.06645) already covers it.
