# Route 3 result: non-factorised mass operator on (generation) ⊗ V (2026-12-18)

**Verdict: FAIL, with a clean classification.** No parameter-free route-3 operator built from corpus data passes
the preregistered comparison. Three candidates (G1-C0, G1-R, G1-P) give rank 2 from structure alone and pass the
qualitative ordering u < d, c > s, t > b on all of 1 < q ≤ 6/5. All three have CKM = 1. At q₀ they miss
m_c/m_s = 11.76 by a factor of about 10 and m_t/m_b by a factor of 16 to 40. This is structural: in every
generation-module candidate, m_c/m_s = 1 exactly at q = 1, so c ≠ s is a pure deformation effect. On the whole
corpus q-band, r₂ = m_c/m_s ≤ 1.44, and no choice of q in the band rescues it. Every other class is killed by a theorem (collapse, isospectrality, or no
mixing) or by a free coefficient.

Files: `PREREGISTRATION.md` (written first), `route3.py` (exact sympy, symbolic q), `route3.out.txt` (full output),
`QuarkMassOperatorRank.lean` (draft, not built: there is no toolchain in the session, and two Mathlib lemma names
need checking). PDG numbers appear only in the last block of `route3.py`.

## 0. Corpus facts used (read-only clone)
- Fibre: K = diag(q, q⁻¹), E v₋ = v₊, F v₊ = v₋ (`QuarkTopRowFromWeightSymmetry.lean`).
- Coproduct Δ(E) = E⊗K + 1⊗E, Δ(F) = F⊗1 + K⁻¹⊗F (`nucleon-q-tensor-element.md`, `IsospinRaisingRoundTrip.lean`).
- q-tensor Z = ad_E(F) = diag(q⁻¹, −q). Verified in the script.
- The weight-(0,0) part of any (adjoint, adjoint) coupling is β Z⊗Z (`nucleon-q-tensor-element.md`). That is a
  single tensor term, so it collapses by T2 below.
- Mass = word part × weight part (`QuarkWordMassDeterminant.lean`). The word masses m_k are open. Generation labels
  are L(g) = 2g+1 ∈ {3, 5, 7}, read as V₃, V₅, V₇ (N5, Chebyshev–Adams cabling). q₀ = 1.1099785827513808, and the
  N5 band is 1 < q ≤ 6/5.
- **Not found in the corpus:** a file or label `ChiralLightQuarkMassLaws`, and the q-Georgi–Jarlskog Clebsch
  −q^{±4}[3]_q. `HeavyQuarkGeorgiJarlskogClebsch.lean` has only the classical B−L weights (1,1,1,−3) and the factor 3.
  `VacuumAether…GeorgiJarlskog.lean` derives −3 from rank W = 3. The chiral light-quark laws live in prose
  (`intro-sm-26-parameters.md`: Weinberg–Kaplan–Manohar ellipse, m_u/m_d from calibrated inputs). That prose is not
  an E/F/K operator, so nothing there is reusable as a route-3 generation operator. No E/F/K-built quark mass
  operator exists in the corpus.
- **Flags:**
  - (i) `up-quark.md` writes 𝔲 = ν|_{B₃,+}^↑, an up quark restricted from the neutrino, which carries no
    generation. Table 4 instead derives the up from T(2,2)/e⁻. These are inconsistent.
  - (ii) `up-quark.md` also puts the up strand on the pivotal line K = q⁻¹ (K = q^{−2T₃}), while the Lean has
    K v₊ = q v₊. That is q ↔ q⁻¹. Under the up-quark.md convention, **all three survivors fail KC5** (c < s or
    u > d). The survivors therefore also depend on this unresolved sign.

## 1. Classification theorem
End(V) = span{1, H, E, F}, so every M on W ⊗ V is M = A⊗P₊ + B⊗P₋ + S⊗E + T⊗F.

**T1 (charge).** [M, 1⊗K] = 0 ⇔ S = T = 0. The commutant of K in End(V) is span{1,K} = span{1,H} = span{P₊,P₋} =
span{K,K⁻¹} = span{1,Z} = span{EF,FE} (for q² ≠ 1). So the task's candidates A⊗1 + B⊗H, A⊗K + B⊗K⁻¹, A⊗EF + B⊗FE
and A⊗1 + B⊗Z are **one class**: M_u = A', M_d = B'.

