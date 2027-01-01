# Conjecture backlog, solitons lot: twelve conjectures (2027-01-01)

Bean `qou-cjs1` (parent `qou-cj90`). **No page is changed here.** Each "after" text below is a proposal and needs the owner's card. The exact page text is the diff of the branch `claude/fibre-instanton-vertex-restated-2027-01-01` (3.1 to 3.4, 3.6 to 3.8, 3.10, 3.11). Where the wording here is shorter, the branch wins. The texts of 3.5 and 3.9 are not applied on a branch. Labels: **Lean** = proved in the files of this branch or already on main; **hand** = argued here, not in Lean; **cited** = classical result, source not re-read for this note; **reading** = physical identification.

## 1. Result

| conjecture | verdict | what is proved | proposed kind |
|---|---|---|---|
| `categorical-reeb-exists` | false as stated | a normalised invariant form exists as soon as ε(ξy) = 1 for some y | proposition |
| `categorical-reeb-unique` | false as stated | unique exactly when no non-zero allowed form is horizontal | proposition |
| `categorical-instanton-bpst` | blocked | the classical field over any commutative ring, self-dual, not constant | stays a conjecture |
| `categorical-fourier-peter-weyl` | false as stated | on O_q(SU(2)), over any commutative ring and for any unit q, an invariant integral forces 1 + q² to be a unit | stays a conjecture, hypothesis corrected |
| `fibre-polynomial-growth` | settled | it is axiom N0; equivalences are in Lean on main | proposition (the equivalences) |
| `fibre-preserves-fpdim` | settled given N0 | in Lean on main; the Catalan count is cited | proposition, given N0 |
| `germ-commutator-q-curvature-conjecture` | false as stated | commuting independent pair; the determinant criterion is on main | proposition (the criterion) |
| `least-action-principle` | true for positive words, false for the third rule | degree = crossing count on any number of strands | proposition |
| `adelic-least-action` | false in general (on main), true on the stabiliser set | Φ₈ is cancelling (Lean); exact computation for the rest | stays a conjecture, known cases corrected |
| `vertex-is-exceptional-divisor` | mixed | item 3 is a cited theorem; the crossing is not a map of points | item 3 a cited result, items 1 and 2 a reading |
| `brane-boundary-exceptional-object` | item 1 false above level 1, item 2 not well posed | level 1 for SU(2); failure at every higher level | item 1 a proposition at level 1 |
| `cosimplicial-crossed-groupoid` | partly settled | `prop:twisted-cocycle-lift` on main: transition functions and twist | stays a conjecture |

## 2. Lean files (in `folio/quantum-observable-universe/lean/MathlibExt/` unless a folder is given)

| file | main statements |
|---|---|
| `InvariantConnectionForm` | `contract_invariantForm`, `exists_normalised_form`, `exists_normalised_invariantForm_iff`, `not_exists_normalised_of_zero`, `normalised_unique_iff` |
| `HaarForcesQuantumTwo` | `one_add_sq_mul_integral` (given a separating functional), `isUnit_two_of_integral`, `no_integral_zmod_two` (q = 1, complete) |
| `CompactQuantumMetrics/OqSU2HaarUnit` | `one_add_sq_mul_integral`, `isUnit_one_add_sq` (every unit q; the functional is the coefficient of βγ in the monomial basis) |
| `CommutingBraidPairs` | `jucysMurphy_commute`, `jucysMurphy_independent`, `probes_commute`, `probes_commute_iff`, `generators_not_commute` |
| `PositiveWordTraceDegree` | `normal_form`, `trace_degree`, `hasDegree_rules`, `HasDegree.unique`, `fewest_crossings_least_degree` |
| `LeastTraceVersusDegree` | `least_trace_ne_least_degree`, `phi8_cancelling` |
| `CrossingNotPointwise` | `crossing_pure_iff` |
| `InvariantFormsSimple` | `sl2_coord_smul_mem`, `sl2_simple`, `sl2_char_two_not_simple`, `tangent_not_simple` |
| `AlgebraicBPST` | `Chart.field_eq`, `Chart.field_selfDual`, `affine`, `affine_field_ne_zero`, `affine_gauge_not_constant` |

