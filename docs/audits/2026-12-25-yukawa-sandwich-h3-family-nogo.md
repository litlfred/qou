# Yukawa sandwich: coupling functional and the H₃ three-family no-go (bean qou-zefj, 2026-12-25)

Lean and audit only (owner card tap 2026-12-25 21:43Z, *"Yes, Lean and audit only"*). No content block is edited. Lean: `lean/QOU/StandardModel/YukawaSandwichCoupling.lean`, `lean/QOU/StandardModel/YukawaH3FamilyNoGo.lean` (v4.24.0, no sorry, no axiom, Mathlib imports only). Probes and preregistration stay in the project files (sympy, exact over Q(q)).

## Owner rulings recorded with this audit
- 2026-12-25 21:45Z, *"Stay in H3, record no-go"*: the Yukawa sandwich for three families is read in H₃; det Y = 0 for any three family words is a proved no-go; three massive families need a new ingredient.
- 2026-12-25 21:45Z, *"Keep rev∘bar, flag F15"*: Premise B keeps the adjoint rev∘bar. The F15 amplitude is bar-odd, so mass² = g·ḡ = −g²; F15 is not a mass term as read (tracked in a bean). Dividing ℓ by q − q⁻¹ is excluded: it breaks ℓ(bar Z) = bar ℓ(Z), needs a fraction, and only fixes bar-odd words.

## Part 1: covariance, grading and the coupling functional


## Verdict
* **(a) Covariance and grading: now derived, not assumed.** The tower premises were already on
  main (PR 14082, merged 2026-12-20). This round adds the missing piece for the *sandwich word
  itself*: graded covariance. For every middle word X, Y = Π_L(s₀) X Π_R(s₀) has s₀Y = qY and
  Ys₀ = −q⁻¹Y (`sandwich_charge`). The two sandwiches together are exactly the grading-odd part of X
  for γ = e_L − e_R (`odd_part_cleared`). Both use only the quadratic Hecke relation.
* **(b) Identification: a definition, made well defined. It cannot be a theorem.**
  e_L H₃ e_R is **one-dimensional** (exact rank 1, regular representation). The explicit
  functional is `sandwich_coupling`: Π_L(Σcᵢwᵢ)Π_R = (c₂ + q c₃ − q⁻¹c₄ − c₅)·W, with
  W = Π_L s₁ Π_R. So "the Yukawa coupling of X" can be *defined* as the scalar ℓ(X). For
  X = s₁ⁿ we get ℓ = bₙ, with (q+q⁻¹)bₙ = qⁿ − (−q⁻¹)ⁿ (`sandwich_pow`, `coef_closed`). Saying that
  ℓ(X) *is* the physical coupling stays a Reading, as in Chamseddine–Connes, where the Yukawa
  matrices are free moduli of D_F (see the literature section). No-go: no corpus axiom forces it.
  The vertex word reaches the coupling only through the 1-dim block, and the block is fixed by
  the crossing alone, whatever the Higgs word is.
* **Three families: sharp no-go (new).** Suppose generation words lie in span{1, s₁}. Every
  T(2,2k) word s₁^{2k} does. Then Y_ij = ℓ(xᵢ H yⱼ) is bilinear in 2-vectors
  (`sandwich_bilinear`), so det Y = 0 (`det_bilinear_three`) **for any Higgs word H**: one family
  stays massless. The exact Hankel check gives rank 2 for H = s₁^{±8}.
* **Up vs down: does not separate on its own.** Fix the Higgs word T(2,8). Then reversing the
  chirality changes nothing (c_RL = c_LR), and mirror or bar flips only the sign. So up and down
  are equal up to sign, a rank-one array, consistent with CharmStrangeLabelCollapse and
  QuarkMassOperatorRank. There are two ways out. Both are model choices, not derivations, and
  neither is in the corpus:
  (i) Take H̃ = the mirror word and put the generation words in the same slot. Then
  c_LR(mirror)/c_LR(H) depends on k (P7b).
  (ii) Take the 4₁ Higgs word. Then c_RL/c_LR = −q² for the bare word, and it depends on k once
  dressed (P7b).
  The corpus has no braid word for H̃ (grep: none).

