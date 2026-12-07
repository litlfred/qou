# Weak-vertex factor on the neutron Q (scope a, preregistered, conditional)

Probe: `computations/probes/neutron_vertex_factor/` (PREREGISTRATION.md, probe.py, result.json).
Lean: `QOU/Nuclear/OneSidedVertexNormalisation.lean` (sorry-free, class `TwoVertexOneSided`, no instance).

## Literature first
The chirality pieces are already in the corpus: the one-sided vertex `W_L = q⁻¹J`, `W_R = qJ`
(`weak_left`), `o = h/[2] = tanh(ln q)` and `(1+o)/(1−o) = q²`
(`2026-12-05-chirality-audit-beta-binding-mass.md`). The charged current in the Standard Model is
purely left-handed (V−A; Feynman and Gell-Mann 1958, Sudarshan and Marshak 1958), which is the
only external reason a one-sided weight, rather than a symmetric average, might sit at a weak vertex.

## Result
Needed multiplier on the scored Q: F_req = 0.824947 (scored Q 0.948344 against 0.782333 MeV).
Nine preregistered candidates, null 0.41 hits within 1 %, observed 2.

| candidate | multiplier | off F_req |
|---|---|---|
| lead 1/(1+2o) | 0.827864 | +0.354 % |
| (1+o)^-2 | 0.820522 | −0.536 % |
| (1−o)^2 | 0.802881 | −2.675 % |
| the other six | | 8.6 % to far |

Q for (1+o)^-2 is 0.778138 MeV; m_n offset −4.5 ppm, against +176.7 ppm for the scored cell.

## What can be derived
`(1+o) = 2q²/(q²+1)` and `(1+o)/(1−o) = q²` are proved (Lean). The exponent is not derived.
Framework in which (1+o)^-2 could hold: the scored Q uses the symmetric average ([2]/2) at each of
two weak vertices (the quark current and the lepton current), and the one-sided right-handed weight
replaces it at both. Then Q_total = Q_scored·(1+o)^-2. This is the class `TwoVertexOneSided`.
`1/(1+2o)` is the first-order form of (1+o)^-2 (`1+2o` against `(1+o)²=1+2o+o²`); it has no
framework of its own, and the 2 there is the vertex count, not a derived constant.

## Standing and flags
- Better than the scored cell (+176.7 ppm) by a factor of about 40 in |offset|. Not an independent
  prediction: the exponent 2 was chosen after the first null (selection against the target, a flag).
- One-sided, handed weight is a definite sign choice: (1−o)^2 is the left-handed twin and misses by 2.7 %.
- The Markov-cell comparison: the current Markov cell reads about −460 ppm (the label −486 is stale).
- Not Derived. The vertex count k = 2 and the replace-the-average step are unproved; the R2 of the
  earlier G2-twist test was below 0.04, so this does not rest on isospin.
- Backups tried and reported: all nine, including both handednesses and k = 1, 2.

Recommendation (judgement): carry (1+o)^-2 as a labelled Conditional comparison column next to the
scored cell, with the class as its only open input, and keep the scored row unchanged.

## All-vertices rule, preregistered exact check, and consumers (appended)
Probe `computations/probes/vertex_rule_check/` (PREREGISTRATION.md, probe.py, probe_out.txt), exact sympy.
Rule (reading, Conditional): every vertex carries the symmetric average of its handed weights; a vertex with W_L = W_R contributes 1; a handed vertex contributes (avg/W_R) per vertex.
- Prediction "strong, EM and Markov-normalisation vertices contribute 1": **fails for Markov.** z_D = q(1+o)/2 exactly (also Lean `markov_param_handed`, sorry-free): the Markov parameter already carries the right-handed weight (1+o)/2. Strong and EM were not shown handed or unhanded here; untested.
- T1 (monomial in (1+o),(1−o),q): holds for the weak factor and for z_D. T3: the product of two right weights is not the o-sum law; (1+o1)(1+o2)/(1+o1 o2) = 1+(o1⊕o2) exactly, so two vertices compose as a group law only after the 1/(1+o1 o2) correction.
- Open consequence: if Markov is already handed by (1+o)/2, the scored Q may already contain one handed factor, so (1+o)^-2 may double-count. Not tested.

