# M_tower F12n: the complete classification of traces and states, with multiplicities; is Koide (X = 1) forced?

2026-12-01. Owner, verbatim: *"dont need conditional neccssary if we know we have exhuasted all
classes of traces. is ther cohomolgical argument that these are it? missing one or two?"* and
*"explore to see if we can clasify fully the missing traces... formalize mass tower defn in this
language."* Formalised first (#10604). No choice is added; nothing here changes a scored value.

- Lean: `computations/probes/mtower/f12n_trace_classification.lean` (lean-direct exit 0, standard
  axioms only, no sorry).
- Exact probe: `f12n_trace_classification_probe.py` and its `.out.txt` (sympy, no float64).
- Coordination: F12 (F12m) skips its classification part. F3e's `KoideFibreDimension.lean` (#10631)
  is cited, not repeated.

Conventions: T² = 1 + hT, h = q − q⁻¹; the Markov condition is tr(xT_n) = z·tr(x); convention D
is z_D = q³/(q² + 1) (F12h).

## Named premises

These are cited, not proved here.

- **(IM) Iwahori–Matsumoto multiplication on H₃.** The eight trace equations are read off from it
  and re-derived in sympy. Checking against the generators suffices; this step is proved
  (`trace_of_generators`).
- **(CF) The Jones–Wenzl content formula for the Ocneanu weights.** It is checked exactly against
  the H₃ linear algebra for all three λ ⊢ 3 (probe). It is used only for n ≥ 4.
- **(EO) The fibre-functor classification.** Etingof–Ostrik, arXiv math/0302130, Thm "main" and
  §Examples (source fetched from export.arxiv.org and read). For q not a root of unity, the fibre
  functors on C_q correspond to pairs (V, E) with Tr(E(Eᵗ)⁻¹) = −q − q⁻¹, which is Bichon's result
  (arXiv math/0111114). A pair is determined by the conjugacy class of S_E = E(Eᵗ)⁻¹ (Bourbaki 5.6,
  as cited by EO). The moduli of pairs with dim V = a has dimension ⌊a/2⌋.
- **(U) Pivotal structures.** They form a torsor over Aut_⊗(Id) ≅ Hom(U_C, k^×) (EGNO). The
  universal grading group U_C = ℤ/2 itself is proved here.
- **(BDV) Unitary fibre functors.** Bichon–De Rijdt–Vaes, arXiv math/0502018 (source read:
  Thm "fiberao", Cor. "moneqao", Cor. "largemult"). The unitary fibre functors on SU_q(2) are, up
  to isomorphism, the A_o(F₁) with F₁ ∈ GL(n, ℂ), F₁F̄₁ = c₁·1, and c/Tr(F*F) = c₁/Tr(F₁*F₁).
  For q > 0, c < 0 and, normalised (|c| = 1), Tr(F₁*F₁) = q + q⁻¹. A continuous family first
  appears once q + q⁻¹ ≥ 4.
- **(SS) Semisimplicity at generic q.** By Tits deformation, H_n(q) ≅ ⊕_λ M_{d_λ}. This gives
  dim HH₀(H_n) = p(n) for every n. Lean covers n = 2 and n = 3.

## The complete list: structure → state