## 1. Re-measure on main: what is already done
| Item | Where | PR |
|---|---|---|
| Y3 sandwich divisible by h | `lean/QOU/StandardModel/YukawaCovariantVertexWords.lean:72` | 14082 (merged 12-20) |
| Conditional class `YukawaCovariantReading` | same file :121 | 14082 |
| Covariance of D: Δ₃² = Δ₂²J₂, J₂ commutes with s₀ | :214, :221, :91 | 14082 |
| Covariance at all strand counts | `towerJM_comm_old` :396, `towerJM_eq_one_add_smul` :445 | 14082 |
| Grading forced by one crossing (unique idempotents) | `lineIdempotent_classify` :251 | 14082 |
| OV centraliser H₂⊂H₃ (basis hypothesis) | `centraliser_H2_in_H3` :297 | 14082 |
| SM-36 rows 24–27 as Conditional word | `StandardModel/Sm36YukawaVertex.lean:25` | 14109 |
| Sandwich is traceless (no scalar term) | `MassTheory/ProtonTwelveYukawaTraceless.lean:21` | 14139 |
| F15 Specht (2,1): Π_L σ₂^{2k} Π_R = [[0,Y_{2k}],[0,0]], Y_{2k} = [3]h[k]_{q²}; strict hierarchy | `YukawaGenerationSplittingBridge.lean:192`, `:511` | 18910 (12-24) |
| Premise B: Hermitian [[0,g],[g_C,0]] ⇔ g_C = ḡ | `F11PremiseBBarEvenYukawaBridge.lean:169`, `:477` | 19208 (12-25) |
| D = J₂−1 is not the chiral gauge word (obstruction) | `HiggsCovariantShadowObstruction.lean:115–134` | qou-huev lane |
| HiggsPlancherelAndSpectralTrace / BringGenerationSplitAndCKMTexture | no sandwich content; Bring file has a rank-1 democratic Yukawa only (:470–:698) | — |

Still open on main before this round: covariance *of the sandwich*; the meaning of "the
coupling" (the F15 Specht scalar depends on the basis normalisation, hence its [3]_q); families;
up/down. PR 19223 (F15/F16) adds H₅ partition locks, but no sandwich derivation.

## 2. Literature
* Chamseddine–Connes–Marcolli 2007 (`chamseddine-connes-marcolli-2007`, held at
  `library/arxiv-hep-th-0610241v1/`): §2.6 Thm 2.21 classifies D_F. It must be odd for γ_F and
  satisfy the J_F, order-one and C_F conditions; the outcome is D = D(Y) with Y_↑, Y_↓ arbitrary
  3×3 matrices. §2.7 Prop 2.24: the moduli space C₃ = (U3×U3)\(GL3×GL3)/U(3) has dimension 10.
  So in NCG, "Yukawa = grading-odd block" is a definition plus a classification, and the
  couplings stay free. Up and down are independent because ℂ acts by λ on ↑_R and by λ̄ on ↓_R.
  That fibre datum is absent from the qou sandwich, which is why our no-go appears.
* Cited in `references.bib`: chamseddine-connes-1997, chamseddine-connes-2008-why-sm,
  chamseddine-connes-marcolli-2007 (twice, also `…marcolli2007`), connes1996,
  chamseddine-connes-vansuijlekom2013/2015, jucys1974, murphy1981, okounkov-vershik1996,
  isaev-ogievetsky2005, ram1997, dipper-james1986/87, morton-2001-skein-murphy.
* **Missing:** Connes–Marcolli, *Noncommutative Geometry, Quantum Fields and Motives* (2008
  book; the bib has only connes-marcolli2004-motivic-galois). Also Krajewski 1998 and
  Paschke–Sitarz 1998 (classification of finite spectral triples, odd D). Duplicate bib key:
  chamseddine-connes-marcolli-2007 / chamseddine-connes-marcolli2007.

## 3. Attack (a): new Lean (compiled, lean-direct v4.24.0, exit 0, no sorry, no axiom)
File: `lean/QOU/StandardModel/YukawaSandwichCoupling.lean` (this folder). Everything is over CommRing S and
Ring A; no braid relation is used.
* :35 `s_mul_piL` s Π_L = qΠ_L; :42 `piR_mul_s` Π_R s = −q⁻¹Π_R; :48 `piL_mul_piR`.
* :59 `sandwich_charge`: graded covariance of Π_L X Π_R, any X.
* :70 `odd_part_cleared`: c²X − GXG = 2(E_L X E_R + E_R X E_L) when E_L + E_R = c·1.
Exact checks (probe_output.txt): J₂Y = q⁻²Y and YJ₂ = q²Y, so Y is a weight vector for the
tower element; Δ₃² is central; γ² = 1.
What remains a premise: that the *physical* chirality is the s₀-eigen grading (which eigenvalue
is "L" is a label: `lineIdempotent_classify`). And that the Higgs leg sits on s₁ while the
fermion lines sit on s₀ (strand assignment, an ansatz).

