# Conjecture audit, chunk S (appendix-surreals, q-geometric-langlands, stochastic-mechanics)

Carl's ask (2026-11-28 02:39 UTC): *"Make sure all conjectures are reasonable. Do a
critical audit. Start formalizing them as Lean where not."* Shared brief:
`/mnt/project-files/conjecture-audit-2026-11-28/brief.md`. 34 blocks, inventory taken on
qou main `626a1a2`. The thread paused for six days on a usage limit; every block was
re-read on main `1c237ab` before this PR. Since the inventory, #11011 moved the
q-Geometric Langlands chapter and the q-BSD block to the speculations paper
(`folio/speculative-open-problems/`), and #11017 removed the vacuous
`QGeometricLanglandsConjecture` class; the verdicts below still apply to those blocks
where they now live.

Out of scope here (sibling threads): P vs NP, Collatz, the RH blocks.

**How to read the verdicts.** One primary verdict per block, secondary tags after a `+`.
"Lean" means the declaration the block's `lean.ref` resolves to. A Lean class whose
carriers are all free parameters is marked VACUOUS-LEAN when a trivial witness exists;
the witness is named in the row (it is immediate from the field list). The four
counterexample/collapse theorems are machine-checked in
`QOU/Observations/ConjectureAuditChunkS.lean`.

**Nothing was deleted and no axiom, core definition or q₀ was changed.** Every action
below is a proposal or an `authorNotes` entry; the Wigner *axiom* and the `axiom` in
`B1HyperbolicRowsTheorem.lean` are flagged only, because axiom changes need Carl's tap.

## Summary

| Verdict | Count |
|---|---|
| FALSE (counterexample or internal contradiction), in whole or in a named part | 13 |
| NOT-A-CONJECTURE (heuristic, programme, fitted, or a conditional proposition) | 6 |
| KNOWN-THEOREM (relabel with citation) | 6 |
| UNFORMALIZED (objects undefined in corpus) | 5 |
| INTENT-MISMATCH | 2 |
| VACUOUS-LEAN as primary | 1 |
| ALREADY-RETIRED (label not yet changed) | 1 |
| **Total** | **34** |

**Deprecated notes added (this PR)** on the 9 main-paper blocks whose falsity is
clean: diophantine-birthday, infinitesimal-frobenius (part 2), infinitesimal-observability,
kashaev-surreal (premise), local-infinitesimal-field, on-p-modular-hecke,
spectral-normal-form (parts 2–4), wenzl-positivity (bridge step), graded-baer-star-Hq.
The blocks stay; the notes are `authorNotes` (not in the `.jsonld`; KG `--check` green).
The other FALSE rows (q-GL and Wigner) are left for Carl: the q-GL chapter is in the
speculations paper and Wigner is labelled an axiom.

No Lean carrier in this chunk states its block's conjecture against defined objects.
Most are free-carrier classes or opaque-Prop shells with a trivial witness; one is an
`axiom` over opaque Props; the rest prove correct side lemmas. The exception in kind is
`SurrealLimitTransfer`, whose class is a faithful hypothesis package (see its row).

## The table

### appendix-surreals (19)

