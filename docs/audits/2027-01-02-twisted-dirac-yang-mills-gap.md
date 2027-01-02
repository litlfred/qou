# The Yang–Mills term for the twisted Dirac operator: three leads (qou-vwl3, part 5)

Owner, 2027-01-02, relayed by swarm manager #2: *"keep working the D^4 and twisted dirac gap."* The task is to derive a Yang–Mills term from the existing action: no free numbers, without losing the energy formula of `categorical-hamiltonian`, general QOU first. The page corrections (Option 2) stay on PR #22791.

## 1. Rule (committed before any number)

- **What counts.** A lead succeeds only if a term quadratic in the curvature, with a coefficient fixed by objects the book already has, follows from the book's existing action, or from a construction the book already contains, such as its heat kernel or its state coupling. No new definition, no new free number, and the energy formula kept.
- **What counts as refuted.** A lead is refuted at scope (a) if it needs a new term or a new object. Everything algebraic is proved in Lean over a ring, or cited with a page.
- **Forbidden.** No comparison with a measured coupling. No ratio fixed by its effect on α.

## 2. Lead A: composing steps

- **No step in 𝒟 is defined on the pages cited. CORRECTED after the independent read.** The first version said that "the book's step in 𝒟 is exponential", citing `q-heat-kernel-spectral-decomposition`. That page is not about 𝒟: its Δ is the content-Casimir element of the Hecke algebra H_n(q), not 𝒟². The book's ordered wave step `wave-step`, S(f, g) = (1 + fσ₀)(1 + gσ₁), uses each crossing at most once; it contains fg·σ₀σ₁, so it is not linear in the crossings. It is also a step in H₃(q), not in 𝒟. The truncated step U = 1 − t𝒟², which would give C(n,2)t²𝒟⁴ in Uⁿ and −nt²/2·𝒟⁴ in log Uⁿ, is not a definition of the book either. **So lead A has no step in 𝒟 to compose, and it is refuted at scope (a).**
- **What survives in another form.** For an operator 𝒟, the trace of its heat kernel, tr e^{−t𝒟²} = tr 1 − t·tr 𝒟² + (t²/2)·tr 𝒟⁴ − …, does contain 𝒟⁴, with its coefficient fixed by t relative to 𝒟². But tr e^{−t𝒟²} is a spectral action, not the book's canonical action. Using it would be a change of action, with one number t, and it would not keep `categorical-hamiltonian` as it is. Recorded, not proposed.

## 3. Lead B: an auxiliary field

- **The identity.** For any additive τ and a central unit a, τ(s𝒟² + 𝒟²s − as²) = τ(a⁻¹𝒟⁴) − τ(a(s − a⁻¹𝒟²)²). This is `aux_field_identity`, which needs no cyclicity. At the stationary s it gives a⁻¹τ(𝒟⁴), and for a given s the clock polynomial stays quadratic.
- **Refuted at scope (a): it needs new terms.** The canonical action has tr 𝒟² with coefficient 1 and the gravity summand q·tr(R_∫) linear in R_∫. It has no term tr(s𝒟²) with an endomorphism s, and no −a·tr(s²). With s = R_∫ one would need tr(R_∫𝒟²) and −a·tr(R_∫²), neither of which is on a page. With s the Higgs datum of N73 one would need the same two terms. So the lead requires a new term and a new number a.

## 4. Lead C: the curvature in the fourth power of the book's Hodge–Dirac operator

**Scope (added after the independent read).** Everything in this section is about the Hodge–Dirac operator of a cell complex. The action uses another operator, 𝒟_∇ = q⁻¹∇ + ħ_q ι_ξ∇ in End(A), for which tr 𝒟² contains q⁻² t(X²), which is linear in the curvature when X² is read as the curvature, and no grading makes it vanish. **No page identifies the two operators.** This is the same mismatch as §0, point 5 of PR #22791.

The book already has the operator: `curved-hodge-dirac-square`, the odd Dirac operator of the Hodge pair on (X₀ ⊕ X₂) ⊕ X₁, with no condition on d₁d₀. Its square has the even part L = Δ₀ ⊕ Δ₂ + F + F′, with the curvature F = d₁d₀ : X₀ → X₂ and the cocurvature F′ = δ₀δ₁ : X₂ → X₀. The page itself calls the curvature block "the cellular form of Clifford multiplication by the curvature 2-form".

