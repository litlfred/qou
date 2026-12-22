# Muon g−2: literature check for brief.md (2026-12-18)

Companion to `brief.md` (not edited). Tags on every item:

- **[V]** verified from source: the arXiv abstract page, the arXiv/ar5iv HTML full text, or the collaboration's own page was read in this session.
- **[S]** from a secondary source: a search snippet, a talk, a review citing it, or standard references from memory. Check these before they enter a content block.
- **[C]** computed in this session (mpmath/sympy, 30 digits). Not a literature claim.

Units: a_μ in 10⁻¹¹ unless stated.

---

## 1. Numbers in brief.md §1: verified and corrected

### 1.1 Experiment

| Quantity | Value | Tag | Source |
|---|---|---|---|
| E989 final (Run-1–6 combined, FNAL only) | 116 592 070.5(14.8) (127 ppb) | [V] | Muon g−2 Collab. (D. P. Aguillard et al.), arXiv:2506.03069; abstract read |
| Run-4/5/6 alone | 116 592 071.0(16.2) (139 ppb) | [V] | Final long report, arXiv:2606.17323 (15 Jun 2026), "Final Report on the Measurement of the Positive Muon Anomalous Magnetic Moment at Fermilab to 127 ppb" |
| World average (E821 + E989) | **116 592 071.5(14.5) (124 ppb)** | [V] | arXiv:2506.03069; WP25 Table 1, Eq. (9.5) |
| Journal (letter) | Phys. Rev. Lett. 135, 101802 (2025), "Measurement of the Positive Muon Anomalous Magnetic Moment to 127 ppb" | [S] | PubMed title only; volume and article number from memory |

**Correction 1.** brief.md writes 116 592 071.5(14.5) "(127 ppb)". The value 071.5(14.5) is the **world average at 124 ppb**. The 127 ppb figure belongs to the FNAL-only 070.5(14.8). Fix it to either "071.5(14.5), 124 ppb, world average" or "070.5(14.8), 127 ppb, E989".

### 1.2 Standard Model (WP25)

Muon g−2 Theory Initiative, R. Aliberti et al., "The anomalous magnetic moment of the muon in the Standard Model: an update", **Phys. Rept. 1143 (2025) 1–158**, doi:10.1016/j.physrep.2025.08.002, arXiv:2505.21476. [V] The journal data come from the Initiative's own page, muon-gm2-theory.illinois.edu/white-paper-25.

WP25 Table 1 [V]:

| Contribution | Value (×10⁻¹¹) | WP25 section |
|---|---|---|
| QED | 116 584 718.8(2) | §7.5 |
| EW | 154.4(4) | §8 |
| HVP LO (lattice average) | 7132(61) | §3.6.1 |
| HVP LO (e⁺e⁻, τ) | *no estimate given ("not provided at this point")* | §2 |
| HVP NLO (e⁺e⁻) | −99.6(1.3) | §2.9 |
| HVP NNLO (e⁺e⁻) | 12.4(1) | §2.9 |
| HVP LO (lattice) + N(N)LO | 7045(61) | §9 |
| HLbL (phenomenology) | 103.3(8.8) | §5.10 |
| HLbL NLO (phenomenology) | 2.6(6) | §5.10 |
| HLbL (lattice) | 122.5(9.0) | §6.2.8 |
| HLbL LO (pheno + lattice combined) | 112.6(9.6) | Eq. (9.2) |
| HLbL total incl. NLO | **115.5(9.9)** | Eq. (9.3) |
| **SM total** | **116 592 033(62)** (530 ppb) | §9 |
| Δa_μ = exp − SM | **38(63)** | §9 |

**Correction 2.** brief.md gives "HVP NLO/NNLO ≈ −99". −99.6 is the NLO term alone. NLO + NNLO = **−87.2(1.3)**.

**Correction 3.** brief.md gives "HLbL ≈ 112". That figure is the LO combination 112.6(9.6). The value that enters the SM total is **115.5(9.9)**, which includes NLO.

