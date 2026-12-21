# Preregistration: weight of an unbonded contact from the cup–cap channel split (bean qou-h1e0)

Written and committed before any code in this directory exists or runs. Date 2026-12-19. Lead 10 of
`derivation-gap-ranking-2026-12-19`. Scope (a) unless the bar below is met; nothing is wired either way.

## Literature and corpus first
- Jones, *Index for subfactors*, Invent. Math. 72 (1983): the Jones projections f_i satisfy
  f_i f_{i±1} f_i = τ f_i with τ = 1/[M:N]; for the Temperley–Lieb tower τ = δ⁻², δ = [2]. The conditional
  expectation onto the algebra of the other projections sends f_{i±1} to τ (Markov property).
- Kauffman–Lins, *Temperley–Lieb recoupling theory* (1994): the cup–cap E with E² = δE, δ the loop value.
- Goodman–de la Harpe–Jones, *Coxeter graphs and towers of algebras* (1989) ch. 2: same relations.
- Corpus, not repeated here: `2026-12-18-bonded-octahedron-edge-label.md` (bond = [2]P₀, so a bonded edge
  has label j = 0 and no Turaev–Viro cell energy; the open object is the weight of an unbonded contact);
  `2026-12-13-bulk-share-turnback-trace.md` (tr E = 1/[2], tr(E/[2]) = 1/[2]², uniform arms T and TL1);
  `2026-12-18-ruled-bond-share-trace.md` (ruled bond word gives uniform 1/[2]);
  `contact_dependent_budget/` (R-b, share ½ at every contact, Conditional row);
  `port_cap_channel_weighted/` (LP/ILP placements of the bonds). None of these assigns an unbonded contact
  its own weight from the projector algebra: they either give every edge one uniform share or give
  unbonded contacts zero.

## The derivation (fixed now)
Port rule P1 (one strand pair per bond, `ThreeStrandPortCapDerivation.lean`) saturates every strand of a
bulk nucleon with one bond. An unbonded contact therefore joins two strands b, c that are each already in a
bond, a–b and c–d. In the planar order a, b, c, d these are the Temperley–Lieb generators e₁ = E_{ab},
e₃ = E_{cd}, and the contact is e₂ = E_{bc}. With only e_i² = δ e_i, e_i e_{i±1} e_i = e_i and e₁e₃ = e₃e₁:

    (e₁e₃) e₂ (e₁e₃) = δ · (e₁e₃),        (e₁e₃) e₁ (e₁e₃) = δ³ · (e₁e₃).

So in the state of the two saturated bonds, an unbonded contact carries δ⁻² of a bond:
**w_unbonded / w_bond = 1/[2]²** (= ¼ at q = 1; 0.247303… at q₀). This is Jones' relation; no measured
value enters. It is a ring identity, to be proved in Lean before the probe runs on AME.

Edge rule that follows (arm J): an edge of production cap c_e (the bonded fraction under P1, Conditional A1)
gets share c_e + (1 − c_e)/[2]², bond weights as production (b_pair unlike, b_pair·w_like like). Cells keep
the production caps. Not a new choice: c_e is production's, the 1/[2]² is the identity above.

## Checks and predictions (stated before running)
- **J1 (Lean)** the two identities above, generic ring/algebra, sorry-free; and d²·(P e₂ P) = P e₁ P.
- **J2 (R-matrix, planar)** On V^{⊗4}, V the U_q(sl₂) doublet at q₀, with E = q − σ from the standard
  R-matrix: P e₂ P = δ⁻¹·P·(δ⁻²·δ²)… i.e. ⟨E_{bc}⟩/⟨E_{ab}⟩ = 1/[2]² to 50 digits.
- **J3 (R-matrix, crossed)** Bonds a–c and b–d (chords crossing), contact b–c, built by conjugating with σ
  (both crossing signs). Prediction: |ratio| = 1/[2]² and the ratio differs from the planar one by a unit
  factor (sign or a q-power). If the modulus is not 1/[2]², the planar identity does not cover FCC contacts
  and arm J is reported as planar-only.
- **J4** ⁴He is unchanged under J (K₄, every cap 1).
- **J5** bulk degree-12 edge share under J is 1/4 + 3/(4[2]²) = 0.43548 (classically 7/16), below R-b's ½
  and below the band-implied 0.53–0.61 of `2026-12-12-strong-deficit-volume-order.md`.
- **J6 (scored, comparison only; AME2020 enters only here)** all A ≥ 2 rows, same pipeline as
  `contact_dependent_budget` (B = S − C_corpus). Prediction: J lies between production and R-b in the
  bulk; mean |err| above R-b's 6.25 %; heavy band (A > 150) signed more negative than R-b's −2.9 %.
  T1 scale-free ratio a_s/a_v reported for P, R-b, J and AME + C.

## Bar
J counts as closing the bulk gap only if mean |err| ≤ R-b and the A > 150 signed error is within ±2 %.
Expected to fail (J5). Failure is a scope-(a) negative: the Jones weight of an unbonded contact, alone,
does not supply the missing bulk binding; the ratio itself stays a proved identity.
Nothing is wired; a Conditional row would need the owner.