- **Order two: no curvature in the trace.** F and F′ are off-diagonal blocks, so τ(F) = τ(F′) = 0 under any cyclic trace (`trace_offdiag_zero`). tr 𝒟² is the trace of the Hodge Laplacians alone.
- **Order four, even part.** τ(L²) = τ(Δ₀²) + τ(Δ₂²) + 2τ(F′F) (`trace_even_sq`, Lean, in any ring with two orthogonal idempotents).
- **Order four, odd part: CORRECTED.** The first version said "the odd Laplacian d₀δ₀ + δ₁d₁ contains no F" and drew the conclusion that no other term contributes. The operator indeed contains no F, but **the trace of its square does**: τ((d₀δ₀ + δ₁d₁)²) contains 2τ(δ₁d₁d₀δ₀) = 2τ(FF′) by cyclicity. So the full fourth power carries **4τ(F′F)**, as swarm manager #2 found by exact computation for n = 3, 4, 5 and on a tetrahedron. The general law (`trace_dirac_fourth`, Lean, any ring, any cyclic trace, no d² = 0 assumed): if d raises a degree and d′ lowers it, then τ((d + d′)⁴) = 4τ(d²d′²) + 2τ((dd′)²). The first term carries the curvature of every degree. With a solid 3-cell it includes the edges-to-3-cell part of d², which explains why the ratio to the faces alone is then no longer 4. `trace_sum_fourth` is the underlying identity for any x, y.
- **The plaquette.**
  - `twisted-plaquette-curvature` shows that for phases u_i on the edges of a face, the face map of the twisted coboundary is (H − 1)φ(v₀), with H the holonomy round the face.
  - With the codifferential taken as the adjoint (δ = d̄ᵗ) and unit phases (ū u = 1), F′ = F̄ᵗ. Then τ(F′F) = Σ_faces (H − 1)‾(H − 1) = Σ_faces (2 − H − H̄) (`wilson_face`).
  - **So tr 𝒟⁴ contains 4·Σ_faces(2 − 2 Re H_face), the Wilson plaquette action of U(1) lattice gauge theory, with coefficient 4** (2 from the even part, 2 from the odd part). The first version said 2; that counted the even part only.
  - **Conditions.** This holds for abelian phases, for δ taken as the conjugate transpose of d (a choice of inner product: every cell has weight 1), and, for the rest 2τ((dd′)²) to be free of holonomies, on a complex with no edge from a vertex to itself, no two vertices joined by two edges, no face using an edge twice, and no two faces sharing two edges. The coefficient 4 is fixed only with the inner-product choice. The step from τ(F′F) to the sum over faces is prose, not Lean. The independent read confirmed the factor 4 numerically, with random phases, on the tetrahedron boundary and on a 3 × 3 torus, where tr 𝒟⁴ − 4Σ(2 − 2 Re H) is constant (192 and 720).
  - The page is stated over a commutative ring, i.e. for abelian phases. The non-abelian case needs matrix phases and is not covered.
- **Triangles.** The walk behind τ(F′F) is vertex → edge → face → edge → vertex, four steps of d and δ, whatever the number of edges of the face. So a triangulation has its first face term at order four, not six.
- **Consequence for the gap.** Lead C answers *where* a term quadratic in the curvature sits: exactly in tr 𝒟⁴, as the Wilson action, with nothing at order two. It does not put tr 𝒟⁴ into the action. The question of bean qou-nt09, "F∧⋆F at order two", therefore has the answer **no at order two, yes at order four** for this operator.
- **Not shown.** The remaining term 2τ((dd′)²) is independent of the holonomies only when no two vertices are joined by two edges and no two faces share two edges. That is a remark, not proved here. The exact computations of swarm manager #2 on one face and on a tetrahedron are consistent with it.

## 5. A fourth lead, from the state coupling (not in the coordinator's list)