**Correction 4 (wording).** "Error is all hadronic": the SM error of 62 is 61 from HVP LO lattice and 9.9 from HLbL, added in quadrature. QED (0.2) and EW (0.4) are negligible. Correct as written, but note that HVP LO alone is about 97 % of the variance.

Check: 116 584 718.8 + 154.4 + 7045 + 115.5 = 116 592 033.7 → 116 592 033. ✓ [C]

### 1.3 The HVP tension (lattice vs e⁺e⁻), as of Dec 2026

The WP25 SM total uses lattice HVP only. The e⁺e⁻ data could not be combined because the experiments disagree with each other.

| Determination | a_μ^HVP,LO (×10⁻¹⁰) | Tag | Reference |
|---|---|---|---|
| WP25 lattice average | 713.2(6.1) | [V] | arXiv:2505.21476 |
| WP20 data-driven (e⁺e⁻, pre-CMD-3) | 693.1(4.0) | [V] (via review) | WP20: Aoyama et al., Phys. Rept. 887 (2020) 1, arXiv:2006.04822 [S for bib] |
| BMW 2020 (lattice) | 707.5(5.5) | [S] | Borsanyi et al., Nature 593 (2021) 51, arXiv:2002.12347 |
| **BMW/DMZ 2024 hybrid** (lattice + data for the tail, 0.48 %) | **715.1(2.5)(2.3)[3.4]** (v2) | [V] | A. Boccaletti et al., "Hybrid calculation of hadronic vacuum polarization in muon g−2 to 0.48 %", arXiv:2407.10913v2 (28 Apr 2026), **Nature (2026)**, doi:10.1038/s41586-026-10449-z. The SM prediction is 0.5σ from experiment. (v1 quoted 714.4(1.4)(2.3)[2.7] [S].) |
| Mainz/CLS 2024 (full LO) | 724.5(4.9)(5.2) [≈7.1] | [V] | D. Djukanovic et al., "The hadronic vacuum polarization contribution to the muon g−2 at long distances", arXiv:2411.07969v2; 3.9σ above WP20 data-driven |
| FNAL/HPQCD/MILC 2024 | light-connected: LD 400.2(4.3), full light-connected 655.5(4.5) (not the full LO) | [V] | A. Bazavov et al., arXiv:2412.18491v3, doi:10.1103/d583-yhfs (PRL/PRD 2025) |
| RBC/UKQCD | full-LO value not re-fetched; BMW/DMZ proceedings (arXiv:2603.03835) report it agrees with BMW and Mainz | [S] | — |
| Lattice NLO HVP (Mainz) | −101.57(26)_stat(54)_syst × 10⁻¹¹, total −101.57[59] × 10⁻¹¹ (their Eq. 57); cf. WP25 e⁺e⁻ NLO −99.6(1.3) | [V] | A. Beltran et al., arXiv:2603.06806 |

ππ channel, 0.6–0.88 GeV window (×10⁻¹⁰), from Z. Zhang's LP2025 review, arXiv:2601.11966 [V via review]: KLOE 360.6(2.1), BESIII 361.8(3.6), SND 364.7(4.9), CMD-2 366.5(3.4), CLEO 370.0(6.2), BaBar-2009 370.1(2.7), **CMD-3 379.3(3.0)**. CMD-3 − KLOE ≈ 18.7, about 5σ. BaBar − KLOE about 2.8σ [C from those numbers]. CMD-3: F. V. Ignatov et al., Phys. Rev. D 109, 112002 (2024), arXiv:2302.08834 [V]. The companion letter is PRL 132, 231903 (2024), arXiv:2309.12910 [S].

