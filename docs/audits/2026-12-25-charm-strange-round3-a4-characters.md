# Round 3 result: up and down Higgs in different A₄ characters on Bring's curve (2026-12-25)

## Verdict
**The route is dead, for a stronger reason than round 2 gave. No assignment survives. No data were typed.**
- The three generations of Q, u^c and d^c each span the irreducible **3** of A₄. This is derived, not chosen:
  3-cycles act freely on Bring's curve, and each involution has 2 fixed points. Holomorphic Lefschetz then
  leaves only the character (3, −1, 0, 0) (§2).
- A Higgs in any one-dimensional character (1, 1′ or 1″) gives Y ∝ unitary (Schur). So **all three generations
  get one common mass** in that sector, for every character. Round 2's "Y_u ∝ Y_d" understated this. Even with
  χ_u ≠ χ_d, Y_u = diag(1,ω,ω²) is not ∥ Y_d = 1, yet the 3×2 sorted-mass array is constant per column, so
  rank 1. The ordering-flip lemma then says no flip. CKM is unphysical because the sectors are degenerate.
- A Higgs in the **3** needs a VEV alignment, a copy coefficient (3 has multiplicity 2 in H⁰(2K), and S₄ does
  not split the two copies) and a 3_s : 3_a ratio. That is KC1. It also needs three Higgs doublets, against the
  corpus's derived N_H = 1. The same alignment in both sectors gives CKM = 1 exactly.
- With the corpus's single doublet (H_d = H̃_u), the only admissible pairs are (χ, χ̄): (1,1), (1′,1″) and
  (1″,1′). All three are degenerate.
- Lean draft `A4SingletHiggsDegenerateYukawa.lean` type-checks as a single file (lean v4.24.0, clone's prebuilt
  Mathlib): exit 0, no warnings, standard axioms only.

Files (this folder): `PREREGISTRATION.md` (written first), `round3.py` → `round3.out.txt`, `A4SingletHiggsDegenerateYukawa.lean`.
Corpus: the repo @ 4b01bd73ec9. Paths are relative to folio/quantum-observable-universe/ unless they start with docs/.

## 1. Where the corpus puts Q, u^c, d^c, H (step 1)
| object | sector | file:line | status |
|---|---|---|---|
| multiplets of Λ¹F⊕Λ²F*: d^c = (0,1), Q = (1,0), u^c = (2,0) colour type | — | lean/QOU/StandardModel/BringPrymRiemannRochGenerations.lean:1154-1170 | derived (exterior algebra) |
| triality t(a,b) = a − b mod 3 | — | lean/QOU/EightfoldWay/TrialitySelectionRule.lean:108 | definition (Z(SU(3)) = μ₃) |
| L_L, e^c: t = 0 (O); Q: t = 1 (L); **d^c, u^c: t = 2 (L²)** | Kummer | BringPrym…:1180-1193 (`exterior_multiplet_triality_and_dim`, `decide`) | **derived**: both are 3̄ ⇒ same t |
| "colour triality twists by a non-trivial 3-torsion class" | — | BringPrym…:1783-1797 (`BringKummerGenerationClosureHypothesis` (ii), zero instances) | the one premise (Rule-13a carrier). Not an N-table row |
| h⁰(K+L) = h⁰(K+2L) = 3 (Q; u^c, d^c) | — | BringPrym…:291-297, 1802-1808 | derived under that premise |
| A₄ = maximal Kummer stabiliser; Pic⁰[3]^{A₄} line (a,a,a,a,2a) | — | BringPrym…:1004-1016, :1712-1716 | derived |
| Higgs: colour singlet ⇒ t = 0; weak doublet of Λ^even 5 | — | introduction/intro-named-choices.md:45 (N42 → N12/N34/N46) | N12/N34 reading |
| **N_H = 1** (single Higgs); 2nd doublet excluded | — | intro-named-choices.md:142 (former F18, F21), :99 | derived row under N12/N34/N64 |
| A₄ character of any matter field or of H | — | none (grep: Bring*.lean, F9F10*.lean, F15F16*.lean, CkmCyclic*.lean) | **not assigned anywhere** |

So "u^c and d^c in the same sector" is **forced** by colour. They are both 3̄. Nothing chooses it, and no
N-table entry is involved. The only premise is the Kummer-twist carrier, and it acts on u^c and d^c alike.
Giving u^c and d^c different A₄ linearisations does not help: a character twist 3⊗1′ ≅ 3 changes Y by a
diagonal unitary (round3.out S2b), which leaves the spectra unchanged.