**T2 (collapse ⇔ one generation structure).** Write M = Σᵢ Aᵢ ⊗ xᵢ with xᵢ in the K-commutant, and xᵢ(±) the
eigenvalue on v±. Then M_u = Σ xᵢ(+) Aᵢ and M_d = Σ xᵢ(−) Aᵢ. With two terms the 2×2 minor is

  minor_{jk} = (α δ − β γ)·(a_j b_k − a_k b_j),  where (α, β | γ, δ) = (x₁(+), x₂(+) | x₁(−), x₂(−)).

For A⊗1 + B⊗H this is 2(a_j b_k − a_k b_j). For A⊗K + B⊗K⁻¹ it is (q² − q⁻²)(a_j b_k − a_k b_j). So:
- one tensor term A⊗p(K) always collapses (Lean `minor_single_term`);
- any operator commuting with the whole fibre algebra {E, F, K} is A⊗1, so m_u = m_d in each generation. The top-row
  symmetry E v₋ = v₊, if imposed on M, forbids any up/down split at all;
- rank 2 ⇔ the fibre coefficients are independent **and** the corpus supplies two non-proportional generation
  structures **with a fixed relative coefficient** (`minor_two_terms_ne_zero_iff`). This is the SO(10) 10 + 126
  (or PS bidoublet + (15,2,2)) mechanism. The relative coefficient is exactly the second Yukawa coupling.

**T3 (weight-changing mixing is isospectral).** M = E⊗S + F⊗T violates charge. M² = P₊⊗ST + P₋⊗TS, and
charpoly(ST) = charpoly(TS) (verified symbolically for generic 3×3 S, T). So m_u = m_d, m_c = m_s, m_t = m_b:
r_k = 1, the worst possible collapse. The same holds for a·1 + M² (seesaw reading). Lean: `offDiagonal_sq`,
`offDiagonal_isospectral`.

**T4 (no mixing from one commutative generation algebra).** If M_u and M_d are polynomials in one generation
operator, they commute and CKM = 1. This covers the diagonal word masses and labels, the S₃ commutant span{1, J} of
the Bring democratic data (verified), and every K-pinch of a Δ-built operator (pinched blocks are diagonal in
generation weight, verified). Lean: `commute_of_same_generator`. CKM ≠ 1 needs two generation operators that do
not commute, for example the word masses D and the ladder shift S + Sᵀ: [M_u, M_d] = 2λ·(tridiagonal in
d_k − d_{k+1}), which is nonzero (computed).

**T5 (generation module, q-Weyl symmetry).** Let generation space be the U_q(sl₂) module V₃, with g ↔ weight m.
Every Δ-built, K-pinched operator f(Δ(C₀)) whose J-eigenvalues are invariant under q ↔ q⁻¹ satisfies
r_{−m}(q)·r_{m}(q⁻¹) = 1. This covers C₀, the cross term and the projectors; it was checked symbolically. For the
monodromy, q ↔ q⁻¹ swaps R and R⁻¹. In all four G1 operators, r₂(1) = 1: **at q = 1, charm = strange**, and
c ≠ s is a pure deformation effect. Example: G1-P has r_k = q²·[3]_q^{m_g}. The partial *quantum* trace over the generation module of any Δ-equivariant
operator is a scalar on V (Schur), so r_k ≡ 1. It is verified: tr(K⁻¹·) gives r = (1,1,1) exactly. This is the
operator form of the A2 charm lemma.

## 2. Candidates and fate (preregistered list; KC = kill criterion)
| id | operator | fate |
|---|---|---|
| K0 | A⊗p(K), A⊗1, A⊗Z, Cartan-only | KC3 collapse (T2) |
| K1a | 1⊗1 + λN⊗H, N = diag(1,2,3) or labels | KC1: λ free. r_k = (1+λk)/(1−λk) |
| K1b | D⊗1 + λ(S+Sᵀ)⊗H (word masses + ladder shift) | KC1: λ free. Would give CKM ≠ 1 |
| K1c | S₃ commutant span{1,J} in both sectors | KC1 (free coefficients). CKM = 1 by T4 |
| X1 | E⊗S + F⊗T | KC2 charge. Square isospectral (T3) |
| X2 | a + (E⊗S+F⊗T)² | KC3: r_k = 1 (T3) |
| G1-C0 | pinch Δ(C₀) on V₃⊗V₂, m = g−2 | **passes KC1–KC5**. CKM = 1 |
| G1-X | pinch of Δ(C₀) − C₀⊗1 − 1⊗C₀ | KC5 (t < b at q₀: r₃ = 0.86) |
| G1-R | pinch of monodromy Σ_J q^{2J(J+1)} P_J | **passes KC1–KC5**. CKM = 1. Its inverse Σ q^{−2J(J+1)}P_J fails KC5 |
| G1-P | pinch of P_{3/2} | **passes KC1–KC5**. CKM = 1 |
| G1 mirror | m = 2−g, all four | KC5 (Weyl image: u > d or t < b) |
| G2-* hw | g ↔ V_{2g+1}, vector \|g,g⟩⊗v_w | KC5: r_k − 1 has one sign for every g, so u < d and c > s are never both true |
| G2-* lw | \|g,−g⟩⊗v_w | KC5 (same reason, opposite sign) |
| G2-R / G2-Rinv | monodromy on hw / lw | r_k = q^{±4g}, **a route-1 reduction** (KC4: bare Cartan exponent f = 2g). Dropped |
| G2-qtr | quantum partial trace | KC3: r ≡ 1 (T5) |
| G2-tr | ordinary partial traces of P, R | KC5 (r₁ > 1) |