## 4. Attack (b): identification, families, up/down
* :79 `sandwich_coupling`: L→R sandwiches of all of H₃ form the line S·W, with the explicit
  coupling functional ℓ. One-dimensionality is checked exactly over Q(q) (P2: rank 1 both ways).
  **Definition-level statement:** *Yukawa coupling of a vertex word X := ℓ(X)*, the coordinate of
  the γ-odd L→R part of X on the line e_L H₃ e_R. This removes the normalisation ambiguity of the
  F15 Specht scalar (Y_{2k} = [3]_q·b_{2k} there, the [3]_q being the matrix-unit normalisation).
* :115 `pow_lin`, :125 `sandwich_pow`, :133 `coef_closed`: ℓ(s₁ⁿ) = bₙ, and
  b_{2k} = h[k]_{q²} (h divides it, so it vanishes classically); b_odd ≠ 0 at q = 1.
  Values: ℓ(s₁⁸) = (q−q⁻¹)(q²+q⁻²)(q⁴+q⁻⁴) = (q²−1)(q⁴+1)(q⁸+1)/q⁷.
  For the 4₁ word: ℓ((s₀s₁⁻¹)²) = −(q⁴−q²+1)/q, which is **nonzero classically**. Of the two
  open Higgs candidates, the 4₁ Higgs gives an unsuppressed Yukawa and T(2,8) an h-suppressed
  one. Both stay open; this is not a selection.
* :146 `det_bilinear_three`, :158 `sandwich_bilinear`: generation words in span{1,s₁} make the
  3×3 Yukawa array singular for any H. To get three massive families you need generation words
  outside span{1,s₁}: words that use s₀ (but s₀ is the chirality crossing), or a larger tower
  H₄/H₅ (the route of PR 19223).
* Up/down: reversal is the anti-automorphism rev (P7a: c_RL(X) = c_LR(rev X), exact). For s₁-power
  Higgs words rev X = X, so c_RL = c_LR. Mirror and bar give ℓ(s₁⁻⁸) = −ℓ(s₁⁸). Result: equal up
  to sign, a rank-one array, which reproduces the no-go of `CharmStrangeLabelCollapse.lean:83`,
  `QuarkMassOperatorRank.lean:104` and `OrderingFlipNeedsRankTwo.lean:110`.
  Interaction with Premise B (19208, `:169`): for T(2,8) the sandwich pair realises g_C = g, and
  ḡ = −g. So under the bar-adjoint, M = Y_LR + Y_RL is anti-Hermitian. The adjoint to use
  (rev, or rev∘bar) is not fixed in the corpus. Flag for the Premise-B owner.

## 5. What would discharge qou-zefj / what stays open
* Honest status: the scope-(a) premises are derived, and the identification is a definition
  (N-table Reading row) made well defined by the 1-dim block. Suggested row text: "Yukawa
  coupling := ℓ(X) on e_L H₃ e_R, Chamseddine–Connes grading-odd reading."
* Two negatives, each with exact Lean: (1) one sandwich over s₁-power families gives rank ≤ 2;
  (2) one Higgs word gives up = ±down.
* Open, owner-level choices (not made here): the braid word of H̃; whether families live in
  H₄/H₅ rather than in powers of s₁; the adjoint for Premise B; the Higgs knot (4₁ vs T(2,8),
  owner: leave open).
* Exploratory only (P7c, preregistered as exploratory): the Hankel array has rank 2. No reading
  is attached.

Files (this folder): PREREGISTRATION.md (with an addendum written before P7), probe.py,
probe_output.txt, lean/YukawaSandwichCoupling.lean. Nothing committed or pushed to qou.

## Part 2: scope of the no-go, affected blocks, model choices