**CORRECTED after the independent read: the expansion below does not give a second-order term, and its factor ½ should be 1. It is kept for the record; §8 is the computation.** Four problems:
- **(a) It is not second order near the flat connection.** (Checker's set-up: a 3 × 3 square grid on the torus, one fixed random direction of the edge phases, scaled by 0.3, 0.1, 0.03, 0.01.) On a torus, Δ₀ and Δ₂ lose their zero modes only through the holonomies, so their inverses grow as F′F shrinks. The checker reports that τ(Δ₀⁻¹F′Δ₂⁻¹F) stays near 1.85 while Σ(2 − 2 Re H) falls from 3.3 to 0.005. So it is of order zero, not two. I report these numbers from the checker; I did not reproduce them.
- **(b) The Laplacians depend on the holonomies too.** log det Δ₀ goes from 9.3 to 2.7 over the same range, so the Laplacians' own determinants are part of the response.
- **(c) With Euler characteristic ≠ 0, det 𝒟 = 0 for every connection.** On the tetrahedron boundary the even part has dimension 8 and the odd part 6, so "Laplacians invertible" cannot apply. A pseudo-determinant is needed, as §8 uses.
- **(d) The factor.** det 𝒟² = det(even)·det(odd), and the two agree when 𝒟 is invertible. So log|det 𝒟| carries factor 1 on the even part, not ½.


- **The mechanism.** Integrating the state out of ⟨ψ, 𝒟ψ⟩ gives det 𝒟, i.e. an effective term −log det 𝒟 = −½ log det 𝒟². For the even part, the Schur determinant formula gives det L = det Δ₂ · det(Δ₀ − F′Δ₂⁻¹F) exactly, when the Laplacians are invertible. So −½ log det L contains +½·τ(Δ₀⁻¹F′Δ₂⁻¹F) at second order in F.
  - This is a Wilson-type term, positive when Δ is positive and F′ = F̄ᵗ.
  - Its coefficients are fixed by the Laplacians, with no free number.
  - The classical action, and with it `categorical-hamiltonian`, is untouched.
- **What is missing.**
  - The book has no page that integrates the state out. `lichnerowicz-wkb-corollary` uses −½ log det Δ in a WKB setting under hypotheses; no page makes it the effective gauge action. The only one-loop effective action in the corpus is a quarantined continuum comparison (Euler–Heisenberg).
  - Whether this construction is admissible is an owner question.
  - The Schur step is standard algebra and is not re-proved here.

## 6. Verdict

- **Lead A.** Refuted at scope (a): no step in 𝒟 is defined on the pages cited. A heat-kernel trace would be a change of action.
- **Lead B.** Refuted at scope (a): it needs new terms.
- **Lead C.** Proved **for the Hodge–Dirac operator of a complex**: the curvature is absent from tr 𝒟² and appears in tr 𝒟⁴ as 4 × the Wilson plaquette action, for abelian phases, unit cell weights and the combinatorial conditions of §4. No page identifies this operator with 𝒟_∇. It locates the Yang–Mills term but does not derive tr 𝒟⁴ in the action.
- **Lead D.** **Open.** The §5 expansion does not give a second-order term. The exact computation of §8 gives one on the tetrahedron boundary, with the coefficient 1/16, and a non-local one on the cup-and-cap double. On complexes where zero modes lift, the torus for instance, the response is not analytic, and a mass or a removal of modes enters. **No coupling was evaluated.**


## 7. Lead D: rule (committed before any number)

Swarm manager #2: research on lead D needs no owner card, because no page and no definition changes.

**Language.** Owner ruling 2026-11-29: there are no virtual particles. So lead D is not "integrating out virtual pairs". It is **the response of the state**: for a fixed connection, take the trace over all states and read how it depends on the connection (backscatter).
- The stationary value over ψ of the bilinear state term is 0, so it carries no effect.
- The effect is the trace over all states: a determinant of the twisted operator for an exterior (fermionic) object, an inverse determinant for a symmetric one.

**What is computed.**
- W(a) = log det of the twisted operator on a finite closed complex, as an exact function of the holonomies, and its second-order coefficient K per face. If K is not local, the full kernel is reported, together with when it is local.
- The charge dependence through tr r².
- The zero modes: flat directions and constant states make the determinant vanish. How they are removed is stated, together with whether that removal is a free number.

**Test complexes.** The boundary of a tetrahedron, and two tetrahedra glued along their faces (cup and cap). Nothing else is chosen by its result.

**Forbidden.** No comparison with a measured coupling. The result is reported together with what it depends on: the complex, the zero-mode treatment, and the exterior or symmetric reading.

## 8. Lead D: first results (after the §7 rule)

Probe: [`computations/probes/twisted_dirac_state_response_probe.py`](../../computations/probes/twisted_dirac_state_response_probe.py) (mpmath, 60 digits, no float). Set-up:
- U(1) phases on the six edges. Twisted coboundaries as in `twisted-plaquette-curvature`; the script checks that d₁d₀ = (H − 1) at the base vertex on every face.
- 𝒟 = d + d†, and W = ½ log det′(𝒟²) = log|det′ 𝒟|, the exterior reading.
- The second-order kernel is computed by polarization at step t = 10⁻¹².

**Zero modes.** At the flat connection 𝒟 has two zero modes on both complexes. At small flux they stay zero to 36 digits in units of t²; they are not lifted. They are zero at every connection: on the tetrahedron boundary the count 8 against 6 forces two, and on the double the two 3-cells have opposite rows, so their sum is always in the kernel. So W is analytic. With a mass, the m² → 0 limit (m² = 10⁻², 10⁻⁴, 10⁻⁶) converges to the value with the zero modes dropped. **The zero-mode treatment needs no free number on these two complexes.** This is not general: on a torus (χ = 0) the independent read finds zero modes that lift through the holonomies (§5 a, b), and there W is not analytic and a mass or a removal of modes enters.

**Tetrahedron boundary (S²: 4 vertices, 6 edges, 4 faces).**
- The second-order kernel in the edge phases is −(1/16)·BᵀB to 25 digits, with B the face–edge incidence (flux θ_f = (Bα)_f); the residual is 4·10⁻²⁶. The **form** is forced: on the three-dimensional space of face fluxes, tetrahedral symmetry leaves only one quadratic form, so only the number 1/16 is numerical. It was confirmed independently with separate code, in random directions, by the checker.
- So W − W₀ = −(1/16)·Σ_f θ_f² + O(θ³). **It is local, one term per face, with the fixed coefficient 1/16.**
- The response of the state, S_resp = −log det′ 𝒟 = −W, is then **+(1/16)·Σ_f θ_f²**, which is positive and, at this order, (1/16)·Σ_f(2 − 2 Re H_f): a Wilson-type term **at second order only**. At finite flux the two differ: the checker finds Σ(2 − 2 Re H) = 5.11 against 16·S_resp = 6.27, and 7.12 against 9.67.
- Caveat: tetrahedral symmetry forces a local kernel on the fluxes of this complex, so locality here is not evidence for locality in general.

**Cup and cap (S³: two tetrahedra glued along their boundary, two 3-cells added).**
- The kernel is gauge-invariant, with three zero eigenvalues for the gauge directions. Its non-zero eigenvalues are −3/4, −9/16 and −1/4.
- It is **not** proportional to BᵀB (whose eigenvalues are 4, 4, 4) and not tetrahedrally symmetric. For a single-edge flux it gives −5/32 per Σθ_f², and for two opposite edges −7/64.
- Reason: with curvature, transport is path-dependent, so the choice of base vertex and of transport paths for the 3-cells (here: vertex 0, along one edge) enters 𝒟. **On the double the response is non-local and depends on that choice.** Which choice, if any, the book fixes is open.

**What the result depends on.**
- **The complex.** 1/16 on the tetrahedron boundary; non-local on the double.
- **The transport paths to base points,** once 3-cells are present.
- **The exterior or symmetric reading.** The determinant gives the sign above; an inverse determinant reverses it.
- **Charges.** For a module E = ⊕_s E_s of charges r_s, abelian phases u ↦ u^{r_s} and log det factorises, so the coefficient becomes (1/16)·Σ_s r_s² on the tetrahedron boundary. So the charges enter as tr r², with the factor 2 of reading A against reading B (§9 of PR #22791). This is stated from the factorisation, not computed.

**Not done.** No comparison with a measured coupling. Non-abelian holonomies were not computed. Larger complexes were not computed: those would decide locality away from the forced symmetry of the tetrahedron.


## 9. The Koszul bicomplex with two photons (owner: "koszul bicomplkex two phtoons with tiwsted dirac operator says what?")

**Rule (committed with this section, before any value).** The claims below are the coordinator's first answer, checked here. No value is computed or compared.

1. **Two photons is the order of the coupling.** The response to one photon is tr r, which is 0 on the matter object; to two photons it is tr r², the second variation in the twist. This is correct by definition: the coupling is the second variation (§8).
2. **On the exterior leg the twist acts by wedge and contraction,** with a∧b + b∧a = 0 and a∧ι_b + ι_b a∧ = ⟨a, b⟩. So two photons enter the square only through the scalar ⟨a, b⟩, a contact term, and there is no a∧a self-coupling. For an abelian phase the curvature is da only. This is consistent with lead C, where the abelian curvature enters through F = d² alone. For W and colour, a∧a survives.
3. **The full bicomplex S^p ⊗ Λ^q gives no response.** It is exact in positive total degree (for the q-deformed complex this needs the q-integers up to n to be invertible), so for every n > 0 the alternating sum Σ_q (−1)^q ch(S^{n−q} ⊗ Λ^q) vanishes as a character, and so does every derivative of it, including tr r². The symmetric leg cancels the exterior leg. Correct.
4. **Hence the response comes from one leg only:** the even exterior object of S2, without its symmetric partners. tr r² is then fixed by the charges. What remains free is the complex and the scale, as in §8.

**The coordinator's question: is the exterior determinant minus the log of the symmetric one?**
- As generating functions in a degree variable t, yes: exactness gives λ₋ₜ(V)·σₜ(V) = 1. For the q-doublet this is (1 − [2]t + t²)·Σ_N [N+1]tᴺ = 1, whose coefficient form is the recursion [n+1] − [2][n] + [n−1] = 0 (`koszul_doublet_recursion`, Lean, over any commutative ring; it is stated for qⁿ − q⁻ⁿ = (q − q⁻¹)[n], so the form with [n] needs q − q⁻¹ to be cancellable). So log λ₋ₜ = −log σₜ.
- **Convergence.** The symmetric series Σ_N [N+1]tᴺ = 1/((1 − qt)(1 − q⁻¹t)) converges for |t| < q⁻¹ when q > 1. So q does not regulate the series by itself: a degree weight t with t < q⁻¹ is needed, and choosing t is a further datum. If the book fixes a degree weight (for instance a Planck factor), the response would become a definite function of q. I found no page that does. The book's weighting "𝒟² = r^{N−1}[N]" was not located, so it is not used here.

**Is there a degree weight t in the book with |t| < 1/q? No; searched 2027-01-02.**
- The book's Hilbert series use t as a formal variable, with no value: the scalar series (1 − t²)⁻¹ of `thm:generic-qou-completeness`, and Bring's complete intersection (1 − t)(1 − t²)(1 − t³)/(1 − t)⁵ in `hecke-normal-form-completion`.
- The weights f, g of the ordered wave step are free; the page says "This definition is a choice".
- The heat time of `q-heat-kernel-spectral-decomposition` is a free parameter, and that page is not about 𝒟 (§2).
- The weighting "𝒟² = r^{N−1}[N]" was not found on a page, and the coordinator withdrew it.
- **So the Koszul reading of lead D needs one further datum, a degree weight t with |t| < 1/q.** This is stated as the outcome of a search, not as a proof that no such weight exists.

## 10. Lead D: locality and refinement without the tetrahedral symmetry (coordinator's step 1)

**Method.** Probe mode `--survey` (mpmath, 40 digits; step t = 10⁻¹²). Complexes are 2-dimensional simplicial spheres, twisted as before, with the response W = log|det′ 𝒟|. For four deterministic, non-symmetric directions v of the edge phases it computes K = (W(tv) − W(0))/(t²·Σ_f θ_f²). **A local kernel (∝ BᵀB) gives the same K in every direction.**

| Complex | V, E, F | Zero modes (flat, and at flux) | K over four directions | Local? |
|---|---|---|---|---|
| tetrahedron boundary | 4, 6, 4 | 2, 2 | −0.0625 in all four (spread 2·10⁻¹⁶) | yes, forced by symmetry |
| triangular bipyramid | 5, 9, 6 | 2, 2 | −0.0551 … −0.0667 | **no** |
| octahedron | 6, 12, 8 | 2, 2 | −0.0498 … −0.0768 | **no** |
| tetrahedron with each face subdivided into 4 | 10, 24, 16 | 2, 2 | −0.0861 … −0.0916 | **no** |

**Findings.**
- **Away from the tetrahedron the response of the state is not local.** It is not a multiple of Σ_f θ_f², so it is not a Wilson-type term with one coefficient per face. This holds even on the octahedron, whose symmetry does not force a single quadratic form on its larger flux space.
- **The size changes under refinement.** The coefficient is 1/16 on the tetrahedron boundary, and about 0.086–0.092, depending on the direction, after one subdivision of its faces. By the coordinator's criterion, a coefficient that changes with the subdivision is not a constant of the model. **This rests on one refinement step**; a sequence of subdivisions was not computed.
- **Zero modes.** Two on every complex here, because χ = 2, and none is lifted by the flux, so W stays analytic on these spheres. The torus is the known case where modes lift (§5).
- **What lead D gives, then.** A response of the state to the connection exists and is fixed by the complex, with no free number on these spheres. But it is non-local and depends on the complex, so it does not yield a single coupling constant without a further rule that fixes the complex.

**Still open (coordinator's steps 2 and 3):** whether the book fixes the transport paths for 3-cells, and non-abelian holonomies. No comparison with a measured number.

## 11. The degree weight of the exterior leg: not free (owner: "whchi weight missing koszul?")

**Correction of §9.** "Needs a degree weight t with |t| < 1/q" is a condition only for the series of the *symmetric* leg. The *exterior* leg is a finite product, so it needs no regulator. On it, t is fixed by the kind of trace: t = +1 for the plain quantum trace over all exterior states, t = −1 for the signed (Koszul) trace. It is not a free datum. This is the coordinator's observation, checked here.

**General QOU.** Take letters (strands) with quantum weights x_i and charges Q_i, and F_t(θ) = Π_i(1 + t·x_i·e^{iθQ_i}).
- The response of the full exterior object is −∂²_θ log F_t at θ = 0, which is Σ_i Q_i²·t·x_i/(1 + t·x_i)².
- At t = +1 it is finite for positive weights.
- At t = −1 it has a pole at every letter with x_i = 1.
- The even part, E = (F₊₁ + F₋₁)/2 (the even exterior object), has response −(log E)″(0), which is finite: the pole of F₋₁ cancels.

**Standard Model substitution, last.**
- Letters: the colour triplet with weights (q², 1, q⁻²) and charge −1/3 each, and the weak doublet with weights (q, q⁻¹) and charges (1, 0). These weights assume colour and isospin deformed with the same q.
- Exact (sympy; `computations/probes/exterior_leg_charge_response_probe.py`):
  - full exterior trace: (q⁶ + 38q⁵ + 11q⁴ + 92q³ + 11q² + 38q + 1)/(36(q+1)²(q²+1)²), equal to 1/3 at q = 1 (matches the coordinator);
  - even part: q(17q⁸ − 12q⁷ + 56q⁶ + 58q⁴ + 24q³ + 32q² + 12q + 5)/(9(q+1)²(q²+1)⁴), equal to 1/3 at q = 1;
  - odd part: the even part with q ↦ q⁻¹.
- At q = 1, 1/3 is the **mean** of Q² over the 16 even states (16/3 over 16). The logarithm normalises the trace, so this response is intensive. It is not the sum tr Q².

**Which datum is really left.**
1. **Which trace.** Plain, signed, or the even part. This is a choice among three, not a number. The signed trace is singular on this content; the plain trace and the even part are finite.
2. **The overall size.** How often the loop runs (per face, per strand), equivalently on which complex. §10 shows this is not fixed: the response of the twisted operator is non-local and changes under refinement.

**So lead D does not need a degree weight. It needs a rule that fixes the multiplicity, or the complex.** No comparison with a measured number.

## 12. Lead D: refinement (coordinator's follow-up to §10)

**Method.** Probe mode `--refine`: 40 digits, step t = 10⁻¹⁰, and a zero-mode threshold of 10⁻¹⁵.
- A first run at 30 digits with threshold 10⁻³⁰ missed one of the two zero modes at level 1 (it sat near 10⁻²⁹) and produced values of order 10²². **Those numbers were a precision artefact and are discarded.**
- In the corrected run the two zero modes stay below 10⁻¹⁹ in units of t² at every level.

The complex is the tetrahedron boundary under repeated midpoint subdivision (each triangle into four). K = (W(tv) − W(0))/(t²·Σ_f θ_f²) is taken over four fixed directions.

| Level | V, E, F | K over four directions | Mean of K | Spread |
|---|---|---|---|---|
| 0 | 4, 6, 4 | −0.0625 in all four | −0.0625 | 3·10⁻²⁰ |
| 1 | 10, 24, 16 | −0.0822 … −0.0863 | ≈ −0.0844 | 0.0041 |
| 2 | 34, 96, 64 | −0.0911 … −0.0954 | ≈ −0.0940 | 0.0043 |

The level-1 range differs slightly from §10's (−0.0861 … −0.0916) because the vertex labelling, and with it the four directions, differ between the two constructions.

**Reading.**
- **The mean moves by 0.022, then by 0.0096.** The steps shrink by a factor of about 0.44 per level. A growth like log(number of faces) would give equal steps, since the face count quadruples each time. So the data are **consistent with convergence and not with logarithmic growth**. With three levels this is not decided: a geometric extrapolation would give a limit near −0.10, but that is a guess from three points and is not reported as a value.
- **The spread does not shrink** (0.0041, 0.0043). The kernel stays non-local under refinement.

**Verdict for lead D.** The response of the state to the connection on a finite complex is fixed by the complex, with no free number on these spheres. It is not local, and its size depends on the subdivision at the levels computed. Whether it tends to a limit is suggested, not shown. So **it does not yet give a constant of the model**. It would if (i) the limit were shown to exist and (ii) a local part could be separated from the non-local kernel, or if a rule in the book fixed the complex.

**Kept separate.** The per-state response of the exterior object (§11, Σ Q_i² x_i/(1 + x_i)² and its even part) contains no complex and is unaffected by this section. No comparison with a measured number.

## 13. Lead D: smooth flux and the F Δ⁻¹ F form. Rule (committed before any number)

Coordinator's step 2. Fixed directions in the edge phases are not the same smooth field at each level, so this compares like with like.

**Set-up.**
- Place the subdivided tetrahedron on the unit sphere: each new vertex is the normalised midpoint of its edge.
- Fix a smooth flux density p on the sphere: **p₁ = z** (a dipole, l = 1) and **p₂ = xy** (l = 2).
- Give each face the flux θ_f = p(normalised centroid) × (flat area of the face), minus the mean, so that Σ_f θ_f = 0. This quadrature is a stated choice.
- Use the minimal-norm edge phases α = Bᵀ L_F⁺ θ, with L_F = BBᵀ the face Laplacian.

**What is compared.** The response ΔW = W(tα) − W(0) is compared with two candidates:
- (i) Σ_f θ_f², the local (Wilson-type) form;
- (ii) θᵀ L_F⁺ θ = |α|², the form F Δ⁻¹ F expected for a massless response in two dimensions.

For each pattern and each level 0, 1, 2 the ratios ΔW/(t²Σθ²) and ΔW/(t²·θᵀL_F⁺θ) are reported.

**Decision rule, fixed now.** If the second ratio is the same for both patterns at a given level, and steadier across levels than the first, then the non-locality is of the F Δ⁻¹ F form and that ratio is the clean number. If neither ratio is pattern-independent, neither form explains the response.

**Limits.** Level 3 (256 faces, an operator of dimension 770) is not computed: an mpmath eigendecomposition at that size takes hours, not minutes. No comparison with a measured value.

## 14. Lead D: smooth-flux result (after the §13 rule)

Probe mode `--smooth` (40 digits, t = 10⁻¹⁰). Face orientation is taken from the outward normal: a first run failed because the stored face triples are not consistently oriented, so the kernel of L_F is the orientation vector, not the all-ones vector; this was fixed before any number was read. The edge phases reproduce the fluxes, with |Bα − θ| ≤ 6·10⁻⁴².

| Level (V, E, F) | Pattern | ΔW/(t²Σθ²) (local) | ΔW/(t²·θᵀL_F⁺θ) (F Δ⁻¹ F) |
|---|---|---|---|
| 0 (4, 6, 4) | p₁ = z | −0.0625 | −0.25 |
| 0 | p₂ = xy | −0.0625 | −0.25 |
| 1 (10, 24, 16) | p₁ = z | −0.0250 | −0.0228 |
| 1 | p₂ = xy | −0.0964 | −0.1976 |
| 2 (34, 96, 64) | p₁ = z | −0.0654 | −0.0185 |
| 2 | p₂ = xy | −0.1561 | −0.1140 |

**By the decision rule of §13: neither form explains the response.**
- At levels 1 and 2 neither ratio is the same for the two patterns: they differ by factors of about 2 to 9.
- Neither ratio is steady across levels.
- Level 0 agrees for both patterns only because tetrahedral symmetry forces a single form there.

**Caveat on what this rules out.**
- The flux assignment uses a one-point quadrature (the centroid value times the flat area). At 16 and 64 faces the discrete patterns are coarse versions of z and xy, so this tests the forms on these complexes, not in the continuum limit.
- It is not excluded that F Δ⁻¹ F, or a local form, emerges at much finer levels. Those cannot be reached with the present arithmetic (§13, limits).

**Verdict for lead D, updated.** On the complexes that can be computed, the response of the state to a U(1) connection is fixed by the complex, with no free number. But it is neither local nor of the F Δ⁻¹ F form, it depends on the pattern, and its size moves with the subdivision (§12). **It does not give a constant of the model at present.** The per-state response of the exterior object (§11) is separate and unaffected. No comparison with a measured value.

**Check requested by the coordinator: were the face orientations applied? Yes.**
- The corrected run assigns θ_f = s_f·φ_f, with s_f the sign of the stored triple against the outward normal (the kernel vector of L_F) and φ_f the physical flux. This was done before any number was read.
- §12 is not affected: there the fluxes are computed as θ = Bv from the edge phases themselves, so no smooth pattern is assigned, and Σθ² does not depend on signs.

**Known-answer control, from the same numbers.** For a smooth pattern of spherical-harmonic degree l, the continuum Laplacian gives θᵀΔ⁻¹θ / Σθ² ∝ 1/(l(l+1)). So the ratio of that quotient between p₁ = z (l = 1) and p₂ = xy (l = 2) should tend to 6/2 = 3. From the table:
- level 1: (0.0250/0.0228)/(0.0964/0.1976) = 1.10/0.488 = 2.25;
- level 2: (0.0654/0.0185)/(0.1561/0.1140) = 3.54/1.37 = 2.58.

The ratio moves towards 3, as the discrete face Laplacian should for correctly oriented smooth patterns. A sign error would have turned them into alternating, high-frequency patterns, which do not behave this way. So the test passes its control, and **the §14 verdict is about the response, not about the test**.

## 15. Lead D: the 3-cell transport choice (coordinator's step on 3-cell paths)

**Set-up.** Probe mode `--paths` (40 digits). On cup and cap (two 3-cells glued along the tetrahedron boundary), each face value is carried to the base vertex of the 3-cell along a chosen path. The non-zero eigenvalues of the second-order kernel of W = log|det′ 𝒟| in the six edge phases:

| 3-cell transport | Non-zero eigenvalues |
|---|---|
| base vertex 0, direct edges | −3/4, −9/16, −1/4 |
| base vertex 1, direct edges | −3/4, −9/16, −1/4 |
| base vertex 2, direct edges | −0.9452, −0.4298, −1/4 |
| base vertex 3, direct edges | −1.1355, −0.6516, −0.3379 |
| base vertex 0, two-edge paths via vertex 1 | −3/4, −9/16, −1/4 |

**Finding: the response depends on the transport choice for the 3-cells.** With curvature, transport is path-dependent, and the choice changes the state's response, not only the bookkeeping. Some choices coincide (base vertices 0 and 1, and the two-edge path via 1): for this labelling those reach the faces' own base vertices by the same holonomies.

**Does the book fix it?** `twisted-plaquette-curvature` fixes a base vertex for each **face** (the face map carries edge values back to v₀). A search for pages on 3-cells together with transport, holonomy or twisting found none. So the book does not fix the choice for 3-cells. This is the outcome of a search, not a proof of absence.

**Path-independent options.** Each would be a new rule, not a derivation:
- (a) average over base vertices or paths;
- (b) keep only 2-cells curved, i.e. use complexes without 3-cells, such as the surfaces of §10–§14, where the face rule of the book applies;
- (c) a gauge-covariant 3-cell map with a fixed rule for the transport path.

**Consequence for lead D.** On complexes with 3-cells the response is not determined by the book's data, because a transport choice enters. On surfaces it is determined, but it is non-local and depends on the subdivision (§12–§14). No comparison with a measured value.

## 16. Pairs of photon zero modes on a closed surface. Rule and structural points (committed before any number)

Coordinator, relaying the owner's *"keep pushinf on FSC"*: the new lead is to take the **second-order response to flat twists by harmonic one-forms** on a closed surface of genus g, as a quadratic form on H¹. The questions:
1. Does it factor through the degree-2 Koszul map Sym² H⁰(K) → H⁰(2K), which at g = 4 is 10 → 9 with one relation (the quadric)?
2. What is its rank?
3. Does a q-grading turn 10 and 9 into [10] and [9]?

**Structural points, before computing.**
- **(a) Symmetric pairs.** Any second-order response is a symmetric bilinear form, so "a form on symmetric pairs" holds automatically and is no evidence.
- **(b) Real, not holomorphic.** On a triangulated surface the response is a **real** form on H¹(Σ; ℝ) ≅ ℝ^{2g}. The space of such forms has dimension g(2g + 1), which is 36 at g = 4. To ask whether it kills the quadric one needs a complex structure, to split off its part on Sym²(H^{1,0}) (dimension g(g + 1)/2, which is 10 at g = 4). A combinatorial surface with unit weights has no canonical complex structure. Bring's surface has one from its geometry, and a discrete version (discrete period matrix) would be a further construction.
- **(c) No q.** The U(1)-twisted Hodge–Dirac operator of a cell complex contains no q. So it cannot produce [10] and [9]. A q-grading would need the book's 𝒟_∇ = q⁻¹∇ + ħ_q ι_ξ∇, which is not the operator of lead C/D (§4). **For this operator, the answer to question 3 is no.**
- **(d) Flat twists lift zero modes.** A flat twist has zero curvature, so the face fluxes of §8–§14 vanish. The response instead comes from the zero modes, which lift with the holonomy as on the torus of §5. So the second-order response has two parts:
  - the quadratic form of the lifted eigenvalues, λ_i ≈ θᵀM_iθ;
  - the form of W with those modes removed.
  Both are reported. A log θ term from the lifted modes is reported as such, not expanded.

**Method test before genus 2–4.** On the 3 × 3 torus (g = 1) the harmonic 1-cochains are known exactly: constant winding along the two cycles. For g = 1, Sym² H⁰(K) and H⁰(2K) both have dimension 1 and there is no relation, so the torus tests the method only.

No comparison with a measured value.

## 17. Method test on the torus (g = 1)

Probe: `twisted_dirac_state_response_probe.py --torus-flat n m` (mpmath, dps 40, t = 1e-8). The n × m
torus is cut into triangles by the diagonals (i,j)→(i+1,j+1). Two harmonic 1-cochains are used as the
background: A (horizontal and diagonal edges = 1) and B (vertical and diagonal edges = 1). Both have
zero flux on every face and zero divergence at every vertex. The probe checks the fluxes exactly.
Their periods are n and m, not 1, so they are multiples of the integral classes.

The trivial connection has 4 zero modes on every size, b₀ + b₁ + b₂ = 1 + 2 + 1. All 4 lift under a
flat twist.

| torus | W″(A) | W″(B) | W″(A+B) | W″(A−B) | lifted eigenvalues / t², at A |
|---|---|---|---|---|---|
| 3×3 | −1.5 | −1.5 | −4.5 | −1.5 | 1/3, 1/3, 2, 2 |
| 3×4 | −1.78870 | −2.57007 | −6.87053 | −1.84701 | 1/3, 1/3, 2, 2 |
| 4×4 | −2.80556 | −2.80556 | −8.41667 | −2.80556 | 1/3, 1/3, 2, 2 |
| 3×5 | −1.89665 | −4.05225 | −9.98784 | −1.90995 | 1/3, 1/3, 2, 2 |

Here W″ = (W(t) − W(0))/t², with the 4 lifted modes removed from both.

What this shows:

(a) **The response is a quadratic form on H¹.** Every row satisfies W″(A+B) + W″(A−B) = 2(W″(A) + W″(B)).
So the 2×2 matrix is fixed by the table; on 3×4 it is [[−1.789, −1.256], [−1.256, −2.570]].

(b) **The form is definite, of full rank 2.** On the square tori (3×3, 4×4) it is proportional to
s² + su + u². That is the metric of the triangular lattice, which these tori carry. On 4×4 it is exactly
−(0.0876736…)·‖α‖², with ‖α‖² the ℓ² norm of the cochain. On the non-square tori it is not
proportional to the ℓ² norm: A and B respond differently.

(c) **The lifted eigenvalues follow a simple pattern, the same on every size.** For the constant
function, the lowest twisted eigenvalue is ‖α‖²/V = 2 to second order. The top-degree mode gives
1/3. Both come from the combinatorics of one face or one vertex.

(d) **This test cannot answer question 1.** At g = 1, Sym²H⁰(K) and H⁰(2K) both have dimension 1, so
there is no relation to vanish on. A real symmetric form on H¹(Σ;ℝ) splits, once a complex structure
is chosen, into a Hermitian part on H^{1,0} (dimension g²) and the real part of a Sym²(H^{1,0}) piece
(dimension g(g+1)). Only the second part can factor through H⁰(2K). The test at genus ≥ 3 must fix a
complex structure on the triangulated surface, for example from the combinatorial period matrix, and
split the form. That is the next step; it is not done here.

(e) Question 3 stays "no" for this operator (§16(c)). There is no q in the U(1)-twisted Hodge–Dirac
operator, so nothing can grade 10 and 9 into [10] and [9].

## 18. The pointwise quartic term meets the photon zero modes: checked against the book's operator

The swarm manager proposed an argument (2027-01-02) in two parts. First, S₅ symmetry settles second order:
Sym²H⁰(K) = 1 + 4 + 5, and the invariant vector is the quadric. Second, a pointwise quartic term
∫|A|⁴, with A = w + w̄ harmonic, equals 4∫|w²|²/ρ. That term polarises to H(w₁w₂, w₃w₄) =
∫ w₁w₂ \overline{w₃w₄}/ρ, which kills the quadric and has rank 3g − 3 = 9. The question put to me:
does the book's photon give that pointwise term?

**Checks of the two algebraic steps.**
- Second order. A real quadratic form on H¹ has a (2,0) part, which is a functional on Sym²H^{1,0}. If the
  form is S₅-invariant, that functional vanishes off the trivial summand. The trivial summand is the
  kernel of Sym²H⁰(K) → H⁰(2K). So the functional factors through H⁰(2K) only if it is zero. This is
  correct.
- Fourth order, pointwise. g(A,A) = 2|f|²/ρ has type (1,1) only, so ∫g(A,A)² has type (2,2) only, and
  the Hermitian form is the Petersson pairing pulled back along multiplication. Its kernel is the
  quadric: rank 9 on Bring's curve, and 3g − 3 on any non-hyperelliptic curve. This is correct too.

**The decisive point: the book's photon is the edge transport.** On twisted-plaquette-curvature it
enters D through the twisted coboundaries: holonomies on edges, and the face map (H − 1)φ(v₀). For that
operator the Lean law of §7 gives

  tr D⁴ = (terms with no holonomy) + 4Σ_f (2 − 2 Re H_f).

H_f is the face holonomy. For a flat twist H_f = 1 on every face, so tr D⁴ does not depend on the
harmonic background at all. This holds at every order, not only at fourth. Measured on the 3×3 torus at
the finite twists t·(A + 2B), t = 0, 0.3, 1.1: tr D² = 216 and tr D⁴ = 1188 exactly in all three cases.
So the pointwise term ∫|A|⁴ cancels for the book's operator, as gauge covariance requires: ∫|A|⁴
is not gauge invariant, and a flat connection carries no curvature.

**The exterior leg is not one-form valued.** The Koszul leg λ₋ₜ of §§9 and 11 carries a scalar charge
t = ±1 on the fermion charge space. No one-form enters it, so it cannot carry A algebraically either.

**What survives, and what does not.**
- The pointwise route to "9 out of 10" fails for the book's operator. The quartic trace does not see
  harmonic one-forms.
- The response W = ½ log det′ D² does see flat twists (§17), but it does so non-locally, through
  holonomies around cycles. Its fourth-order (2,2) part is an S₅-invariant Hermitian form on
  Sym²H^{1,0} = 1 + 4 + 5. Such forms have three free parameters, one for each irreducible part.
  Killing the quadric is one condition on them. Symmetry does not force it; only a computation on
  Bring's curve could show it. It has not been computed.
- The q-grading: none (§16(c)). The book supplies no grading of the canonical ring by q-integers on
  these pages.