| # | structure (type) | its states (exhaustive for the type) | multiplicity | used in the paper? | Lean |
|---|---|---|---|---|---|
| 1 | **all traces on H_n** = (HH₀ H_n)* | span{χ_λ : λ ⊢ n} | vector space of dim p(n) (2, 3, 5, …) | — (the ambient space) | `trace_H3_classification`, `trace_H3_char_decomp`, `chars_independent`, `rep21_*`; H₂ commutative |
| 2 | **Ocneanu Markov traces** (tower-coherent, Markov) | tr_z, one for each z | 1-parameter line; unique per z | z_D (mass, binding), z = 0 (slot) | `markov_H3_unique`, `markov_H3_exists`, `markov_weights` |
| 2a | the TL / SU(N) quotient points z_N = q^N/[N] (A = a² = q^{2N}) | W_λ = 0 for λ with > N rows | discrete; z_1 = q (trivial), **z_2 = z_D** | z_D only | `W111_zero_iff` (z ∈ {q, z_D}) |
| 2b | σ-images h − z_N (row ↔ column, T ↦ −T⁻¹) | transposed weights | discrete; h − z_1 = −q⁻¹ (sign), **h − z_D = −1/(q(q²+1))** | **no** | `sigma_transposes`, `sigma_zD` |
| 2c | the faithful positive segment z ∈ [0, h] (A ≤ 0, a imaginary) | all W_λ > 0 | continuum; endpoints **τ₀ (z = 0)** and **τ₀∘σ (z = h)** | z = 0 only | `markov_H3_pos_segment`, `markov_zero_is_tau0` |
| 2d | the mirror point z̄_D = z_D − h = 1/(q(q²+1)) = z_D(q⁻¹) = −σ(z_D) | a Markov trace, **not positive at q₀** (W_{1⁵} < 0 on H₅) | 1 | F12f mirror test | `zbarD_eq`, `zbarD_A`, `zbarD_column5_neg` |
| 3 | **pivotal structures** on Rep U_q(sl₂) | dimension functions ε^k·[k+1]_q, ε = ±1 | **exactly 2** (torsor over Hom(ℤ/2, k^×) = μ₂) | ε = +1 | `grading_char_classification`, `grading_char_exist`, `qi_neg` |
| 3a | the twisted pivotal structure ε = −1 (loop value −[2]) | **the same normalised trace on every V₁^{⊗n}** | invisible to normalised states | (the Kauffman sign) | `twisted_pivotal_same_normalised`, `twisted_dim_neg` |
| 4 | **ring states on K₀ = ℤ[V₁]** | [k+1]_δ, one for each δ (forced by δ; F12k) | affine line in δ; **positive iff δ ≥ 2** (proved for δ ≥ 2; the converse is cited, Chebyshev zeros) | δ = [2]_q | F12k `multiplicative_state_forced`; `qi_pos_mono`, `two_le_qtwo` |
| 5 | **fibre functors** (EO / Bichon) | the dimension state δ = n = dim F(V₁), giving [k+1]_n | n ≥ 2 (n = 1 forces q² + q + 1 = 0); **n = 2: unique**; n = 3: unique (cosquare spectrum {μ, μ⁻¹, 1}); n ≥ 4: ⌊n/2⌋ − 1 continuous moduli, one state | n = 2 (τ, prop:spin-labels) | `Estd_fibre`, `fibre_dim_one`, `cosquare_det`, `dim2_cosquare_charpoly`, `E3_fibre`; F3e `KoideFibreDimension` |
| 5a | **unitary (dagger, positive-definite) fibre functors** (BDV) | δ = n with n even and n ≤ [2]_q | **exactly one (n = 2) whenever [2]_q < 4, so at q₀** | — (hypothesis of `lem:su2-emergence-dagger-unitarity`) | `n_le_sum_of_prod_one`, `even_of_neg_pow_pos`, `unitary_rank_two`, `q0_qtwo_lt_four` |
| 5b | **braided fibre functors** (into symmetric Vect) | — | **none at q⁴ ≠ 1** | — | `braided_fibre_forces` |
| 6 | **symmetrising forms** on H_n | τ₀(c·), c ∈ Z(H_n)^× = traces with all W_λ ≠ 0 | torsor over (k^×)^{p(n)} | τ₀ | `H2_gram_det`, `H2_symmetrising_iff` |
| 6b | derivative trace d/dz tr_z at z_D (lead, from an owner-reviewed paste) | an ordinary trace: W₁₁₁ has a simple zero at z_D, so its ℓ(λ) = 3 weight is nonzero | 1 (a choice) | **no** | `W111_simple_zero` |
| 7 | traces on TL_n = H_n/(ℓ(λ) ≥ 3) | (HH₀ TL_n)*, the two-row characters | dim ⌊n/2⌋ + 1 | z_D factors through it | `TL_HH0_dim` |
| 8 | σ-twisted traces on O_q(SU(2)) (twisted HH₀, σ = modular automorphism) | the Haar state; by Peter–Weyl and Woronowicz orthogonality it is tr(K·)/[k+1] on each End(V_k), i.e. **the normalised X = K pivotal trace** | the twisted HH₀ that carries the Haar state is cited (Hadfield–Krähmer), not re-checked | = the mass state | cited only |
| 6a | normalised by the Markov property | **τ₀ is the unique Markov trace vanishing on T₁** | 1 | τ₀ = Molien (F12i) | `tau0_unique_markov` |

