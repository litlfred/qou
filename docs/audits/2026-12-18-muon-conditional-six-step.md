# The muon Conditional (conj:muon-lepton-relation) under the owner's six-step brief: two rounds, no derived correction (2026-12-18)

Owner brief 2026-12-18 14:08Z (state the problem in physics and ≥ 2 math terms, catalogue attempts and attacks, launch agents on the tractable ones, deep literature search, ingest, re-prioritise, attack all; 14:09Z "lit review should make sure to track prior art we need to add"). Owner card 2026-12-18 15:23Z: "Yes, one PR".
Beans `qou-hebw`, `qou-6gf9`, `qou-2002`. Scope (a) throughout, with one theorem-level check (Park's formula for 4₁). Nothing is wired, no pin or scored row moves, and no measured value enters a proof. Every attack was preregistered before evaluation at q₀; the preregistrations and full reports are in [`computations/probes/muon_conditional_2026_12_18/reports/`](../../computations/probes/muon_conditional_2026_12_18/reports/).

Lean (sorry-free, any commutative ring, no ℝ, no division; `scripts/lean-verify.sh` exit 0 on each):
[`QOU/MassTheory/MuonConditional/`](../../folio/quantum-observable-universe/lean/QOU/MassTheory/MuonConditional/): `ParkFig8`, `TorsionChart`, `ReadoutRealQ`, `GoldenConeCount`, `FaddeevWickPairing`.

## 1. The problem

**Physics.** The proton pin puts m_μ/m_e = Vol(4₁)/ħ_q² 211 ppb (9.5σ) above CODATA 2022. The pins of the two identities sit 11.6 ppb apart. The relation is the derived leading term, and the next term is not derived.

**Math, four framings.**
- **Braids:** the connector μe⁻¹ is conjugate to σ₀σ₁⁻¹, which maps to the cat map RL, whose bundle is the 4₁ complement (`ConnectorVol41Chain.g_conj_V`).
- **Bloch group:** ħ_q²μ = m_e·ι(2[ζ₆]) (#14627). The archimedean readout of 2[ζ₆] would need a derived correction of relative size −2.112e-7.
- **Lattice cone / ILP:** 1/ħ_q² = Σ_{ℕ²} p^{|γ|} (#14384).
- **Dynamics:** twisted torsion growth of the 4₁ complement.

The catalogue of 12 earlier attempts is in `reports/brief.md` §3.

## 2. Literature (prior art to add)

Only twisted-torsion growth gives an N² (↔ 1/ħ²) scaling with Vol: Müller 2012, Menal-Ferrer–Porti 2014, Park 2016/2019, Pfaff, Bénard–Dubois–Heusener–Porti (arXiv 1912.12946). Every volume-conjecture statement has Vol/ħ to the first power. No physics paper supports a lepton-mass/volume relation. The full table (35 sources), the prior-art list and the upload list are in `reports/literature.md` and `reports/library-summaries/INGEST.md`. The proxy blocks every PDF host, so the 17 summaries come from text copies and are marked "check against PDF". The owner uploaded the PDFs (qou-private `uploads/`, commit f553fab9b2), and the three verification debts are closed in §4b.

Prior art the paper should cite where it states these results: Park arXiv 1712.08270 and 1612.06480; Menal-Ferrer–Porti; Müller; Pfaff; Bénard–Dubois–Heusener–Porti; Andersen–Kashaev 2014; Garoufalidis–Kashaev 1304.2705; Murakami–Tran 2109.04664; Faddeev–Kashaev 1994; Riley and Humbert (4₁ group of index 12 in PSL₂(ℤ[ω])); Hirzebruch–Zagier (golden cone).

## 3. Results

| Attack | Verdict | Ratio to the needed −2.112e-7 |
|---|---|---|
| A, twisted torsion (exact over ℚ(ω), N ≤ 60) under 4 preregistered N ↔ ħ charts | constant term gives O(ħ²) | 10⁴–10⁶ |
| A′, Park's formula for 4₁ (round 2) | **confirmed in closed form** (below); muon charts still fail | 10⁴–10⁶; tail 2.8·10³ or 1.8·10⁻¹¹ |
| B, real-q readouts: Faddeev Φ_b, Andersen–Kashaev, cone sum, cyclic dilog | first corrections O(ħ), O(ħ²) | ≥ 1,650 |
| C, the cone: golden cone, mod RL, quadratic grading, Markov partition | RL is hyperbolic, so no invariant positive grading; corrections are powers of ħ. Mod RL gives ζ_{ℚ(√5)} with leading 1/t | negative |
| D, real/unitary (Wick) pairing of the Faddeev readout (round 2) | no relation of Φ_b maps real q to unitary q. Real q is interior in τ = b², unitary q is on the boundary, and every symmetry checked preserves both. In the chart the pairing forces, the sign is wrong (−0.14×, −0.50×) | refuted |

**The Faddeev ħ⁴ near-miss, recorded so it is not re-found.** In the ħ_q chart, the ħ⁴ term −7√3ħ⁴/(2880V) of B1 alone is 0.946× the target, and a geometric Wick pair gives 1.23×. Both depend on choosing that chart, and no relation forces it. A look-elsewhere count finds 1 of 18 genuine pairing forms within 1σ. Like #14323 (13 of 432) and #14375 (hits only at S = 0), it is a coincidence of scale, not a derivation.

**Park's formula for the figure-eight (theorem-level check).** For even N and the two spin lifts ±,
log|T_N^±| = Vol·(N² − 1)/(4π) + c± + log|G_{N/2}|, with
c₊ = Vol/(6π) + 2 log 𝔣₂(2√−3) = −1.01296353389585…, c₋ = Vol/(6π) + 2 log 𝔣(2√−3) = +1.01462588790427…
Here 𝔣, 𝔣₂ are Weber functions at the cusp shape 2√−3. Their sum is c₊ + c₋ = Vol/(3π) + (1/6) log 2 − (1/4) log(2 + √3). G is Park's product over closed geodesics, which decays like e^{−ℓ₀(N+1)/2} with ℓ₀ = 1.08707. Checked against exact Fox-calculus torsions: the constants agree to 10⁻¹⁴, and the tail, built from 229 SnapPy geodesics, agrees to relative 10⁻¹³–10⁻¹⁵ for N ≥ 20.
- The analytic statement is Park's theorem, cited. The Lean file `ParkFig8` holds only its algebraic shadows: the exponent split, the Weber minimal polynomial and the unit (2 + √3)(2 − √3) = 1.
- The assignment of theta functions to lifts was fixed by modular consistency before the precision check.
- Odd N is not computed.

## 4. Verdict

No framing tried (braids, Bloch, cone, torsion, Faddeev, pairing) produces a derived correction of size 2e-7. Every power correction is about ħ ≈ 0.1 in size. Only an exponentially small term could reach the target, and the one structure that has such terms (Park's geodesic tail) misses under every fixed N ↔ ħ chart. The muon relation stays the derived leading term, with its 9.5σ residual reported as is. The Conditional row is unchanged.

## 4b. Verification debts closed against the PDFs (owner upload, qou-private commit f553fab9b2)

- **Park's cusped exponent (arXiv 1712.08270v1).** Thm 1.1, eq. (1.3), for ρ_{2(n−1)} (dimension N = 2n − 1) has exponent (1/π)(n² − n + 1/6)·𝕍. With n = (N+1)/2 this is 𝕍(N² − 1)/(4π) + 𝕍/(6π), consistent with Menal-Ferrer–Porti's N²·Vol/(4π). The "n²/2" in the text-copy summary was an extraction error. Thm 5.1, eq. (5.1), for ρ_{2n−1} (N = 2n, the case used in §3) has exponent (1/π)(n² − 1/12)·𝕍 and cusp factor ∏θ₀₁(0, τᵢ)η(τᵢ), for an acyclic spin structure in a basis with ε_m = −1. Its exponent is (N² − 1)/(4π) + 1/(6π) times 𝕍, which is `ParkFig8.exponent_split`. Our constants write that cusp factor as Weber functions at the cusp shape, and the 10⁻¹⁴ agreement with the exact torsions fixes the basis.
- **Pfaff's exponent (arXiv 1206.0228v1, Jonathan Pfaff).** Thm 1.2 has exp(−(1/π)·vol(X)·(m(m+1) − 6)), with ρ(m) of highest weight m ∈ ½ℤ (dimension 2m + 1). So m(m+1) = (N² − 1)/4, and 1/π is correct (the "4/π" was an extraction error).
- **The 4₁ table.** Bénard–Dubois–Heusener–Porti (arXiv 1912.12946, Indiana Univ. Math. J.) has no 4₁ table; its appendices are on torsion and cohomology. The exact 4₁ data are in Goda (arXiv 1710.09963v3, *Hyperbolic volume and twisted Alexander invariants of knots and links*), Example 8.2.
- **An independent check of our exact torsions.** Goda's values for ρ₂⁺ satisfy |A⁺_{K,4}(1)| = 2, and 4π log|A⁺_{K,n}(1)|/n² = 1.97120 at n = 20 and 2.00380 at n = 30. Our exact |T_N^+| (`attackA/tp.json`) equals 2·|A⁺_{K,N}(1)| at N = 4, 20 and 30: the log-differences are log 2 to the 3 digits Goda prints. That is a constant normalisation factor, so the two computations agree.

## 4c. Lean: exact torsions and Park's volume limit (owner card, 2026-12-18)

- **`QOU/MassTheory/MuonConditional/Fig8ExactTorsion.lean`** (ring side). Over any commutative ring `R` with ω² + ω + 1 = 0 it proves the knot relation w x = y w for the holonomy X = [[1,1],[0,1]], Y = [[1,0],[−ω,1]] (`knot_relation`) and Fox's fundamental formula for every word and every representation into a ring (`fox_fundamental`). For N = 2, 4, 6 and both spin lifts it proves det Φ(∂r₂/∂x) = T_N · det(Φ(z) − 1), with T⁺ = −2, 4, −98 and T⁻ = 6, 36, 726 (`torsion_plus_two` … `torsion_minus_six`), and that Φ(r₂) = 1 (`relator_plus_six`, …). Operators are square kernels `Kern n R = Fin n → Fin n → R` with composition (A·B)ᵢⱼ = Σₖ AᵢₖBₖⱼ, made into a ring in the file (`Kern.instRing`), not Mathlib's `Matrix`; the determinant `Kern.det` is the first-row cofactor (Laplace) expansion, computed over R with no division, and it commutes with ring maps (`Kern.det_map`). The file proves it equals the Leibniz determinant ∑_σ sign σ ∏ᵢ M i (σ i) over any commutative ring (`Kern.det_eq_leibniz`, by splitting each permutation by the image of row 0). Lean computes Sym^{N−1} (`symPow`) and the Fox derivative itself, from the 2×2 kernels and the word. A kernel `decide` over a computable ℤ[ω] (`Eis`) checks that they equal the printed literals, along with the determinants. A ring map ℤ[ω] → R carries the result to `R`. Over ℤ[ω], det(Φ(z) − 1) ≠ 0. Data only: the literals and the integers T_N, printed by `lean-gen/gen_fig8.py` (exact arithmetic) in the working folder. Lean checks each one. It also fixes the two lifts by their peripheral signs: the longitude y⁻¹xyx⁻¹x⁻¹yxy⁻¹ goes to [[−1, 4ω+2], [0, −1]] in both lifts (trace −2, commuting with the meridian, off-diagonal entry the cusp shape), and the meridian has trace +2 in ρ⁺ and −2 in ρ⁻ (`holLong_eq`, `tr_holLong`, `tr_meridian_plus`, `tr_meridian_minus`). Cited, not proved: that the Wada quotient is the Reidemeister torsion (M. Wada, Topology 33 (1994) 241–256, doi:10.1016/0040-9383(94)90013-2; T. Kitano, Pacific J. Math. 174 (1996) 431–442, doi:10.2140/pjm.1996.174.431), and that these peripheral signs are Park's (ε_m, ε_ℓ) labels (J. Park, Geom. Topol. 23 (2019) 3687–3734, arXiv:1712.08270, §5). Tracking bean for formalising the Wada–Kitano identification: qou-wdkt. N = 8 (9604, 72900) ran out of kernel memory and is not in Lean.
- **`QOU/Transcendental/MassTheory/MuonConditional/ParkTorsionFig8.lean`** (one T3 step). The hypothesis class `ParkTorsionAsymptotic T V` has no instance. It states Park's Thm 5.1, eq. (5.1), for 4₁ as log|T_{2n}| = V((2n)² − 1)/(4π) + c + ε n for n ≥ 2, with |ε n| ≤ C e^{−an}, a > 0. The exponential bound is the standard Zograf-tail estimate, which is not part of Park's statement. The class fixes T 1 = −2, T 2 = 4, T 3 = −98, which ties it to the file above. `tendsto_secondDiff_logTorsion` proves (π/2)(L(n+2) − 2L(n+1) + L(n)) → V. The constant 8 = second difference of N² − 1 along N ↦ N + 2 (`TorsionChart.attackA_second_diff`) makes the polynomial part exactly V, and c cancels. So Vol(4₁) is one archimedean step (log and limit) from integer data. No measured value enters.
- Checks: `scripts/lean-verify.sh` passes on both files (exit 0, sorry-free; `Fig8ExactTorsion.lean` in about 40 s). `#print axioms` on `torsion_*`, `relator_*`, `knot_relation` and `det_symZ_sub_one_ne_zero_six` shows only propext, Classical.choice and Quot.sound (`fox_fundamental`: propext). No `sorry`, `native_decide` or `axiom`; no baseline edited. Rework without `Matrix` (owner card, 2026-12-18): the file has 0 `Matrix` tokens and 0 `!![` literals, and the pre-transcription audit classifies it at T2 (`[CommRing R]`, ring maps; no module, linear map, matrix or field). `strangler-ratchet-diff.py` and `nonexact-compute-audit.py --check` print the same output with and without the file (the remaining findings come from the sparse clone), so the file adds no crossing in any ratchet. The earlier version had flagged `matrix-use` NEW (22 literals, 53 type uses) and `pre-transcription` (0 → 4).

## 5. Open

- An N ↔ ħ identification derived from the corpus rather than chosen: the only way Park's exp-small tail could enter.
- Odd N in Park's formula (prediction c = Vol/(6π) + 2 log|η(2√−3)|).
- Library ingest of the uploaded PDFs (qou-private `uploads/`) through the document-intake skill.