**2025–26 updates:**
- **BaBar new ISR ππ (preliminary, LP2025 and PhiPsi2026):** 460 fb⁻¹, with no particle ID. a_μ^ππ(0.5–1.4 GeV) = 456.2 ± 2.2 ± 1.7. Combined with BaBar-2009, threshold to 1.8 GeV: **514.4 ± 2.5** (×10⁻¹⁰), "the most precise single-experiment" value. It agrees with BaBar-2009. [V] L. Polat (BaBar), arXiv:2601.16587. Not yet a journal paper.
- The KLOE vs CMD-3 tension remains above 5σ at the ρ peak (PhiPsi2026 slides, [V]). No new e⁺e⁻ HVP combination has been published.
- KNT (Keshavarzi, Nomura, Teubner, Wright), arXiv:2604.25004: on correlation-induced uncertainties in data combinations. Methodology only, no new number [V].
- No 2026 Theory Initiative update was found. WP25 stays the reference.

**Summary.** The lattice results (BMW, Mainz, RBC/UKQCD; BMW/DMZ in Nature 2026) agree with experiment within about 0.5σ. The pre-CMD-3 data-driven value lies 2.8–3.9σ below the lattice values. CMD-3 alone is close to lattice. The "anomaly" is now an inconsistency among e⁺e⁻ experiments, not between the SM and experiment.

---

## 2. QED coefficients

a_ℓ^QED = Σ_n (α/π)ⁿ [A_n^(2n) + A_n(m_ℓ/m_ℓ′) + …]

### 2.1 Mass-independent coefficients

- **A₁ = 1/2** (Schwinger, Phys. Rev. 73 (1948) 416). [S]
- **A₂ = 197/144 + π²/12 − (π²/2) ln 2 + (3/4) ζ(3) = −0.328 478 965 579 193 78…**
  Petermann, Helv. Phys. Acta 30 (1957) 407; Sommerfield, Phys. Rev. 107 (1957) 328 and Ann. Phys. 5 (1958) 26. [S] The closed form in brief.md is correct. Numerical value [C].