The G2 obstruction, stated generally: if r_k − 1 has the same sign for every generation, u < d and c > s cannot
both hold. The observed pattern requires **r_k − 1 to change sign between generation 1 and generation 2**. In G1
this sign change comes from the Weyl antisymmetry of the generation weight, which is why only G1 survives KC5.

## 3. Survivors: exact forms (m = g − 2; r_k = X(k,+)/X(k,−); masses = m_k · X)
- **G1-P** (spin-3/2 projector): X = (q⁴/D, 1), (q²(q²+1)/D, (q²+1)/D), (1, 1/D), with D = q⁴+q²+1.
  r_k = q²[3]_q^{m}, i.e. (q²/[3], q², q²[3]). **h₁₂ = h₂₃ = [3]_q.** Minor_{12}·D² = q²(q²+1)(q⁴+1) ≠ 0
  (Lean `projector_array_minor`). At q = 1: r = (1/3, 1, 3).
- **G1-C0** (Casimir normalised to vanish on the trivial module): r₁ = q²(q⁴+2q³+2q²+q+1)/([q-poly]), and
  r₂ − 1 ∝ (q+1)²(q⁴−1) > 0 for q > 1. At q = 1: r = (7/15, 1, 15/7), so rank 2 already at q = 1, but c = s there.
- **G1-R** (monodromy): r = ((q⁶−q⁴+1)/q⁶, (q⁶−q²+1)/q⁴, q⁴). The gen-3 row is exactly the Cartan factor q^{H⊗H}
  (route-1 form). Generations 1 and 2 carry (q−q⁻¹)² corrections, so it is route-1-adjacent, not a reduction.
  At q = 1 it collapses (r ≡ 1).
- Holonomies at q₀:

| | r₁ | r₂ | r₃ | h₁₂ | h₂₃ |
|---|---|---|---|---|---|
| G1-C0 | 0.5225 | 1.1641 | 2.4287 | 2.228 | 2.086 |
| G1-R | 0.7230 | 1.0792 | 1.5180 | 1.493 | 1.407 |
| G1-P | 0.4048 | 1.2321 | 3.7500 | 3.044 | 3.044 |

- CKM = 1 for all three (T4). They are "incomplete" under KC6.
- The ordering u < d, c > s, t > b holds on all of (1, 6/5]: there is no |r_k| = 1 crossing, checked by exact
  real-root isolation. The generation hierarchy within a sector is carried by the open word masses m_k and is not
  tested.
- Bound: at q = 6/5, r₂ is 1.44 for G1-P (= q²), 1.30 for G1-C0 and 1.23 for G1-R. Under the up-quark.md convention
  (q → 1/q), the values at q₀ are G1-C0 r₂ = 0.86, G1-R r₁ = 1.64 and G1-P r₂ = 0.81, so all three fail KC5.

## 4. Preregistered data comparison (run once, survivors only, band ×/÷ 1.25)
References: r₁ = m_u/m_d = 0.462 and r₂ = m_c/m_s = 11.76 (PDG 2024); r₃ = m_t/m_b at M_Z = 172.1/2.86 = 60.17
(Xing–Zhang–Zhou, arXiv:1112.3112). These reference values were quoted from memory and should be checked. The
verdict does not hinge on them: the misses are factors of 10 or more.