On H₃ the Ocneanu weights are, in closed form:

- W₃ = (qz + 1)(q³z + qz + 1)/D;
- W₂₁ = q(q − z)(qz + 1)/(q⁴ + q² + 1);
- W₁₁₁ = q²(q − z)(q³ − (q² + 1)z)/D;

with D = (q² + 1)(q⁴ + q² + 1).

## Exhaustiveness: the cohomological and torsor arguments, one per type

1. **Traces.** A trace on A is exactly a functional on HH₀(A) = A/[A, A]. At generic q, H_n is
   separable, so HH_{≥1} = 0: there are no hidden deformations and no extra classes.
   HH₀ ≅ Z(H_n) ≅ k^{p(n)}. Every trace is therefore a unique combination of the p(n) characters.
   Lean proves this for n = 3 with no semisimplicity input: the eight IM equations leave exactly
   three free values. "Missing one or two" is impossible inside this class.
2. **Markov traces.** The Markov condition cuts each (HH₀ H_n)* down to the single line tr_z
   (Ocneanu; Lean at n = 3). Positivity at real q > 1, derived here from (CF):
   - Write A = a² = z/(z − h). A weight is Π_□(Aq^c − q^{−c})/(q^h − q^{−h}) / δⁿ.
   - All weights are ≥ 0 iff A ≤ 0 (that is, z ∈ [0, h]) or A = q^{±2N}.
   - Any other A puts exactly one negative factor in the column (or row) of length N + 1.
   - So the positive Markov traces are exactly [0, h] ∪ {z_N} ∪ {h − z_N}, and the faithful
     positive ones are exactly [0, h].
   This agrees with Wenzl's analysis of Markov-trace positivity (Invent. Math. 92, 1988; cited,
   not re-read here).
3. **Pivotal structures.** These are a torsor over Aut_⊗(Id) = Hom(U_C, k^×) = H¹(U_C, k^×). The
   Clebsch–Gordan relation V₁ ⊗ V_{k+1} = V_{k+2} ⊕ V_k forces ε_k = ε₁^k and ε₁² = 1 (Lean), so
   U_C = ℤ/2 and there are exactly two. The same torsor governs ribbon twists.
4. **Fibre functors.** These are the rank-one module categories. EO's theorem classifies them
   completely by (V, E), so the list of dimension states is exactly {[k+1]_n : n ≥ 2}. Fibre
   functors of equal dimension differ by a 2-cocycle twist (bi-Galois objects; Bichon), and the
   dimension state is invariant under twist.
5. **Symmetrising forms.** H_n is a symmetric algebra, and its symmetrising forms are a torsor over
   Z(H_n)^× (an H⁰ datum). Inside the Markov line, the degenerate points are exactly z_N and
   h − z_N.

## Missing traces: states that exist but are not used in the paper

1. **τ₀∘σ** (z = h): the other end of the faithful positive segment. It is the "column" Frobenius
   form, the transpose of Molien.
2. **The open segment (0, h)**: a continuum of positive faithful Markov traces that interpolate
   between the two Frobenius forms.
3. **The σ-images h − z_N**, in particular σ(z_D) = −1/(q(q²+1)): the transposed (antisymmetric,
   column) TL trace.