New on main since Dec 18, checked as possible second generation structures:
- **PR 18910**, `YukawaGenerationSplittingBridge.lean`:
  - F15 sandwich Y_{2k} = [3]_q(q−q⁻¹)[k]_{q²} (:182-209, :511): a generation vector only. Up and down share it.
  - F11 q-GJ Clebsch g = −q⁴[3]_q (:242, :285): a weight vector on (d, e), quark vs lepton. It never touches u,
    and the charm lock is a hypothesis-level relation.
  - N64 4 = 3 + 1 (:396): weight-blind.
- **PR 19208**, `F11PremiseBBarEvenYukawaBridge.lean:299, :477`: norm g ḡ = [3]_q². Same down/lepton scope.
- **F9/F10**, `CkmCyclicSelectionRuleTexture.lean:301, :408`: the Z₅ spurion and `HodgeDualSpurionBridge` give
  up ≠ down phases in the CKM texture (zero instances). They fix mixing shape, not mass eigenvalues, and use C₅,
  not A₄.

None supplies (χ_u, χ_d). None of this is route 1.

## 2. A₄ structure (exact; round3.out S2)
- Fixed points:
  - (01)(23) fixes exactly (−1, 1, ±i, ∓i, 0).
  - (012) has none, so it acts freely.
  - Riemann–Hurwitz gives g(B/V₄) = g(B/A₄) = 1, which agrees with the corpus (:1005).
- Lefschetz on H⁰(K+L) (h¹ = 0):
  - χ(c) = 0.
  - χ(inv) = Σ_p (−ε_p)/2 over the 2 fixed points, with ε_p = ±1 the fibre sign.
  - Only ε = (+,+), i.e. χ = (3, −1, 0, 0) = **3**, is a genuine character. The other three give fractional
    multiplicities.
  - Check: with L trivial it reproduces H⁰(K) = 1 + 3.
  - The same holds for H⁰(K+2L) and for every linearisation twist.
- H⁰(2K):
  - Under A₄ it is 1 + 1′ + 1″ + 2·**3**.
  - Under S₄ it is 1 + 2 + 2·3_std, so the two 3s have the same S₄ type and nothing canonical separates them.
- Selection rule: 3⊗3 = 1 + 1′ + 1″ + 3_s + 3_a. So **all 16 pairs (χ_u, χ_d) are allowed** by A₄ selection.

## 3. Textures and the 16 assignments (steps 2–3)
Basis: V₄ diagonal (s₁ = diag(1,−1,−1), s₂ = diag(−1,1,−1)), T cyclic. The A₄-invariant Hodge metric on an
irreducible 3 is unique up to scale, so this basis is orthonormal.

Covariant forms, each 1-dimensional:
- Y₁ = 1
- Y₁′ ∝ diag(1, ω, ω²)
- Y₁″ ∝ diag(1, ω², ω)
- **Y†Y = 1 in every case** (sympy). This is the Schur statement: Y†Y commutes with an irreducible action.

Triplet Higgs: Y(φ) = α S(φ) + β A(φ), using the two equivariant maps 3⊗3 → 3 (verified).

| (χ_u, χ_d) | free data | sector spectra | 3×2 array | flip (lemma) | CKM | fate |
|---|---|---|---|---|---|---|
| 9 singlet pairs (incl. 1′,1″) | none (scales drop out of h) | (a,a,a), (b,b,b) | rank 1, all minors 0, h12 = h23 = 1 | **impossible** (`ordering_uniform_of_rankOne`) | unphysical | KC5 (degenerate) |
| (1|1′|1″, 3) | alignment, α:β, copy, 3 doublets | up (a,a,a) | minors ≠ 0 possible | impossible: u<d ⇒ c = a = u < d ≤ s | unphysical | KC1 + KC5 for all scales |
| (3, 1|1′|1″) | alignment, α:β, copy, 3 doublets | down (b,b,b), up e.g. (0, \|α+β\|, \|α−β\|) | rank 2 | possible (u < b < c, t) | unphysical (down ∝ unitary) | KC1; also N_H = 1 excludes; d = s = b |
| (3, 3) | as above ×2 | φ=(1,0,0): (0,\|α+β\|,\|α−β\|); φ=(1,1,1), real α,β: (2\|α\|, √(α²+3β²) twice) | rank 2 for generic data | possible | **= 1** for equal alignment ([Y_uY_u†, Y_dY_d†] = 0) | KC1; N_H = 1 excludes |

