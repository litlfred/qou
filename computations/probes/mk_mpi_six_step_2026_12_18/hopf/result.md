# Result: coloured Hopf-link readings of m_K²/m_π² (2026-12-18)

Preregistration: `PREREGISTRATION.md` (written before any computation). Script:
`hopf_readings.py`; full output: `hopf_readings.out.txt`. Exact sympy, q = s³, no floats, no
measured values. No Lean was written.

**Verdict: no reading passes.** No reading gives [3]_q[4]_q exactly (A), up to ±q^k (B), or even 12
at q = 1 (C). This holds for R, R², 1/R and 1/R², and for the mirror word σ₀^{−2}. The row stays
**Selected**.

## Validation

- Channel formula J(a,b) = Σ_c [c] θ_c/(θ_aθ_b) = [ab]: checked against an explicit U_q(sl₂)
  R-matrix quantum trace tr((K⊗K) Ř²) on V_a⊗V_b for (a,b) = (2,2), (2,3), (3,3), (2,4), (3,4).
  Every case agrees.
- sl₃ checks: dim_q W = [3]; dim_q Sym²W = [3][4]/[2]; J₃ is symmetric; θ_W = q^{8/3}. The last
  matches the corpus value (N30 audit).

## Outcomes

| # | reading | R(q) | R(1) | blocking invariant |
|---|---|---|---|---|
| H1 | C1 (V₃V₃ / V₃V₅), J | [15]/[9] | 5/3 | q=1: J = ab, so the ratio is a ratio of dimension products, 15/9 |
| H2 | C1, J/(U U) (monodromy charge) | ([15][3])/([5][9]) | 1 | normalised Hopf → 1 at q=1 |
| H3 | C1, S_ab/S_0b | [15][3]/([5][9]) | 1 | same |
| H4 | C1, J/U(quark) | [15]/[9] | 5/3 | dimension ratio |
| H5 | C2 (V₄V₄ / V₄V₆), J | [24]/[16] | 3/2 | dimension ratio |
| H6 | C2, J/(UU) | | 1 | normalised → 1 |
| H7 | C2, S_ab/S_0b | | 1 | normalised → 1 |
| H8 | C2, J/U(quark) | [24]/[16] | 3/2 | dimension ratio |
| H9 | C3 (V₃V₃ / V₄V₄), J | [16]/[9] | 16/9 | dimension ratio |
| H10 | C3, J/(UU) | | 1 | normalised → 1 |
| T1 | twist product θ_aθ_b (C1) | q⁸ | 1 | monomial |
| T2 | Casimir energy (C1) | 16/8 | 2 | integer ratio 2 |
| T3 | Casimir energy (C2) | 25/15 | 5/3 | |
| T4 | lowest-channel monodromy (C1) | q⁻⁴ | 1 | monomial |
| S1 | sl₃ colour only J(W,W̄) | 1 | 1 | flavour-blind |
| S2 | sl₃ singlet monodromy q^{−16/3} | 1 | 1 | flavour-blind |
| S3 | sl₃ flavour Cartan factor, u·d̄ vs u·s̄ | 1 | 1 | (u,d̄) = (u,s̄) = 1/3 |
| S4 | sl₃ Sym colouring (2,0)/(0,2) vs (0,4), J | | 5/2 | dimension ratio 90/36 |
| S5 | S4 / (UU) | | 1 | normalised → 1 |
| S6a | sl₂×sl₃ (C1⊗W), J | = H1 | 5/3 | the sl₃ factor cancels |
| S6b | sl₂×sl₃, J/(UU) | = H2 | 1 | |
| Y1 | [c], c = 6, 8 | [8]/[6] | 4/3 | |
| Y2 | Alexander T(2,c), t = q² | (1−q¹⁶)/(1−q¹²) | 4/3 | |
| Y3 | fundamental trace of σ^c (V₂) | | 1 | 2^c-type: 4/4 |
| Y4 | [c/2] = [h_K]/[h_π] | [4]/[3] | 4/3 | |

(Blank R(q) cells are long rational functions; each is printed in full in the `.out.txt` file.)

**Pion = 1 by its own structure?** The pion value is exactly 1 only for readings that are trivially
flavour-blind (S1–S3 give R ≡ 1). The normalised readings (H2, H6, H10, S5, S6b) give I(π) = 1 at
q = 1 only; as Laurent polynomials, I(π) = [9]/[3]² etc. ≠ 1.

## Structural reason (one lemma covers every Hopf reading)

At q = 1 the coloured Hopf invariant equals dim V_a · dim V_b, because classical monodromy is
trivial. So any reading at q = 1 reduces to one of two things:

- (unnormalised) a ratio of products of colour dimensions;
- (normalised by unknots) exactly 1.

Twists are monomials, so they contribute 1. The quark colour is shared by π and K, so reaching 12
would need the colour dimension of the kaon's antiquark to be 12 times the pion's. No map from the
labels 3, 5 (or half-sums 3, 4) does this: the natural maps give 5/3, 3/2, 16/9 and 5/2. Producing 12
would be a choice of colour by flavour, which is a fit.

## Cyclotomic reading (crossing counts 6 and 8)

- **Target.** q⁵[3][4] = Φ3Φ4Φ6Φ8, with every exponent +1.
- **Y4 [h_K]/[h_π] = [4]/[3].** This is the only reading whose cyclotomic set is exactly
  {3, 4, 6, 8}, but with signs: Φ4Φ8 / (Φ3Φ6). The pion's factors sit in the denominator.
- **Y1 and Y2.** These give Φ8Φ16 / (Φ3Φ6Φ12) in q.
- **Correction to my preregistered expectation.** I had expected Y2 to give Φ4Φ8/(Φ3Φ6). That holds
  only for the substitution t = q, which was not the preregistered reading; with t = q², Y2 gives
  Φ8Φ16 / (Φ3Φ6Φ12).

So {3, 4, 6, 8} appears as a K/π ratio only with the pion inverted. [3][4] = [h_π][h_K] is a
*product*, the same pathology as §10–11 of the fusion audit: the pion appears in the kaon's numerator,
and the rule then gives [3]² for the pion itself.

A related observation: [3][4] is the invariant of the **split unlink** coloured V₃, V₄ (that is,
dim_q V₃⊗V₄). The Hopf link with the same colours gives [12]. Linking moves the value away from the
target, not towards it.

## Premise a pass would need

None of the readings passes, so none is proposed. To get [3][4] from this family, one would have to
name a premise such as "m_X²/m_π² is the unlinked (split) colour-pair dimension ⟨V_{h_π} ⊔ V_{h_X}⟩".
That premise:

- contradicts N26, which makes the meson a Hopf link;
- gives [3]² ≠ 1 on the pion.

It would therefore be a fit, not a derivation. Picking a level-k root of unity, so that S_ab hits a
target, was excluded in the preregistration as a free parameter.