Each file was checked with `lean -DautoImplicit=false`: exit 0, no `sorry`, axioms within `propext`, `Classical.choice`, `Quot.sound`. `lake build` was not run.

Limits. `PositiveWordTraceDegree` takes the Hecke relations and the Markov trace as hypotheses; that such a trace exists for every n is classical (Ocneanu, cited). `HaarForcesQuantumTwo` shows that an integral is needed; that a Peter–Weyl decomposition gives one (project to the trivial block) is **hand**.

## 3. The arguments, and exact texts

### 3.1 `conj:categorical-reeb-exists`

*Why false.* (i) Constraint 1 reads wt≠0 ∘ d = ι_ξ dΘ. On SU(2), `ex:reeb-su2` itself says ι_ξ dΘ = 0, while the matrix entry α has weight one, so the left side is not zero. The two sides also have different types: a map from A, and a one-form. (ii) The definition of a quantum observable universe allows a trivial aether A = R. Then ξ = 0 and no form satisfies Θ(ξ) = 1 (Lean, `not_exists_normalised_of_zero`).

*What holds.* ι_ξ(a·db) = a·ξ(b). For the invariant form Θ_y = Σ S(y₁)·dy₂ one gets ι_ξ Θ_y = ε(ξy)·1. On SU(2), with ξ scaled to weight one on α, take y = α.

`def:categorical-reeb`, item 1, contains the same wrong equation. Its Lean fields already use the correct one, ι_ξ ∘ π_V ∘ d = ξ.

**Before:** "For any quantum observable universe there exists a categorical Reeb derivation (ξ, Θ_A) on A satisfying the vertical-generator constraint wt≠0 ∘ d = ι_ξ dΘ_A and the normalization constraint Θ_A(ξ) = id. Uniqueness of the pair is a separate conjecture."

**After:** "Let A be a Hopf algebra over a commutative ring R, let ξ : A → A be a left-invariant derivation, such as the generator of a torus action, and let ι_ξ(a·db) = a·ξ(b) be contraction on the universal one-forms. For y in A the invariant form Θ_y = Σ S(y₁)·dy₂ satisfies ι_ξ Θ_y = ε(ξ(y))·1. So a form with Θ(ξ) = 1 exists as soon as ε(ξ(y)) = 1 for some y. For ξ = 0 and A ≠ 0 there is none."

### 3.2 `conj:categorical-reeb-unique`

*Why false.* If β is horizontal (ι_ξ β = 0) then Θ + β is normalised whenever Θ is. On SU(2), ω₃ and ω₃ + ω₁ are both invariant and normalised. Requiring also invariance under the right torus action removes ω₁ and ω₂, whose weights are not zero, and only then is ω₃ unique (**hand**).

**Before:** "The categorical Reeb derivation (ξ, Θ_A) is unique: the vertical-generator and normalization constraints, together with the requirement that ξ generate the free T-action, fix the derivation along the vertical distribution, and the Maurer–Cartan condition then fixes the dual form Θ_A on the horizontal distribution."

**After:** "Fix ξ, and let W be a submodule of one-forms that contains a form Θ with Θ(ξ) = 1. Then Θ is the only such form in W if and only if W contains no non-zero horizontal form. For SU(2) with its left-invariant forms this fails, since ω₃ + ω₁ is a second solution. It holds for the left-invariant forms of torus weight zero, which are the multiples of ω₃."

### 3.3 `conj:categorical-instanton-bpst`

*Blocked.* The page fixes no SU_q(2)-bundle over the CR realisation, no star operator on its two-forms, and no descent map from the classical field. Until the first two are chosen there is no equation to solve.