Route-1 flag: Y₁′ and Y₁″ are diagonal with a generation-dependent exponent ω^{nk}. That is route 1's shape,
but with modulus 1, so the exponent splits no masses. Not pursued.

No coefficient-free assignment gives a hierarchy. The only assignment that can flip, (3, singlet), needs ≥ 3
named choices and three Higgs doublets.

## 4. Ordering-flip lemma (step 4; lean/QOU/StandardModel/OrderingFlipNeedsRankTwo.lean:110, :121, :132)
- **Singlet × singlet (9 pairs):** constant columns, so every minor is 0 (draft `constant_columns_minor_zero`).
  By `ordering_uniform_of_rankOne`, u<d forces c<s and t<b. **Cannot flip.** This holds even for χ_u ≠ χ_d,
  where Y_u ∦ Y_d. Non-parallel Yukawa matrices are not enough. The minors are taken on the singular values.
- **(singlet, 3):** minors can be nonzero, but the up column is constant, so the sign pattern of
  `minor_neg_of_flip` cannot occur. **Cannot flip.** A nonzero minor is necessary, not sufficient.
- **(3, singlet) and (3, 3):** rank 2 is possible, so a flip is not excluded. Both are KC1 and contradict
  N_H = 1.

## 5. Preregistered data block (step 5)
Survivors of KC1 ∧ KC5: **none**. As preregistered (§S5), no empirical value was typed or compared. Pass/fail:
nothing to test. The route fails structurally, before data.

## 6. Lean draft (`A4SingletHiggsDegenerateYukawa.lean`, [CommRing R], no sorry)
1. `yukawa_singlet_diagonal`:
   - Hypotheses: s₁Ys₁ = Y, s₂Ys₂ = Y, Y(i+1,j+1) = λY(i,j), and 2 is cancellable.
   - Conclusion: Y is diagonal, Y₁₁ = λY₀₀, Y₂₂ = λ²Y₀₀, and λ³Y₀₀ = Y₀₀.
2. `yukawa_singlet_cubes_equal`: λ³ = 1 ⇒ Y_kk³ = Y₀₀³, a common mass without any conjugation structure.
3. `constant_columns_minor_zero`: feeds `OrderingFlipNeedsRankTwo`.

Single-file check: `LEAN_PATH=.lake/packages/*/.lake/build/lib/lean lean <file>` gives exit 0 and
no messages. `#print axioms`: propext, Classical.choice, Quot.sound (diagonal); propext, Quot.sound (cubes). The
full project was not built.

## 7. Literature (literature first; from references.bib and memory, not re-fetched)
- Ma–Rajasekaran, PRD 64 (2001) 113012 (`ma-rajasekaran2001`, already in the bib). They put u^c in 1 + 1′ + 1″
  precisely because Q, u^c ∈ 3 with a singlet Higgs gives degenerate masses. On Bring's curve that escape is
  closed: §2 derives u^c ∈ 3.
- Altarelli–Feruglio (`altarelli-feruglio2006`): the triplet-flavon alignment (1,0,0) / (1,1,1) are the
  standard choices. They are vacuum-alignment inputs, i.e. KC1 here.
- He–Keum–Volkas, JHEP 0604 (2006) 039, hep-ph/0601001 (not in bib; from memory, unverified): A₄ with a common
  alignment gives V_CKM = 1. This is the (3,3) row.
- Round 2's caveat that Yukawa-as-multiplication is not in the corpus still stands.

## Open / for owner
1. **The A₄-symmetric Prym Yukawa gives no generation hierarchy at all.** Any hierarchy must come from
   A₄-breaking (e.g. the F15 braid sandwich Y_{2k}) or from a different Yukawa reading. Worth one sentence
   wherever the corpus links the Prym zero modes to masses.
2. With N_H = 1 derived, the "different characters" route is closed in the corpus as it stands. Reopening it
   needs an owner decision: either more Higgs doublets (against intro-named-choices.md:142) or a flavon,
   which is a new object plus an alignment choice.
3. Round 1 and 2 inconsistencies are not touched here: up-quark.md:6 vs Table 4, the K = q^{±2T₃} sign, and the
   τ word.
