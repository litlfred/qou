# Round 2: Park's exact torsion formula for 4₁, with closed-form constants and the geodesic tail (2026-12-18)

Preregistration: [`round2-park-prereg.md`](round2-park-prereg.md), written before the high-precision comparison. Scripts and outputs: [`round2/`](round2/), files `p1_constants.*`, `p2_tail3.py`, `p2_tail_L4.out`, `muon_implication.*` and `ParkFig8.lean`. Data: round-1 exact torsions, `attackA/tp.json` and `attackA/tm.json` (even N ≤ 60, both spin lifts).

**Verdict.**
- **Scope (a), mathematics: PASS.** Park's theorem, specialised to 4₁, reproduces the exact torsions. The constants agree to 10⁻¹⁴, which is the size of the remaining tail at N = 60. The whole remainder agrees geodesic by geodesic, to relative 10⁻¹⁴ for N ≥ 20.
  - The round-1 open item ("c± not identified") is closed. The constants are c± = Vol/(6π) + ¼·log(algebraic unit-type number), via Weber class invariants at 2√−3.
- **Scope (b), muon: still FAIL under all four preregistered identifications.**
  - The constant is now exact, but it sits at 10⁴–10⁶ × δ* for C1, C2 and C4.
  - The exponentially small tail is 2.8×10³ × |δ*| at N = 1/ħ (C1).
  - It is 1.8×10⁻¹¹ × |δ*| at N = 2π/ħ (C4).
  - No identification places N near 31, where the tail would have the target size.

## 1. Literature: the exact statements used