*Proved part.* On the ring R[x₀, …, x₃, w]/(w(1 + |x|²) − 1), the gauge field A = 2w·η·x has curvature −4w²·η, which is self-dual. It is not zero when 4 ≠ 0 in R, and the field is not constant when 2 ≠ 0.

**After (add one sentence, kind unchanged):** "On four-space itself the classical field exists over every commutative ring in which 1 + |x|² is inverted: it is A = 2w·η·x with curvature −4w²·η, where w = (1 + |x|²)⁻¹ and η is the self-dual 't Hooft symbol. What is open is its descent to an SU_q(2)-bundle over the CR realisation."

### 3.4 `conj:categorical-fourier-peter-weyl`

*Why false.* The page asks only for [2k+1]_q to be units, and its text says these are the odd quantum integers. Take R = 𝔽₂ and q = 1. Every odd integer is a unit, but O(SL₂) has no normalised invariant integral, because such an integral h satisfies (1 + q²)·h(αδ) = 1, and 1 + q² = 0 here. The identity is proved for O_q(SU(2)) over every commutative ring and every unit q (Lean, `OqSU2HaarUnit`). So there is no projection onto the trivial block.

**Before:** "over any commutative ring R containing q^{±1} in which the quantum dimensions [2k+1]_q are units"

**After:** "over any commutative ring R containing q^{±1} in which the quantum integers [n]_q, n ≥ 1, are units"

**Before:** "Inverting the odd quantum dimensions [2k+1]_q is algebraically necessary:"

**After:** "Inverting only the odd ones is not enough: a normalised invariant integral h gives (1 + q²)·h(αδ) = 1, so [2]_q must be a unit, and over 𝔽₂ at q = 1 every odd integer is a unit but [2] = 0. Inverting the odd quantum dimensions [2k+1]_q is also necessary:"

That the corrected hypothesis is sufficient over every such ring is not proved here. Over a field it is classical (cited), and this is why the block stays a conjecture.

### 3.5 `conj:fibre-polynomial-growth` and `conj:fibre-preserves-fpdim`

Polynomial growth is axiom N0 of the definition, so it is not a conjecture about universes. Without N0 it does not follow from the other axioms: the rank-three fibre functors are counterexamples (owner ruling 2026-12-07; Bichon, cited). The provable content is the list of equivalences, in Lean on main (`axiom_N0_five_way_equivalence`).

**After, for the first (kind: proposition):** the numbered equivalences, opened by "The following are equivalent for a fibre of rank n ≥ 2; the first is axiom N0."

**After, for the second (kind: proposition):** replace "**Principle (fibre functor preserves Frobenius–Perron dimension).** The fibre dimension is not exponentially larger than the hom counts: there are C and e with" by "**Statement.** Under axiom N0, the fibre dimension is not exponentially larger than the hom counts: there are C and e with".

### 3.6 `conj:germ-commutator-q-curvature-conjecture`

*Why false.* "Independent" is only linear independence. Two counterexamples hold for every q. On four strands, σ₁ and σ₃ commute by definition. On three strands, σ₁² and σ₂σ₁²σ₂ commute although they share strands, and they are linearly independent when q − q⁻¹ and q² + q⁻² are not zero divisors. Probe directions built from such a pair give F_q = 0.

**Before:** "For generic q, the non-cocommutativity of the Hopf structure forces the q-curvature F_q of two independent fermionic observations at the same point to be nonzero: such observations necessarily disagree, [δq₁, δq₂] ≠ 0."

**After:** "Let two observations at a point have directions w_i = h(a_i σ₁ + b_i σ₂ + c_i) in the three-strand Hecke algebra, i = 1, 2. In the representation below their curvature is h²(a₁b₂ − a₂b₁) times a fixed matrix with an entry −1, so over an integral domain with q² ≠ 1 the observations disagree exactly when a₁b₂ ≠ a₂b₁. Independence alone is not enough for larger probe spaces: σ₁² and σ₂σ₁²σ₂ are independent and commute."

