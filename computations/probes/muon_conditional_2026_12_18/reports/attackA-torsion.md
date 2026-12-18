# Attack A: twisted-torsion growth of 4₁ as the muon functional (result, 2026-12-18)

Preregistration: [`attackA-prereg.md`](attackA-prereg.md), written before any torsion was computed and before anything was evaluated at q₀. Scripts, data and outputs: [`attackA/`](attackA/).

**Verdict: FAIL for all four preregistered identifications, by 4 to 6 orders of magnitude.** The torsion's large-N expansion is exact and clean: the leading term is right, and nothing sits between N² and a constant. But the constant term exists and is O(1). Under any chart N ↔ ħ_q it gives a relative correction of order ħ_q² (about 10⁻² to 10⁻³), not the needed −2.1×10⁻⁷. The exponentially small remainder (the brief's "exp-small correction") has the needed size only at N ≈ 30–32. No candidate puts N there: 1/ħ_{q₀} ≈ 10.09 and 2π/ħ_{q₀} ≈ 63.4.

## 1. Literature (what is known)

| Source | Statement | Role |
|---|---|---|
| Menal-Ferrer–Porti, J. Topol. 7 (2014), [arXiv:1110.3718](https://arxiv.org/abs/1110.3718), Thm 7.1 | lim log\|T_N\|/N² = −Vol/(4π), ρ_N = Sym^{N−1}∘hol (odd N; even N for acyclic spin structures). No subleading terms | leading term (cusped) |
| Müller, *Asymptotics of the Ray–Singer analytic torsion of hyperbolic 3-manifolds* (2012), [arXiv:1003.5168](https://arxiv.org/abs/1003.5168) | closed M: log\|τ(ρ_{2k+1})/τ(ρ_5)\| = Σ_{j=3}^{k} log\|R_{2j}(j)\| − (1/π)Vol·(k(k+1) − 6). The Ruelle sum converges, with an exponentially small tail | exact form, closed case |
| J. Park, Geom. Topol. 23 (2019) 3687, [arXiv:1712.08270](https://arxiv.org/abs/1712.08270) | cusped, **exact**: 1/\|T(M, Sym^{2(n−1)})·∏η(τ_i)²\| = \|exp((1/π)(n² − n + 1/6)V)·F_n\|, with F_n = ∏_γ∏_{m≥n}(1 − q_γ^m) (Zograf tail). In N = 2n − 1: Vol(N² − 1)/(4π) + Vol/(6π) + cusp η-term + exp-small. (I read the coefficient through a fetched summary; my exact data confirm the N² − 1 form independently.) | exact subleading structure |
| Bénard–Dubois–Heusener–Porti, [arXiv:1912.12946](https://arxiv.org/abs/1912.12946) | the same limit for twisted Alexander polynomials at every \|ζ\| = 1, both spin lifts; Mahler-measure version | both lifts |
| Goda, Proc. Japan Acad. 93 (2017) ([1604.07490](https://arxiv.org/abs/1604.07490)) | knot-exterior case via twisted Alexander at t = 1 | — |
| Aso, [arXiv:2609.29124](https://arxiv.org/abs/2609.29124) | Q_N = (π/2)log(A_{N−2}A_{N+2}/A_N²) → Vol + 2π²i·CS, numerical only, includes 4₁ (n ≤ 15) | the C3 functional |
| Müller–Pfaff, Wotzke; Park, [arXiv:1612.06480](https://arxiv.org/abs/1612.06480) (closed case, Zograf product) | Ruelle-zeta / analytic-torsion identities behind the above | background |

I found no exact closed formula for T_N(4₁) in all N (Dubois, Yamaguchi, Tran and Kitano give low-dimensional and twist-knot cases). Aso tabulates odd-N values. **Prior art to add to the paper:** Park 2019, Bénard–Dubois–Heusener–Porti, Goda 2017, Aso, besides the brief's Müller 2012 and Menal-Ferrer–Porti 2014.

## 2. Computation (scope (a): exact mathematics)

- **Set-up.** π₁ = ⟨x, y | w x w⁻¹ y⁻¹⟩ with w = x⁻¹yxy⁻¹. The holonomy is x ↦ [[1,1],[0,1]], y ↦ [[1,0],[−ω,1]], with ω = e^{2πi/3} ∈ ℚ(ζ₆); the script checks the relation exactly. I changed generators to (x, z = xy) because z is loxodromic (tr = 2 − ω). Then T_N = det Φ(∂r/∂x) / det(Sym^{N−1}(z) − 1). The arithmetic is exact in ℚ(ω), for N = 2, 4, …, 60, both spin lifts (± = tr ρ(meridian) = ±2).
- **Convention.** This is the Fox-numerator convention, so log\|T_N\| grows like +Vol N²/(4π). It is the inverse of Menal-Ferrer–Porti's sign.
- **The values are rational integers.** Lift +: −2, 4, −98, 9604, −3225800, … Lift −: 6, 36, 726, 72900, 24530904, … (full list in `attackA/tp.json`, `attackA/tm.json`).
- **Structure, read from exact data with no regression** (third differences, `attackA/analyze-output.txt`):

  log\|T_N\| = Vol(4₁)·(N² − 1)/(4π) + c_± + ε(N)

  - **No linear term.** The third difference with step 2 falls to 10⁻¹³ by N = 56.
  - **The constants:** c₊ = −1.01296353389584 and c₋ = +1.01462588790429. They are read from N = 60, where |ε| < 10⁻¹³. A PSLQ search over {Vol/π, π√3, log 2, log 3} found no closed form. Park's formula says they should be a Vol/(6π) term plus η(cusp shape) plus normalisation terms. **I have not identified them; this is open.**
  - **The remainder ε(N)** is the same for both lifts and oscillates in sign. It falls from about 4×10⁻⁵ at N = 20 to 4×10⁻¹⁰ at N = 40 and 3×10⁻¹² at N = 50, an envelope of about e^{−0.53N}. That is consistent with e^{−ℓ₀N/2}, ℓ₀ ≈ 1.087, the shortest geodesic of 4₁ (the Zograf/Ruelle tail).
  - **Aso's second difference.** Q_N − Vol is −1.7×10⁻² at N = 10, 6×10⁻⁶ at N = 26, and 1.3×10⁻⁹ at N = 40. This confirms his numerics for even N.

## 3. The preregistered candidates at q₀ (scope (b): physics reading)

ħ_{q₀} = 0.0990817160, so 1/ħ = 10.0927 and 2π/ħ = 63.414. The target is δ* = −2.112×10⁻⁷, with σ = 0.22×10⁻⁷.

| id | identification | derived relative correction δ | δ / δ* | verdict |
|---|---|---|---|---|
| C1 | N = 1/ħ, 4π·log\|T_N\| | (−Vol + 4πc)ħ²/Vol: lift + −7.14×10⁻², lift − +5.18×10⁻² | ~3×10⁵ | FAIL |
| C2 | N − 1 = 1/ħ | 2ħ + 4πc·ħ²/Vol: +0.137 / +0.260 | ~10⁶, wrong sign | FAIL |
| C3 | Q_N/ħ² at the even N bracketing 1/ħ | N = 10: −8.4×10⁻³ / −1.10×10⁻²; N = 12: +7.7×10⁻³ / +9.0×10⁻³ | ~4×10⁴, sign flips | FAIL |
| C4 | N = 2π/ħ, log\|T_N\|/π | (c − Vol/4π)ħ²/(πVol): −1.81×10⁻³ / +1.31×10⁻³ | ~10⁴ | FAIL |
| (not preregistered, sensitivity) | C1 with the Menal-Ferrer–Porti normalisation T_N/T_2 | −0.114 / −0.057 | ~10⁵ | FAIL |

**Why every candidate fails (structural).**

- **The polynomial part already gives O(ħ²).** Under any chart N = a/ħ, it contributes the exact relative term −ħ²/a² (from the −1 in N² − 1), plus 4πc·ħ²/(a²Vol). Both are O(ħ²) ≈ 10⁻², with O(1) coefficients.
- **A shifted chart is worse.** An affine shift N = a/ħ + b adds an O(ħ) term.
- **What it would take.** Reaching −2×10⁻⁷ would need the ħ² coefficient to cancel to about 2×10⁻⁵ of its natural size. Choosing a normalisation or chart to make that happen would be tuning.
- **The exponentially small route.** Only C3 removes the polynomial part. Its remainder reaches the target size only near N ≈ 30–32 (|Q_N − Vol|/Vol = 4.4×10⁻⁷ at N = 30 and 5×10⁻⁸ at N = 32). No preregistered identification puts N there, so I am **not** promoting N ≈ 31 to a candidate after the fact.

**What survives (scope (a)).** The torsion is a genuine functional whose leading growth is Vol·N²/(4π), with exact subleading structure: the polynomial part is N² − 1, then a constant, then an e^{−ℓ₀N/2} tail. With the 4π normalisation it reproduces "Vol/ħ²" at leading order. It is not the muon relation's next term.

## 4. Lean (algebraic part only)

[`attackA/TorsionChart.lean`](attackA/TorsionChart.lean) imports only Mathlib tactics and has no sorry. `scripts/lean-verify.sh` reports exit 0. Everything is ring-first, with no fractions and no ℝ:

- `attackA_second_diff`: ((N+2)² − 1) − 2(N² − 1) + ((N−2)² − 1) = 8 over ℤ. The second difference kills all subleading polynomial terms.
- `attackA_chart_C1`: in a CommRing, N·h = 1 implies h²(N² − 1) = 1 − h².
- `attackA_chart_C2`: m·h = 1 implies h²((m+1)² − 1) = 1 + 2h.

No measured value enters any of these.

## 5. Open items

1. **Closed form of c±.** Park's theorem adapted to even N and this normalisation should give it through η(2√−3) and Vol/(6π). It would not rescue the attack.
2. **Odd N** (non-acyclic, needs cusp-cycle bases) was not computed. Park's formula predicts the same N² − 1 polynomial part.
3. **A different functional.** A torsion functional with zero constant term, if one could be *derived* rather than chosen, would still need a reason for N ≈ 31 at q₀. This is recorded as a dead end for the "N ↔ 1/ħ" form of the brief's option A.
