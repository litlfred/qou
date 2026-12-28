# Errata for the cited results formalised on `claude/cited-results-foundations-2026-11-29`

Owner ruling, 2026-11-29: every entry below is an **unconfirmed reading** until the source PDF
is checked. Each Lean file carries the same entries in its own `## Errata` section, a
`## Provenance` section naming the text it was formalised from, and a `-- Erratum (x)` comment
at each declaration that uses an entry. This follows the editorial notes and provenance note of
the UGB paper (`folio/unital-groebner-bases/unital-groebner-bases-chapter/generator-choice-lemma-proof.*`).

| Item | Source | Entry | Printed | Used | Lean use site |
|---|---|---|---|---|---|
| 23 | Andersen–Mistegård, arXiv:1811.05376v4, Thm 2 (TeX source) | (a) eq. (4) constant | `iκ/(4π)` | `κ/(4πi)`, from the paper's definition of `Z₀` | `QOU/MassTheory/AndersenMistegardBorel.lean`, `BorelClause` |
| 23 | same | (b) clause 3, missing hypothesis | every Seifert homology sphere | no non-zero pole with integral Chern–Simons value (`NoIntegralCS`); fails for `Σ(9, 25, 49)` | `QOU/Transcendental/MassTheory/AndersenMistegardBorel/KappaSq.lean`, `AndersenMistegardThm2` |
| 23 | same | (c) clause 3, eq. (5) | `Ω = −2πi CS* + 2πiℤ` | the same equality modulo `2πiℤ`; as printed it fails for every `X` (`pole_set_ne_literal`, proved) | `QOU/Transcendental/MassTheory/AndersenMistegardBorel/KappaSq.lean`, `PoleClause` |
| 45 | Garoufalidis–Wheeler, *Modular q-holonomic modules*, Thm 1.7 (extracted text) | (a) eq. (204) coefficient | `2ξ B(q^{1/2}ξ)` | `2q^{1/2}ξ B(q^{1/2}ξ)` | `QCalculus/GaroufalidisWheelerFigureEight.lean`, `Bfuel` |
| 45 | same | (b) eq. (201) sign | `(−1)^k` | `(−1)^{k+1}`, as in (200) | same file, `fMinus1` |
| 45 | same | (c) weights in (29)/(32) | `κ = (1, 0)` | `κ = (0, 1)`, as in §5.2 | same file, `kappa` (printed value kept as `kappaSource`) |
| – | same paper, Thm 1.4 with Def. 1.1 | poles in the parameters | the cocycle has poles in `z` only | modular away from the `τ` where the parameters are resonant | `QOU/Transcendental/QCalculus/GaroufalidisWheelerHypergeometric.lean`, `IsModularOffResonant` |
| – | same paper, Thm 1.5, §4.1 after (164) | pole set of `Ω_S` | `ℤ_{≥0} + ℤ_{≥0}τ` | `−m − nτ`, `m ≥ 0`, `n ≥ 1` | `QOU/Transcendental/QCalculus/GaroufalidisWheelerPochhammerModuleReal.lean`, `OmegaSModular` |
| 33 | Butruille, arXiv:math/0612655v1, Thm 1 (extracted text) | (a) Def. 1.2 | nearly Kähler (Kähler allowed) | strict nearly Kähler | `BraidKnotOctonion/ButruilleHomogeneousNearlyKahler.lean`, `NKStructure.strict` |
| 33 | same | (b), (c) readings | "homogeneous", "up to homothety" | NK automorphisms; carried by a diffeomorphism with `g' = cg`, `J' = ±J` | same file, `IsNKHomothety` |
| 26 | McSpirit–Rolen, arXiv:2505.00799v2, Cor. 1.6 (TeX source) | (a) (c) "recovers" | median resummation recovers `g` | `g` = singular part + `S_med(φ₀)`; proved in this form (`mcSpirit_rolen_corollary_1_6_c`) | `QOU/MassTheory/McSpiritRolenModularResurgence.lean`, `McSpiritRolenCor16c` |
| 26 | same | (b) (b) on `SL₂(ℤ)` | as printed | as printed; vacuous, which is proved (`MaassWaveformHalf.coeff_eq_zero`) | same file, `McSpiritRolenCor16b`; `McSpiritRolenModularResurgence/NoMaass.lean` |
| 26 | same | (c) weight range | Cor. 1.2 vs Thm 1.5 | Thm 1.5 | same file, `HalfIntegralCuspForm` |
| 26 | same | (d) singular part of the Type-6 expansion | constant `−8` | constant `−4` | same file, `type6Singular` |
| 26 | same | (e) (a), the group | `γ ∈ Γ₀(N)`, no convention for `d < 0` | `γ ∈ Γ₀(N)` with `d > 0` | same file, `McSpiritRolenCor16a` |
| 26 | same | (f) (a), the L-function condition | Stokes constants are the coefficients of an L-function with an Euler product (Fantini–Rella, arXiv:2404.11550v3, Defs. 3.1, 3.2) | the same without the Euler product; as printed it fails for Tunnell's form of weight `3/2` | `QOU/Transcendental/MassTheory/McSpiritRolenModularResurgence/EichlerQMF.lean`, `mcSpirit_rolen_corollary_1_6_a`; `MathlibExt/TunnellCoefficients.lean`, `not_multiplicative` |
| 26 | same | (g) (a), the cusp condition | a cusp form vanishes at every cusp (§2.2) | as printed; the structure asks for it at `i∞` only, so the proof takes the other cusps as a hypothesis | `QOU/Transcendental/MassTheory/McSpiritRolenModularResurgence/CuspAtRational/HalfIntegralCuspFormDOdd.lean`, `HalfIntegralCuspForm.VanishesAtCusps` |
| 26 | same, Thm 1.5 | (h) Type 6, the obstruction | the Borel–Laplace sum of the asymptotic series; `2 g\|γ` is the discontinuity (§3.3) | that sum, plus the singular part, minus `1/(cz + d)`; the last term comes from the constant term `1` of `g` | `QOU/Transcendental/MassTheory/McSpiritRolenModularResurgence/Theorem15.lean`, `mcSpirit_rolen_theorem_1_5` |
| – | Crew–Fantini–Goswami–Osburn–Wheeler, arXiv:2304.07001v3, proof of Thm 1.2 (TeX source) | the pole set `𝒩_{1,f}` | the points where one or the other of two divisibility conditions fails ("or") | the points where both fail, that is `f̃(ℓ) ≠ 0`; each condition makes one of the two sines vanish | `QOU/Transcendental/MassTheory/CrewPartialTheta/Theorem12.lean`, `resurgence_partial_theta` |
| – | Li–Wang, arXiv:math/0604057v2, Thm 3.3 (ii) (extracted text) | branch of `arg l` | fixed branch `0 ≤ arg < 2π` (§3.2) | `arg l` continued along the loop, as in the source's (3.8) | `QOU/Transcendental/MassTheory/LiWangRegulatorPeriods/Defs.lean`, `xiPeriod` |
| 39 | Khesin, Moscow Math. J. 3 (2003), Thm 2.2 (extracted text) | (a) Def. 2.1 primitive independence | assumed in general | hypothesis `WellPosed` | `MathlibExt/KhesinHelicityInvariance.lean`, `WellPosed` |
| – | Kirillov, arXiv:hep-th/9408113v2, Prop. 2 (TeX source) | eq. (2.64) (i) | `Li₂(a + b − ab; q)` | `Li₂(a + b − ba; q)`, as in the source's (2.59); as printed it holds only when `ba = 0` (`printed_iff`, proved) | `MathlibExt/QuantumDilogFunctionalEquation.lean`, `kirillov_prop_2` |
| – | McPhail-Snyder–Reshetikhin, arXiv:2509.02354v2, Thm 4.5 (TeX source) | the prefactors at a negative crossing | `ω^{−(N−1)(ζ⁰+ζ¹)}` in `Z̄_E`, `ω^{+(N−1)(ζ⁰+ζ¹)}` in `Z̄_N` and `Z̄_S` | the opposite signs, as in the source's Definition 4.4; only these give the inverse of the positive braiding (`Coloring.mirror_comp`, proved) | `MathlibExt/HolonomyBraiding/Factorization.lean`, `holonomy_braiding_factorization` |
| – | Braden–Northover, SIGMA 8 (2012) 065 = arXiv:1206.6004, Thm 1 (TeX source) | the constant | `D(Ax) = −960(9 + 4√5) C(x)` | `D(Ax) = 960(9 + 4√5) C(x)`; the sign is fixed by the point `(0, 1, 1)` (`dye_at_point`, proved). The equivalence of the two sextics is unaffected | `BraidKnotOctonion/BringHulekCraig.lean`, `dye_hulekCraig` |
| – | Di Vizio–Ramis–Sauloy–Zhang, *Équations aux q-différences*, Gazette SMF 96 (2003), §4.4 (extracted text) | eq. (4.11.5) | `P(q^m) = (−1)^m q^{m(3m+1)/2} (q⁻¹; q⁻¹)_m (q⁻¹; q⁻¹)_∞` | twice this value: near `q^m` the transform is `2q^{m²+m}/(q^m − ξ)` (`phiReg_self`, proved). The growth orders are unaffected | `QOU/Transcendental/MathlibExt/TwoLevelSummation/Poles/PhiRegSelf.lean` |
| – | Nguyen–Tran, arXiv:2006.02042v1, Lemma 2.1 (TeX source) | the operator in the proof | `Q = R^m P^r` | `Q = P^{r−1} R^{m+1} P`; with the printed order `Q J_K = 0` does not follow. The statement is unaffected | `QOU/BraidsAndKnots/NguyenTranTorus.lean`, `nguyen_tran_lemma_2_1` |
| – | Murakami, arXiv:1102.3530v1, remark after the definition of `φ(u)` (extracted text) | modulus of `e^u + e^{-u} - 1 - √((e^u + e^{-u} + 1)(e^u + e^{-u} - 3))` | 4 (§3) | 2; its square is 4, since the two roots are conjugate with product 4. The conclusion, that `φ(u)` is purely imaginary, stands | `QOU/Transcendental/MathlibExt/FigureEightGrowth/MurakamiTheorem.lean`, `phiOf` |
| – | Murakami–Yokota, arXiv:math/0401084, as quoted in Murakami, arXiv:1102.3530v1, Thm 1.2 (extracted text) | existence of the limit of `log J_N(4₁; exp((u + 2πi)/N))/N` | for `u = 0` and every `u` near 0 outside `πiℚ` | not for every such `u`: near 0 there are purely imaginary `u` outside `πiℚ` with no limit (`limit_fails`, proved). Proved for `u = 0` and small real `u` | `QOU/Transcendental/MathlibExt/MurakamiYokota/Corrected.lean`, `murakami_yokota_corrected` |
| – | Yekutieli, arXiv:1007.1250v4, Lemma 4.4.13 (PDF) | the constants in the proof | `a₀ = 2m`, `a₁ = 2 ∑ len(Z_j)` | `a₀ = 0`, `a₁ = 3 l`, with `l` the number of segments. The printed bound fails for small kites: with `X = [0, 1/8]²`, `α = \|x − y\| dx` and `β = dα` there are 4 bad indices for `k = 2`, and `4 > 2 + √2`. The statement of the lemma, where the constants are not given, is unaffected | `QOU/Transcendental/MathlibExt/PiecewiseSmooth/BadIndices.lean`, `exists_ncard_bad_le` |

The numerical checks behind item 45, and behind item 43's equations (11) and (18), are in
`computations/audits/gw_modular_qholonomic_checks.py` (mpmath, 60 digits, no floating point).
They compare the paper's equations with each other and are not proofs.

To confirm an entry: check it against the PDF, then change its status line in the Lean file and
this table to "confirmed" or "withdrawn".
