# Round 2 result: second generation structure, electron word, μ vs τ, ordering-flip lemma (2026-12-18)

## Verdict
**No corpus object supplies a second generation structure with a fixed coefficient. Data: nothing new to compare.**
- **A.** Every candidate supplies at most one of the three ingredients of route-3 T2: (i) a new generation vector,
  (ii) a new weight vector, (iii) a fixed coupling between them. None supplies all three. Bring and connector data
  give generation shapes but no weight vector. Hypercharge and T₃-type Clebsches give weight vectors but no
  generation partner. Gauge traces and jet (s-expansion) data are generation-blind or weight-blind, as theorems.
  The only object with all three is the N5 stabilisation sign, which is route 2's C2 (no new candidate).
  New negative result: with Bring's Prym zero modes, the symmetric Higgs direction in H⁰(2K) is unique in every A₄
  character (multiplicity 1, exact). If u and d couple through the same character, Y_u ∝ Y_d. This is the no-go
  again, now on Bring's curve.
- **B.** The corpus electron word is σ0σ1σ0 everywhere. Its backup is the trefoil σ0³ ∈ B₂, and its closure is the
  Hopf link T(2,2). C2 reads it through N5's conjugate σ0²σ1, the positive stabilisation. Then
  **h_jk = q^{4(ε_j−ε_k)}**, so h12 = q⁸ with the corpus sign ε₁ = +1. h12 = 1 if ε₁ = −1. For the B₂ words
  (Hopf, trefoil) the rule is undefined.
  Two sensitivities:
  - Which letter of Δ = σ0σ1σ0 counts as "stabilising" matters. Flipping an outer letter gives a different h12,
    q⁴(q⁴+1)/(q²+1), which is not corpus-fixed and so was not compared.
  - h12 = q⁸ is a pure framing (writhe) effect. With the Markov-normalised link invariant, h ≡ 1.
- **C.** The corpus distinguishes μ from τ beyond the core only by: the τ-word ambiguity K5/K7 (stabilisation sign
  −1 vs +1, selection "none"), the legacy Whitehead word, the connector monodromies RL vs R³L (the volume
  difference), and the hypothetical satellite/Koide tau. All of these are generation-side only. K7 gives h23 = q⁻⁸
  but t < b. A theorem kills the whole sign family: **any rule in which r_k takes one of two values set by a binary
  label, and which has the ordering u<d, c>s, t>b, forces h23 = 1.**
- **D.** Lemma proved on paper and in Lean (`OrderingFlipNeedsRankTwo.lean`, Mathlib only, over
  [CommRing R] [LinearOrder R] [IsStrictOrderedRing R], no sorry). The single file type-checks with the local
  lean v4.24.0 against the clone's prebuilt Mathlib: 0 errors, 0 warnings, standard axioms only. The full project
  was not built.
- **E.** The preregistered data block found no new corpus-fixed candidate passing KC5. It reprints route-2 C2 (FAIL,
  unchanged) as a reference.

Files (all in this folder):
- `PREREGISTRATION.md`, written first.
- `round2.py` → `round2.out.txt`: B, C, F, J and the data block.
- `prym_higgs_invariants.py` → `.out.txt`: A, the Prym/A₄ count.
- `OrderingFlipNeedsRankTwo.lean`.

Corpus: /home/user/qou @ 4794cec50. Paths are relative to folio/quantum-observable-universe/ unless they start with `lean/`.

## Refinement of round 1 (needed to read A)
Write M = Σᵢ bᵢ ⊗ cᵢ, with generation vectors bᵢ and weight vectors cᵢ ∈ R² on (+,−). The holonomy h_jk = r_k/r_j
(r = M(·,+)/M(·,−)) is invariant under rescaling each weight column. So if the two pieces sit on **different weight
projectors**, M = A⊗P₊ + B⊗P₋, their relative coefficient drops out of every h. Only A ∦ B matters. This is
route 2's form: separate up and down generation vectors. A fixed relative coefficient is needed only when both
pieces hit both weights (A⊗1 + B⊗H, or 10+126). So "fixed coefficient" means one of two things: either a fixed
pairing of a given b with a given c, or b supported on one weight only.