| Source | Statement used | How read |
|---|---|---|
| J. Park, *Reidemeister torsion, complex volume and Zograf infinite product for hyperbolic 3-manifolds with cusps*, arXiv:1712.08270 | **Thm 5.1** (odd powers, acyclic spin structure, n ≥ 2): \|T(M₀, ρ^{2n−1})·∏θ₀₁(0, τ_i)η(τ_i)⁻¹\|⁻¹ = \|exp((1/π)(n² − 1/12)𝕍)·G_n\|. Definitions: G_n = ∏_{m≥n} R(σ_{−(2m+1)}, m + ½) = ∏_γ∏_{m≥n}(1 − q_γ^{m+½}); q_γ = e^{−(ℓ+iθ)}; the half power is fixed by the spin structure; τ_i = v_i/u_i (l over m); the basis is normalised so that ε_{m_i} = −1; θ₀₁ = Σ exp(πin²τ + 2πin(z + ½)); η uses the nome e^{2πiτ}. **Thm 1.1** (even powers): exponent (1/π)(n² − n + 1/6)𝕍 with ∏η(τ_i)². | PDF statements quoted by a fetch tool (arXiv is blocked from this container's shell). The publication venue of 1712.08270 is to be confirmed: `literature.md` places Geom. Topol. 23 (2019) on the closed-case paper 1612.06480. |
| J. Park, arXiv:1612.06480 | closed-manifold analogue (Zograf product) | from `literature.md` |
| P. Menal-Ferrer, J. Porti, *Higher dimensional Reidemeister torsion invariants for cusped hyperbolic 3-manifolds*, J. Topol. (DOI 10.1112/jtopol/jtt024), arXiv:1110.3718 | log τ_n(M; η) ~ −n²Vol/(4π) for suitable spin structures; {τ_n} determines the complex-length spectrum up to conjugation | abstract (fetched) |
| L. Bénard, J. Dubois, M. Heusener, J. Porti, *Asymptotics of twisted Alexander polynomials and hyperbolic volume*, arXiv:1912.12946 (also listed as 1710.09963 in `literature.md`; reconcile), Indiana Univ. Math. J. 71 (2022) | twisted Alexander polynomial for Sym^{n−1} of a lift, at \|ζ\| = 1, ~ Vol·n²/(4π); extended to cusped M via Müller and MFP; Mahler-measure version | abstract (fetched) |
| T. Goda, *Twisted Alexander invariants and hyperbolic volume*, Proc. Japan Acad. 93 (2017), arXiv:1604.07490 | knot-exterior version at t = 1 | round 1, not re-read |
| D. Calegari, *Real places and torsion* (2006) | for any SL₂ℂ lift of a hyperbolic knot's holonomy, tr ρ̃(longitude) = −2 | used as an independent sanity assertion in `p2_tail3.py` |
| H. Weber, *Lehrbuch der Algebra* III (1908); N. Yui, D. Zagier, *On the singular values of Weber modular functions*, Math. Comp. 66 (1997) | 𝔣, 𝔣₁, 𝔣₂; θ₀₀/η = 𝔣², θ₀₁/η = 𝔣₁², θ₁₀/η = 𝔣₂²; 𝔣𝔣₁𝔣₂ = √2, 𝔣⁸ = 𝔣₁⁸ + 𝔣₂⁸; algebraic values at CM points | standard |
| SnapPy 3.3.2 (Culler–Dunfield–Goerner–Weeks) | cusp shape 3.4641016151 i = 2√−3; individual primitive geodesics with words (`length_spectrum_alt`); shortest complex length 1.0870701449957 ± 1.7227684498701 i | run here (scratch venv) |

## 2. Closed forms (scope (a))

**Specialisation.**
- The data have N = dim even, so the symmetric power N − 1 = 2n − 1 is odd and Park's Thm 5.1 applies with n = N/2.
- (1/π)(n² − 1/12) = (N² − 1)/(4π) + 1/(6π). This is the ring identity `exponent_split` in Lean.
- The round-1 torsion is the inverse of Park's (Fox-numerator convention).
- τ = l/m = 2√−3.
- The spin data on the cusp are ε_l = −1 for both lifts. ε_m = +1 for lift + and −1 for lift −.
- The theta characteristic is forced by the SL₂(ℤ) consistency of Park's basis-independence (prereg §2):
  - (+, −) ↦ θ₁₀ for lift +;
  - (−, −) ↦ θ₀₀ for lift −;
  - (−, +) ↦ θ₀₁ is Park's normal form, which does not occur for knots.

**Result.**

  log|T_N^±| = Vol·(N² − 1)/(4π) + c± + log|G_{N/2}^±(4₁)|, exactly, for all even N ≥ 4

  c₊ = Vol/(6π) + 2 log 𝔣₂(2√−3) = Vol/(6π) + ¼ log[2^{1/3}(A − B)] = −1.01296353389585574266198410337761…
  c₋ = Vol/(6π) + 2 log 𝔣(2√−3) = Vol/(6π) + ¼ log[2^{1/3}(A + B)] = +1.01462588790427612647101887727618…

with A = (9 + 7√3)/√2, B = 4(2 + √3), and Vol = 2Cl₂(π/3).

**Algebraic data.**
- 𝔣₁(2√−3)²⁴ = 2¹⁰(2 + √3)³, a root of x² − 53248x + 2²⁰ (PSLQ/findpoly, then the ring identity `weber_f1_minpoly`).
- 𝔣²⁴ is a root of x⁴ − 53344x³ + 3606576x² + 11077376x + 16. 𝔣₂²⁴ is a root of its reciprocal-sign companion.
- Consistency check: j = (𝔣²⁴ − 16)³/𝔣²⁴ = 2835807690.42… = j(2√−3), agreeing to 30 digits.
- Since A² − B² = 2 − √3 (Lean `weber_product`) is a unit:

  **c₊ + c₋ = Vol/(3π) + (1/6) log 2 − (1/4) log(2 + √3)** = 0.0016623540084203838…

So the round-1 PSLQ basis {Vol/π, π√3, log 2, log 3} could not have found c±: the constant needs log(2 + √3) and log of a quartic irrationality. The term Vol/(6π) is the predicted Park shift, which equals the Bergeron–Venkatesh L²-torsion constant. That is an observation, not a claim.

## 3. Check against the exact data (≥ 50 dps; no fitted parameter)

**P1, the constants.** Data minus closed form, A_N − Vol(N² − 1)/(4π) − c±^{pred}:

| N | lift + | lift − |
|---|---|---|
| 40 | 3.68×10⁻¹⁰ | 3.68×10⁻¹⁰ |
| 50 | −3.21×10⁻¹² | −3.21×10⁻¹² |
| 56 | −8.3×10⁻¹⁴ | −8.3×10⁻¹⁴ |
| 60 | 1.23×10⁻¹⁴ | 1.23×10⁻¹⁴ |

These residuals are exactly the predicted tail log|G_{N/2}| (see P2). After subtracting it, the agreement is at the 10⁻²⁸ level, limited by SnapPy's double-precision lengths times |ε| ≈ 10⁻¹⁴. **PASS** (criterion 10⁻¹²).

**P2, the tail.** `p2_tail3.py` uses 229 primitive geodesics with ℓ ≤ 4. Each one counts twice (γ, γ⁻¹). The spin sign comes from a genuine SL₂ℂ lift, and the other lift is obtained through the ℤ/2 character χ. The term is log|1 − λ_γ^{−(2m+1)}|, m ≥ N/2.

| N | ε_data(+) | ε_pred(+) | relative difference (+) | relative difference (−) |
|---|---|---|---|---|
| 10 | 7.8906859983e-3 | 7.8906874213e-3 | 1.8e-7 | 4.7e-7 |
| 20 | −3.6120593988e-5 | −3.6120593988e-5 | 1.2e-13 | 9.2e-14 |
| 30 | 5.2628020363e-8 | 5.2628020363e-8 | 1.0e-14 | 9.9e-15 |
| 40 | 3.6783112893e-10 | 3.6783112893e-10 | 2.8e-15 | 2.8e-15 |
| 60 | 1.2289641066e-14 | 1.2289641066e-14 | 7.4e-15 | 7.4e-15 |

The worst relative difference for N ≥ 10 is 4.7×10⁻⁷, from truncating at ℓ ≤ 4. **PASS** (criterion 1 %). For N ≤ 8 the truncation is visible (3 % at N = 2), as expected.

Structure of the tail:
- **Decay.** ε(N) = −2Re Σ_{γ: ℓ = ℓ₀} ε_γ e^{−(N+1)(ℓ₀+iθ₀)/2} + …. The envelope is e^{−ℓ₀(N+1)/2} with ℓ₀ = 1.08707, i.e. rate 0.5435 per unit N. This matches round 1's fitted-by-eye 0.53. It oscillates with angle θ₀/2 = 0.861 per unit N. The shortest geodesic is homologically even (χ = +1) with ε₊ = +1.
- **Spin dependence.** The first odd geodesics (χ = −1) are four with complex length 1.66289 ± 2.39212 i. They make the two lifts' tails differ at relative order e^{−(1.663 − 1.087)N/2}. That difference is visible in the data: 1 % at N = 20 and 10⁻⁴ at N = 40. Round 1's "same for both lifts" was true only to leading order.

**Disclosed process slips (none touch the predictions).**
1. `p2_tail.py` (v1) failed outright, because SnapPy's geodesic words use the unsimplified presentation.
2. `p2_tail2.py` (v2) took signs from exact ℤ[ω] traces but could not split multiplicities. Its N = 10 result (1.2 %) is superseded.
3. The first run of `p2_tail3.py` used `G.SL2C` directly. That is a generator-by-generator lift, not a homomorphism: one relator mapped to −I and the longitude got trace +2. The run gave nonsense; its L = 5 output is kept as `p2_tail_L5.0.BROKEN-signs-v1.json`. The fix is forced by mathematics, not by the data: choose generator signs so that every relator maps to +I. The script now also asserts Calegari's tr(longitude) = −2. I did see the bad match before fixing it, and the fix contains no free choice.
4. The prereg named a cutoff L ≈ 6. SnapPy's individual-geodesic enumeration costs about 3× per +0.5 in length, so I used L = 4 and print the truncation scale for each N.

## 4. What this implies for the muon (scope (b); only C1–C4 of `attackA-prereg.md`)

Setup: q₀ = 1.1099785827513808076, ħ = 0.0990817160442585, δ* = −2.112×10⁻⁷ (σ = 0.22×10⁻⁷).

| id | chart | constant-term contribution δ (lift + / −), closed form | × δ* | exp-small tail at that N, relative to the leading term | verdict |
|---|---|---|---|---|---|
| C1 | N = 1/ħ | ħ²(−1 + 2/3 + 4π·log\|θ/η\|/Vol) = −7.138e-2 / +5.185e-2 | 3.4e5 / −2.5e5 | ≲ 5.9e-4 (2.8e3 × \|δ*\|) | FAIL |
| C2 | N − 1 = 1/ħ | 2ħ + … = 0.1366 / 0.2598 | ~10⁶ | ≲ 2.8e-4 | FAIL |
| C3 | Q_N/ħ², N = 10, 12 | (π/2Vol)·Δ²ε, now an exact geodesic sum: −8.4e-3 / +7.7e-3 (lift +) | ~4e4 | it *is* the tail | FAIL |
| C4 | N = 2π/ħ ≈ 63.4 | (c − Vol/4π)ħ²/(πVol) = −1.808e-3 / +1.313e-3 | 8.6e3 / −6.2e3 | 3.8e-18 (1.8e-11 × \|δ*\|) | FAIL |

Breakdown of C1:
- The −1 in N² − 1 gives −ħ² = −9.8e-3.
- Park's Vol/(6π) gives +⅔ħ² = +6.5e-3.
- The cusp term 4π log|θ/η|/Vol · ħ² gives −6.8e-2 (lift +) or +5.5e-2 (lift −) and dominates.

All three are O(ħ²) with O(1) coefficients fixed by geometry: the cusp shape and the spin structure. None is near 10⁻⁷.

**What the closed form adds.** Round 1 found the constant empirically. It is now a theorem-level quantity: Vol/(6π) plus a Weber class-invariant logarithm at the CM point 2√−3. So nothing can be tuned in it. Under C4 the tail is negligible. Under C1 and C2 it is too big, and it oscillates.

No new identification is proposed. In particular N ≈ 31, where |Q_N − Vol|/Vol ≈ δ*, is not promoted.

## 5. Lean (scratch, not in the repo)

[`round2/ParkFig8.lean`](round2/ParkFig8.lean): ring-first, no ℝ, no fractions, √3 only through s·s = 3. `scripts/lean-verify.sh` reports **exit 0, sorry-free**. The theorems:
- `exponent_split`: 12n² − 1 = 3((2n)² − 1) + 2.
- `cube_unit`: (2 + s)³ = 26 + 15s.
- `weber_f1_minpoly`: r = 2¹⁰(26 + 15s) satisfies r² − 53248r + 2²⁰ = 0.
- `unit_inv`: (2 + s)(2 − s) = 1.
- `weber_product`: (9 + 7s)² − 2(4(2 + s))² = 2(2 − s).

These cover only the algebraic shadow. The analytic identification, that 𝔣₁(2√−3)²⁴ is that root, is numerical (PSLQ at 80 dps plus the j-check). No measured value enters the file.

## 6. Prior art to add to the paper (extends `literature.md` and `synthesis.md` item 4)

- **Park, arXiv:1712.08270, Thm 5.1 and Thm 1.1.** This is the exact source of the constant and of the tail. Confirm the venue.
- Park, arXiv:1612.06480 (Geom. Topol. 23 (2019) per `literature.md`).
- Menal-Ferrer–Porti, J. Topol., arXiv:1110.3718.
- Bénard–Dubois–Heusener–Porti, arXiv:1912.12946 / Indiana Univ. Math. J. 71 (2022). Reconcile with the 1710.09963 entry.
- Goda, Proc. Japan Acad. 93 (2017).
- Calegari, *Real places and torsion* (longitude trace −2).
- Weber, *Lehrbuch der Algebra* III, and Yui–Zagier, Math. Comp. 66 (1997), for singular values of Weber functions. The new constant formula needs these.
- Zograf's infinite product (Zograf 1980s, as cited by Park).
- Bergeron–Venkatesh, J. Inst. Math. Jussieu 12 (2013), for the Vol/(6π) coincidence; remark only.
- SnapPy, as computational software (if the paper cites computed geodesic spectra).

## 7. Open items

1. Read Park's §5 on paper. It would confirm, rather than derive, the (ε_m, ε_l) ↔ characteristic dictionary. The data already confirm it to 10⁻¹⁴, but that is evidence, not a reading.
2. **Odd N** (Park Thm 1.1, even powers, factor ∏η²). With N = 2n − 1, (1/π)(n² − n + 1/6) = (N² − 1)/(4π) + 1/(6π) again. The prediction is c_odd = Vol/(6π) + 2 log|η(2√−3)| (torsion in Park's m-basis) and tail log|F_n|, with integer powers q_γ^m, m ≥ n. Not computed: odd-N torsions need cusp homology bases.
3. A Lean statement of the full identity needs η/θ at a CM point, which is out of reach ring-first. Keep it as a cited result per the three-kinds rule.