The last sentence of the page ("Extending this non-vanishing theorem … remains open") is then removed, because the extension is false. "Exactly when" is direct: in the algebra itself [w₁, w₂] = h²(a₁b₂ − a₂b₁)·[σ₁, σ₂], and the representation shows that no non-zero scalar kills [σ₁, σ₂] (Lean, `probes_commute_iff`).

### 3.7 `conj:least-action-principle`

*Proved part.* For every positive word on any number of strands, deg_q tr_M(T_w) is the crossing count. The proof uses braid moves only: a positive word contains a square σ_i², or its largest letter at most once. Squares reduce by T² = hT + 1, and a single largest letter is removed by the Markov property. Every step has positive leading coefficients, so nothing cancels. This extends `prop:positive-word-degree` from three strands.

*False part.* The selection postulate minimises the size of the trace, not its degree. For q > 1 with q³ < q² + 1, a range that contains q₀, the trace of σ₀σ₁ is z² and that of σ₀ is z, with 0 < z < 1. So the smaller trace belongs to the word of larger degree. Also, its feasible set is a set of endomorphisms, not of braid words.

Two cautions from the pages themselves. The bond page says that fewest crossings is not part of its present selection, and its own choice V_s³ is not a positive word. The stabiliser page says that the two-crossing stabiliser in use needs a constraint beyond fewest crossings. The proposition concerns the rule "fewest crossings", not those choices.

**After (kind: proposition):** "Let F be a set of positive braid words on any number of strands. A word in F has the fewest crossings if and only if it minimises the dequantised action deg_q tr_M(T_w) over F. In particular this holds for the stabiliser rule of the stabiliser table, and for bond words in positive letters when the rule is fewest crossings. The selection postulate is a different rule: for q > 1 with q³ < q² + 1, among σ₀ and σ₀σ₁ it selects σ₀σ₁, whose degree is larger."

### 3.8 `conj:adelic-least-action`

On main, `AdelicCyclotomicObstruction` refutes the statement on general positive sets. For the stabiliser rule the set is fixed: 84 candidates, 52 distinct words. All 52 traces were factored exactly. The only cyclotomic factors are Φ₄ = q² + 1 and Φ₈ = q⁴ + 1, so at every other finite cyclotomic place every trace is a unit. At Φ₄ the pole orders are 1 and 2, and σ₀, σ₁ have order 1, the least. At Φ₈, σ₀² has a zero and σ₀ does not, so the statement would fail there, but that place is cancelling on every set containing both words (Lean, `phi8_cancelling`), so it is excluded by hypothesis. The Φ₄ count is an exact computation, not Lean.

**After (kind unchanged):** the block stays a conjecture, because the count over the 52 words is not in Lean. It follows from the same kind of check that Φ₄ is cancelling as well: σ and σ² have initial coefficients −i and 2 there, and (2·(−i))² + 2² = 0. So on the stabiliser set both places with non-constant valuation are excluded by the hypothesis, and the content left is the place ∞. The definition now names the uniformiser Φ_n(q), because the condition depends on it. Otherwise only the "What is known" paragraph changes: the bound n ≤ 12 is removed, Φ₈ is named as excluded, and the full twists are named as a counterexample on general positive sets.

### 3.9 `conj:vertex-is-exceptional-divisor`

"Supported on S_p" has no definition. Three candidate meanings:

1. σ_i ⊗ id is linear over A₀: true and immediate, so it says nothing about a divisor.
2. σ_i is induced by a map of points of ℙ¹ × ℙ¹: false for q² ≠ 1, since σ(e₀ ⊗ e₁) = h·e₀⊗e₁ + e₁⊗e₀ is not a pure tensor (Lean).
3. V is the space of sections of O(1) on ℙ(V): a correct identification, and then the crossing acts on sections over (ℙ¹)ⁿ. This is a **reading**.