## A. Corpus objects: what each supplies (i = generation vector, ii = weight vector, iii = fixed coupling)
| object | file:line | i | ii | iii | fate |
|---|---|---|---|---|---|
| Bring S₄ projectors projGen3 / projSing1 (4 = 3+1) | lean/QOU/StandardModel/BringGenerationSplitAndCKMTexture.lean:249-256 | shape only (projector; generation selection is a zero-instance class, :445-450) | none | none | weight-blind ⇒ same on P₊, P₋ ⇒ collapse (route-3 T2/T4); KC1 for any weight attachment |
| S₃ democratic D₃, TBM basis | same file :472-496 | yes (rank 1, J) | none | none | KC1 (route 3 K1c); CKM = 1 |
| Cabibbo block (0 β; β α), β = q−q⁻¹, α = [3]_q | same file :698-739 | yes, with an internally fixed ratio β/α | none (weight-blind; the relation is a hypothesis `hdiag`, :729) | none across sectors | used in both sectors ⇒ identical; on one sector only ⇒ sector choice free (KC1). No prose assigns it |
| Prym zero modes: Q_L ∈ H⁰(K+L), u^c, d^c ∈ H⁰(K+2L) | lean/QOU/StandardModel/BringPrymRiemannRochGenerations.lean:1155-1161, 1182-1192, 1802-1808 | u^c and d^c share **one** generation module | none | none | generation-blind. The symmetric Higgs direction is unique (below) ⇒ Y_u ∝ Y_d |
| Hypercharges y(u^c) = −2y₃, y(d^c) = y₃ (2y₂+3y₃ = 0) | same file :1158-1160, :1218-1229 (`exterior_su5_anomaly_identities`) | none | **yes**: (−2, 1), not ∥ (q⁻¹, q) | none | no generation partner ⇒ KC1 (an Anderson-type 45 insertion would need an O_ij choice, which the corpus does not make) |
| [4]² = 1 + [3][5] (4⊗4̄ = 1⊕15) | lean/QOU/StandardModel/BringThreeGenerationsAndTauSatellite.lean:296-303 | none | the 15 is quark/lepton (B−L-type), equal on u^c, d^c | none | weight vector (1,1) on (u,d) cannot flip (Bajc et al. real-10 lesson) ⇒ kill |
| T₃R / SU(2)_R | lean/QOU/EightfoldWay/WilsonAreaLawMultiLevelRatioAndTauGrading.lean:911-917 (`twoT3Right := 0`); lean/QOU/StandardModel/QuaternionicElectroweak.lean:43-60; lean/QOU/StandardModel/TwoStageWeinbergThresholdRG.lean:138-150 | none | right-handed 2T₃ is **0** in the corpus fibre. SU(2)_R appears only as a quaternion right action and in β-function algebra | none | the Anderson T₃R Clebsch (+1, −1) is absent. Even if added, it is (ii) only ⇒ KC1 |
| Weak / colour traces | Wilson file :941-955 (`lepton_gauge_couplings_generation_blind`); Prym :1184-1192 (triality: u^c, d^c both 2) | none (proved generation-blind) | — | — | kill (theorem) |
| N5 stabilisation signs ε = (+,−,−) | introduction/intro-named-choices.md:7; Wilson file :769-784 (s = +1, −1, −1, K7 +1) | **yes**: χ_{ε=+} = (1,0,0) | **yes**: (z̄w₊, zw₋) vs (zw₊, z̄w₋) | **yes** (Markov z, z̄) | = route-2 C2: h12 = q⁸, h23 = 1. Not new |
| Jet data (s = t−2 expansions, MesonCasimirJet) | lean/QOU/EightfoldWay/MesonCasimirJet.lean:10-22 | — | — | — | s and t are bar-invariant; bar (q↔q⁻¹) swaps K = diag(q, q⁻¹) ↔ diag(q⁻¹, q) (checked), i.e. swaps the weights. Anything built from t alone has weight vector (1,1) ⇒ collapse |
| Connector monodromies μe⁻¹ ~ RL, τe⁻¹ ~ R³L | observations/lepton-connector-monodromy.md:1-7 | yes (trace 2g+1, volumes) | none | none | KC1. τμ⁻¹ = σ0² is pure core |