- **A₃** (Laporta–Remiddi, "The analytical value of the electron (g−2) at order α³ in QED", Phys. Lett. B 379 (1996) 283, arXiv:hep-ph/9602417; formula read from the ar5iv full text [V], journal data [S]):

  A₃ = (83/72) π² ζ(3) − (215/24) ζ(5)
      + (100/3) [ (a₄ + ln⁴2 / 24) − π² ln²2 / 24 ]
      − (239/2160) π⁴ + (139/18) ζ(3) − (298/9) π² ln 2
      + (17101/810) π² + 28259/5184
     = **1.181 241 456 587 200 006…** [C, matches the paper's 1.181241456…]

  with a₄ = Σ 1/(2ⁿ n⁴) = Li₄(1/2).
  Correction to brief.md §2(b): the A₃ basis also contains **π² ζ(3), π⁴, π² ln²2, π², and rationals**. In motivic terms it is spanned by alternating MZVs (level N = 2) of weight ≤ 5.

- **A₄** (S. Laporta, "High-precision calculation of the 4-loop contribution to the electron g−2 in QED", Phys. Lett. B 772 (2017) 232, arXiv:1704.06996; ar5iv full text read [V], journal data [S]):
  A₄ = **−1.912 245 764 926 445 574 152 647 167 439 830 054 060 873 390 658 725 345…** (1100 digits in the paper's Table 1). Semi-analytical fit, Eqs. (7–8): A₄ = T₀ + T₂ + … + T₇ + √3(V₄ₐ + V₆ₐ) + V₆b + V₇b + W₆b + W₇b + √3(E₄ₐ + E₅ₐ + E₆ₐ + E₇ₐ) + E₆b + E₇b + U, with:
  - T: ζ-values, ln 2, a_n = Li_n(1/2), and b₆, b₇, d₇ (harmonic polylogarithms at 1/2 and 1). Level 2.
  - V, W: harmonic polylogarithms at **e^{iπ/3}, e^{2iπ/3}** (sixth roots, level 6) and **e^{iπ/2}** (level 4); Clausen values Cl_n(π/3), Cl_n(π/2).
  - E (**elliptic constants**): built from B₃ = ∫₀¹ K_c²(x)/√(1−x) dx and C₃ = ∫₀¹ E_c²(x)/√(1−x) dx, where K_c(x) = (2π/√27) ₂F₁(1/3, 2/3; 1; x) and E_c(x) = (2π/√27) ₂F₁(1/3, −1/3; 1; x); and from the one-dimensional integrals f₁(i,j,k) = ∫₁⁹ D₁²(s)(s − 9/5) lnⁱ(9−s) lnʲ(s−1) lnᵏ(s) ds and f₂ = the same with D₁ Re(√3 D₂). D₁, D₂ are complete elliptic integrals K of the modulus (√s−3)(√s+1)³ / ((√s+3)(√s−1)³), and of its complement. These are the sunrise/banana elliptic curves with thresholds 1 and 9.
  - **U**: an unfitted numerical combination of six master integrals (C81a–c, C83a–c). It was still unfitted as of Laporta's Oct 2025 talk (Alpha2025, MITP; [V] slides): "C8xy known only numerically (~4800 digits)".
  - **New (Nov 2026):** F. Forner, A. von Manteuffel, C. Nega, L. Tancredi, "The Four-Loop Ladder Integral Family for the QED Electron Self-Energy", arXiv:2611.32854 [V abstract/intro]. They solve the 160 masters analytically as iterated integrals over kernels attached to an **elliptic curve and a Calabi–Yau threefold**. At the on-shell point the constants cover all planar non-polylogarithmic constants of A₄, and they find two new weight-7 constants.
  - Motivic structure: O. Schnetz, "The Galois coaction on the electron anomalous magnetic moment", arXiv:1711.05118 [V abstract], Commun. Number Theory Phys. 12 (2018) 335 [S]. It rewrites the polylogarithmic part of A₄ (fourth and sixth roots of unity) in the motivic f-alphabet and conjectures the Q-spaces of Galois conjugates of QED g−2 up to weight 4. Review: I. Todorov, arXiv:1804.09553 [V].
- **A₅** (10th order, mass-independent):
  - S. Volkov, "Calculation of the total 10th order QED contribution to the electron magnetic moment", arXiv:2404.00649 [V abstract]: **A₅ = 5.891(61)**. Phys. Rev. D 110 (2024) 036001 [S].
  - T. Aoyama, M. Hayakawa, A. Hirayama, M. Nio, "Verification of the tenth-order QED contribution … from diagrams without fermion loops", arXiv:2412.06473 [V abstract], Phys. Rev. D 111 (2025) L031902 [S]. Their revised set-V value 6.800(128) resolves the 5σ discrepancy. The new AHKN total is **A₅ = 5.870(128)** [V, Laporta's Alpha2025 slides]. The older AKN 2019 value was 6.737(159) [S], with set V = 7.604(140).
  - No analytic result. Laporta (2025) estimates about 5×10³ terms and calls an analytic fit "extremely difficult" [V slides].

### 2.2 Mass-dependent A₂(m_μ/m_e): electron vacuum polarisation in the muon vertex

Exact closed form (Elend, Phys. Lett. 20 (1966) 682; Erratum 21 (1966) 720 [S]), in Passera's compact form (M. Passera, J. Phys. G 31 (2005) R75; quoted as Eq. (4) of arXiv:hep-ph/0606174 [V for structure and check value]). With x = m_e/m_μ:

A₂^(4)(1/x) = −25/36 − (ln x)/3 + x²(4 + 3 ln x)
  + x⁴ [ π²/3 − 2 ln x · ln(1/x − x) − Li₂(x²) ]
  + (x/2)(1 − 5x²) [ π²/2 − ln x · ln((1−x)/(1+x)) − Li₂(x) + Li₂(−x) ]

The prefactors were reconstructed, then checked [C]: (i) at x = 1 the formula gives 119/36 − π²/3, as Passera states; (ii) with m_μ/m_e = 206.768 2838 (CODATA 2006) it gives 1.094 258 3111, Passera's published 1.094 258 3111(84) [V].

- With **CODATA 2018/2022 m_μ/m_e = 206.768 2827(46)**: **A₂(m_μ/m_e) = 1.094 258 309 36** [C].
- A₂(m_μ/m_τ) = 0.000 078 064(25) [V, Passera].

**Asymptotic expansion** for r = m_μ/m_e → ∞, with x = 1/r [C, sympy series of the formula above]:

A₂(r) = (1/3) ln r − 25/36 + (π²/4) x + x²(3 − 4 ln r) − (5π²/4) x³
     + x⁴ (2 ln²r + (14/3) ln r + π²/3 + 44/9) + O(x⁶ ln r)

The series agrees with the closed form to 4×10⁻¹⁴ at the physical r. The leading log (1/3) ln r − 25/36 is the classic result (Suura–Wichmann 1957; Petermann 1957 [S]). The term (π²/4)(m_e/m_μ) is the first power correction. This confirms brief.md §3's sensitivity estimate: ∂A₂/∂ln r ≈ 1/3.

---

## 3. Prior art: knots, braids, Hopf algebras, periods, non-standard Schwinger

### 3.1 Knots and Feynman periods
1. D. J. Broadhurst, D. Kreimer, "Knots and numbers in φ⁴ theory to 7 loops and beyond", Int. J. Mod. Phys. C 6 (1995) 519, doi:10.1142/S012918319500037X, arXiv:hep-ph/9504352. [V] Knot ↔ transcendental association for primitive φ⁴ diagrams; zig-zag series. Scalar theory only, no g−2.
2. **D. J. Broadhurst, R. Delbourgo, D. Kreimer, "Unknotting the polarized vacuum of quenched QED", Phys. Lett. B 366 (1996) 421, doi:10.1016/0370-2693(95)01343-1, arXiv:hep-ph/9509296.** [V] This is the closest knot-theoretic statement about QED. Ward-identity cancellations "unknot" the diagrams, so the quenched QED β-function is rational: skein-relation terms cancel the knots. It is directly relevant to statement (b). In QED the gauge-invariant sum kills transcendentals that single diagrams carry, which is the same phenomenon Schnetz sees in g−2 (coaction holds only for gauge-invariant sums).
3. D. Kreimer, "Renormalization and knot theory" (Habilitationsschrift), J. Knot Theory Ramif. 6 (1997) 479, arXiv:q-alg/9607022 [S]. Also D. Kreimer, *Knots and Feynman Diagrams*, Cambridge Univ. Press (2000) [S].
4. D. J. Broadhurst, D. Kreimer, "Association of multiple zeta values with positive knots via Feynman diagrams up to 9 loops", Phys. Lett. B 393 (1997) 403, arXiv:hep-th/9609128 [S]. **Positive braids ↔ MZVs.** This is the braid-word link most aligned with qou's braid encoding.
5. D. J. Broadhurst, "Massive 3-loop Feynman diagrams reducible to SC* primitives of algebras of the sixth root of unity", Eur. Phys. J. C 8 (1999) 311, doi:10.1007/s100529900935, arXiv:hep-th/9803091. [V] Sixth-root-of-unity alphabet, Cl₂(π/3). This is the same constant family as qou's Li₂(ζ₆) / Bloch–Wigner strangler, and as the V-blocks of A₄.

### 3.2 Hopf algebras of renormalisation
6. A. Connes, D. Kreimer, "Hopf algebras, renormalization and noncommutative geometry", Commun. Math. Phys. 199 (1998) 203, doi:10.1007/s002200050499, arXiv:hep-th/9808042 [V]. Also D. Kreimer, Adv. Theor. Math. Phys. 2 (1998) 303, arXiv:q-alg/9707029 [S]; Connes–Kreimer, "Renormalization in QFT and the Riemann–Hilbert problem I/II", CMP 210 (2000) 249 and CMP 216 (2001) 215, arXiv:hep-th/9912092, hep-th/0003188 [S].

### 3.3 Periods, motives, coaction
7. **O. Schnetz, "The Galois coaction on the electron anomalous magnetic moment", arXiv:1711.05118, Commun. Number Theory Phys. 12 (2018) 335.** [V abstract; journal S] The only paper that treats the g−2 coefficients themselves as motivic periods with a Galois coaction.
8. F. Brown, "Feynman amplitudes, coaction principle, and cosmic Galois group", Commun. Number Theory Phys. 11 (2017) 453, arXiv:1512.06409 [V arXiv; journal S]. F. Brown, "Mixed Tate motives over Z", Ann. of Math. 175 (2012) 949 [S]. F. Brown, "The massless higher-loop two-point function", CMP 287 (2009) 925, arXiv:0804.1660 [S].
9. O. Schnetz, "Quantum periods: a census of φ⁴-transcendentals", CNTP 4 (2010) 1, arXiv:0801.2856 [S]. O. Schnetz, "Graphical functions and single-valued multiple polylogarithms", CNTP 8 (2014) 589, arXiv:1302.6445 [S]. E. Panzer, O. Schnetz, "The Galois coaction on φ⁴ periods", CNTP 11 (2017) 657, arXiv:1603.04289 [S].
10. P. Deligne, "Le groupe fondamental unipotent motivique de G_m − μ_N, pour N = 2, 3, 4, 6 ou 8", Publ. Math. IHES 112 (2010) 101 [S]. **Exactly the levels N = 2, 4, 6 that occur in A₂–A₄.** Schnetz (item 7) relies on it. Also P. Deligne, A. B. Goncharov, Ann. Sci. ENS 38 (2005) 1 [S].
11. B. Enriquez, "Quasi-reflection algebras and cyclotomic associators", Selecta Math. 13 (2007) 391, arXiv:math/0408035 [S]. The cyclotomic (level-N) KZ associator. **Relevant to brief A2:** the ordinary Drinfeld KZ associator has only MZV coefficients, which are level 1. ln 2 and Li₄(1/2), which appear in A₂ and A₃, are level-2 periods, so they need the cyclotomic associator on P¹ ∖ {0, ±1, ∞}.
12. Elliptic and Calabi–Yau: S. Laporta 2017 (§2.1); Forner–von Manteuffel–Nega–Tancredi, arXiv:2611.32854 (§2.1). Background [S]: S. Bloch, P. Vanhove, "The elliptic dilogarithm for the sunset graph", J. Number Theory 148 (2015) 328, arXiv:1309.5865; J. Broedel, C. Duhr, F. Dulat, L. Tancredi, "Elliptic polylogarithms and iterated integrals on elliptic curves I", JHEP 05 (2018) 093, arXiv:1712.07089.
13. I. Todorov, "From Euler's play with infinite series to the anomalous magnetic moment", arXiv:1804.09553 [V]. An expository bridge from Euler/φ-values to g−2 periods.

### 3.4 q-deformed, quantum-group or Hecke approaches to g−2
- **None found.** One extended search and one standard search returned only standard QED reviews. I know of no peer-reviewed paper that computes a lepton g−2 from a quantum group, a Hecke algebra or a braid-trace response. **This is a genuine gap**, and a novelty claim for qou would need this negative recorded. Treat it as unverified absence, not as proof of absence. [S]

### 3.5 Schwinger term α/2π outside textbook Feynman diagrams (legitimate)
- **Sum-rule route:** V. Pascalutsa, B. R. Holstein, M. Vanderhaeghen, "A derivative of the Gerasimov–Drell–Hearn sum rule", Phys. Lett. B 600 (2004) 239, arXiv:hep-ph/0407313. [V abstract: tree-level photoabsorption "readily reproduces" Schwinger; authors and journal S] A linear sum rule relating a to a **positive** cross-section integral. It is structurally the closest standard framework to brief statement (a): a = linear response obtained from a positive spectral functional. See also arXiv:hep-ph/0011212, "The Drell–Hearn sum rule at order α³" [S].
- **Light-front Hamiltonian:** X. Zhao, H. Honkanen, P. Maris, J. P. Vary, S. J. Brodsky, "Electron g−2 in light-front quantization", Phys. Lett. B 737 (2014) 65, doi:10.1016/j.physletb.2014.08.020, arXiv:1402.4195 [V]. A nonperturbative basis-function Hamiltonian that recovers Schwinger to 0.06 %. A useful template for "a response coefficient from a truncated state space".
- Worldline / string-inspired derivation (Strassler 1992; Schubert, Phys. Rept. 355 (2001) 73, arXiv:hep-th/0101036) [S].
- Fringe (not citable as prior art; recorded so they are not mistaken for it): zitterbewegung and "lattice-node" models on viXra, rxiv and Zenodo (2018–2026). None derives α/2π without input.

---

## 4. Dispersive and positivity bounds on HVP

1. **Li, Steele, Ho, Raza, Williams, Kleiv, "QCD bounds on leading-order hadronic vacuum polarization contributions to the muon anomalous magnetic moment", arXiv:2404.08591** [V]. Proceedings: arXiv:2408.15432 [V]. They apply Hölder and Cauchy–Schwarz inequalities to finite-energy sum-rule moments F_k(s₀) of the positive spectral function. Result: **664.9(34.8) ≤ a_μ^HVP,LO × 10¹⁰ ≤ 796.3(41.8)**, with u, d, s giving 657.0–788.4. This is a moment-problem bound. It is too wide to separate lattice from data. Caveat: the lower bound uses a kernel rescaled by ξ = 0.83.
2. **Abbott, Fields, Jay, Oare, Saccardi, "The Causal Bootstrap: Bounding smeared spectral functions from non-perturbative Euclidean data", arXiv:2605.20509 (May 2026)** [V]. An optimisation over all positive spectral densities consistent with the data. For polynomial or rational kernels **the dual is a finite SDP** (conformal-bootstrap methods). §VI.D is a toy LO-HVP example with the g−2 kernel. **This is the closest existing match to brief statement (c) / attack A3.**
3. Abbott, Jay, Oare, "Moment problems and bounds for matrix-valued smeared spectral functions", arXiv:2508.01377 [V]. Truncated matrix Hamburger moment problem (Kovalishina), with Weyl-ball bounds.
4. C. Aubin, T. Blum, M. Golterman, S. Peris, "Model-independent parametrization of the hadronic vacuum polarization and g−2 for the muon on the lattice", Phys. Rev. D 86 (2012) 054509 [V]. arXiv:1205.3695 [S]. Π is a Stieltjes function, so the Padé sequence converges and gives bracketing bounds. Also arXiv:1210.7611, "Padé approximants and g−2 for the muon" [S].
5. B. Ananthanarayan, I. Caprini, D. Das, I. S. Imsong, "Precise determination of the low-energy hadronic contribution to the muon g−2 from analyticity and unitarity", Phys. Rev. D 93 (2016) 116007, arXiv:1605.00202 [V]. They find a_μ^ππ(< 0.63 GeV) = 133.258(723) × 10⁻¹⁰ from analyticity, unitarity and Roy-equation phases. Earlier: arXiv:1312.5849 [S].
6. E. de Rafael and collaborators: moments and Mellin–Barnes approximants. J. Charles, D. Greynat, E. de Rafael, arXiv:1712.02202 [S]; E. de Rafael, "Hadronic vacuum polarization in QCD", arXiv:1702.06783 [S]; "Moment analysis of hadronic vacuum polarization", arXiv:1406.4671 [S].
7. The RBC/UKQCD "bounding method" for the long-distance tail of the lattice correlator: T. Blum et al., PRL 121 (2018) 022003, arXiv:1801.07224 [S].

---

## 5. Effect on brief.md §4 attack priorities

- **A2 (periods): its target has a precise mathematical home, and that home is not the plain KZ associator.** A₂ and A₃ live in level-2 (alternating) MZVs, which need the cyclotomic associator (Enriquez) on P¹ ∖ {0, ±1, ∞}. A₄ adds levels 4 and 6 (e^{iπ/3}: qou's Li₂(ζ₆) / Cl₂(π/3) constants). It then leaves mixed-Tate motives entirely (elliptic and Calabi–Yau constants, plus the unfitted U). So a realistic qou goal is: *show that qou's period map lands in the Q-algebra generated by level-2 MZVs, and reproduce the Galois-conjugate spaces of Schnetz 1711.05118*. "Derive A₂ from a KZ coefficient" is ill-posed as written, because KZ coefficients have no ln 2. Habiro-ring evaluations take values in cyclotomic integers. They reach ζ-values only through asymptotic expansions (Kontsevich–Zagier-type series), so that route needs a stated limit procedure.
- **A1 (definition + Schwinger):** the GDH-type sum rule (Pascalutsa–Holstein–Vanderhaeghen) gives a as a positive linear functional of a cross section. This could serve as the qou-native definition of a, and it unifies A1 with A3.
- **A3 (HVP bounds):** the causal-bootstrap SDP (arXiv:2605.20509) already implements "HVP as positive spectral LP/SDP". qou should cite it and reuse its dual, not reinvent it. Sum-rule Hölder bounds (arXiv:2404.08591) show that bounds from moments alone span about 130 × 10⁻¹⁰, which is far wider than the lattice-vs-data gap of about 20 × 10⁻¹⁰. So A3 needs real spectral input to say anything. The existing priority (low) stands.
- **Numbers to fix in §1:** 124 ppb, not 127 ppb, for 071.5(14.5); HVP N(N)LO = −87.2, not −99; HLbL = 115.5(9.9) including NLO. The rest of §1 is correct.

## 6. Prior art qou must cite or add

Must cite (closest to qou claims):
1. Broadhurst–Delbourgo–Kreimer, PLB 366 (1996) 421, hep-ph/9509296: knots and skein relations in QED, with Ward-identity unknotting.
2. Broadhurst–Kreimer, IJMPC 6 (1995) 519, hep-ph/9504352, and PLB 393 (1997) 403, hep-th/9609128: positive knots and braids ↔ MZVs.
3. Schnetz, arXiv:1711.05118 (CNTP 12 (2018) 335): the Galois coaction on g−2 coefficients.
4. Laporta–Remiddi, PLB 379 (1996) 283, and Laporta, PLB 772 (2017) 232: the A₃ and A₄ values that any qou period claim must reproduce.
5. Connes–Kreimer, CMP 199 (1998) 203: the Hopf algebra of renormalisation. Any qou Hopf-algebraic renormalisation claim sits next to this.
6. Broadhurst, EPJC 8 (1999) 311: sixth-root-of-unity alphabet, matching qou's Li₂(ζ₆).
7. Deligne, Publ. IHES 112 (2010) 101, and Enriquez, Selecta 13 (2007) 391: level N = 2, 4, 6 motivic fundamental groups and cyclotomic associators.
8. Forner–von Manteuffel–Nega–Tancredi, arXiv:2611.32854: elliptic and Calabi–Yau constants in four-loop g−2.
9. For statement (c): Abbott et al., arXiv:2605.20509; Aubin–Blum–Golterman–Peris, PRD 86 (2012) 054509; Li et al., arXiv:2404.08591.
10. For statement (a): Pascalutsa–Holstein–Vanderhaeghen, PLB 600 (2004) 239 (GDH-derivative sum rule ⇒ Schwinger term).
11. Data: E989 arXiv:2506.03069 and arXiv:2606.17323; WP25 Phys. Rept. 1143 (2025) 1; BMW/DMZ Nature (2026), arXiv:2407.10913; CMD-3 PRD 109 (2024) 112002.

Gap to record: no quantum-group, Hecke or braid-trace derivation of g−2 was found (§3.4). Any qou result there is novel, but there is no prior art to compare it against.