### Consumers of Q_β, comparison columns (scored rows unchanged)
| Consumer | scored | with (1+o)^-2 | status |
|---|---|---|---|
| Q_β (neutron) | 0.948344 MeV (+21.2 % vs 0.782333) | 0.77814 MeV (−0.54 %) | Conditional row wired |
| m_n | +176.7 ppm | −4.5 ppm | wired |
| Δm_np | 1.459343 MeV (+12.84 %) | 1.289137 MeV (−0.32 %) | wired in the m_n rows |
| tritium Q | uses the 9-strand Weyl-balanced Q (0.78156), not the scored Q | no change | not a consumer |
| τ_n | uses G_F, g_A, V_ud, f_C, no scored Q | no change in the compute; phase space ∝ Δ: f(1.289)/f(1.2933 exp) = 0.979 (no-Coulomb Fermi integral), so τ_n would move by about +2.1 % if Δ were taken from this cell | flagged, not wired |

### Markov double-count test (preregistered, exact; `computations/probes/vertex_rule_check/`, test D)
Result: **no Markov double count in the scored per-state cell.** ε_flavour(V³) = ((1+o)/2)³·(q²−1)P(q)/q¹⁰ exactly, so it carries the three handed Markov factors z_D/q = (1+o)/2. The per-state factor [2]³/3 cancels them exactly (((1+o)/2)³·[2]³/q³ = 1), leaving Q = (q²−1)P(q)/(3q⁷)·E₀, free of any handed Markov factor. So (1+o)⁻² adds a handed factor to a cell that has none; it does not repeat one. The Markov-normalisation cell (÷[2]³ only, −55 %) still carries ((1+o)/2)³. Scope (a): this shows no cancellation-free double count; it does not derive the exponent 2.

## Gibbs-state reading (preregistered exact test, scope a)

Probe: `computations/probes/gibbs_vertex_average/` (PREREGISTRATION.md written first). On U_q(sl2), V = C^2, K = diag(q, q^-1), the quantum-trace (Gibbs) state has p+ = (1+o)/2. All of G1 to G5 pass exactly:
- The per-vertex factor avg/W_R = 1/(1+o) is exactly (uniform weight 1/2) / (Gibbs weight p+ of the up state).
- On V (x) V the Gibbs state is the product measure, and it agrees with the quantum-trace decomposition (spin 1 plus spin 0), so two independent vertices give (1+o)^-2.
- A single shared (fused) vertex gives exponent 1, so k = 2 is tied to the vertex count and is NOT derived here. The step "replace the Gibbs weight by the uniform one at each vertex" is still an assumption.
- Not tested: R-matrix eigenvalue tilt (q, -q^-1), q-ILP weights, strong and EM vertices. Status stays Conditional.

## Why k = 2: product vs composed readings (preregistered, scope a)

Probe `computations/probes/exponent_two/` (PREREGISTRATION.md first). Exact: with o ⊕ o = 2o/(1+o²), (1+o)² = (1+o ⊕ o)(1+o²) (Lean `sq_one_add_eq_compose`, sorry-free). So the product reading P = (1+o)⁻² (−0.536 % from F_req = 0.824946708) and the composed-rapidity reading C = 1/(1+o ⊕ o) = (1+o²)/(1+o)² (+0.539 %) differ by exactly 1+o², and bracket the target almost symmetrically. A single shared vertex (k = 1) is 9.8 % off, so k = 2 does need two vertices.

Post-hoc observation, NOT a result: the geometric mean √(P·C) = √(1+o²)/(1+o)² = 0.8249447 is −2.4 ppm from F_req. I tried it only after seeing the symmetric bracket, so it is a tenth candidate chosen against the target. By the NO FITTING rule that is selection, not derivation. It has no vertex-level reason yet and no independent consumer to test on (every downstream cell uses the same Q). It is recorded here only, not wired, and not added to the scorecard. A reason would have to explain why two vertices combine halfway between probability-multiplying and rapidity-adding; none is on record.

## Is the exponent 2 a leading coefficient? (preregistered, scope a)

Probe `computations/probes/exponent_leading/` (PREREGISTRATION.md first). Four hyperbolic coordinates x (tanh λ, sinh λ, λ, 2 tanh(λ/2)), four forms ((1+x)^-k, 1/(1+kx), exp(-kx), (1-x)^k), k = 1, 2, 3.
- All forms with c1 = -2 agree to first order and differ at O(x²) (c2 = 3, 4, 2, 1), so "the first-order coefficient is 2" does not fix F. The data (one anchor) cannot separate it from a vertex count; only a second independent anchor could, and none exists.
- No coordinate and form gives an integer k hitting F_req within 0.1 %. Implied k: (1+x)^-k gives 1.936 to 1.946, 1/(1+kx) gives 2.030 to 2.041, exp(-kx) 1.84 to 1.85. The best integer-k miss is 1/(1+2x) at +0.26 % (x = sinh λ) to +0.35 % (x = tanh λ); (1+x)^-2 misses by −0.54 % to −0.64 %. The choice of coordinate moves the result by about 0.1 %, which is a selection freedom, not evidence.
- Reading: the vertex-count reading and the leading-coefficient reading predict the same first-order term; the one-anchor data cannot separate them, so nothing here supports the leading-coefficient reading over the vertex-count one.

