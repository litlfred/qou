# Muon Conditional: literature ingest (2026-12-18)

Inputs: `../literature.md` §4 (15 PDFs to ingest) and `../brief.md`. Conventions: `skills/local/document-intake.md`; held-check against `library/INDEX.md` (899 docs) on the read-only sparse clone. **Nothing was committed to the repo.**

## 0. Fetch outcome

**No PDF could be saved.** The session proxy refused every PDF host tried (HTTP 403 `connect_rejected`): arxiv.org, export.arxiv.org (the host the intake skill recommends), msp.org and ddd.uab.cat. Per the proxy's instruction, no further hosts were probed.

The web-fetch tool *could* read stored text extractions of the arXiv PDFs (usually the first ~100 kB). Every summary below is written from those extractions and carries equation numbers. **They are not a substitute for the PDFs when a statement enters a QOU proof**, and three verification debts are open (§3).

## 1. Source table

| # | Source | Status | Summary file | Held in QOU library? | Feeds |
|---|---|---|---|---|---|
| 1 | Park, cusped Zograf identity, arXiv:1712.08270 | **blocked** (PDF); text read | [park-1712.08270.md](park-1712.08270.md) | no | N1, A |
| 2 | Park, closed case, arXiv:1612.06480 / GT 23 (2019) | **blocked**; text read | [park-1612.06480.md](park-1612.06480.md) | no | N1, A |
| 3 | Bénard–Dubois–Heusener–Porti, **arXiv:1912.12946** (literature.md's 1710.09963 is wrong) | **blocked**; text read (4₁ table not found) | [bdhp-1912.12946.md](bdhp-1912.12946.md) | no | A, N1, N6, C |
| 3′ | Goda, arXiv:1710.09963 (the paper behind the wrong ID; has exact 4₁ data) | **blocked**; text read | [goda-1710.09963.md](goda-1710.09963.md) | no | A, N1 |
| 4 | Menal-Ferrer–Porti, arXiv:1110.3718 / J. Topol. 2014 | **blocked**; text read through §7 | [menalferrer-porti-1110.3718.md](menalferrer-porti-1110.3718.md) | no (the Porti survey arxiv-1511.00400v2 is held) | A, N1 |
| 5 | Müller 2012, arXiv:1003.5168, Progr. Math. 297 (venue confirmed, DOI 10.1007/978-3-0348-0257-4_11) | **blocked**; text read | [muller-1003.5168.md](muller-1003.5168.md) | no | A, N1 |
| 6 | H. Murakami 2026, arXiv:2602.01049 | **blocked**; text read | [murakami-2602.01049.md](murakami-2602.01049.md) | no (Murakami–Tran 2109.04664 is held) | B, N2, N6 |
| 7 | Gang–Kim–Pando Zayas, arXiv:1905.01559 | **blocked**; text read | [gang-kim-pandozayas-1905.01559.md](gang-kim-pandozayas-1905.01559.md) | no | N7, N1, F |
| 8 | Gang–Kim, arXiv:1808.02797 | **blocked**; text read | [gang-kim-1808.02797.md](gang-kim-1808.02797.md) | no | F, N7 |
| 9 | Bergeron–Venkatesh, arXiv:1004.1083 | **blocked**; text read | [bergeron-venkatesh-1004.1083.md](bergeron-venkatesh-1004.1083.md) | no | N3, A |
| 10 | Dang–Guillarmou–Rivière–Shen, arXiv:1807.01189 | **blocked**; text read | [dang-guillarmou-riviere-shen-1807.01189.md](dang-guillarmou-riviere-shen-1807.01189.md) | no | N6 |
| 11 | Pfaff, arXiv:1206.0228 | **blocked**; text read | [pfaff-1206.0228.md](pfaff-1206.0228.md) | no | **N1, A** |
| 12 | Raimbault, arXiv:1212.3161 / CMH | **blocked**; text read | [raimbault-1212.3161.md](raimbault-1212.3161.md) | no | A (context) |
| 13 | Kaneko–Kurokawa–Wakayama, arXiv:math/0206171 | **blocked**; text read | [kaneko-kurokawa-wakayama-math0206171.md](kaneko-kurokawa-wakayama-math0206171.md) | no | N3, E |
| 14 | Shen, arXiv:1602.00664 (Analysis & PDE 11 (2018); a research paper, not a survey) | **blocked**; abstract only | [shen-1602.00664.md](shen-1602.00664.md) | no | A (background) |
| 15 | DGLZ, arXiv:0903.2472 | **already held** (`library/arxiv-0903.2472v1/`); the stored web copy stops before Table 2 | [dglz-0903.2472.md](dglz-0903.2472.md) | **yes** | B |
| new | Aso, arXiv:2609.29124 (2026), found during ingest | **blocked**; text read | [aso-2609.29124.md](aso-2609.29124.md) | no | N1, A |

### Blocked: please upload these PDFs (priority order)
1. Park, cusped — https://arxiv.org/pdf/1712.08270 (verification debt (i))
2. Pfaff — https://arxiv.org/pdf/1206.0228 (verification debt (ii))
3. Bénard–Dubois–Heusener–Porti — https://arxiv.org/pdf/1912.12946 or https://ddd.uab.cat/pub/artpub/2022/29cfb25815e0/BDHP_final.pdf (find the 4₁ data)
4. Menal-Ferrer–Porti — https://arxiv.org/pdf/1110.3718
5. Müller 2012 — https://arxiv.org/pdf/1003.5168
6. Park, closed — https://msp.org/gt/2019/23-7/gt-v23-n7-p10-s.pdf
7. Goda — https://arxiv.org/pdf/1710.09963
8. Aso — https://arxiv.org/pdf/2609.29124
9. Gang–Kim–Pando Zayas — https://arxiv.org/pdf/1905.01559
10. H. Murakami 2026 — https://arxiv.org/pdf/2602.01049
11. Kaneko–Kurokawa–Wakayama — https://arxiv.org/pdf/math/0206171
12. Gang–Kim — https://arxiv.org/pdf/1808.02797
13. Dang–Guillarmou–Rivière–Shen — https://arxiv.org/pdf/1807.01189
14. Bergeron–Venkatesh — https://arxiv.org/pdf/1004.1083
15. Raimbault — https://arxiv.org/pdf/1212.3161
16. Shen — https://arxiv.org/pdf/1602.00664

Alternatively, allow `export.arxiv.org` in the environment's network settings; the intake skill already expects that host.

## 2. Held-check corrections and related QOU holdings (prior art)
- **Neumann 2004, *Extended Bloch group and the Cheeger–Chern–Simons class*, is held** as `library/0307092v2/`. literature.md lists it as "unread (known)", not held. #14627's regulator readout ι(2[ζ₆]) should cite it now.
- Held and directly relevant, but not named in literature.md:
  - `arxiv-1511.00400v2`: Porti, survey *Reidemeister torsion, hyperbolic three-manifolds, and character varieties*. It covers the Menal-Ferrer–Porti growth.
  - `arxiv-0906.1500v4`: Dubois–Yamaguchi, twisted Alexander and non-abelian torsion.
  - `arxiv-1102.3530v1`: colored Jones, CS and Reidemeister torsion.
  - `arxiv-2411.03801v2`: 1-loop equals torsion, two-bridge knots; 4₁ is two-bridge.
  - `0406242v4`: Guéritaud, canonical triangulations of punctured-torus bundles, i.e. the cat-map bundle = 4₁.
  - `thurston/`.
  - `arxiv-hep-th-9811173v1`: Broadhurst, Dedekind-zeta invariants of hyperbolic manifolds (N3).
  - `zagier-the-dilogarithm-function/`.
  - `arxiv-2304.12545v1`: Garoufalidis–Zagier on Neumann and the Bloch group.
- **None of the torsion-growth papers (#1–5, 11, 3′, new) is held.** They are prior art to add wherever QOU states Vol with a squared large parameter or an exp-small next term. The table in literature.md §2 stands, with these additions:
  - **Pfaff Thm 1.2:** the exact cusped identity with the constant −6.
  - **Goda:** exact 4₁ polynomials.
  - **Aso:** the second-difference operator.
  - **KKW:** ζ_q(2) = (1−q)²·(weight-2 Lambert series), which overlaps any QOU "ħ² × q-series → ζ-value" reading.

## 3. Verification debts (open; resolve from the PDFs)
- (i) **Park cusped exponent.** The extraction gives (1/π)(n²/2 − n + 1/6)·𝕍 with ρ_{2(n−1)} of dimension N = 2n − 1. That implies a leading Vol·N²/(8π), **half** of Menal-Ferrer–Porti's Vol·N²/(4π). Park's own closed formula (3.1), (1/π)(n² − n + 1/6), is consistent with N²/(4π). So either the extraction lost a factor or the normalisation differs. Do not use 1/6 or the η-factor until this is checked.
- (ii) **Pfaff exponent.** Thm 1.2 states 1/π; the extracted proof line shows 4/π. 1/π is the value consistent with Müller.
- (iii) **BDHP 4₁ table.** literature.md says it is in Appendix A. It was not found there; Goda Ex. 8.2 gives exact n ≤ 5 data instead.
- (iv) **DGLZ.** q = e^{2ħ} (2.42), not e^ħ; δ = 3 for 4₁ is unconfirmed. Read Table 2 from the held copy.

## 4. Re-prioritised attack list

| Rank | Option | Change | Reason (from the ingested statements) |
|---|---|---|---|
| 1 | **N1 + A merged: exact 4₁ torsion identity** | ↑ (now concrete) | **Pfaff Thm 1.2** gives an *exact* cusped identity that applies to 4₁ (κ = 1): −log[T(ρ(m))/T(ρ(2))] = Vol·(N² − 25)/(4π) − log(c(m)/c(2)) − Σ_{k=3}^m log\|R(k,σ_k)\|, with N = 2m + 1. The N², N¹ and N⁰ structure is explicit, and the remainder is a Ruelle product that is exp-small in N, controlled by the 4₁ length spectrum (which Menal-Ferrer–Porti show the sequence determines). **Preregister** a probe that fixes the N ↔ ħ_q map *before* any comparison. Known obstacle to state up front: Vol·N²/(4π) = Vol/ħ_q² needs N = 2√π/ħ_q, which is not an integer, so the 4π must be derived (normalisation or a q-integer), not absorbed. Cross-check numerically against Goda's exact 4₁ polynomials (n ≤ 5) and growth table (n = 15–35). Lean-friendly on the polynomial side. |
| 2 | **Aso second-difference probe (new)** | new | (π/2)·log(A_{n−2}A_{n+2}/A_n²) → 𝕍 removes the N¹ and N⁰ terms. The residual oscillation for 4₁ (e.g. Q(14) = 2.03071, Q(15) = 2.02757 against Vol = 2.02988) measures the exp-small tail *from geometry*. This gives a derived size class for exp-small corrections without looking at the 2.1 × 10⁻⁷ gap. Cheap; preregister. It also tests whether μ/e behaves like adjacent torsions. |
| 3 | **N6 no-go (cone/Markov counts give entropy, not Vol)** | ↑ | Three independent statements now support it. BDHP Cor 1.8: Vol appears only as n → ∞ of the Sym^n-twisted monodromy spectrum, while n = 1 gives the Alexander/entropy datum. Murakami 2026: below κ = arccosh(3/2) = 2 log φ, J_N → 1/Δ. DGRS: the dynamical zeta of the closed suspension gives torsion and entropy only. A cheap Lean no-go that settles **C** (cone choice) unless the cone carries a Sym^n twist. |
| 4 | **C (cone choice)** | ↓ | Superseded by N6. Pursue only the Sym^n-twisted cone variant, if N6 leaves it open. |
| 5 | **N4 (GK factorisation at b² ∈ iℝ₊)** | = | Unchanged. It gives an e^{−4π²/ħ}-class exp-small term, but the leading power is still Vol/ħ (power 1). |
| 6 | **N3 / E (arithmetic: Riley index 12, Humbert ζ_K(2), q-zeta)** | ↑ slightly | KKW give ζ_q(2) = (1−q)²·Σ n qⁿ/(1−qⁿ), a derived ħ²-prefactor structure whose q → 1 limit is ζ(2). A ℚ(√−3) analogue could make Vol/ħ² structural. **High numerology risk**: the q-deformation must be forced. Bergeron–Venkatesh/Raimbault are context only. |
| 7 | **N2 / B (real-q colored Jones readout)** | ↓ | Murakami 2026 and Murakami–Tran: at real ξ the exponent is S(ξ)/ξ, not Vol; the leading power is N¹; the corrections are powers of 1/N. Expect a clean derived negative. Do it only as a documented negative. |
| 8 | **N7 (adjoint sum, physics template)** | = | GKPZ/Gang–Kim confirm that summing Sym^{2m+1} gives N³, so the muon's square needs a single Sym^n. A structural check, and physics prior art for "energy = Vol × polynomial + exp-small" (GKPZ (4.16)). |
| 9 | **D (Wick pairing, PR 13446)** | = | No literature input. |
| 10 | **N5 (Habiro-ring rigidity)** | = | Long-term filter. |

### Top attack-relevant statements
1. **Pfaff 1206.0228, Thm 1.2:** exact cusped torsion identity, T(ρ(m))/T(ρ(2)) = (c(m)/c(2))^κ·exp(−(1/π)Vol(m(m+1) − 6))·∏_{k=3}^m\|R(k,σ_k)\|. It applies to 4₁ and has an exp-small remainder.
2. **Park 1612.06480 (3.1)/(1.5) and 1712.08270 (1.3):** \|T\|⁻¹ = exp((1/π)(n² − n + 1/6)Vol)·\|F_n\| with the Zograf product F_n = ∏_{k≥n}∏_γ(1 − e^{−k(ℓ_γ+iθ_γ)}). The cusped version adds η(τ)² for the cusp. Its polynomial is unverified (debt (i)).
3. **Gang–Kim–Pando Zayas (4.16):** in physics, the free energy = exact polynomial(N)·Vol + derived lower terms + an exp-small tail e^{−(N+1)ℓ_γ/2} over closed geodesics, so "the perturbative expansion terminates".
