# Conjecture sketches: what is missing, what is provable now, what the literature gives

Date: 2026-12-19. Bean `qou-skf0`. Thread "Write proof sketches as full proofs".

## Scope

This note covers the 40 blocks with `sketch: true` in `folio/quantum-observable-universe` (35) and `folio/speculative-open-problems` (5). The three sketches in the Foth–Leitner paper are the proofs of Lemma 5.5, Proposition 5.6 and Theorem 5.7. They are covered by errata E5.2 and E5.3 (PR #15801), not here.

For each block the table gives three things:

- **Missing:** the step the sketch does not prove, in one line.
- **Provable now:** a special case that can be proved with what the corpus already has.
- **Literature:** whether a known result closes the step.

"None found" in the literature column means the corpus grep (library `INDEX.md`, `sections/`) found nothing. It does not mean that no such result exists.

## New results in this tranche

1. `QOU.MassTheory.ChiralityMarker.dirac_eigenvalue_eq_zero_iff`. Suppose the Dirac marker acts on the block of λ by `(q^c − q^{−c})²/(q − q⁻¹)²`, and `q` is not a root of unity. Then the kernel is exactly `c_λ = 0`. This holds over any field. The eigenvalue formula itself is still open.
2. `QOU.MassTheory.ChiralityMarker.content_zero_not_selfConjugate`. Take `λ = (6,3,2,2,2) ⊢ 15`. It has signed content 0, and its conjugate is `(5,5,2,1,1,1)`, so it is not self-conjugate. The remark after `prop:chirality-residue-mass-term` treats "content 0" and "self-conjugate" as the same locus; they differ at n = 15.
   - An exhaustive search found no such partition for n ≤ 14. The number of partitions with content 0, for n = 1…12, is 1, 0, 1, 1, 1, 1, 1, 2, 2, 2, 2, 3.
   - Search script: `/tmp`-free one-liner, reproduced at the end of this note.

Both results are lean-direct exit 0 (`-DautoImplicit=false -s 65536`). The axioms are propext, Classical.choice and Quot.sound.

## Per block

| block | Missing | Provable now | Literature |
|---|---|---|---|
| `prf:mi-sw-abelianisation` | Whether `F_A = B` with the simplicity constraint forces `A^± = 0` and a Cartan-valued `B` on the exceptional divisor (Step 2). | The abelian case of Step 2: commuting values make the multiplicative integral the exponential of the ordinary integral. This is a statement about ordered products of commuting matrices. | Abelianisation of Hitchin / spectral-network type covers the classical step. The surface-ordered (Yekutieli) case: none found. |
| `prf:gravity-spectral-prefactor-sketch` | The hypothesis `α = 8 m_e G` (conj:binding-scale-catalan). The rest is division by `8 m_e ≠ 0`. | Already complete given the hypothesis; `8G = Vol(Borromean)` is classical (two regular ideal octahedra). | The octahedral decomposition of the Borromean rings complement is standard (Thurston notes). |
| `prf:observability-q-independent-sketch` | Nothing for a fixed base category. The argument is a proof. It does not cover a category that varies with q (root-of-unity truncation). | The fixed-category statement as written. Candidate for promotion from sketch, owner call. | n/a |
| `prf:q-dilogarithm-unique-sketch` | The rank-one claim: the solution space of the level-2 shuffle recursion modulo lower primitives is one-dimensional. | The reduction "rank one ⇒ uniqueness of the evaluation map" is complete. | Uniqueness of solutions of the quantum pentagon is known in analytic settings (Faddeev–Kashaev, hep-th/9310070; Woronowicz). The shuffle-algebra setting: none found. |
| `prf:reeb-u1-chart-swap` | (H1) and (H2): each one-parameter family is the torus image `T_q`. | The reduction (transitivity of subgroup equality) is complete. | none found |
| `prf:calibration-cohomology-alignment-sketch` | The identification of the scale with `m_e` and of the period with `q₀`. The count is now `thm:equivariant-hodge-moduli-three-parameters`, which splits 3 differently than the sketch's 2 + 1. | The count is proved. The sketch's "2 + 1" split should be retired in favour of the theorem's "scale + two real coordinates of one period". | n/a (identification is a modelling claim) |
| `prf:bond-order-eq-jet-degree-sketch` | That the GS length increment per nucleon is fixed, and that `gr_n` is spanned by exactly the n-nucleon cluster terms. Both are assumed. | The final "sum of graded pieces = sum of n-body terms" given Steps 1–2 is formal. | none found |
| `prf:plancherel-term-7-formulation` | The extraction identity (the conjecture). Well-definedness is proved. | Well-definedness: done. | Molien / fake-degree identity: Steinberg 1964, cited. |
| `prf:hecke-mass-trace-sketch` | Step 4, norm preservation under τ. | Steps 1–3 (Schur–Weyl, uniqueness of the Markov trace) are standard. | Jones 1987 (Markov trace uniqueness). Norm step: none found. |
| `prf:skein-finiteness-bound` | The reading of `[A−1]_q! > [2]_q^{A−1}` as the sign change of the Markov trace of the nuclear normal form. | The inequality is proved in Lean (`skein-finiteness-bound.lean`, `q_factorial_exceeds_at_5`, `q_factorial_bounded_below_5`). Positivity of each `V̂_i` up to A = 6 for the alternating filling is a finite rational-function check. | n/a |
| `prf:alpha-k-derivation-procedure-sketch` | The choice of the `E_∞^{0,0}` representative `r_k` of each depth class, beyond `H_3`. | Invertibility of the character matrix at generic q (cycle-type basis) is standard. The `y_λ` closed form is Wenzl's. | Wenzl 1988 (hook-content formula). The representatives: none found. |
| `prf:archimedean-functor-uniqueness-sketch` | Hypothesis (C2): every continuous antisymmetric solution of the five-term relation on `ℂ∖{0,1}` is `c·D`. | Given (C1), (C2) and the limit hypothesis, the argument is a proof. | (C2) is a classical-type uniqueness theorem for the Bloch–Wigner function. A candidate source is arXiv:1509.02869 ("Functional equations for Rogers dilogarithm"). It is not ingested and not checked (arXiv rate-limited this session). If it covers the continuous complex case, (C2) becomes a citation. |
| `prf:wigner-coefficient-derivation-sketch` | The step from `tr_M(T²)` to the coefficient `[5]_q! m_e`. The level 5 is an input. | `tr_M(T²) = Σ w_λ c_λ` (Schur) is immediate. | none found |
| `prf:mass-tower-coefficient-stratification-sketch` | Conditional on the unified mass formula. The completeness of the Wedderburn enumeration has no source. The α_k-versus-Bethe–Weizsäcker comparison is open. | Completeness: every λ ⊢ n lies in exactly one depth class, once depth is a function on partitions. That is a one-line fact given a definition of depth, which is missing (see `curvature-rank-gb-stratification`). | n/a |
| `prf:three-calibration-inputs-sketch` | The choice of which measurements pin the three parameters. This is a convention, argued by precision and naturality. | The count of three is proved (`prop:three-parameters-wedderburn`). | n/a |
| `prf:qbeta-c4-from-c3-c8-product-identity` | The closed forms `c_4 = c_3 b⁴` and `c_8 = c_3² b⁴`. | The monomial identity and its silver-ratio evaluation are exact. **Proved:** `c3_mul_c4_eq_c8`, `c3_mul_c6_eq_c9`, `c4_eq_c8_div_c3`, `silver_values` (`SketchSpecialCases.lean`). | n/a |
| `prf:unified-curvature-rank-mass-formula-sketch` | That each central idempotent `e_λ` carries a GB depth indexed by λ. The α_k are not determined. | n/a: the missing step is a definition. | none found |
| `prf:transfer-matrix-level-independence-sketch` | Part (2) is conditional on conj:vertex-is-exceptional-divisor. | Parts (1) and (3): Markov invariance of the writhe-normalised trace is a theorem. | Markov's theorem; Jones. |
| `prf:frobenius-self-duality-forces-lp-dual-extraction` | Steps 3–5: LP duality on `TL_n(q)` and the shadow-price reading. | Steps 1–2 are proved. Strong duality for a finite LP with a feasible bounded primal is standard. **Proved in Lean:** weak duality and complementary slackness for this LP over any ordered field (`OperatorSelectionWeakDuality.lean`). Strong duality (Step 4) is **derived from Mathlib's geometric Farkas lemma** in `OperatorSelectionStrongDuality.lean` (`strong_duality_of_closed`, sorry-free): if the primal attains its minimum at `x`, there is a dual point with `n u₀ = ⟪c, x⟫`. Closedness of finitely generated cones, which Mathlib lacks at this pin, is proved there too (conic Carathéodory). Sorry-free. **Both remaining assumptions are now removed.** Attainment: `dual_attains_primal_inf` shows a feasible primal with values bounded below has a dual point whose value equals the primal infimum, with no primal attainment assumed. Inner product: `dual_of_lowerBound_functional` holds for functionals on any finite-dimensional real space. The trace form `τ(xy)` on `TL_n` is in fact **not** positive definite for `n ≥ 3`: `TLTraceFormIndefinite.trace_commutator_sq_neg` gives `τ(x²) = 2/δ² − 2 < 0` for `x = e₁e₂ − e₂e₁`, `δ > 1`. So the sketch must not call `τ(xy)` an inner product. Jones positivity is about a different form: `τ(x* x)`, where `*` reverses words and fixes each `eᵢ`. **Do not read it as positivity of `τ(x²)`.** That misreading was proposed during this tranche and is false. The counterexample `x` is anti-self-adjoint (`x* = −x`), so `τ(x* x) = 2 − 2/δ² > 0` while `τ(x²) < 0`. The LP proof needs neither form. **Step 5 is proved too:** `shadow_prices` (`OperatorSelectionStrongDuality.lean`, sorry-free) gives a dual point with three properties. First, `n u₀` is the primal infimum. Second, `u` is a subgradient at `b = 0` of the optimal-value function under the perturbation `g_λ(y) ≥ b_λ`, which is the definition of a shadow price. Third, complementary slackness holds at every primal optimum. Still open is the sketch's Corollary, that *every* τ-extracted coefficient is a shadow price. It holds only for coefficients that are the dual variables of this LP. For any other τ-extracted number it is an identification, not a theorem. | Standard LP duality. |
| `prf:hook-weight-derivation-sketch` | The baryon-scale origin of β_4, the factor 1/2 and the sign. | `w_{[2,2]}(4) = [4]_q!/([3]_q² [2]_q⁴)` is a ring identity in the quantum integers. Note that weights `dim_q²/[n]_q!` do not sum to one (owner ruling on Molien weights, 2026-09-05). Any normalisation claim here needs the Molien weight. **Proved:** `qdim_22`, `dim_q[2,2] = [4]_q/[2]_q = q² + q⁻²` (`SketchSpecialCases.lean`). | n/a |
| `prf:chirality-residue-mass-term-sketch` | The split itself is a finite-sum proof and is complete. The remarks after it are open: the Dirac eigenvalue formula, and "chirality locus = self-conjugate locus". | **Proved this tranche:** the kernel step (`dirac_eigenvalue_eq_zero_iff`) and the n = 15 counterexample to "content 0 ⇔ self-conjugate" (`content_zero_not_selfConjugate`). | n/a |
| `prf:wenzl-bridge-applicability-qou-sketch` | Step 2, that the fibre-functor trace is a Markov trace with the stated parameter, needs the Tannaka–Krein realisation to hold for the aether category. | Steps 3–4 (uniqueness, Wenzl's formula) are literature. | Wenzl 1988; Jones 1987. |
| `prf:cyclotomic-dimension-synthesis-all-depths-sketch` | The ℚ-linear independence of the values `Cl_n(2πj/K)` (the lower bound). | The upper bound (parity plus orbit-sum relations) is proved in the corpus. | Lower bound is open in the literature. Borel and Bloch–Suslin give regulator rank, not independence of individual values. |
| `prf:curvature-rank-gb-stratification-sketch` | The sketch itself records that the ideal-power reading of `J^•` is zero above degree 0 and that the spectral sequence is not filtered by `J^•`. A correct definition of the filtration is missing. | Nothing until the filtration is redefined. Candidate: the Coxeter length filtration on the `T_w` basis, which is a genuine filtration. **Groundwork in Lean:** `CoxeterLengthFiltration.lean` defines it on the group algebra of any Coxeter system (the `q = 1` specialisation, same basis) and proves it is an exhaustive multiplicative filtration (`mul_mem_lengthFiltration`, `iSup_lengthFiltration`, `F_0` = span of 1). Adopting it for the sketch is an owner call. The Hecke-algebra version needs `T_s T_w ∈ F_{ℓ(w)+1}`, which needs a Hecke algebra in Lean. | none found |
| `prf:graded-hecke-energy-truncation-bound-sketch` | Conditional on graded Markov trace existence, plus an unproved grade-to-level map. | n/a | none found |
| `prf:cyclotomic-depth3-dimension-synthesis-sketch` | The same lower bound as the all-depths block. The Step 2 text still carries a "(?)" and a "Wait —" draft passage that should be cleaned up. | Upper bound as above. | Open (same as above). |
| `prf:atom-word-mass-derivation-sketch` | The existence of the canonical `T_w` from the confinement SDP at q₀, and the archimedean functor step. | Wedderburn splitting of `H_n(q)` over `ℚ(q)` (Young's seminormal form) is standard. | Hoefsmit; Wenzl. |
| `prf:topological-mass` | `‖tr_desc‖ = ‖Hol‖` and `‖MI∫_{E_i}‖ ≤ ‖tr_trans‖`. The upper bound is proved. | The upper bound (triangle inequality on the orthogonal decomposition) is done. | none found |
| `prf:topological-mass-dilogarithm-sketch` | The evaluation of the non-abelian multiplicative integral in the Briggs–Klein chart. | The second equality, `∫₀^z ln_q(1+t)/t dt = −Li₂^q(−z)`, is a termwise identity of formal power series. **Proved** as formal power series over a characteristic-zero field: `X_mul_lnqOverT`, `derivative_negLi2qNeg`, `eq_negLi2qNeg_of_derivative` (`SketchSpecialCases.lean`). | none found for the first step |
| `prf:topological-decomposition-mass` | Three items: holonomy–trace identification, finiteness of the blow-up locus, and the quantum-dilogarithm evaluation. | None of the three as stated. | none found |
| `prf:baryon-product-from-alt-sketch` | The identification of the baryon product with the sign isotype in `Λ³V`. Also, the text contradicts itself on `dim V` (4 versus the rank-3 permutation module) and should be cleaned up. | The sign-projector formula for S_3 is standard. | Standard representation theory. |
| `prf:em-coupling-bring-zero-mode-sketch` | Two assumptions: the additive tree / zero-mode split, and `[10]_q` as the coefficient of `T_{3,5}`. | `b_1 = 2g = 8` and Bring's area `4π(g−1) = 12π` (Gauss–Bonnet, hyperbolic metric) are classical. | Gauss–Bonnet; Hodge. |
| `prf:photon-ir-zero-mode-bring-sketch` | The density reading (zero modes per unit area as the IR contribution). | Steps 1–2 (harmonic forms, `b_1 = 2g`) are classical. | Hodge theory. |
| `prf:q-spectral-sobolev-sketch` | Self-adjointness rests on a remark, not a proof. Compactness needs the spectrum `[k]_q²` on the Fourier modes to be the whole spectrum. | Given the diagonal spectrum, the growth and Sobolev-constant statements are about the sequence `[k]_q² ~ q^{2k}`. They are elementary. **Proved:** `pow_le_qInt`, `qInt_le`: `q^(k−1) ≤ [k]_q ≤ k·q^(k−1)` for real `q ≥ 1`. | Rellich–Kondrachov (classical analogue). |
| `prf:qou-obstruction-reduction-sketch` | The step from twisted Poincaré duality to the hypothesis of the Wigner axiom. | Step 1 (`HH⁰ = Ad^G = 0` for semisimple g) is classical. | Brown–Zhang 2008 (twisted Poincaré duality), cited. |
| `prf:bar-involution-invariance-sketch` | Characterise the pair-production engine's outputs and show that each is bar-fixed. | The negative half: for the standard bar involution, `bar(T_s) = T_s⁻¹ = T_s − (q − q⁻¹)`, which is not `T_s` for `q² ≠ 1`. So the statement can hold only for the engine's outputs. Already stated in the sketch. **Proved:** `hecke_inv`, `hecke_inv_ne_self`, in any nontrivial algebra over a field. | Kazhdan–Lusztig 1979 (bar involution). |
| `prf:q-gl-obstruction-calc-sketch` | Hypotheses (H-HKR) and (H-tr). | Items (1)–(2) are proofs given (H-HKR). | none found for (H-HKR) |
| `prf:q-gl-classical-limit-sketch` | Convergence of each ingredient as q → 1, and the uniqueness of `L_q` (conj:q-gl-fiber-functor). | n/a | Classical geometric Langlands for the limit side. |
| `prf:q-hecke-eigenvalue-sketch` | That the Hecke isomorphisms are tensor-compatible. This is assumed. | Given tensor compatibility, Tannaka–Krein gives the local system. | Tannaka–Krein reconstruction (Deligne–Milne). |
| `prf:q-oper-hecke-sketch` | Conditional on the q-GL equivalence. The second, transversality argument for irreducibility is independent of it. | The transversality argument may be a proof by itself. It needs a careful check that a proper sub-q-D-module gives a ∇_q-invariant sub-bundle compatible with the Borel reduction. | Classical opers: Beilinson–Drinfeld. |

## Owner questions this raises

None needs an answer to keep working. Three items are candidates for a content change, which needs the owner's go-ahead:

1. `prf:observability-q-independent-sketch` reads as a complete proof for a fixed base category. It could drop `sketch: true`.
2. `prf:cyclotomic-depth3-dimension-synthesis-sketch` and `prf:baryon-product-from-alt-sketch` carry draft text ("(?)", "Wait —", a contradictory dimension count) that should be rewritten.
3. The remark after `prop:chirality-residue-mass-term` should say "content 0" rather than "self-conjugate", or restrict to n ≤ 14.

## Search script for item 2

```python
def parts(n, m=None):
    m = n if m is None else m
    if n == 0: yield (); return
    for k in range(min(n, m), 0, -1):
        for p in parts(n - k, k): yield (k,) + p
conj = lambda l: tuple(sum(1 for x in l if x > j) for j in range(l[0])) if l else ()
cs = lambda l: sum(j - i for i, r in enumerate(l) for j in range(r))
for n in range(1, 16):
    bad = [l for l in parts(n) if cs(l) == 0 and conj(l) != l]
    print(n, bad[:2])   # first non-empty at n = 15: (6,3,2,2,2), (5,5,2,1,1,1)
```