4. **The higher SU(N) points z_N, N ≥ 3.** z_1 = q is the trivial quotient.
5. **The twisted pivotal structure** (ε = −1). It gives no new normalised trace (Lean); it only
   flips the loop sign.
6. **Fibre functors of dimension n ≥ 3**, with states [k+1]_n. F3e gives their Koide value,
   n²/(3(n² − 2)).
7. **Non-Markov symmetrising forms** τ₀(c·), and generic non-coherent traces.
8. **Coherent but non-Markov traces** on H_∞, compatible under restriction but not Markov. The
   fibre-functor (X = 1) trace is one of these. The extreme positive ones form a q-analogue of the
   Thoma simplex. That classification is **not** done here, and it is the one place where
   "exhausted" is not yet proved. Within the Markov class, and within each categorical structure
   type above, the list is complete.

## Verdict on Koide (X = 1)

- **No category-side axiom forces X = 1. Tower coherence in the Markov sense excludes it.** The
  X = 1 point on H₃ has weights (W₃, W₂₁, W₁₁₁) = (1/2, 1/4, 0) (`koideTrace_weights`). If it is a
  Markov trace for any z, then q² = 1 (`koide_not_markov`). The pivotal point z_D has
  W₃ = [4]/[2]³, which exceeds 1/2 by (q² − 1)²/(2(q² + 1)²) (`pivotal_vs_koide`). Neither
  pivotal structure, no Markov trace, no symmetrising form and no ring state with δ ≠ ±2 gives
  2/3 at q ≠ ±1.
- **Across the complete list, exactly one structure type yields X = 1 at generic q: a fibre
  functor of dimension 2.** The "derivative trace" adds nothing here: it lies in the same
  p(n)-dimensional space and is not Markov. This is the class of the paper's τ, and it is unique up to
  isomorphism: the cosquare has det 1 and trace −[2], so its spectrum is {−q, −q⁻¹}, which is
  distinct for q² ≠ 1 (Lean `dim2_cosquare_charpoly` + EO/Bourbaki). Its ordinary trace is the
  unique tracial state on End_Vect(τ(V₁)^{⊗3}) = M₈ (OpenStrandTraceUniqueness).