| Label | Verdict | Reason (witness / counterexample / citation) | Action |
|---|---|---|---|
| conj:archimedean-stpart | VACUOUS-LEAN + UNFORMALIZED | Lean `ArchimedeanIsStandardPart`: `QOU_Real = PUnit`, so `Subsingleton.elim` proves it (`instProvable`, already a `def`). The category of ε-relaxed QOUs is not defined. | Keep open; note that the statement cannot be made precise until `QOU_No^ε` is defined. |
| conj:b1-hyperbolic-rows-theorem | NOT-A-CONJECTURE + VACUOUS-LEAN | A *conditional* statement (rows hold if the VC holds), i.e. a conditional proposition about another conjecture (`conj:gb-depth-period-correspondence`). Lean: `axiom b1_holds_at_row` over `opaque` Props — consistent but contentless, and an extra `axiom` outside the one-axiom rule. Volumes checked at 60 dps: Vol(Borromean) = 8G = 7.32772475341775, Vol(Whitehead) = 4G = 3.66386237670888. | Recommend relabel to proposition (conditional) and replacing the `axiom` by a hypothesis class. **Not done: axiom change, needs Carl.** |
| conj:bigbang-heatdeath | NOT-A-CONJECTURE + VACUOUS-LEAN | (Endpoints were swapped on main since the inventory: Big Bang now q → ∞, heat death q → 1⁺; the critique is unchanged.) Item 3 ("structure constants rational in q, so evaluation at non-pole surreals is defined") is a triviality; the rest is cosmological interpretation. "Evaluation at ε^ω" is not defined (ε^ω needs surreal exponentiation of an infinitesimal by an ordinal; St of a QOU at 1+ε^ω equals St at 1 for rational data). Lean kernel is `Nonempty K`. | Relabel as remark (interpretation). |
| conj:casimir-epsilon-vacuum | NOT-A-CONJECTURE + EMPIRICAL-IN-STATEMENT | The unknot-count difference is *defined backwards* from the textbook answer −π²ħc/(240 d⁴): the coefficient −π²/720 · A/d³ · ε⁻¹ is chosen so that the gradient reproduces it. ħ, c enter the statement. Lean `CasimirEpsilonVacuum` stipulates `energyPerArea d = −π²/(720 d³)` and proves its derivative: a calculus exercise, no unknots. | Relabel as heuristic remark; move the comparison to a remark. |
| conj:casimir-first-q-correction | NOT-A-CONJECTURE + VACUOUS-LEAN | "Interacting-mode mode-sum" is undefined; the 1/d⁶ power is stated as an expectation. The algebra is right and proved in Lean (`jones41_taylor`: J₄₁ = 1 + ¾h² + h⁴/(4(h²+8+4s))). **Stale pin:** the block says "q₀ is fixed through Vol(4₁)" — that is the CAL-2 muon relation Carl ruled stale on 2026-11-28 (swap back to the proton pin). | Relabel heuristic; flag the q₀ sentence to the tau/q₀-migration thread (not edited here). |
| conj:classical-limit-stpart | KNOWN-THEOREM (rational case) + VACUOUS-LEAN | For structure constants rational in q and regular at 1, st(f(1+ε)) = f(1) = lim_{q→1} f(q), because st is a ring map on finite surreals (`standardPart_add`, `standardPart_mul`); this is the single-morphism case and already in Lean as `polySurrealEval_standardPart_eq_classicalLimit`. Lean carrier `ClassicalLimitStpart` has three free functions (zero witness `canonical`); `ClassicalLimitIsStandardPart` assumes F(1+ε) ≈ f(1) and concludes st F(1+ε) = f(1): hypothesis = conclusion. The categorical natural-isomorphism part is not precise (St on a K-linear category is not defined). | Split: proposition (rational case, citing the Lean theorem) + remaining categorical part stays open. |
| conj:diophantine-birthday | FALSE | Two readings, both fail. (a) Conway birthday, as written: every non-dyadic rational p/q is born on day ω, so b_α(n) is ω for almost every n and is not a function ℕ→ℕ; item 4 ("k-th convergent has birthday Σ b(aⱼ)") is false for the same reason (convergents are non-dyadic). (b) Dyadic approximants instead: the best dyadic approximant with denominator ≤ n has birthday ≤ log₂n + O_α(1) for **every** real α, so part 2 (transcendentals grow super-logarithmically) fails, e.g. for any Liouville number. (c) Stern–Brocot depth (Σ aⱼ): part 2 fails for the Thue–Morse continued fraction, transcendental (Queffélec 1998) with partial quotients in {1,2}; part 1 would force algebraic numbers of degree ≥ 3 to have Σ_{j≤k} aⱼ = O(k), which is the open Khinchin/Lang question and is believed false (cubic irrationals look Khinchin-typical). Also "If computable, this would decide q₀'s algebraic status" is false: no finite computation of a trajectory decides growth rate. | Retire with deprecated note giving (a)–(c). Lean carrier takes `trajectory` as a free parameter (zero witness exists) — leave. |
| conj:infinitesimal-frobenius | FALSE (part 2) + VACUOUS-LEAN | Over a field, a pairing whose induced map A → A^∨ is id + εδ with δ finite is non-degenerate (det = 1 + infinitesimal ≠ 0), hence a **strict** Frobenius structure with the same counit; rescaling the counit by (id+εδ)⁻¹ gives ∫∘μ = id on the nose. So the ε-relaxed axiom defines the same class of algebras as the strict one; "strict generalisation" cannot hold in finite dimension. Part 1 is the elementary fact st(εδ) = 0 for finite δ. Lean: `QOU_FrobeniusPairing` is `opaque`, so the class is neither provable nor refutable and says nothing about Frobenius algebras. Also: "4% MAE on Q-values … absorbed into a single ε-parameter" is a fitting proposal. | Retire part 2 with the argument; keep part 1 as a remark. |
| conj:infinitesimal-observability | FALSE | As written, dim Hom(1, Ad A) ≤ ε with dim ∈ ℕ and ε < 1 forces dim = 0: the relaxed axiom *is* the strict one. Lean: `natCast_le_infinitesimal_eq_zero`. The norm reading also fails: a non-zero No-subspace containing ξ contains ωξ, of norm 1, so "every element has infinitesimal norm" holds only for the zero space. | Retire with both arguments. |
| conj:jones-birthday | UNFORMALIZED + VACUOUS-LEAN | The refinement sums diagonal matrix entries ⟨t\|ρ(β)\|t⟩ grouped by tableau. Individual diagonal entries are not conjugation-invariant, so the refinement depends on the braid word, and Markov invariance is not shown: it is not yet a knot invariant. Test pair 11n34/11n42 (Conway/Kinoshita–Terasaka) are mutants, which share all coloured Jones polynomials. Lean kernel: `Nonempty Knot` with `Knot = ℕ`. | Keep open; add note that well-definedness (Markov invariance) is the first obligation. |
| conj:kashaev-surreal | FALSE (premise) | "J_K(q, n) is polynomial in n for fixed K" is false: for hyperbolic K, \|J_K(ζ_n, n)\| grows exponentially in n — that is the volume conjecture itself. A polynomial in n would make st(2π log\|J\|/ω) = 0 ≠ Vol. Extending the Kashaev sequence to n = ω needs an ω-evaluation (`conj:surreal-limit-transfer`), after which the surreal statement is equivalent to the classical VC (where the limit exists). Lean: both sides constant 0 (`HyperbolicVolume := 0 * k`, `ColoredJones := (0,0)`). Citation: the 4₁ case of the VC is not proved in murakami-murakami2001 (that paper identifies the Kashaev invariant with a coloured Jones value); it is due to Ekholm, with the full asymptotic expansion in Andersen–Hansen 2006. Also cites the stale muon anchor m_μ = m_e·Vol(4₁)/ℏ_q². | Deprecate the "polynomial in n" reformulation; keep the 4₁ section as a remark with corrected citation. |
| conj:local-infinitesimal-field | FALSE (internal contradiction) + EMPIRICAL-IN-STATEMENT | Item 2 says st ε(x) = 0; the "Equivalently q(x) = 1 + (q₀−1) + δ(x)" line makes st ε(x) = q₀ − 1 ≈ 0.11. Both hold only if q₀ = 1. Lean: `realShift_infinitesimal_eq_zero`. Items 1–2 alone are a choice of any non-constant infinitesimal-valued function, not a conjecture. The Lean carrier hides the clash because `leadingCoeff` is a free function. | Retire with the contradiction. |
| conj:on-p-modular-hecke | FALSE | (1) At n = 1, H₁ has one basis element so at most one cell, while depth ≤ 1 nimbers number p ≥ 2: no bijection (Lean: `no_cell_nimber_bijection_n1`). (2) The worked case is wrong: the left KL cells of S₃ are {e}, {s₁, s₂s₁}, {s₂, s₁s₂}, {w₀}; the two-sided cells are {e}, {w₀} and the four middle elements. w₀ = σ₁σ₂σ₁ is its own cell, not grouped with σ₁, σ₂. Neither 3 nor 4 equals 2³. (3) "On₂ = ∪ F_{2^{2^k}}" describes the finite nimbers (the quadratic closure of F₂), not On₂. (4) mex nim-addition always has characteristic 2; odd-p fields On_p exist (DiMuro) but not by that rule. Lean: both sides `Fin (p^n)`, `id` bijection. | Retire with (1)–(4). |
| conj:os-reflection-positivity-from-reeb | UNFORMALIZED + VACUOUS-LEAN | Lean is the opaque-Prop shell `class OSReflectionPositivity (P : Prop) where holds : P`. "Positive-time Reeb half", A₊ and the descent of τ_arch to Wightman functions on ℝ⁴ are not defined; the statement "equality iff φ vanishes on the positive-time half" for φ supported there is circular. Yang–Mills claims rest on this. | Keep open; mark as programme, not a precise conjecture. |
| conj:q-birch-swinnerton-dyer | UNFORMALIZED + VACUOUS-LEAN | L(E_q, s), Sha_q, Ω_q, Reg_q are not defined in the corpus. Lean: free fields with `weak_bsd` stipulated; all-zero witness. Note from the q-RH thread: Bring's local zetas involve L(50a1, s)⁴, so an honest "q-BSD" target is classical BSD for 50a1 (rank 0; known). | Keep open; point to 50a1. |
| conj:qou-infra-discharges-goncharov-zeta5 | INTENT-MISMATCH + KNOWN-THEOREM / KNOWN-CONJECTURE | Computed at 60 dps (mpmath, PSLQ): Li₃(ζ₅)−Li₃(ζ₅⁴) = (8/125)π³i, Li₃(ζ₅²)−Li₃(ζ₅³) = (4/125)π³i, and 100·Re Li₃(ζ₅^{1,2}) = −24ζ(3) ± 25√5·L(3,χ₅). So in ℂ the four values span Q⟨ζ(3), √5L(3,χ₅), iπ³⟩ with exactly one integer relation found, [1,−2,2,−1] (rank 3, not 2, unless ζ(3), √5L(3,χ₅), π³ are Q-dependent; none found with coefficients ≤ 10¹⁰). Modulo P₂ (which kills iπ³) rank 2 is a transcendence statement (period conjecture), open. In K-theory the cyclotomic elements span K₅(Q(ζ₅))⊗Q, rank r₂ = 2 (Beilinson, Deligne; Huber–Wildeshaus 1998), and Zagier's conjecture in weight 3 is Goncharov's theorem. So the "reduced target" is either known (motivic) or a period conjecture (numbers); "discharges Goncharov's conjecture" overclaims. Lean: `li3 : Fin 4 → V` is free. | Retitle/relabel (deprecated note on the overclaim); keep the Lean class, note it is not tied to Li₃. |
| conj:spectral-normal-form | FALSE (parts) + KNOWN-THEOREM (rest) | Eigenvalues of a matrix with entries rational in ε are algebraic, not rational, in ε: [[0,1],[ε,0]] has eigenvalues ±ε^{1/2}. By Newton–Puiseux they are Puiseux series, so ord_ω ∈ ℚ always: the "faster than polynomial", "transfinite ⇒ transcendental" and "(−2ω, −ω)" branches are empty under the block's own hypotheses. Item 1 (closure iff infinitesimal) is a definition. Hecke check verified: q+q⁻¹−2 = ε²/(1+ε), ord −2. | Deprecate parts 2–4; keep item 1 + Puiseux as a remark. |
| conj:surreal-limit-transfer | KNOWN-THEOREM for K = No | An ω-evaluation with all the listed properties exists: take a non-principal ultrafilter U on ℕ; ℝ^ℕ/U is a real-closed field of size continuum; it embeds over ℝ into No (Ehrlich's universality / No is η_On-saturated). The composite is a ring map, sends eventual ≤ to ≤ (U contains cofinite sets) and convergent sequences to ε-neighbours of their limit. Robinson 1966; Ehrlich 2012. The derived theorems in Lean are correct. On the abstract `SurrealBase` interface it is a hypothesis class, not a conjecture. | Relabel as proposition for No (citations); keep the class as the interface hypothesis. |
| conj:vacuum-epsilon | NOT-A-CONJECTURE + VACUOUS-LEAN | "Geom(○) = ε" is a choice of normalisation; "every surreal QOU satisfies it with some ε" and "st recovers 0" are immediate. Item 4 (ω·ε = 1) makes the outcome depend on an unspecified infinite multiplier. Lean: `residual = 0` placeholder. | Relabel as definition/remark. |
| conj:wenzl-positivity-implies-aether-positivity | FALSE (bridge step) + VACUOUS-LEAN | The block's key step "every Frobenius algebra in a unitary C*-tensor category is automatically positive" is false: in Hilb, A = ℂ⊕ℂ with counit ε(x,y) = x − y is Frobenius (pairing non-degenerate) but ⟨a*, a⟩ = \|x\|² − \|y\|² is indefinite. Positivity holds for Q-systems (Δ = μ†), which is a property of the aether to be proved, not a consequence of Wenzl. Wenzl/Kazhdan–Wenzl unitarity for q > 0 is correct. Lean: opaque-Prop implication shell. | Deprecate the bridge; restate as "the aether is a Q-system in Rep U_{q₀}(sl₂)". |

### q-geometric-langlands (10)

| Label | Verdict | Reason | Action |
|---|---|---|---|
| conj:mirror-3d-3d-correspondence | INTENT-MISMATCH (expected false) + KNOWN-CONJECTURE | The 3d–3d correspondence (Dimofte–Gaiotto–Gukov) is a physics conjecture. Its perturbative series is the expansion around the **hyperbolic** flat connection (trace field ℚ(i) for the Borromean rings, prefactor e^{Vol/ħ}); a Markov-trace coefficient at q → 1 is a Vassiliev-type invariant from the **trivial** connection. Matching the h⁴ coefficient −3/4 to a "4-loop" coefficient compares expansions around different flat connections. Lean: two free sequences with the match stipulated. | Deprecate the coefficient match; keep the DGG citation as context. |
| conj:modular-s-transform-q-q-tilde | NOT-A-CONJECTURE | Hecke quantities are Laurent polynomials in q, entire in τ, so "analytic continuation is well-defined" is trivial; a duality f(q) ↔ f(q̃) holds only for special objects with a transformation law (e.g. the 4₁ Kashaev invariant, Garoufalidis–Zagier), not "every Hecke quantity". The Lean lemmas (\|e^{2πiτ}\|<1 ⟺ Im τ>0; q₀ > 1 not in ℍ; q₀⁻¹ is) are correct. | Relabel remark; name the specific quantum-modular objects instead. |
| conj:q-gl-classical-limit | FALSE (as stated) + UNFORMALIZED | The classical target is wrong: D-mod(Bun_G) ≃ QCoh(LocSys) is false for non-abelian G (Arinkin–Gaitsgory 2015 need IndCoh_Nilp). The corrected statement is now a theorem (Gaitsgory, Raskin and coauthors, 2024, de Rham setting). "Beilinson–Drinfeld equivalence" misattributes it. lim_{q→1} of a family of ∞-categories is undefined. Lean: free Props. | Fix the target to IndCoh_Nilp and cite the proof (needs a note; text edit proposed, not made). |
| conj:q-geometric-langlands | UNFORMALIZED + same QCoh error | Bun_{G_q}, D_q-mod and LocSys_{Ǧ_q} are not defined. The former Lean class `QGeometricLanglandsConjecture` was provable outright (`langlandsFunctor := eigenvalue`); #11017 already removed it, and the block now has no `lean.ref`. | Keep as programme in the speculations paper. |
| conj:q-gl-fiber-functor | FALSE (uniqueness) | "Connected by a unique natural isomorphism": automorphisms of a fibre functor form the group itself (Aut^⊗(ω) ≅ Ǧ), so the isomorphism is unique only up to Ǧ. Lean: free carriers; witness `Equivalence := Unit`, `compatible := True`. | Retire "unique"; state as torsor. |
| conj:q-gl-kummer-filtration | FALSE (indexing) + UNFORMALIZED | μ₁ ⊂ μ₂ ⊂ μ₃ … is not a chain (μ₂ ⊄ μ₃); μ_m ⊂ μ_n iff m \| n, so the filtration is indexed by divisibility. "n-divisible monodromy in End" is undefined. Lean: free carriers; witness `LocSys := Unit`, `χ := 0`, lifting defined as `n ∣ 0`. | Fix indexing in a note. |
| conj:q-oper-hecke | KNOWN-THEOREM (classical) + UNFORMALIZED (q) | Classically, Beilinson–Drinfeld construct Hecke eigensheaves from opers. The q-version's objects are undefined. Lean: free carriers; witness `QOper := Empty`. | Cite BD for q = 1; keep q-version open. |
| conj:quantum-langlands-dual | KNOWN-THEOREM (type A) + FALSE (item 3) | The type-A isomorphisms T ↦ −q⁻¹T and T ↦ T⁻¹ are classical (proved for all n in #9760). Item 3: the finite Iwahori–Hecke algebras of B_n and C_n are the same algebra (same Coxeter group, parameters swapped), so Langlands duality gives no new finite Hecke algebra; it does for affine Hecke algebras. Item 2 is not precise. "Matter = Langlands-dual antimatter" is interpretation. | Restrict item 3 to affine Hecke; relabel the type-A part as proposition. |
| conj:tannaka-krein-isomorphism | UNFORMALIZED + KNOWN-THEOREM (reconstruction) | Once Rep_loc(A) is shown rigid abelian monoidal with an exact faithful fibre functor, Tannaka reconstruction (Deligne; Ulbrich for Hopf algebras) gives Rep_loc(A) ≃ Comod(coend τ). The real open content is H_ξ ≅ coend(τ). Lean: free categories, `isTannakaKreinDual_refl` already shows triviality. | Restate as "H_ξ ≅ coend(τ)". |

### stochastic-mechanics (5)

| Label | Verdict | Reason | Action |
|---|---|---|---|
| conj:graded-baer-star-Hq | FALSE (internal contradiction) | For nested pieces G⁽⁰⁾ ⊆ G⁽¹⁾ with Σᵢ p₀ⁱ = id on G⁽⁰⁾, Σⱼ p₁ʲ = id on G⁽¹⁾ and p₀ⁱp₁ʲ = 0, any x ∈ G⁽⁰⁾ satisfies x = (Σp₀)(Σp₁)x = 0. G⁽⁰⁾ is a field per the block, so non-zero: contradiction. Lean: `orthogonal_projection_systems_degenerate`. Lean carrier `GradedBaerStarHq` has free `IsProjection`. | Retire the projection-system form; the Baer-* per piece can be kept as a separate claim. |
| conj:joint-galois-braid-figure-8-verified | ALREADY-RETIRED (label stale) + FALSE off the centre | Status note 2026-11-21 says demoted, but the label is still `conj:`. (A 2026-11-28 note on main adds a generator-trace bar sign flip, consistent with this row.) On central idempotents conjugation is trivial, so commutation is empty; on the block H₄e_λ, bar∘c_{T_s} = c_{T_s⁻¹}∘bar ≠ c_{T_s}∘bar (bar(T_s) = T_s⁻¹), so the two actions form a semidirect product, not a commuting pair. | Add deprecated note with this; label change needs the KG regen. |
| conj:lusztig-canonical-basis-q-eq-1 | KNOWN-THEOREM + INTENT-MISMATCH | KL basis specialises at q = 1 to a basis of ℤ[S_n] and P_{y,w}(1) ≥ 0 (Kazhdan–Lusztig 1979; positivity: Beilinson–Bernstein, Brylinski–Kashiwara; Elias–Williamson 2014). Misstatements: KL polynomials are change-of-basis coefficients, not structure constants; Kashiwara crystals belong to U_q(g), not to H_n(q). | Relabel proposition with citations; fix the two misstatements. |
| conj:reverse-limit-q-to-infinity | KNOWN-THEOREM (algebraic fragment) | Since the inventory, main proved the all-n 0-Hecke boundary fragment (`HeckeReverseLimitZeroHeckeDuality`, qou-cj01), consistent with this row. With (T−q)(T+1) = 0, q → 0 gives the 0-Hecke algebra; rescaling T′ = T/q gives (T′−1)(T′+q⁻¹) = 0 → 0-Hecke again at q → ∞. Both limits are H_n(0), related by T ↦ −1−T (Norton 1979). The Lean identity is a polynomial identity. "Categorical duality" and the matter/antimatter reading are not precise. | Relabel proposition (fragment) + remark. |
| conj:wigner-axiom | FALSE under the f.d. reading + VACUOUS-LEAN | If Ad is the finite-dimensional adjoint module V(2): at generic q the quantum Casimir acts on k and V(2) by different scalars, and a central element separating two modules kills all Ext between them, so H^n(U_q(sl₂), V(2)) = 0 for all n and (W1) fails (dim 0, as Whitehead at q = 1, which the block itself cites). If Ad means the bimodule U_q itself, HH²(U_q, U_q) is infinite-dimensional territory and the statement needs the reading pinned down. Lean: Obs, H, realise are free (witness Obs = H = k). | **Resolved 2026-12-04 (Carl's card: bimodule U_q itself).** Ad pinned to the bimodule in `def:classical-limit-obstruction` and the axiom; (W1) now reads dim HH²(U_q, U_q) = 1 and stays an open axiom. Lean still VACUOUS (free carrier). |

## Lean added

`folio/quantum-observable-universe/lean/QOU/Observations/ConjectureAuditChunkS.lean`
(standalone module, imports `QOU.Observations.StandardPart` and Mathlib only).
`scripts/lean-verify.sh` exit 0, sorry-free; `#print axioms` on all four shows only
`propext`, `Classical.choice`, `Quot.sound`. The `StandardPart` and `Basic` oleans were
rebuilt from current source first (`scripts/lean-verify-cone.sh`), because the restored
cache predated `SurrealBase`.

- `natCast_le_infinitesimal_eq_zero`: in an ordered field, `n ≤ ε < 1` forces `n = 0`.
- `realShift_infinitesimal_eq_zero`: if `δ` and `ofReal r + δ` are infinitesimal then `r = 0`.
- `orthogonal_projection_systems_degenerate`: two mutually orthogonal families each acting as the identity on `x` force `x = 0`.
- `no_cell_nimber_bijection_n1`: no bijection from any quotient of `S₁` onto `p ≥ 2` points.

Each carries a docstring saying in words what the Lean says.

## Numerics

`computations/audits/chunk_s_li3_zeta5.py` (mpmath, 60 dps, PSLQ; no witness written)
reproduces the Li₃(ζ₅ᵏ) relations and the 8G / 4G volumes quoted above.

## Literature

Cited in the rows: Robinson 1966 and Ehrlich 2012 (ultrapower and universality of No);
Queffélec 1998 (transcendence of the Thue–Morse continued fraction); Khinchin's
bounded-partial-quotient question for algebraic numbers of degree ≥ 3 (open);
DiMuro, *On On_p* (odd-characteristic nimber fields); Kazhdan–Lusztig 1979,
Beilinson–Bernstein, Brylinski–Kashiwara, Elias–Williamson 2014 (KL basis and positivity);
Norton 1979 (0-Hecke algebra); Beilinson, Deligne, Huber–Wildeshaus 1998 (cyclotomic
elements span K_{2n−1}(ℚ(ζ_N))⊗ℚ) and Goncharov 1995 (Zagier's conjecture, weight 3);
Arinkin–Gaitsgory 2015 (IndCoh_Nilp is needed) and the 2024 proof of the de Rham
geometric Langlands conjecture by Gaitsgory, Raskin and coauthors; Beilinson–Drinfeld
(opers and Hecke eigensheaves); Deligne and Ulbrich (Tannaka reconstruction);
Dimofte–Gaiotto–Gukov (3d–3d); Müger and Bischoff–Kawahigashi–Longo–Rehren (Q-systems);
Wenzl 1988/1990, Kazhdan–Wenzl 1993; Ekholm and Andersen–Hansen 2006 (VC for 4₁);
Garoufalidis–Zagier (quantum modularity). These were applied from standard knowledge in
this pass and not each opened from `library/`; a citation check against the library is
a follow-up before any of them enters block text.

## Decisions for Carl (not taken here)

1. ~~Wigner axiom: which Ad?~~ Answered 2026-12-04: the bimodule U_q itself, now pinned in the definition and the axiom. Under the finite-dimensional reading (W1) would be false.
2. ~~`B1HyperbolicRowsTheorem`: replace the `axiom` by a hypothesis class.~~ Already done on main on 2026-12-03 (bean `qou-zfhp`): it is now the conjecture class `B1PerRowConjecture`, with no instance. Its inputs are still `opaque` Props, so the Lean remains contentless until they are given definitions.
3. ~~Stale muon pin sentences in kashaev-surreal and casimir-first-q-correction.~~ Fixed 2026-12-04: both now say q₀ is pinned by the proton anchor (CAL-2), per the 2026-11-28 ruling.