None of these is a generation-dependent Cartan exponent, so no route-1 reduction arises. The route-1-adjacent one is
the connector trace 2g+1, if someone exponentiated it.

**Prym/Higgs count (new, exact; `prym_higgs_invariants.py`).**
- Input: H⁰(K) ≅ V_std⊗sgn (Prym file §3).
- For the canonical genus-4 curve, H⁰(2K) = Sym²H⁰(K) minus the invariant quadric, of dimension 9.
- Fixed dimensions: S₅: 0; S₄: 1; A₄: 1.
- Each of the three A₄ characters 1, 1′, 1″ occurs exactly once. A₄ is the corpus's maximal Kummer stabiliser
  (Prym :961, :1722).
- So under any symmetric linearisation the Yukawa direction in H⁰(K+L)⊗H⁰(K+2L) → H⁰(2K+3L) = H⁰(2K) is unique up
  to scale.
- The corpus's own triality puts u^c and d^c in the same sector, so they couple through the same character and
  Y_u ∝ Y_d. This is the Bring analogue of Gresnigt 2604.24795.
- The only escape is to put up and down Higgs directions in **different** A₄ characters. By the refinement above,
  their scales then drop out of h, so this would be a parameter-free route-2/3 hybrid. But the corpus does not
  assign characters (KC1), and the Yukawa-as-multiplication reading is itself not in the corpus.
- Caveats: the 9-dimensional count uses Max Noether and the S₅-invariance of the quadric. The twisted linearisation
  is modelled as a character shift.

## B. Electron words in the corpus
| word | where | stabilising letter | C2 h12 |
|---|---|---|---|
| σ0σ1σ0 (= σ1σ0σ1 = Δ), closure Hopf T(2,2) | knots-particles-confinement/lepton.md:3; braids-and-knots/fundamental-knots-operator-basis.md:6; intro-named-choices.md:7; lean/…/WilsonAreaLawMultiLevelRatioAndTauGrading.lean:745-746 | middle σ1, via N5's e ~ σ0²σ1 | **q⁸** |
| σ0²σ1 (N5 conjugate, "positive stabilisation of σ0²") | intro-named-choices.md:7; knots-particles-confinement/lepton-seifert-cutoff-and-boson-bar-plancherel-order.md:3 | σ1 | q⁸ (= E1, checked) |
| σ0σ1σ0, outer letter flipped (σ0⁻¹σ1σ0 ~ σ1, the neutrino letter) | not a corpus rule (sensitivity) | σ0 | q⁴(q⁴+1)/(q²+1); passes KC5 but not corpus-fixed ⇒ not compared |
| ℓ₁ = σ0²σ1⁻¹ (uniform ladder) | observations/lepton-connector-monodromy.md:6 defines ℓ_g for all g but names only ℓ₂ = μ and ℓ₃ = τ; lepton-ladder-relation.md:25 says e is off the ladder | σ1⁻¹ | 1 (no c > s) |
| trefoil σ0³ ∈ B₂ (backup e) | knots-particles-confinement/lepton-meson-torus-knot-dictionary.md:9; observations/pair-creation-energy.md:18 | none | undefined |
| Hopf σ0² ∈ B₂ (the closure "e = Hopf") | Carl's ruling; building-block tables | none | undefined |

How h12 depends on the electron word:
- Under C2, h_jk = (z/z̄)^{ε_j−ε_k} = q^{4(ε_j−ε_k)}, with z/z̄ = q⁴ (exact). So h12 depends **only** on the
  electron's stabilising sign ε₁. It is q⁸ for the corpus word and 1 for ℓ₁. The core σ0^{2g} cancels.