Literature (held library only; text of the cited items not read in full): quantum trace / pivotal conventions: arxiv-1204.5807, arxiv-1409.1198, arxiv-1409.0902, arxiv-1006.3501; formal groups: arxiv-0903.0853, arxiv-1112.5179. No held document derives an exponent 2, a hyperbolic first term, or names the Markov parameter z as a Gibbs probability. The sibling review (PR 12519, titles only) agrees. (1+o)/(1−o) = q² is the classical Doppler / rapidity identity and is exact in q, so it cannot fix an exponent.

## Is the 2 the first term of a quadratic SU_q(2) series? (preregistered, scope a)

Probe `computations/probes/exponent_quadratic/` (PREREGISTRATION.md first). Solving the needed F_req = 0.824946708 for the second coefficient: 1/F = 1 + 2o + w·o² gives w = 0.3953; F = 1 − 2o + w₂·o² gives w₂ = 3.0415. Candidate w from SU_q(2) data (1, [3]/[2]², 1/[2]², q^±2, 1±o², [3]/[2]³, 2/[2]², and others): none within 1 % of w; the closest are [3]/[2]³ (5 % off) and the bare rational 2/5 (1.2 %), and the decoy rate for a random small rational within 1 % was 0 of 2000, so 2/5 is not a hit either. For the F-series, w₂ = 3.04 sits within 1.4 % of the binomial 3, which is just the product reading (1+o)⁻² again; the coefficient 3 is the binomial one for two independent factors, not read off an SU_q(2) character identity. Nothing selects a quadratic series with a representation-theoretic second coefficient; not tested: cubic and higher terms, and a full character expansion (one anchor cannot constrain more than one extra coefficient). Conditional, scope (a).

## Two-leg reading with rank-naturality as the premise (scope a, Conditional)

Premises, each from another thread and none derived here: (P1, PR 12534 audit `2026-12-06-pivotal-gibbs-weight-and-exponent-two.md`) the weight on V = C² is the normalised pivotal weight p₊ = q/[2] = (1+o)/2, with KMS ratio p₊/p₋ = q² per vertex. This is the Haar weight of SU_q(2) up to the K versus K² convention (Carey–Rennie–Tong, Kaad–Senior, read in the uploads); the pivotal reading itself is the Reshetikhin–Turaev quantum trace (math/0101048 Def. 6.1). (P2, PR 12546 T1, scope a) a charged-current vertex is an element of End(V) = V⊗V*, so it has two legs, and the exact result is (1+o)⁻²; the neutral current gives 1/(1−o²) and spin 1 gives a different base. (P3, PR 12550, scope a) rank is constant across channels: self-duality plus Hecke and braid relations force |d| = q+1/q, rank 2 is equivalent to convention D, and axiom 5 alone does not fix the fibre dimension.

What the chain gives. Rank-naturality fixes the base (1+o), through the doublet. The leg count fixes the exponent: 2 = legs of End(V). Together they reproduce the principal column as the leg-count reading, the product state on V⊗V*, with no new parameter. The 12546 survey adds that the leg count is not a free integer here: neutral and spin-1 give other forms, so the exponent follows the premise "the weak vertex acts on a flat doublet" and nothing else.

What it does not give. (1) The replace-the-Gibbs-weight-by-uniform step (the factor is uniform over Gibbs, not Gibbs itself) is still an assumption, so the class stays Conditional. (2) The multiplier misses the needed factor by −0.54 %, so the leg-count reading cannot be the whole of the cell; the composed reading brackets it at +0.54 % and the Hilbert form H_q at −0.17 %. No premise in P1 to P3 selects among these, and the 12546 T4 result (pivotal does not flip with braid sign) means N33 stays a labelling ruling. (3) Rank-naturality is scope (a) and itself conditional on a flat classical limit for n = 2.

Result: the exponent 2 is now the leg count of V⊗V* under P1 to P3, a stronger reading than a bare vertex count, still not Derived. Nothing was wired or added to the null set.