| | r₁ pred/ref | r₂ | r₃ | h₁₂ | h₂₃ | verdict |
|---|---|---|---|---|---|---|
| G1-C0 | 0.523/0.462 (1.13 ✓) | 1.164/11.76 | 2.43/60.2 | 2.23/25.5 | 2.09/5.12 | **FAIL** |
| G1-R | 0.723/0.462 (1.56 ✗) | 1.079/11.76 | 1.52/60.2 | 1.49/25.5 | 1.41/5.12 | **FAIL** |
| G1-P | 0.405/0.462 (0.88 ✓) | 1.232/11.76 | 3.75/60.2 | 3.04/25.5 | 3.04/5.12 | **FAIL** |

Process notes. (a) The first run's root finder could not handle Abs(·) and wrongly marked G1-C0 as failing KC5.
The ratios were made signed and the run repeated. This fixed a bug; it did not select a result, and the comparison
outcome is FAIL either way. (b) The preregistration named "the monodromy" without fixing R vs R⁻¹. Both were run;
R⁻¹ fails KC5. No near-miss is worth tuning. r₁ lands inside the band for G1-P and G1-C0, but r₂ is off by a factor of 10 at the
structural maximum of the band. Nothing was changed after this block ran.

## 5. Killed or dropped options and why
- Every single-tensor or Cartan-only construction: collapse (T2). This includes Z⊗Z from the corpus nucleon
  q-tensor result.
- Every two-term A⊗1 + B⊗H built from corpus generation operators (labels, generation number, word masses, ladder
  shift S, S₃/S₄ Bring data): the relative coefficient (the second Yukawa) is not fixed anywhere in the corpus (KC1).
  T2 shows that this coefficient is the whole content of "charm ≠ strange".
- E/F off-diagonal mixing: violates charge, and its square is isospectral (T3). This kills "fibre symmetry
  E v₋ = v₊" as a source of the split.
- G2 (generation = the whole irrep V_{2g+1}): every reading fails KC5, by the one-sign obstruction. Monodromy
  readings reduce to route 1 (r = q^{4g}).

## 6. Open questions
1. A fixed second generation structure: does any corpus object fix the relative weight of two generation operators,
   e.g. a Bring S₄ Clebsch between the 3 (generation) and a 2- or 1-dim Higgs-like S₄ rep, the analogue of 10 vs 126?
   This is the only way T2 allows rank 2 together with CKM ≠ 1. It is a new input to the corpus, and it is where
   route 3 meets route 2.
2. G1 assumes a U_q(sl₂) structure on generation space (g ↔ weight g−2) that the corpus does not state. The corpus
   instead has g ↔ V_{2g+1} (G2), and G2 fails structurally. Is there a corpus reason for G1's spin-1 generation
   triplet? Bring's S₄ standard rep is a 3 but not a U_q(sl₂) module.
3. The sign conflict (flag ii) decides whether G1 passes KC5 at all. It should be resolved before anyone reuses G1.
4. Lean: build `QuarkMassOperatorRank.lean`, confirming `Matrix.charpoly_mul_comm` and `Matrix.fromBlocks_multiply`.
   Add the q-Weyl identity r_{−m}(q) r_m(q⁻¹) = 1 for the spin-3/2 projector array as a ring identity.
5. G1-P gives the holonomy h₁₂ = h₂₃ = [3]_q, a q-integer in the place of the Georgi–Jarlskog 3. Its value at q₀
   (3.04) is far from the data (25.5, 5.1). It is recorded as structure, not as evidence.

## 7. Prior art (arXiv ids quoted from memory; verify before citing)
- Two Yukawa structures fixing M_u ≠ M_d (10 + 126): Babu–Mohapatra hep-ph/9209215; Bajc–Senjanović–Vissani
  hep-ph/0210207; Fukuyama–Okada hep-ph/0205066; Bertolini–Schwetz–Malinský hep-ph/0605006; Joshipura–Patel
  1105.5943. A single 10 forces Y_u ∝ Y_d and CKM = 1 (the no-go that T2 restates).
- Georgi–Jarlskog Clebsch: Phys. Lett. B 86 (1979) 297 (no arXiv). Texture reviews: Fritzsch–Xing hep-ph/9912358.
- Running quark masses at common scales: Xing–Zhang–Zhou 0712.1419, 1112.3112. q-deformed flavour mass relations:
  Gavrilik hep-ph/0103325.
- Isospectrality of ST and TS (Sylvester / Jacobson lemma) and q-Clebsch–Gordan / projectors: standard (Kassel,
  *Quantum Groups*, ch. VI–VII; Klimyk–Schmüdgen ch. 3).