- Two hidden dependencies:
  - (a) The rule needs a choice of stabilising letter. N5's conjugacy fixes the middle letter of Δ, while the outer
    letters give another value.
  - (b) Positive and negative stabilisations close to the **same link** (Markov). The q⁸ comes entirely from the
    framed (unnormalised) trace tr_M. With the Markov-normalised invariant, r ≡ q⁻², h ≡ 1, and c > s fails
    (round2.out.txt, F-check).
- So C2 is "up carries the opposite self-crossing writhe s", a framing datum. This is legitimate in a framed
  corpus (the neutrino is framed), but it should be stated as such.
- Weight convention (q^{±2T₃}): r changes (q⁻⁶, q², q² → q⁻², q⁶, q⁶), but h is unchanged and E1 passes KC5 in
  both conventions.

## C. μ vs τ beyond the core
Corpus data:
1. **τ word K5 = σ0⁶σ1⁻¹ vs K7 = σ0⁵σ1σ0.** Self-writhe s = −1 vs +1, same T(2,6) class and same Markov mass (Wilson
   file :745-756, :769-784). Selection is the zero-instance `TauWordK5VsK7SelectionPremise` (:963). Under C2, K7
   gives r = (q⁻⁶, q², q⁻⁶): h23 = q⁻⁸, so **t < b** for all q > 1, which is the wrong order.
2. **Legacy Whitehead τ = σ0²σ1⁻¹σ0σ1⁻¹** (mass-theory/lepton-mass-tower-canonical.md:15;
   knots-particles-confinement/fermion-boson-knot-link-table-data.md:12). It has lk = 0 and is excluded by the Lean
   grading (Wilson :768-788). It has two σ1⁻¹ letters, so C2 is undefined for it.
3. **Connector monodromy RL (figure-eight) vs R³L (4-tetrahedron bundle)** (lepton-connector-monodromy.md:3-5). This
   is a generation scalar with no weight vector (KC1). τμ⁻¹ = σ0² is pure twist (core).
4. **The Hecke ladder relation (1+h²)τ = (1+3h²+h⁴)μ + hV** (lepton-ladder-relation.md:1-11). This is a linear word
   identity. Under tr_M it is a statement about cores, not a second structure.
5. **Satellite τ C_{2,7}(4₁) and the Koide protection class** (BringThreeGenerationsAndTauSatellite.lean:1-46, :323).
   Both are zero-instance hypotheses. They are generation-side only.

**Binary-label obstruction (proof).** h23 = r₃/r₂. Suppose r_k = f(ℓ_k) with ℓ_k ∈ {0,1}. The ordering requires
r₁ < 1 < r₂ and r₃ > 1, so f(ℓ₂) > 1 and f(ℓ₃) > 1, while f(ℓ₁) < 1. With two values, this forces ℓ₂ = ℓ₃ ≠ ℓ₁,
hence r₂ = r₃ and h23 = 1. ∎ Consequences:
- Any stabilisation-sign, chirality-bit or K5/K7-type label can give h12 ≠ 1 or h23 ≠ 1, but **not both with the
  observed ordering**.
- h23 ≠ 1 needs r to take three distinct values: a third datum separating μ from τ that is not a sign. The only
  corpus candidates are items 3 and 5, and neither carries a weight vector.

## D. Lemma (ordering flip ⇒ rank ≥ 2)
Setting: R is an ordered commutative ring, up(k) = M(k,+), down(k) = M(k,−), and
minor_jk = up_j·down_k − up_k·down_j.
- **(1)** If M = a⊗(c₊, c₋), every minor is 0 (ring identity).
- **(2)** Identity: (up_k − down_k)·down_j − (up_j − down_j)·down_k = −minor_jk.
- **(3)** If minor_jk = 0 and down_j, down_k > 0, then up_j − down_j and up_k − down_k have the same sign. Proof:
  by (2), (up_k − down_k)·down_j = (up_j − down_j)·down_k. The right side has the sign of up_j − down_j. Dividing
  out down_j > 0 (by the order axioms, without division) gives the sign of up_k − down_k.