## Verdicts
1. **The no-go reaches further than result.md says.** It is not limited to s₁-power family words.
   - **All of H₃:** over every commutative ring S with q a unit (no [2]⁻¹ needed, roots of unity included),
     take chirality projectors on s₀, ANY three left family words xᵢ ∈ H₃, ANY Higgs word H and ANY three right
     words yⱼ. Then the array Y with Π_L xᵢ H yⱼ Π_R = Yᵢⱼ·W has det Y = 0. This covers the paper's own N5 lepton words
     σ₀σ₁σ₀, σ₀⁴σ₁⁻¹, σ₀⁶σ₁⁻¹. Lean: `lean/QOU/StandardModel/YukawaH3FamilyNoGo.lean` `family_nogo_H3`, compiled (lean v4.24.0,
     exit 0, 0 sorry, 0 axiom). Exact sympy: the 6×6 form ℓ(w_a H w_b) has rank 2 for symbolic generic H
     (`followup/probe2_output.txt` Q1). The rank is also 2 with the projectors on s₁ (Q3).
   - **Any H_n, n ≥ 3:** family words of the shape σ^{2k}·(fixed word), with σ one fixed generator, lie in a 2-dim space
     span{1,σ}·(word). For them rank Y ≤ 2 for every H, every n and every functional on Π_L H_n Π_R. This is
     `sandwich_bilinear` + `det_bilinear_three` of result.md, which use only the quadratic relation. It covers T(2,2k)
     on any one crossing (B₂ cores σ₁^{2k} or σ₀^{2k}) and the N5 ladder σ₀^{2g}σ₁⁻¹. Checked in H₄ at q = 2: rank 2, 1, 2 (Q4).
   - **With chirality on σ₀, as F15 fixes it, and the N5 words on the left:** Π_L σ₀^{2g} = q^{2g}Π_L, so the μ and τ
     rows are proportional (Y_τj = q²·Y_μj) in every H_n. Rank ≤ 2.
   - **The escape exists only outside these shapes:** n ≥ 4 AND a chirality crossing the family cores do not touch.
     In H₄ with the projectors on s₂, the N5 triple gives rank 3 at q = 2 and q = 3 (`followup/probe3_output.txt`).
     The price: dim Π_L H₄ Π_R = 5 (q = 2), so the canonical coupling ℓ of result.md (1-dim block) no longer exists,
     and a functional φ must be chosen (a new named choice).
   - **So** "T(2,2k) family words" is the wrong scope. The right scope is "every family word in H₃, and every
     2-dimensional family (e.g. one-generator powers) in every H_n".
2. **Blocks on main:** none is contradicted. The no-go concerns Yᵢⱼ = ℓ(xᵢ H yⱼ), one Higgs word with family words
   on both sides, and no block builds that. Two blocks make a *diagonal* generation reading of the F15 sandwich that
   the no-go puts under pressure: the F15 row and the N5 row's Frohman–Gelca lock (table below).
3. **The model choices:**
   - **(a) H̃: fixed by main.** It is the antiparticle word, i.e. the mirror, which equals bar on coefficient-1 words.
   - **(b) H₃ vs H₄/H₅: partly fixed.** The words are fixed in B₃ (N5, N26) and the chirality crossing is fixed at σ₀ (F15).
     The algebra the sandwich is read in is open.
   - **(c) The adjoint: fixed by main as rev∘bar.** This brings a positivity tension, flagged below.

## 1. Scope, stated exactly
Setting: S commutative, q·qi = 1, sᵢ² = 1 + h sᵢ, s₀s₁s₀ = s₁s₀s₁, L = s₀ + qi, R = q − s₀, W = L s₁ R.
Paper indexing: σ₀ ↔ s₀. The F15 Lean `YukawaGenerationSplittingBridge.lean:134–192` uses 1-based σ₁, σ₂ for the same
two generators.

**Theorem A (H₃, all words; new).** X := L(1 + q s₁ + q² s₁s₀) satisfies X s₀ = qX and X s₁ = qX (`xplus_right`). So
X Z R = 0 for every Z ∈ H₃ (`xplus_kills`). Hence, for x = Σ c_w w,
L x Z R = u·(L s₁ Z R) + v·(L s₁s₀ Z R), with u = c₂+qc₃ − q(c₀+qc₁) and v = c₄+qc₅ − q²(c₀+qc₁) (`left_reduce`).
The left word enters through 2 scalars, so Y = (3×2)(2×3) and det Y = 0 (`family_nogo_H3`).
Conceptually, e_L H₃ e_R lies entirely in the Specht (2,1) block, and the (3) block is killed by R.
Lean hypotheses: Zⱼ = H yⱼ written in the six-word basis (true in H₃ by `hecke-standard-basis.md:12`), and
L s₁ Zⱼ R, L s₁s₀ Zⱼ R ∈ S·W (true by `sandwich_coupling`). The result.md Lean statements match their narrower claim
exactly (span{1,s₁}, any H, any S-algebra, braid relation not used).