- **So X = 1 is uniquely forced by an existing axiom, given two premises, and only then.** The
  axiom is the paper's fibre functor τ.
  - **(i)** dim τ(V₁) = 2. This is `prop:spin-labels`, but `lem:su2-emergence-dagger-unitarity`
    states it as a hypothesis. Dimension 2 is also the only fibre dimension giving 2/3 (F3e).
    **New (§9): (i) is not independent.** The same lemma also assumes that the dagger on τ(V) is
    a positive-definite Hermitian form preserved by the tensor structure, i.e. that τ is a
    *unitary* fibre functor. By BDV, every unitary fibre functor has even rank n ≤ [2]_q. At q₀,
    [2]_{q₀} = 2.0109 < 4, so n = 2 (Lean `unitary_rank_two`, `q0_qtwo_lt_four`). So (i) is
    DERIVED from the lemma's unitarity hypothesis plus BDV. The plain axioms do not force rank 2
    (F12m, #10643: Axiom 5 holds for every δ), and a braided fibre functor does not exist at
    q⁴ ≠ 1 (`braided_fibre_forces`). The route that works is unitarity, not braiding. This
    REDUCES the named premises by one and adds none.
  - **(ii)** The generation weight is evaluated on the fibre (post-τ) side, as a state on
    End_Vect rather than on End_C. This is F3e's layering question to the owner.
- **The classification removes the "missing one or two" worry.** There is no unknown trace class
  that could give X = 1 by another route. What remains open is not "which trace?" but the single
  layering premise (ii). If the owner rules that the paper's observable layer (post-τ) covers the
  generation norm, the τ row can leave Conditional. Its cited hypothesis is then unitarity of τ
  (the dagger hypothesis of `lem:su2-emergence-dagger-unitarity`), with dim τ(V) = 2 derived.
  This is a card, not a change.

## Which state Koide uses: the block-weight rule (§11)

- On TL₃ ≅ M₁ ⊕ M₂ a trace takes the value W_λ·d_λ on the central idempotent of block λ. The
  Koide sector weights are therefore w_s = W₃ and w_m = 2W₂₁.
- Q = (w_s + w_m)/(3w_s). So **Q = 2/3 iff the two block weights are equal**
  (`koideQ_two_thirds_iff`).
- Four weightings compared:

| weighting | block weights (w_s, w_m) | Q | Lean |
|---|---|---|---|
| untwisted X = 1 (rank-2 fibre functor) = Markov at q = 1 | (1/2, 1/2) | **2/3** | `koideQ_untwisted` |
| "plain matrix rank" d_λ | (1, 2) | 1 | `koideQ_rank_weights` |
| dimension squared d_λ² (Plancherel, τ₀ at q = 1) | (1/6, 4/6) | 5/3 | `koideQ_plancherel` |
| pivotal Markov z_D | ((q⁴+1)/(q²+1)², 2q²/(q²+1)²) | (q²+1)²/(3(q⁴+1)) | `koideQ_pivotal`, `markov_zD_weights` |

- The claim that "unweighted matrix rank gives 2/3" is wrong: rank weighting gives Q = 1.
- The correct rule: each block is weighted by (dimension of its U(sl₂) multiplicity space) × d_λ,
  that is 4·1 and 2·2.

## Haar state (§12)

- The Woronowicz Haar state restricts to tr(F_k·)/Tr F_k on each End(V_k). Here F = K^{±1}
  (K^{±2} in the half-weight convention), and Tr F_k = [k+1]_q is the pivotal quantum dimension.
- On the commutant End_C(V₁^{⊗n}), the orientation K vs K⁻¹ drops out, because quantum integers
  are invariant under q ↦ q⁻¹ (`qint_inv_invariant`).
- So the Haar state *is* the X = K mass state there. It gives no new n–p split, so no new
  evaluation is needed.
- The two orientations differ only off the commutant.
- This is a classification fact. Nothing is adopted. The orthogonality relations are cited
  (Woronowicz 1987), not re-proved.

## The mass tower in this language (§8 of the Lean)

`def:mass-tower-colour-fidelity` is three choices of state, one from each classified family:

| ingredient | family | the paper's point | forcing axiom | Lean |
|---|---|---|---|---|
| colour weights w_k = τ(P_k) = [k+1]_q/[2]_q^k | ring states on K₀ (row 4) | δ = [2]_q | pivotal (row 3) + positive dimensions ⇒ ε = +1 | `paper_tower_forced`, `paper_colourWeight` |
| fidelity states ω̂_k = J_k/[k+1]^n | coloured Markov states of the same pivotal structure (row 2 at z_D, cabled) | z_D | the same pivotal structure | (row 2a; F12c, F12h) |
| slot function f (Molien colour measure) | symmetrising forms (row 6), normalised by Markov | z = 0, τ₀ | Markov + vanishing on T₁ (Frobenius) | `tau0_unique_markov`; F12i |

`paper_tower_forced` proves the forcing. Take (δ, ε, z_slot) with δ = ε[2]_q pivotal, ε = ±1,
δ > 0, and the slot being the Markov trace that vanishes on T₁. Then (δ, ε, z_slot) is the
paper's tower. The remaining choices (the orientation, the vacuum sign, the colour-sum rule) are
not state choices and are unchanged.

## Not done

- The general-n Lean version: n = 4 waits on F8's H₄ model.
- The Thoma-type classification of coherent non-Markov traces (missing traces, item 8).
- A Lean proof of (CF) for n ≥ 4. The n = 5 sign at q₀ uses (CF) as a named premise; the
  rational evaluation itself is in Lean.