- **(4)** Hence a rank-1 array with positive entries has the same ordering of M(k,+) and M(k,−) for every k:
  m_u < m_d forces m_c < m_s and m_t < m_b.
- **(5)** If up_j < down_j and down_k < up_k, then up_j·down_k < down_j·down_k < down_j·up_k, so minor_jk < 0
  strictly.
- **(6)** So a flip excludes every single rank-one piece a⊗c. Any decomposition M = Σ bᵢ⊗cᵢ needs ≥ 2 terms. ∎

Only the down column must be positive. Over a field, (5) also gives h_jk = r_k/r_j > 1 for a flip from j to k.

Lean (`OrderingFlipNeedsRankTwo.lean`) covers the items as follows:
- (1) `minor_eq_zero_of_rankOne` (order-free)
- (2) `sub_mul_down_eq` (order-free)
- (3) `lt_iff_lt_of_minor_eq_zero` and `gt_iff_gt_of_minor_eq_zero`
- (4) `ordering_uniform_of_rankOne`
- (5) `minor_neg_of_flip`
- (6) `not_rankOne_of_flip`

The proofs use `ring`, `linear_combination`, `linarith` and basic order lemmas. Two helpers are written out by
hand, in the same pattern as the corpus helper in WilsonAreaLawMultiLevelRatioAndTauGrading.lean:65-72. The file
is generic over an index type ι, so Fin 3 is a special case. Single-file check:
`LEAN_PATH=<clone>/.lake/packages/*/.lake/build/lib/lean lean OrderingFlipNeedsRankTwo.lean` → exit 0, no warnings.
`#print axioms` gives propext, Classical.choice, Quot.sound.

Literature status: lit-survey.md reports no prior statement as a theorem. It is folklore that follows from
Babu–Mohapatra's m_u:m_c:m_t = m_d:m_s:m_b. The ordered-ring sign-transfer form and the strict minor sign appear to
be new as a formal statement. This has not been checked beyond lit/.

## E. Preregistered data block (round2.out.txt, end)
No new corpus-fixed candidate passed KC5:
- the outer-letter E1′ passes but is not corpus-fixed;
- E3 fails c > s;
- K7 fails t > b.

Nothing new was compared. Reference reprint of C2/E1 at q₀ = 1.10997858275, identical to round 1:

| | h12 | h23 | u/d | c/s | t/b |
|---|---|---|---|---|---|
| pred | 2.304 | 1.000 | 0.535 (ok) | 1.232 | 1.232 |
| obs | 22.87 | 5.376 | 0.489 | 11.19 | 60.17 |

FAIL. The masses are those of route 2, still flagged as typed from memory of XZZ 1112.3112 and not re-fetched.

## Process notes
- The first run of the data-block filter keyed on KC5 alone and would have admitted E1′. It was corrected *before
  any data were printed* to the preregistered criterion ("fully corpus-fixed AND KC5"). E1′'s value at q₀ was never
  computed.
- The Prym count was added after the preregistration. It is a structural (dimension) computation with no data, and
  it falls under §A ("classify Bring objects").

## Open / for round 3
1. The one live structural lead is the Bring–Prym Yukawa with up and down Higgs directions in different A₄
   characters. It needs:
   - (a) a corpus reason assigning characters (hypercharge −2:1 does not act on the curve);
   - (b) explicit Prym sections for the 3×3 matrices.
   By the refinement above, it needs no coefficient.
2. Owner decisions that change the numbers:
   - the "stabilising letter" of Δ;
   - framed vs normalised trace (it decides whether C2 exists at all);
   - K5 vs K7.
3. Corpus inconsistencies from round 1 still stand: up-quark.md:6 vs Table 4, the K = q^{±2T₃} sign, and the τ word
   in lepton-mass-tower-canonical.md:15. New: fermion-boson-knot-link-table-data.md:12 also uses the excluded
   Whitehead τ.