**Theorem B (any H_n).** If xᵢ ∈ U and yⱼ ∈ V with U, V of rank 2, then rank Y ≤ 2 for any linear φ. Instances:
- σ_a^{2k}, for all k ∈ ℤ, since σ⁻¹ = σ − h;
- σ₀^{2g}σ₁⁻¹ ∈ span{1,σ₀}·σ₁⁻¹.

No dependence on ℓ, on q generic or on the Higgs word.

## 2. Blocks on main that use a three-generation mass/Yukawa reading
| file:line | claim | vs no-go |
|---|---|---|
| `introduction/intro-named-choices.md:94` (F15) | Π_L(σ₀)σ₁⁸Π_R(σ₀). Specht Y_{2k} = [3]h[k]_{q²}, with "0 = Y₀ < Y₂ < Y₄ < Y₆ < Y₈" | Not contradicted: these are diagonal values, one sandwich per k, with the family word in the Higgs slot. But they are not an f f H array. Read as generation Yukawas, they need a Higgs-free, mixing-free, diagonal-by-fiat assignment. |
| `lean/QOU/StandardModel/YukawaGenerationSplittingBridge.lean:17, :501–:505` | docstring: "strict ordering across all three fermion generations g = 1,2,3" | Same; the docstring says more than the md row. The proved content is the ordering of the ℓ(s₁^{2k}) only. |
| `introduction/intro-named-choices.md:6` (N5) | Frohman–Gelca weights order e < μ < τ and "lock to the F15 Yukawa chirality sandwich [2]Y_{2k} = [3]W_FG(2k)" | Not contradicted (an identity of scalars). Pressure as for F15: N5's own words σ₀^{2g}σ₁⁻¹ put into the F15 sandwich give rank ≤ 2 (Theorem A; probe2 Q2). |
| `observations/mass-comparison-table-table1-data.md:4–6` | e, μ, τ words σ₀σ₁σ₀, σ₀⁴σ₁⁻¹, σ₀⁶σ₁⁻¹; masses from tr / Vol(4₁) / Koide tr_R | Does not apply: trace readouts, not the sandwich ℓ. |
| `mass-archimedean-realisation/koide-fibre-generation-weight.md:1` | Koide Q = 2/3 from post-τ tr_R on the 3-generation space | Does not apply (trace on a multiplicity space). |
| `introduction/intro-sm-26-parameters.md:44–46` (rows 24–26) | Lepton masses via Koide and the hook muon; quark masses via the GJ q-Clebsch locks and Pendleton–Ross | Does not apply: no family-word sandwich. Row 25 quotes H̃ = iσ₂H* with no braid word. |
| `appendix-standard-model/bar-even-vertex-conjugate-mass.md:8` (Premise B) + charm-lock prop | single-vertex couplings g, g^C | Does not apply to families; the adjoint is item (c). |
| Lean only: `BringGenerationSplitAndCKMTexture.lean:42, :358` (rank-1 democratic Yukawa); `CharmStrangeLabelCollapse.lean:83`; `QuarkMassOperatorRank.lean:53`; `Sm36YukawaVertex.lean:25`; `YukawaCovariantVertexWords.lean:121` | rank-1 arrays, collapse no-gos, Conditional single vertex | Consistent: same direction as the no-go. |

## 3. The three model choices
**(a) Braid word of H̃: fixed. A consequence, not a choice.**
- `particles-defined/antiparticle.md:1`: the antiparticle is the mirror word (letters kept in order, every crossing
  reversed) with the weights dualised.
- `introduction/intro-named-choices.md:10` (N32): antiparticles are read at q⁻¹; mirrored generators are T⁻¹ = T − h.
- On a word with coefficient 1, the mirror equals the bar image (`braids-and-knots/bar-involution.md:1–3`).
- So H̃ = bar(H): σ₁⁻⁸ for T(2,8), (s₀⁻¹s₁)² for the 4₁ word. The iσ₂ in H̃ = iσ₂H* acts on fibre weights, which
  the H₃ sandwich does not see.
- New, exact: bar(Π_L) = Π_L, bar(Π_R) = Π_R and bar(W) = W, so ℓ(bar Z) = bar ℓ(Z) for every Z. With H̃ fixed this
  way, result.md P5 applies: up = ±down for s₁-power Higgs words. Any up/down split must come from the fibre weights
  (the Chamseddine–Connes λ vs λ̄ datum), not from the word.