**After:** item 3 becomes a cited proposition with its present text. Items 1 and 2 become a remark: "We read V as the sections of O(1) on the exceptional divisor ℙ(V), so that a crossing acts on sections over a product of copies of ℙ(V). For q² ≠ 1 it is not induced by a map of points."

### 3.10 `conj:brane-boundary-exceptional-object`

Item 1. The invariant one-forms carry the coadjoint action, and they form a simple module exactly when the Lie algebra has no proper ideal. For SU(2) at level 1 this holds over a field with 2 ≠ 0 (Lean, `sl2_simple`). Over a ring where 2 is a unit the Lean theorem needs more: an element with a unit coordinate. Without that it is false, since 3·sl₂ is a proper ideal over ℤ[1/2]. At level n ≥ 2 the group is a tangent group, and the fibre directions form a proper ideal, so it fails whenever the Lie algebra of G is not zero. It also fails at level 1 when the Lie algebra of G is not simple, for example for U(2).

Item 2. The descent projection is defined on End(A_{n+1}), not on subobjects of A_n. The characteristic classes are cohomology classes, and no monodromy action on them is defined. So neither side of the claimed equality exists yet.

**After (kind: proposition, item 1 only):** "Let K be a field with 2 ≠ 0 and let S be the span of ω₁, ω₂, ω₃ at level 1 for SU(2), with the coadjoint action. Then S is simple. At every level n ≥ 2 the span of the invariant one-forms of A_n is not simple." The sentence on the null conic stays. Item 2 moves to the tracking bean `qou-ubpl`.

### 3.11 `conj:cosimplicial-crossed-groupoid`

The tower is defined only for commutative A. For gerbes given by twisted cocycles, `prop:twisted-cocycle-lift` lifts the transition functions and the twist, but not the crossed structure of item 3: take the image of the level-0 cocycle under the zero sections, with the same twist. So "What is missing. For q ≠ 1 …" on the proof page describes a case outside the definition of the tower.

**After:** the block stays a conjecture, with a last paragraph that says which part the proposition covers.

## 4. Lean references that are weaker than the page

These blocks say `validation: "leanok"`, but the named declaration does not state the page's claim.

| block | what the declaration says |
|---|---|
| `categorical-instanton-bpst` | a class on four numbers: π > 0, k ≠ 0, a positive number, and S = 8π²·abs(k). No connection. |
| `categorical-reeb-exists` | the pair (1, (1, 0)) multiplies to 1. |
| `categorical-reeb-unique` | a pair with first entry fixed to 1 and second entry 0 is determined. |
| `categorical-fourier-peter-weyl` | central idempotents split a ring. |
| `least-action-principle` | a class saying that a minimiser exists. |
| `brane-boundary-exceptional-object` | a class whose fields include the claim. |
| `cosimplicial-crossed-groupoid` | a class with one coface identity and the Peiffer law. |
| `germ-commutator-q-curvature-conjecture` | the special case above, correct as such. |

Proposed: `not_checked` for the first seven, or the new references of section 2 where the text changes.

## 5. Comparison with PR #22347

It redefines `def:exceptional-divisor` as ℙ(V) ≅ ℙ¹ over any ring, and uses the degree-6 pair projection of Bring's surface with Euler number −6. Both agree with the solitons note of 2026-12-31. It says the spacetime identification is "not adopted here"; that note proposes it as a reading and waits for the owner. No clash unless the owner adopts the reading, when its closing sentence would change.

## 6. Literature checked

Searched in the repository only: the blocks, `docs/audits`, Lean docstrings, `owner-rulings.md` and the beans. No web search was made for this note. Classical facts used and not re-read: Maurer–Cartan forms on Hopf algebras (Woronowicz), the Ocneanu trace, the instanton of Belavin, Polyakov, Schwartz and Tyupkin with the symbols of 't Hooft, commuting of Jucys–Murphy elements, fibre functors of every rank (Bichon). None of the Lean results is claimed as new mathematics.