- The "corpus has no H̃ word" line in result.md should read "H̃ is fixed by the antiparticle definition".

**(b) Families in H₃ vs H₄/H₅: partly fixed.**
- Fixed: lepton family words lie in B₃ (`intro-named-choices.md:6` N5, `:5` N26; electron σ₀σ₁σ₀). The chirality
  crossing is σ₀ (`:94` F15).
- Open: which H_n the Yukawa sandwich is read in. F15 states H₃ and an algebraic H₅ extension
  (`F15F16BringH5YukawaAndJucysMurphyUniqueness`), with no family array. The N64 Bring split W₄ = V₍₃,₁₎ ⊕ V₍₄₎
  (`YukawaGenerationSplittingBridge.lean:370`) is a multiplicity space, not braid words.
- Options:
  - **(b1) Stay in H₃.** Pro: the canonical 1-dim ℓ; no new choice. Con: three massive families are impossible
    (Theorem A). The sandwich can give at most two massive families.
  - **(b2) Use H₄ with the chirality crossing on a strand the cores do not use.** Pro: the minimal n where rank 3 is
    reachable (probe3). Con: it moves F15's crossing off σ₀ and loses the canonical ℓ (dim 5). The functional φ is a
    new named choice.
  - **(b3) CC-style multiplicity space** (families as an external C³ or the N64 W₄ factor). Pro: matches
    Chamseddine–Connes–Marcolli Thm 2.21 and N64. Con: the Yukawas become free moduli (10 parameters, CCM Prop 2.24),
    i.e. not derived.
- **Recommendation (structural):** (b1) plus record Theorem A as a proved no-go. Moving to H₄/H₅ by itself does not
  help with the N5 words (Theorem B, and the μ ∝ τ rows when chirality is on σ₀). (b2) needs two new choices (the
  crossing and φ). (b3) gives up derivation.

**(c) Adjoint for Premise B: fixed by main as rev∘bar.**
- `lean/QOU/StandardModel/F11PremiseBBarEvenYukawaBridge.lean:114` defines the adjoint (A†)_{αβ} = bar(A_{βα}) on the
  chiral 2×2 blocks of the F15 sandwich; `:169` (Hermitian ⇔ g^C = ḡ).
- On the sandwich, transposing L↔R is word reversal: rev and S = rev∘bar both fix Π_L and Π_R and swap L→R with R→L.
  So this definition is S.
- The owner ruling 2026-12-18 (`docs/coordination/owner-rulings.md:240`) adopts the "bar-conjugate block".
- The one *-structure the paper defines on H_n is σᵢ ↦ σᵢ⁻¹, antilinear (`mass-endomorphism/hecke-baer-star-generic.md:1`).
- Reversal alone is time reversal (`antiparticle.md:7`, `mass-endomorphism/t-from-trace-cyclicity.md:15`), not the adjoint.
- So: S, a consequence.
- **Tension (structural, not numerical):**
  - The F15 amplitude is bar-odd (`intro-named-choices.md:94`; ℓ(s₁⁸) = h(q²+q⁻²)(q⁴+q⁻⁴)).
  - Under S, the Hermitian mass operator has g^C = ḡ = −g, so M†M = g ḡ = −g².
  - −g² is negative on every ordered ring with q > 1, because Y₈ > 0 (`YukawaGenerationSplittingBridge.lean:511`).
  - So S is not a positive involution at real q. `hecke-baer-star-generic.md:1` assumes q̄ = q⁻¹, the unimodular
    regime, and properness is a hypothesis there.
  - The generator-fixing rev is the positive one at real q (Wenzl's real-q unitary structure, cited in
    `appendix-surreals/wenzl-positivity-implies-substrate-positivity.md:3`; the generators have real eigenvalues q, −q⁻¹).
    Under rev, m² = g² ≥ 0, and for a bar-odd g it is bar-even automatically.
  - This is an owner-level question, because changing to rev would alter the reading Premise B adopted. Do not change it here.

## Files
`lean/QOU/StandardModel/YukawaH3FamilyNoGo.lean` (new, compiled, exit 0); `followup/probe2.py` + `probe2_output.txt`; `followup/probe3.py` + `probe3_output.txt`.
The H₄ checks are exact at rational q (2, 3) with a fixed-seed random H and φ; a rank found at a point is a lower bound for the generic rank. Nothing was committed or pushed to qou; no content block was edited.
