# Construction-history authorNotes removed from group B (me) blocks
Owner ruling 2026-12-07 15:40Z: history relative to the construction of the paper goes to fsh-guts and git history, not into paper blocks. Each entry is the note exactly as it stood before removal or rewrite.

## rem:braid-group-n-strand (`folio/quantum-observable-universe/braids-and-knots/braid-group-n-strand.ts`)

### note 2026-11-20

Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): The Lean class system enables per-$n$ extensibility, allowing downstream theorems to auto-specialise as higher dimensions are analysed.

## rem:markov-axioms-primitive (`folio/quantum-observable-universe/braids-and-knots/markov-axioms-primitive.ts`)

### note 2026-11-21

Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: break each loop): So the loop value is a **consequence** of the fibre being two-dimensional, not a stipulation.

### note 2026-11-21

Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: break each loop): The selection is forced by the dimension of the mass fibre:  - The [eigenbasis decomposition for the Feynman amplitude](#lem:feynman-eigenbasis-decomposition) already writes the row cap   $\ell(\lambda) \leq 2$ into the mass channel's own decomposition — $V$ is the   fundamental of $\mathrm{SU}_q(2)$, and the summand count $\lfloor n/2 \rfloor + 1$   is the two-row count and no other. So $y_{(1^3)} = 0$ is a restatement of the   decomposition the mass chapter uses, not an extra assumption. -

### note 2026-11-20

Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): - `lem:feynman-eigenbasis-decomposition` already writes the row cap

- Given $y_{(1^3)} = 0$, `markovWeights_eq_jones_of_threeRow_eq_zero`
  ([`MarkovTraceTLUniqueness.lean`](../lean/QOU/BraidsAndKnots/MarkovTraceTLUniqueness.lean))
  shows the faithful

### refined-framing 2026-08-09

**Convention C excised; the loop value went from stipulated to forced.** This remark previously fixed $z = 1/(q^{1/2}+q^{-1/2})$ and described it as "a stipulation of this definition, not a consequence of it" — convention C of the trace-convention registry. Under the owner ruling that excised C, the selection is derived instead: the two-row cap already in the mass channel's own decomposition gives $y_{(1^3)} = 0$, and `markovWeights_eq_jones_of_threeRow_eq_zero` then makes the faithful normalised Markov trace unique at $z = q^3/(q^2+1)$. The prose above states the forcing; that an earlier version stipulated is recorded here rather than in the paper, per §4d.

### status 

**Superseded 2026-11-20 (bean `qou-ltwg`, owner options 2 + 3).** The library file `QOU/BraidKnot/MarkovAxiomsPrimitive.lean` used to define `class MarkovTraceAxioms` with two scalar fields pinned to `1` and `markovZax u`, plus theorems of the form `∃ τ', τ' = τ·z^k := ⟨_, rfl⟩`. The class mentioned no trace and could be inhabited in one line. The theorems were tautologies, so the claimed discharge of `MarkovDisjointStabilisation` was empty.

The class and the tautologies are removed. M1–M4 are now the fields of the genuine `QOU.MathlibExt.OcneanuTrace.MarkovTrace` (a trace on a tower of algebras). Iterated stabilisation is `tr_mul_genWord`, disjoint-block multiplicativity on a braided tower is `BraidedBlockShiftTrace.tr_blockProd`, and ascending-word chain factorisation is `tr_chainWord`. All three are proved for every genuine trace. A genuine instance of that structure at `q ≠ 1` on the full Hecke tower is still missing (epic `qou-dxbw` M4).

### note 2026-11-20

Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: every chapter strict): ([Jones–Markov trace](#thm:jones-markov-trace))

## rem:mass-energy-equivalence-interpretation (`folio/quantum-observable-universe/information-theory/mass-energy-equivalence-interpretation.ts`)

### note 2026-11-20

Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: every chapter strict): One treats the electron ([electron](#rem:mass-energy-electron-check)) and the pair-creation threshold ([pair creation](#rem:mass-energy-pair-creation)) separately.

## def:atomic-mass-gb-nf (`folio/quantum-observable-universe/mass-endomorphism/atomic-mass-gb-nf.ts`)

### status 2026-12-07

Reclassified from proposition to definition (owner approved, group B pass 2): rho_K had no definition independent of the mass, so the relation defines it. The Lean def atomicMassGBNF is the mass expression M_GS(K; rho) for a given rho, which matches this block; the lean.ref name was reported missing in QA and should be checked by the formaliser.

## rem:categorical-chain-convergence-mechanisms-neutron-truncation (`folio/quantum-observable-universe/mass-endomorphism/categorical-chain-convergence-mechanisms-neutron-truncation.ts`)

### note 2026-11-15

Moved verbatim from `rem:categorical-chain-convergence-mechanisms` (owner ruling 2026-11-15: data, fits and comparisons with measurement go in remarks, not statements).

## rem:categorical-chain-convergence-mechanisms (`folio/quantum-observable-universe/mass-endomorphism/categorical-chain-convergence-mechanisms.ts`)

### status 2026-12-07

Reclassified from proposition to remark (owner approved, group B pass 2): Mechanism 1 rests on conj:archimedean-remainder-exponential-decay (now in uses[]), and Mechanism 2 claimed that linking number zero makes the trace factorise, which is false (Whitehead link). Mechanism 2 now states factorisation for split pairs, which follows from the split form of the recursive reducer, and the cross-coupling product runs over non-split pairs. The status note below that calls the mechanisms verified predates this.

### note 2026-11-21

Relocated from the block prose by the reading-order drain (qou-d4kh, owner: fix issues): Mechanism 1 opened "Per the [exponential decay of the archimedean brane-tower truncation remainder](#conj:archimedean-remainder-exponential-decay), the truncation residual at depth $N$ satisfies:"; the dependence is now stated as the conditional banner at the start of the block.

### note 2026-11-21

Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: break each loop): from [$\mathfrak{Q}_\beta$ categorical-derivation precision ladder](#prop:q-beta-categorical-precision-ladder)

### status 

**Verified.** The two convergence mechanisms have distinct empirical signatures that guarantee finite-precision predictions from the formal infinite sum:

1. **c(K) bound (Mechanism 1):** validated by `c_k_beta_decay_witness.py` — each rung's residual sits well within the ceiling.
2. **Linking-number locality (Mechanism 2):** factorisation for two unlinked braids in a higher-rank Hecke algebra is directly confirmed by the empirical test in [`probe_inter_knot_decoupling.py`](../../../computations/probe_inter_knot_decoupling.py), yielding `inter-knot-decoupling.witness.json`.

## prf:categorical-mass-markov (`folio/quantum-observable-universe/mass-endomorphism/categorical-mass-markov-proof.ts`)

### note 2026-12-07

Proof rewritten to prove the current statement (mass as a definition on H_n/rad; quotient, non-degeneracy, three-row radical, no bialgebra counit, framing-corrected Markov invariance). The former three-step chain (Step 1: mass integrand = identity under the hypothesis int_A = counit; Step 2: Jimbo/Turaev realisation; Step 3: mass = trace of cycle; Scope item 3 on the Drinfeld-Kohno/KZ holonomy at real q0 via Kohno Thm 1.2.8, 2.2.4 and Remark 1.3.14) argued from int_A = epsilon, which the statement now excludes (QOU.SchurWeyl.MarkovQuotientCounit.no_algHom_eq_quotTrace). The KZ holonomy discussion belongs with prop:drinfeld-kohno-theorem; recover it from git history of this file at qou bfcf998. Lean: TraceQuotGeneric.traceRadicalIdeal_eq_ker, traceQuotEquiv; MarkovQuotientCounit.wtrace_not_multiplicative, no_algHom_eq_quotTrace, singleLevelMass (sorry-free); MassTraceMarkovClass.holTrace_eq_of_markovEquiv for the class invariance.

### note 2026-11-20

Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): Step 1 in `QOU.Torsion.MassTraceIdentity`, Step 2 in `QOU.Torsion.MassTraceMarkov`, on top of the Markov-trace arc `QOU.IwahoriHecke.{QTraceCyclic, MarkovPeel, NegativePeel, MarkovNormalized}`. The descent to braid classes is proved in `QOU.Torsion.MassTraceMarkovClass`: on

 (`QOU.QBeta.TemperleyLiebTower`, §T4). That

 (`QOU.Mass.KZUnitModulusPrune.exp_I_ne_real_gt_one`, proved). The real

### refined-framing 2026-08-09

**Convention change, 2026-08-09 (owner ruling; bean `qou-wgta` item 19).**
This table published **convention C** ($z = 1/(q^{1/2}+q^{-1/2}) \approx 0.499$),
which has been excised. Measured at the proton pin $q_0 =
1.1099785827513808\ldots$, 12 significant figures:

<!-- literal-source: C column is preserved history, no producer (qou-ft3p) -->
| quantity | convention C (was) | convention D (now) |
|:---|---:|---:|
| $z$ | $0.499320334184$ | $0.612688037146$ |
| $z^2$ | $0.249320796129$ | $0.375386630862$ |
| $hz^2+z$ | $0.551443414318$ | $0.691166478358$ |
| $4_1$ | $0.182304485938$ | $0.280195642273$ |

The **convention-C column has no producer by design**: C was excised by the
owner ruling of 2026-08-09, so nothing in the repo computes it and no
witness can carry it. The **convention-D column is witnessed** by
`computations/markov/markov-trace-canonical.witness.json` (6 assertions at
$10^{-40}$) — the script this note already names below as the reproducer,
which until now emitted no witness at all (bean `qou-ft3p`).

$h$ is convention-independent. The $4_1$ closed form is new here: it was
"(see witness)", and the witness held the C value. Reproduce with
`python3 computations/markov/markov_trace_canonical.py`, whose prop-table
check now gates at $10^{-40}$ rather than $10^{-9}$.

### note 2026-11-20

Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: every chapter strict): ## Role in the unified mass formula

This proposition supplies the $k = 0$ stratum of the curvature-rank decomposition ([unified mass formula](#conj:unified-curvature-rank-mass-formula)): $\mathfrak{m}^{(0)}_{q,\mathcal{K}}(1) = |\!\int_A\! \rho(\beta_\mathcal{K})|$ is the descended Frobenius integral, equal to $E_\infty^{0,*}$ of the GB spectral sequence.

The integral $\int_A \rho(\beta_\mathcal{K})$ is **vortex-specific**, distinguishing $\varrho_{\mathfrak{p}}$ from $\varrho_{\mathfrak{n}}$ and capturing fine isotope variations. The vortex-independent constant offset is the Frobenius co-Casimir $m_e \cdot \tau(C_{\dim_q})$ ([Frobenius universal](#thm:frobenius-codim-universal)). The full mass is:

$$
  \mathfrak{m}_{q,\mathcal{K}}
  \;=\; \sum_{k \geq 0} \alpha_k \cdot \mathfrak{m}^{(k)}_{q,\mathcal{K}}(1)
       \;+\; m_e \cdot \tau(C_{\dim_q}),
$$

with this proposition governing the $k = 0$ component.

## rem:categorical-neutrality-saturated-shells-interpretation (`folio/quantum-observable-universe/mass-endomorphism/categorical-neutrality-saturated-shells-interpretation.ts`)

### note 2026-11-20

Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: every chapter strict): Earlier models ([atom-knot-mass-derivation](#conj:atom-knot-mass-derivation)) treated $\Phi_n$ as a local object. They required "screening" or "local trivialisation" to explain shell closure. This refactor abandons the locality assumption. It identifies

### note 2026-11-20

Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: every chapter strict): The downstream cone includes [Some functional of the Wedderburn-weighted Hoefsmit character data at $q_0$ carries nuclear shell structure](#conj:magic-numbers-from-q) and the shell-closure portion of the BW formula ([Three-invariant atomic mass formula](#thm:wedderburn-mass-formula)). Proving these requires either a derivation of this conjecture or its retention as a class-axiomatised input.

### note 2026-11-20

Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: every chapter strict): ([prop:hoefsmit-seminormal-form](#prop:hoefsmit-seminormal-form))

## rem:categorical-neutrality-saturated-shells-notation (`folio/quantum-observable-universe/mass-endomorphism/categorical-neutrality-saturated-shells-notation.ts`)

### note 2026-11-20

Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: every chapter strict): ([Hecke mass element](#def:hecke-mass-element))

## prf:explicit-central-idempotent-cross-checks (`folio/quantum-observable-universe/mass-endomorphism/explicit-central-idempotent-cross-checks-proof.ts`)

### note 2026-12-07

Lean (sorry-free): cross-checks 1, 2 and centrality are `QOU.BraidKnot.ExplicitCentralIdempotentGeneral.explicit_central_idempotent_cross_checks` (with `mulProj_eq_proj` identifying the multiplicative-J_k formula with the projector built from the additive Y_k); cross-check 3 is `IsBar.fixes_centralIdem` in `CentralIdempotentInvolution` (for every map with the bar properties; no bar map is constructed); cross-check 4 is `hashMap_centralIdem` in `CentralIdempotentSignTwist`. The statement block's inline proof and status list were removed (owner approved, group B pass 2); this block is the full argument.

## thm:explicit-central-idempotent-cross-checks (`folio/quantum-observable-universe/mass-endomorphism/explicit-central-idempotent-cross-checks.ts`)

### status 2026-11-20

**Promoted from conjecture to theorem (owner ruling, 2026-11-20: 'Go ahead and make theorem').** Label conj:explicit-central-idempotent -> thm:explicit-central-idempotent-cross-checks, files renamed from conj-explicit-central-idempotent.*. All four cross-checks are proved sorry-free in Lean for every n (ExplicitCentralIdempotentGeneral, CentralIdempotentInvolution, CentralIdempotentSignTwist). The scalar carrier ExplicitCentralIdempotentConjecture is retired (owner, 2026-11-20): its library module QOU.BraidKnot.ExplicitCentralIdempotent and the prop block's sibling .lean, its only consumer, were removed. The relocated notes below that call the cross-checks open or conditional are historical.

### note 2026-11-20

Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): That proposition is proved in Lean *conditionally* on them, with the class carrying them as an explicit instance hypothesis. Naming the conjecture as its own block is what lets the proposition's `uses[]` record the dependency, so the conditional cone is auditable from the manifest and not only from the Lean signature. | ## Status in Lean

All four cross-checks are proved, sorry-free, on the real Iwahori–Hecke algebra `QOU.SchurWeyl.Hecke`, for every $n$: | - Cross-checks 1 and 2, and centrality: `explicit_central_idempotent_cross_checks` in `QOU.BraidKnot.ExplicitCentralIdempotentGeneral`. The Wedderburn isomorphism sends each Lagrange projector to a diagonal matrix unit (`JMProjector.heckeWedderburn_symm_single`). `mulProj_eq_proj` identifies the formula above, written in the multiplicative $J_k$, with that projector. | - Cross-check 3: `IsBar.fixes_centralIdem` in `QOU.BraidKnot.CentralIdempotentInvolution`. Every map | - Cross-check 4: `hashMap_centralIdem` in `QOU.BraidKnot.CentralIdempotentSignTwist`. The sign twist

### note 2026-11-20

Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): That proposition is proved in Lean *conditionally* on them, with the class carrying them as an explicit instance hypothesis. Naming the conjecture as its own block is what lets the proposition's `uses[]` record the dependency, so the conditional cone is auditable from the manifest and not only from the Lean signature.

The carrier is the class `QOU.BraidKnot.ExplicitCentralIdempotent.ExplicitCentralIdempotentConjecture`, whose field states cross-check 2 — the one downstream Lean consumes — quantified over every partition of every $n$, so it is a claim about the whole construction and not about one $\lambda$. **No instance of the class exists anywhere in the corpus**, which is the correct representation of an unproved primary conjecture: an instance would assert the statement, not prove it.

The `J_k` diagonal action that the interpolation argument rests on is itself established — [`prop:jucys-murphy-central-elements-qou`](#prop:jucys-murphy-central-elements-qou) gives

## Scope of the Lean carrier

The class carries the **interpolation-theoretic inputs**

Cross-checks 1, 3 and 4 (sum-to-identity, self-adjointness, bar-pairing) are
stated above but are still not encoded — they have no downstream consumer yet.
Orthogonality is now encoded, at the projector level, because idempotency needs
it. The class has **no instance**: the conjecture is open.

### refined-framing 2026-11-20

**Owner ruling (option C, live structured choice, 2026-11-20): the star is named as two involutions, and all four cross-checks are now proved for every n (bean qou-2150).** Cross-check 3 now reads: the bar involution (sigma -> sigma^-1, q -> q^-1) fixes every e_lambda (`IsBar.fixes_centralIdem`). Cross-check 4 now reads: the sign twist (sigma -> -sigma^-1) sends e_lambda to e_lambda' (`hashMap_centralIdem`, a constructed map). The statement now takes the inner product over all contents |d| <= n-1, the well-defined form of the prop block; it had read 'over the boxes of lambda'. Ground field: any characteristic, generic q (char-0 hypothesis removed 2026-11-20). The block kind is still `conjecture`, and `lean.ref` still names the old scalar carrier; promotion is an owner call.

### caveat 2026-11-20

**Cross-check 4 is false at n = 2 for the bar involution, and the boxed formula here is not well defined.** (a) `QOU.BraidKnot.ExplicitCentralIdempotentHecke.bar_fixes_eTriv`, sorry-free: any tau-semilinear ring endomorphism of H_2(q) with sigma -> sigma^-1 and q -> q^-1 fixes e_(2), and e_(2) != e_(1,1), although (2)' = (1,1). `hash_swaps_eTriv`: the linear involution sigma -> -sigma^-1 is the one that pairs lambda with lambda'. This block never defines the star, so which involution is meant is an owner call. (b) This block's product runs over the boxes of lambda; boxes on one diagonal share a content, so a factor can have a zero denominator (lambda = (2,2)). The prop block's formula, a product over all contents |d| <= n with d != c(T(k)), is well defined, and it is the one proved in `ExplicitCentralIdempotentGeneral`. Bean qou-2150.

### status 2026-11-20

**Cross-checks 1 and 2, and centrality, are now PROVED for every n (bean qou-2150).** `QOU.BraidKnot.ExplicitCentralIdempotentGeneral.explicit_central_idempotent_cross_checks`: at generic q (q != 0, not a root of unity, any characteristic) the Murphy-Lagrange elements e_lambda in the real Hecke algebra are central, idempotent, pairwise orthogonal and sum to 1. `mulProj_eq_proj` shows that the boxed formula in the multiplicative J_k equals the corpus' additive-JM projector, and `heckeWedderburn_symm_single` (JMProjector) maps that projector to the matrix unit E_TT. Sorry-free; axioms propext, Classical.choice, Quot.sound. Still OPEN: cross-checks 3 and 4 (self-adjointness and bar-pairing under the bar involution). Primitivity is not stated in Lean. `lean.ref` still names the old scalar carrier; re-pointing it waits on the owner.

### status 2026-11-20

**Re-statement on the real Hecke algebra started (owner ruling D2, 2026-11-20; bean qou-2150).** The current carrier `ExplicitCentralIdempotentConjecture` states the conjecture about an opaque scalar in a commutative ring, so no proof can be written against it. New module `QOU.BraidKnot.ExplicitCentralIdempotentHecke` builds the Murphy-Lagrange projectors in `QOU.SchurWeyl.Hecke` from the Jucys–Murphy elements `qJM`. It proves the n = 2 case sorry-free (`murphyLagrangeComplete_two`): the projectors for shapes (2) and (1,1) are idempotent, orthogonal and sum to 1, for q*qi = 1 and q^2 != qi^2. The general statement over all standard Young tableaux is not yet written, so `lean.ref` still names the old carrier, and the conjecture stays open.

### refined-framing 2026-09-04

**This replaces an earlier encoding that violated AGENTS.md §3b-cond item 5.**
Until 2026-09-04 the class had a single field whose type *was*
[`prop:explicit-central-idempotent`](#prop:explicit-central-idempotent)'s
conclusion, discharged by a bare projection `exact hi.idempotent lam h` — so
the "conditional theorem" proved nothing modulo the class. Caught by the
`--item5` mode of `scripts/conditional-on-class-hypothesis-audit.ts`; the fix
was to axiomatise what interpolation actually supplies and let the theorem
compose it.

### note 2026-09-04

Registered to close bean `qou-1bua`. The class `ExplicitCentralIdempotentConjecture` had been declared **only** inside the sibling `.lean` of `prop:explicit-central-idempotent`, with no `conj:` content block anywhere in the corpus. The Lean was honest -- the proposition carries the class as an explicit instance hypothesis (AGENTS.md ss3b-cond item 2) -- but item 4 asks that `uses[]` name the conjecture so the conditional dependency is auditable from the manifest, and there was no label to name. `conjectural-propagation-audit.ts` reads `uses[]`, so the proposition presented as a plain proposition with an EMPTY conjectural cone: the audit could not see the gap, in the opposite direction from the item-2 blindness measured in the same PR. This block supplies the label; the class moved to the library module `QOU.BraidKnot.ExplicitCentralIdempotent` so that both blocks name one declaration rather than two copies (a sibling `.lean` cannot import another sibling). No sibling `.lean` here, per ss0a 'no shadowing stubs' -- the ref resolves to the library declaration. Per ss3b-tax this is a PRIMARY conjecture (its signature binds no other conjecture class) and correctly has NO instance; do not fabricate one. **Re-encoded the same day**: the class first carried a single field equal to the downstream conclusion, discharged by a bare projection -- a ss3b-cond item-5 violation, caught by the --item5 mode of scripts/conditional-on-class-hypothesis-audit.ts. It now carries the interpolation inputs (per-tableau projectors, idempotent and pairwise orthogonal, summing to e_lambda) and the theorem DERIVES idempotency from them.

### note 2026-11-20

Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: every chapter strict): The form above, over all contents $|d| \le n - 1$, is the one in [Explicit central primitive idempotents $e_\lambda$ via Jucys–Murphy elements](#prop:explicit-central-idempotent).

## prop:explicit-central-idempotent (`folio/quantum-observable-universe/mass-endomorphism/explicit-central-idempotent.ts`)

### note 2026-11-21

Relocated from the block prose by the reading-order drain (qou-d4kh, owner: fix issues): The "Significance" section, which stated a claim conditional on a later conjecture, was removed whole: ## Significance

The element $e_\lambda$ serves as the explicit, computable generator of the period class assigned to cell $\lambda$. Under [GS-depth $\leftrightarrow$ Goncharov period-depth correspondence](#conj:gb-depth-period-correspondence) and [Iwahori--Hecke algebra $H_n(q)$ is a Baer-*-ring at generic $q$](#prop:hecke-baer-star-generic), the class

$$
  \tau_{\mathrm{arch}}\bigl( e_\lambda \cdot \mathrm{Li}_2^q(z) \bigr)
  \;\in\;
  \mathcal{P}_2 / \mathcal{P}_1
$$

forms a Bloch-regulator period computable to arbitrary precision. For the figure-$8$ knot ($\lambda = (2,2)$, $z = \zeta_6$):

$$
  \tau_{\mathrm{arch}}\bigl( e_{(2,2)} \cdot \mathrm{Li}_2^q(\zeta_6) \bigr)
  \;=\; 2\,\mathrm{Cl}_2(\pi/3)
  \;=\; \mathrm{Vol}(S^3 \setminus 4_1).
$$

### note 2026-11-20

Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): **Proposition (conditional on [`conj:explicit-central-idempotent`](#conj:explicit-central-idempotent)).**

The statement below is proved in Lean *conditionally* on the
Lagrange-interpolation cross-checks, which are axiomatised as the class
`ExplicitCentralIdempotentConjecture q` and are **open**: no instance of
that class exists anywhere in the corpus. The four cross-checks
(sum-to-identity, orthogonality, self-adjointness, bar-pairing) are the
conjectural input; everything downstream of them is machine-checked.

([`prop:jucys-murphy-central-elements-qou`](#prop:jucys-murphy-central-elements-qou))

It is standard in implementations like SageMath's `IwahoriHeckeAlgebra` and the local `pyhecke-native` module.

### status 2026-11-20

The idempotency this block proves conditionally is now proved unconditionally, at generic q, on the real Hecke algebra: `QOU.BraidKnot.ExplicitCentralIdempotentGeneral.centralIdem_idem`, together with centrality, orthogonality and sum-to-1 (`explicit_central_idempotent_cross_checks`). Sorry-free, in any characteristic. The block's `lean.ref` names `centralIdem_idem`. The conditional theorem over the scalar carrier `ExplicitCentralIdempotentConjecture`, and the carrier itself, were retired 2026-11-20 (owner); the relocated note above that calls this block conditional is historical.

### note 2026-09-04

**CORRECTION 2026-09-04: this note previously claimed ss3b-cond is satisfied on ALL FIVE items. That is WRONG on item 5, and I wrote it earlier the same day.** Item 5 forbids the class from carrying the block's own conclusion: `ExplicitCentralIdempotentConjecture` has exactly one field, `idempotent`, whose type IS this block's conclusion universally quantified, and `explicit_central_idempotent_via_murphy` discharges it by `exact hi.idempotent lam h` -- a bare projection, which is the self-assuming shape item 5 names. The defect is PRE-EXISTING (the class and the projection both predate this work); what was mine was asserting compliance without checking item 5. **FIXED the same day.** The class now carries the interpolation inputs -- an index type of standard tableaux, a projector per tableau, and the three properties `proj_idem`, `proj_orth` and `centralIdempotent_eq_sum` -- and the theorem DERIVES idempotency: expand the square, kill the off-diagonal terms by orthogonality, collapse the diagonal by idempotency of each projector. No field carries the conclusion, so item 5 is satisfied and the --item5 evidence mode confirms it. Item 4, which this note was originally about, IS closed.** Item 2 was already met -- the Lean theorem `explicit_central_idempotent_via_murphy` carries its conjectural input as an explicit instance hypothesis `[ExplicitCentralIdempotentConjecture q]` -- and item 3's conditional banner is on the .md. Item 4 asks that `uses[]` name the conjecture, and until 2026-09-04 there was no label to name: the class was declared only in this block's own sibling `.lean` and had no `conj:` content block anywhere in the corpus. So `conjectural-propagation-audit.ts`, which reads `uses[]`, saw an EMPTY conjectural cone and this block presented as a plain proposition -- the opposite blindness direction from the item-2 gap measured in the same PR, and invisible to the same audit. Closed by registering `conj:explicit-central-idempotent` and adding it to `uses[]` above. The class itself moved to the library module `QOU.BraidKnot.ExplicitCentralIdempotent` so that the two blocks name ONE declaration: a content-block sibling `.lean` cannot import another sibling, so leaving the class here would have forced two independent copies -- the divergence shape recorded in docs/audits/2026-09-03-sibling-lean-compile-sweep.md. Still verified: **no instance of the class exists** anywhere, correct per ss3b-tax for an unproved primary conjecture.

### note 2026-11-20

Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: every chapter strict): ([Hoefsmit seminormal matrices as $R$-matrix evaluations in $H_n(q)$](#prop:hoefsmit-seminormal-form))

### note 2026-11-20

Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: every chapter strict): ([Canonical q-deformed Wedderburn-block weight $\tilde w_\lambda$ and named scalings (BW, LP for all $\lambda$)](#prop:wedderburn-weight-canonical))

### note 2026-11-20

Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: every chapter strict): This is numerically verified in [Bring figure-8 volume as depth-2 grouplike value (50-digit numerical witness)](#conj:bring-figure-eight-depth-2-witness).

### note 2026-11-20

Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: every chapter strict): ([Elementary symmetric polynomials in Jucys–Murphy elements are central in $H_n(q)$ with closed-form spectrum on each Wedderburn block](#prop:jucys-murphy-central-elements-qou))

## prop:hecke-baer-star-generic (`folio/quantum-observable-universe/mass-endomorphism/hecke-baer-star-generic.ts`)

### note 2026-12-07

Statement restated (owner approved): the involution is now the antilinear anti-involution sigma_i -> sigma_i^{-1} over a field with an involutive automorphism sending q to q^{-1}; hypotheses (P) properness and (S) semisimplicity are named; the old Step 1 (bar swaps e_lambda with e_lambda') was false and is gone; the converse 'Baer-* fails exactly where non-semisimple' is dropped, and the failure-locus section now only describes where (S) holds. The Lean declaration not_hecke_baer_star_generic_sketch is a refutation of an over-general sketch and does not state this proposition; baerStarRing_matrix_rclike covers matrix blocks with conjugate transpose only. The formaliser should prove: finite-dimensional semisimple algebra with proper antilinear anti-involution is Baer-*.

### caveat 2026-11-29

The Lean declaration not_hecke_baer_star_generic_sketch proves that $2\times 2$ matrices over $\mathbb{Z}/2$ with the trivial involution do not form a Baer-*-ring, refuting an over-general sketch; that $H_n(q)$ with the bar involution is a Baer-*-ring for generic $q$ in characteristic $0$, and the failure-locus characterisation, are not formalised.

### status 2026-11-20

Matrix-block step proved for a positive star: `baerStarRing_matrix_rclike` shows M_n(k) with the conjugate transpose is Baer-* for every RCLike field k (R or C), using the orthogonal projection onto the complement of the column span. Sorry-free; axioms propext, Classical.choice, Quot.sound. The proposition itself is still open: it also needs a *-isomorphism from H_n(q) onto a sum of matrix blocks that carries the bar involution to the conjugate transpose, which is not formalised. Beans qou-n2un, qou-jgp2.

### caveat 2026-11-15

The Lean sketch theorem rested on an axiom that was false: it claimed M_d(R) is Baer-* for every field R with every star structure. Over F_2 with the transpose, M_2(F_2) is not Baer-*. The axiom and theorem were removed; the link points at the refutation. The prose claim needs a positive star (e.g. complex conjugation); open in Lean, bean qou-n2un.

## prop:light-nuclei-a2-bond-tail (`folio/quantum-observable-universe/mass-endomorphism/light-nuclei-a2-bond-tail.ts`)

### status 2026-11-22

Proved in Lean, sorry-free, over any field with 2 ≠ 0: `proton_free`, `neutron_free`, `bond_into_proton`, `bond_into_neutron`, `bond_into_proton_vanishes`, `bond_into_neutron_vanishes`, plus the evaluator lemmas `ME_eq_P` and `tail_eq_trWord`, and the reduction from the full A = 2 word to the four-strand tail (`a2_reduce`, giving `a2_bond_into_proton` and `a2_bond_into_neutron` on the Hecke tower for any first nucleon in H₃). Also proved, over any commutative ring at every z and h: `towerTr_shift_commutator`, tr(Y↑(σ₀σ₁ − σ₁σ₀)) = 0 for every Y on strands ≥ 1 (the h² step). Not formalised: the identification of the h² part of V³ − 1 with that commutator (probe `bond_structure_probe.py` (a)), and the leading-order coefficients (1 − z²)/2 and (1 − z²)/z, which are read off the identities by hand. The same identities were first measured with `computations/probes/light_nuclei_a2_a3/bond_generic_z_probe.py`. Issue #9039.

## prop:markov-trace-antipode-polynomial-symmetry (`folio/quantum-observable-universe/mass-endomorphism/markov-trace-antipode-polynomial-symmetry.ts`)

### note 2026-12-07

Statement restricted to the polynomial identity (owner approved). Removed from the statement: the claimed equivalence with tr_M(B_p)(1/q) = -tr_M(B_p)(q), which rests on the unproved identification of tr_M(B_p) with p(q)/(12 q^10); the 'Categorical interpretation' section, whose Hopf-antipode descent and S^2 acting as q <-> q^{-1} claims are false; and the generalisation conjecture built on them (see git history of this file). The Lean theorem markovTraceAntipodePolynomialSymmetry proves exactly the restricted identity.

## rem:markov-trace-axiomatic-closed-form-interpretation (`folio/quantum-observable-universe/mass-endomorphism/markov-trace-axiomatic-closed-form-interpretation.ts`)

### note 2026-11-20

Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: every chapter strict): , [Mass-formula coefficients as shadow prices of the Frobenius positivity constraints](#prop:mass-coefficient-shadow-price)

## prop:markov-trace-axiomatic-closed-form (`folio/quantum-observable-universe/mass-endomorphism/markov-trace-axiomatic-closed-form.ts`)

### status 2026-08-23

**Three numbers in this block were convention-C values printed under a convention-D declaration, and are corrected here.** The statement says `z = q³/(q²+1)` (**convention D**) and then quoted `1.63315`, `ρ_p ≈ 1124.3` and a denominator `q^{10}(q+1)^3`. Re-derived from this block's own recurrence at the proton pin, working in `v = √q` so the radicals do not distort the factorisation:

| | convention C | convention D (canonical) |
|---|---|---|
| denominator | `q⁸(q+1)` | `q⁷(q²+1)²` |
| `tr_M(σ₁⁷σ₂⁴)(q₀)` | 1.63315337744905 | 1.88431946725498 |
| `ρ_p` | 1124.30 | 974.44 |

The printed figures were the C column, 15.4 % from D. The stated denominator matched **neither** — `(q+1)` is a convention-C signature that D cannot produce (D carries one `q²+1` per Markov peel), and the exponents `q^{10}` and the cube are separately unexplained by either.

**This diagnosis was already in the sidecar and is re-confirmed, not new.** A prior agent (`agent:h00`) recorded it with the same two values — but under the criterion `trap-superlative`, a *language-trap* check. Nobody triaging language traps would act on a convention mislabel, and nobody grepping for convention problems would look there, which is presumably why it sat unfixed. Filed under the wrong criterion is close to not filed.

**The comparison claim survives the correction, and was understated.** "Matches the seminormal-derived `char_fast` Markov trace to better than 0.1 %" reads like a convention discriminator; it is not. The seminormal route takes its `y_λ` from the same three axioms, so it follows whichever `z` it is given and reproduces the closed form **in either frame** — measured at 14 digits in each, not 0.1 %. The block now says so.

**A by-product worth recording.** Solving the Markov weights at the canonical `z` returns `y_{(1,1,1)} = −1.07e-17`, i.e. exactly zero — the `y_{(1³)} = 0` that AGENTS.md records as forced by the mass fibre's row cap. That is the same fact as the convention-D Gram radical in `prop:gram-matrix-h3-symbolic`: the sign representation drops out of the trace, so the Gram form degenerates in precisely that direction. The two blocks were found separately and are one phenomenon.

## prf:markov-trace-hecke-functional (`folio/quantum-observable-universe/mass-endomorphism/markov-trace-hecke-functional-proof.ts`)

### note 2026-12-07

Moved out of the statement block's inline Proof section (owner approved, group B pass 2). The Lean formalisation proves descent directly (rel_ctx: the word trace kills each relation in every context) rather than through Ocneanu's existence theorem, and builds the knot factor from a splitting (markov_trace_eq_tau_mul_knotFactor); the narrative uses non-degeneracy of tau instead, which needs no splitting.

## prop:markov-trace-hecke-functional (`folio/quantum-observable-universe/mass-endomorphism/markov-trace-hecke-functional.ts`)

### status 2026-11-22

Proved in Lean, sorry-free (axioms propext, Classical.choice, Quot.sound): `towerTr`, `towerTr_mul_comm`, `towerTr_markov`, `towerTr_disjoint`, `towerTr_shift` (shift invariance), `towerTr_split` (tr(X·Y↑ᵐ⁺¹) = tr X·tr Y for X ∈ H_m), `towerTr_connectedSum`, `towerTr_interface`, `heckeMarkovTrace`, `heckeMarkovTrace_mul_comm`, `heckeMarkovTrace_σ`, `markovKnotFactor`, `markov_trace_eq_tau_mul_knotFactor`. Also proved: `heckeIncl`, `heckeShift`, `heckeMarkovTrace_heckeIncl` (coherence along inclusions), `heckeMarkovTrace_disjoint` and `heckeMarkovTrace_connectedSum` on the finite algebras (factor s z). Bond words: `towerTr_interfaceWord` (a block bond B gives the factor tr B), `towerTr_vertexCube_block`, `towerTr_overlapBond` and `towerTr_gammaGammaBond` (the overlapping γγ bond gives tr X · tr(V³ Y↑¹), independent of the first nucleon). This is the mechanism for the measured fact in `gamma-gamma-bond-is-pair-independent.witness.json` that μ depends only on the second nucleon. Checked 2026-11-22: the probe's trace (Σ_λ y_λ χ_λ over λ ⊢ 6, `y_lambda_su_n`, zero on three-row shapes) equals an independent exact Markov trace at z_D, proton pin, to ~3e-60 relative on W_free and W_atom for all four pairs, and μ = tr(V³·Y↑¹)/tr Y holds exactly. The probe's layout (bond appended after both nucleons) is `towerTr_overlapBond_appended` with m = 2. The independent trace was not ported line by line from `trWord`; both satisfy the Markov axioms, so they agree by `markovTrace_unique`.  Added 2026-11-22: `towerTr_gapBond` and `towerTr_singleGapBond` (a bond entering both nucleons through at most one interface letter a + bσ_m gives (a+bz)·tr(xA₁A₂)·tr(YC₁C₂)), the cross-ratio identities `towerTr_gapBond_crossRatio`, `towerTr_singleGapBond_crossRatio`, `towerTr_free_crossRatio` (μ_pp μ_nn = μ_pn μ_np), and `not_both_lt_one_of_crossRatio` (with all μ > 0, pn and np cannot both bind while pp and nn do not). The γγ chain: `ggChain`, `towerTr_ggChain` (tr = tr N₀ · ∏ tr(V³·N_j↑¹)), `he4_ggChain_word_eq`, `towerTr_he4_ggChain_word`, `he4_ggChain_trace_difference`. Binding-half readings (namespace `QOU.BraidKnot.BindingHalf`): `binding_eq_pair_wordDifference`, `pair_isTrace_iff_central`, `convolve_eq_pair`, `convolve_isTrace_iff`, `hecke_convolve_isTrace_iff`, `markov_free_pairing`, `markov_binding_eq_free_minus_atom_pair`. Probes: computations/probes/he4_bond_both_nucleons/, he4_closed_form/, knot_factor_binding_half/. Two interface letters: `towerTr_twoGapBond_reduce`, `towerTr_twoLetter_expand`, `towerTr_twoGap` (three product terms plus one cable term), `towerTr_twoGap_outerLeft`/`_outerRight` and their cross-ratio forms, `not_pattern_of_affine_rankOne`. Two bonds into one nucleon: `towerTr_rho2_all` (independent of bond order and of over/under transport), `towerTr_rho2_vertexCube`. Probes: he4_multi_gap_bond/, he4_crossing_remainder/. Strand reflection: `towerTr_reflect` (for a word in σ_0..σ_{n-1}, the trace is unchanged under σ_a ↦ σ_{n-1-a}), via the half-twist `garsideWord` and `garsideWord_mul_twGen` (Δ_n σ_a = σ_{n-1-a} Δ_n), `twWord_isUnit`, and cyclicity. Issue #8960.

## prf:markov-trace-recursive-reducer (`folio/quantum-observable-universe/mass-endomorphism/markov-trace-recursive-reducer-proof.ts`)

### note 2026-12-07

Lean (sibling `markov-trace-recursive-reducer.lean`, sorry-free): `markovTrace_unique` (uniqueness on positive words), `markovTrace_disjointProduct` (shared-strand law via `HeckeRel.reduce`). Not in Lean: existence of a trace for generic z (Ocneanu; cited from Jones 1987), that the computable `trWord` satisfies the strip/cyclic/Hecke/braid/far-commutation axioms, and the shift invariance used for the split form. The statement block also carries an inline algorithm, correctness sketch and a numerical table; this block is the narrative proof.

## prop:markov-trace-recursive-reducer (`folio/quantum-observable-universe/mass-endomorphism/markov-trace-recursive-reducer.ts`)

### note 2026-11-21

Moved out of the prose by the voice-leak drain (qou-d4kh, W14b, 2026-11-21): the restricted axiom set (stripping, stability and cyclicity on words of H_n, plus the Hecke quadratic, braid and far-commutation relations) is the one the Lean formalisation uses.

### status 2026-11-21

The general disjoint-product law is now proved from the restricted axioms (Lean `QOU.BraidKnot.markovTrace_disjointProduct`, sorry-free, axioms propext/Classical.choice/Quot.sound). The proof is Ocneanu's reduction, `HeckeRel.reduce`: a function on positive words that satisfies the in-context Hecke, braid and far-commutation relations and vanishes on words using the top generator at most once vanishes everywhere. The Lean form has the two clusters sharing one strand (connected sum); the split case in the statement additionally needs shift invariance of the trace, which is not formalised. Thread N2 Lean foundations.

### status 2026-11-21

`lean.ref` now points at `markovTrace_disjointProduct` in this block's own `.lean` sibling. It used to point at the library item `QOU.BraidKnot.markovTraceRecursiveReducer`, which only returned a class field that already contained the whole claim (termination, correctness and the product law). That file is removed. What Lean covers here: the disjoint-product law, proved. Not covered: termination of the actual reducer (the `_terminates` lemma is satisfied by a constant tracer and says nothing about `markov_trace_recursive.py`), the `O(ℓ(β)·n!)` bound, and correctness of its output. Bean qou-tmmt.

### status 2026-11-21

Uniqueness proved: `markovTrace_unique` shows two traces satisfying `IsMarkovTrace` with the same `z` and `h` agree on every positive word (sorry-free; axioms propext, Classical.choice, Quot.sound). This formalises the correctness of the reducer's output. Still open: a computable evaluator with a termination proof (the `_terminates` lemma remains a shape only), and existence of a trace for generic `z` (Ocneanu). Bean qou-tmmt.

### status 2026-11-21

Computable evaluator added: `trWord z h n w` expands a positive word in the Hecke basis and peels each basis element with the Markov property. It is structurally recursive, so Lean checks its termination; kernel-checked examples cover the Hecke quadratic, a braid relation, the product law and the length-power trace at q = -1. Not proved: that `trWord` satisfies the `IsMarkovTrace` axioms (existence, Ocneanu). With that, `markovTrace_unique` would identify it with the trace. Bean qou-tmmt.

### status 2026-11-21

Two of the eight axioms are proved for `trWord`: normalised (`trWord_nil`, the empty word has trace 1) and stable (`trWord_stable`, adding an unused strand leaves the trace unchanged). Both are sorry-free with axioms propext, Classical.choice, Quot.sound. Still open: strip, cyclic, embed_disjoint, hecke, braid, far_comm. Bean qou-tmmt.

### status 2026-11-21

Hecke relation (`trWord_hecke`) and far commutation (`trWord_far_comm`) proved for `trWord`, sorry-free. The proof shows that pushing a combination of basis permutations through the word is linear, then checks each relation on one permutation. embed_disjoint is a property of the shift map alone. Still open for `trWord`: strip, cyclic, braid. Bean qou-tmmt.

### status 2026-11-21

Braid relation (`trWord_braid`) proved for `trWord`, sorry-free, by the same linearity reduction and a case split on the six orders of three adjacent values. Still open for `trWord`: strip, cyclic. Bean qou-tmmt.

### status 2026-11-21

Markov stabilisation (`trWord_strip`) proved for `trWord`, sorry-free. All `IsMarkovTrace` fields now hold for `trWord` except `cyclic`. Cyclicity is the substantive half of Ocneanu existence and is open. Bean qou-tmmt.

### status 2026-11-21

Cyclicity (`trWord_cyclic`) proved for `trWord`, sorry-free (axioms propext, Classical.choice, Quot.sound). So `trWord` satisfies every `IsMarkovTrace` axiom (`trWord_isMarkovTrace`): a Markov trace exists for every z and h over any commutative ring (Ocneanu existence, `exists_isMarkovTrace`), and every Markov trace equals `trWord` (`isMarkovTrace_eq_trWord`). The proof is Ocneanu's induction on the level: a chain Markov property in context, the symmetry tr(a σ b σ) = tr(b σ a σ) from cyclicity one level down, and `HeckeRel.reduce` to cut every case down to words using the top generator at most once. Still not formalised: shift invariance (needed for the split form of the product law) and the complexity bound. Bean qou-tmmt.

### status 2026-11-22

Shift invariance (`markovTrace_shift`) and the split disjoint-product law (`markovTrace_disjointProduct_split`) proved for every Markov trace, sorry-free. Shift invariance is the shared-strand law with the empty word as α; the split form is the shared-strand law one level up plus stability. The statement's split form is no longer conditional. Still not formalised: the complexity bound. Bean qou-tmmt.

## def:mass-identity-C (`folio/quantum-observable-universe/mass-endomorphism/mass-identity-C.ts`)

### status 2026-12-07

Reclassified from corollary to definition (owner approved, group B pass 2): the realisation of the categorical mass as a multiplicative integral is posited, not derived from def:mass-identity. The formula moved here from the former proof block prf:mass-identity-C (retired to fsh-guts); the Stokes reduction is stated conditionally on the Kapranov-Yekutieli hypotheses.

### status 2026-09-06

**The sibling `.lean` backed this corollary with two false axioms.** `nonabelian_stokes` asserted `mult_integral_norm = holonomy_norm` and `categorical_equals_multiplicative_integral` asserted `categorical_mass_norm = mult_integral_norm`, over an `ArchimedeanMassData` that carries all three as independent real fields -- its only relating field, `mass_nonneg`, constrains one of them and says nothing about the others. Both fail at `⟨0, 1, 0, le_refl 0⟩`, and so did `mass_is_holonomy`, the theorem derived from them. All three are replaced by live refutations. Yekutieli's nonabelian Stokes theorem is real and the prose argument is the right one; what was wrong is that the type mentions no path, no connection and no surface, so nothing in it could ever have made the equality hold. Stating it needs the norms DERIVED from a connection and a multiplicative integral, which is a real formalisation and is not guessed at. This block's `lean.ref` points at the library structure `QOU.MassIdentityC`, not at the deleted theorem, so the ref is unaffected.

## rem:phi-n-global-section (`folio/quantum-observable-universe/mass-endomorphism/phi-n-global-section.ts`)

### note 2026-11-20

Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: every chapter strict): ([def:hecke-mass-element](#def:hecke-mass-element))

## prop:q-hecke-seminormal-character-closure (`folio/quantum-observable-universe/mass-endomorphism/q-hecke-seminormal-character-closure.ts`)

### note 2026-11-20

Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): (`h4_markov_weights_closed_form.py`, asserted at run time). Two independent
paths agree exactly — the Wenzl specialisation `y_lambda_symbolic` and that

### refined-framing 2026-11-15

Moved from prose: The earlier claim that "all three paths agree at the precision floor of their
respective layers" is **withdrawn as stated**: that agreement was measured
within convention C, and `canonical_tr_m_three_path_comparison.py` records that
the three paths do *not* all agree under D — `pyhecke` SW disagrees by orders of
magnitude and the legacy path by ~15 % — while `markov_peel`'s proton and
neutron entries were deliberately removed as unreliable (`qou-46ab`). What holds
is the narrower statement the block actually needs: bridge ≡ `markov_peel` where
both are recorded. (Bridge witness: atomic-tr-m-mpfr-50dps-proton.witness.json.)

### refined-framing 2026-09-05

**Migrated C → D, 2026-09-05** (`qou-i229` → `qou-46ab`, owner-approved:
*"refresh and migrate"*). Source: the canonical Hoefsmit + Wenzl bridge witness
`atomic-tr-m-mpfr-50dps.witness.json`, which computes these five atoms by this
block's own stated method $\sum_\lambda y_\lambda \chi_\lambda$ at
`q0Anchor: muon`.

| atom | was (convention C) | now (convention D) | ratio |
|---|---:|---:|---:|
| Proton | $1.06530622859$ | $1.14575978232$ | $1.0755$ |
| Neutron | $0.92323329717$ | $0.98774375682$ | $1.0699$ |
| Deuteron | $0.38828647155$ | $0.57517232973$ | $1.4813$ |
| Tritium | $0.10405211868$ | $0.22931014615$ | $2.2038$ |
| ${}^3$He | $0.20654085856$ | $0.40376713691$ | $1.9549$ |

The proton ratio is `qou-46ab`'s signature, established there to 50 digits:
C-frame $1.0653062286131670594$ against D-frame $1.1457597822878355047$,
$|D-C|/C = 0.0755215$.

**The anchor is unchanged.** The C table was muon-anchored — its per-atom
$D/C$ ratios match `qou-46ab`'s convention ratio at the muon pin to 8 digits
and at the proton pin only to 7 — so this is a convention migration, not a
re-anchoring. The muon pin used is the live one, the same target as the
`q₀` refresh in this pass.

**The two-column form is withdrawn, not recomputed.** The table used to print
$|\mathrm{tr}_M|$ *canonical* against *partition-sum* with a $\sim 10^{-15}$
"relative error", and that column read as a verification of the values. It was
not: it was the agreement of **two C-frame paths**, which says nothing about
which convention both are in. The character-closure identity is
convention-independent and the declaring probe verifies it on abstract braids,
so the two paths agree under D as well — but **that agreement has not been
re-measured at these five nuclei**, because the second path is `markov_peel`,
whose proton and neutron entries `qou-46ab` deliberately removed as unreliable
(`canonical_tr_m_three_path_comparison.py`). Printing a residual nobody has
measured would repeat the defect this migration is fixing.

### refined-framing 2026-09-05

**Ordering corrected 2026-09-05** (`qou-hu1f`). Earlier the same day these
values were migrated C → D from `atomic-tr-m-mpfr-50dps.witness.json` — which
was computed **2026-08-29, before** the intra-ordering owner ruling, and had
never been regenerated. The producer has now been re-run under the ruling and
the table takes its output:

| atom | grouped (superseded) | **borromean (the ruling)** |
|---|---:|---:|
| Proton | $1.14575978232$ | $0.62932842249$ |
| Neutron | $0.98774375682$ | $0.47513351767$ |
| Deuteron | $0.57517232973$ | $0.15196834396$ |
| Tritium | $0.22931014615$ | $0.02914404235$ |
| ${}^3$He | $0.40376713691$ | $0.05859625835$ |

A factor of $1.8$ to $7.9$, growing with $A$ — far larger than the convention
migration that preceded it. `atom_braid_word_3A` lays each nucleon's
confinement core down alternating, `(σ₀σ₁⁻¹)³`, because `σ₀` and `σ₁` do not
commute and only the alternating word is `β_Bor`.

Both axes are now current: **convention D** and the **borromean** ordering, at
the muon pin, all three taken from the producer rather than substituted by hand.

### refined-framing 2026-11-15

**Pin moved muon → proton, 2026-11-15** (owner-approved; the proton pin is the compute default
by the 2026-08-07 directive). The values above are read from
`atomic-tr-m-mpfr-50dps-proton.witness.json`, the same producer at `q0Anchor: proton`. The muon-pin
values in the two history notes below differ from them by about $3 \times 10^{-8}$ relative (the $\mu$–p
substrate tension), so read those notes as muon-pinned records.

### refined-framing 2026-09-06

**Corrected 2026-09-06** (`qou-fq0f`). Bullet 1 used to discriminate on
*vanishing*: that $s_\lambda(q,q^{-1})/H_q(\lambda)$ "vanishes for partitions
with three or more rows and so cannot serve as the weight". Under production
convention **D** that reason is vacuous, because $y_\lambda(q)$ vanishes there
too — see the row cap below. It was a **convention-C argument**, true when
written and left untouched by the C → D migration of 2026-08-09.

### status 

The proposition is a numerical-equality claim between three
implemented paths, all of which agree to their precision floors.
Mathematical proof: the partition-sum form is the spectral
expansion of $\mathrm{tr}_M$ in the Wedderburn–Artin basis. The
canonical Hecke character $\chi^\lambda_q$ is the diagonal of
$\rho_\lambda^q$ in the seminormal basis (Hoefsmit 1974, Mathas
1999 §3.4); $y_\lambda(q)$ is the unique Jones-Markov weight given
the Markov axioms (Wenzl 1988). Combining: the partition-sum form
identically equals the recursive Markov ascent. Numerical
verification confirms.

## prop:qbeta-canonical-markov-weights-explicit-instance (`folio/quantum-observable-universe/mass-endomorphism/qbeta-canonical-markov-weights-explicit-instance.ts`)

### note 2026-11-20

Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): The Lean class `CanonicalMarkovWeightsH3` (declared in [Per-block character closed forms for $\chi_\lambda(\Delta_{T_\beta})(q)$ over $H_3(q)$](qbeta-per-block-chi-closed-forms.md) §Extension #4) is inhabited. We construct an explicit $\sqrt q$-bearing instance:

### note 2026-08-09

**Convention C is excised by owner ruling; this instance is deliberately left on it.** The block exists to witness that `CanonicalMarkovWeightsH3` is inhabitable, and the witness it carries was built on $z(q) = 1/(q^{1/2}+q^{-1/2})$. Rebuilding it on the production $z = q^3/(q^2+1)$ would be a different construction, not a correction, and nothing downstream reads this instance's $z$ as the paper's. The prose states that scope; the ruling's date sits here per §4d.

### note 

Provenance: the `markov_parameter` $z(q) = \sqrt q/(1+q)$ and §Extension #4 landed in PR #1764. Kept in metadata (not scholarly prose) per AGENTS.md §4d.

## prop:qbeta-delta-tau-canonical-conditional-q2-minus-1-factor (`folio/quantum-observable-universe/mass-endomorphism/qbeta-delta-tau-canonical-conditional-q2-minus-1-factor.ts`)

### caveat 2026-11-24

Formalisation audit (`qou-x60n`): imports `QOU.BraidKnot.QBetaPerBlockChiClosedForms` (`CanonicalMarkovWeightsH3`), audited in `2026-09-04-conjecture-carriers-round-two.lean` (`C3`).

### note 2026-11-20

Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): Assume a concrete instance of the canonical Wenzl–Markov weights class `CanonicalMarkovWeightsH3` exists. This instance supplies weights

Here $P_\lambda(q)$ form the per-block witnesses from `chi_blocks_have_q2_minus_1_factor`.

(establishes the per-block $\chi_\lambda$ closed forms and the `CanonicalMarkovWeightsH3` class)

### note 2026-08-08

Cross-session tracking for this cluster — the open $f$-map keystone on the bridge to the $c_k$ precision ladder, and the status of the `CanonicalMarkovWeightsH3` instance — lives in `docs/coordination/1ppq-qbeta.md`. That ledger is a branch-local working note and is no longer cited from the published prose of this block, its proof, `qbeta-canonical-markov-weights-explicit-instance`, or `qbeta-delta-tau-surrogate-taylor-coefficients`.

## prf:qbeta-delta-tau-surrogate-taylor-coefficients (`folio/quantum-observable-universe/mass-endomorphism/qbeta-delta-tau-surrogate-taylor-coefficients-proof.ts`)

### note 2026-12-07

All sixteen coefficients (both frames, orders 0-7) re-checked by exact rational power-series division on 2026-12-07. Lean: `delta_tau_M_surrogate_taylor_witness` and the order-2 file `QBetaDeltaTauSurrogateOrder2.lean` (sorry-free). The catalogue concerns the stated rational function; that it is the trace difference of the nucleon words rests on the unproved per-block closed forms.

## prop:qbeta-delta-tau-surrogate-taylor-coefficients (`folio/quantum-observable-universe/mass-endomorphism/qbeta-delta-tau-surrogate-taylor-coefficients.ts`)

### note 2026-11-20

Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): [`delta_tau_M_surrogate`](qbeta-per-block-chi-closed-forms.md)

| Order $n$ | Coefficient $c_n$ | Status in Lean |

Every order is now formally proved,

The witness independently reproduces all
eight coefficients by direct series expansion, which shares no machinery with
the Lean route.

  (`delta_tau_M_surrogate` definition + order-0/order-1 proofs).


- Witness JSON:
  [`qbeta-c3-multiblock-recursion-attack.witness.json`](../../../computations/qbeta/qbeta-c3-multiblock-recursion-attack.witness.json).

### note 

Provenance: the order-0 and order-1 coefficients were proved sorry-free in PR #1764 (`delta_tau_M_surrogate_vanish_at_one`, `delta_tau_M_surrogate_hasDerivAt_one`). Kept in metadata (not scholarly prose) per AGENTS.md §4d; the audit trail is preserved without leaking PR refs into the rendered statement.

## conj:qbeta-per-block-chi-closed-forms (`folio/quantum-observable-universe/mass-endomorphism/qbeta-per-block-chi-closed-forms.ts`)

### status 2026-12-07

Reclassified from proposition to conjecture (owner approved, group B pass 2): the nucleon words B_n, B_p entering Delta_{T_beta} are not fixed, and the three closed forms were never computed from them in the seminormal representations. The former proof block prf:qbeta-per-block-chi-closed-forms is retired to fsh-guts; its algebraic checks (vanishing at q = 1, antipode pairing, ordering relation, P(1) = -1, palindromy, first-order coefficients) are kept as the Evidence paragraph.

### caveat 2026-11-24

Formalisation audit (`qou-x60n`): `2026-09-04-conjecture-carriers-round-two.lean` (`C3`) inhabits `CanonicalMarkovWeightsH3` via `(y3, y21, y111) = (1, 0, 0)`.

## conj:quantum-dilogarithm (`folio/quantum-observable-universe/mass-endomorphism/quantum-dilogarithm.ts`)

### status 2026-12-07

Reclassified from corollary to conjecture (owner approved, group B pass 2): nothing in the corpus links the transient trace tr_trans(rho, p_i) to the integral of ln_q(1+t)/t. The former proof block prf:quantum-dilogarithm is retired to fsh-guts; its termwise evaluation of the integral is kept as the Evidence paragraph.

## prop:sequential-capture-variance-factor (`folio/quantum-observable-universe/mass-endomorphism/sequential-capture-variance-factor.ts`)

### status 2026-12-03

Proved in Lean, over any commutative ring: `towerTr_sq_sub_sq` (tr(σ²) − tr(σ)² = 1 + hz − z² on the tower; the H₂ case is `ocneanuTrace_mul_defect`), `towerTr_mul_of_variance_zero` (the trace is multiplicative when z² = hz + 1) and `productDefect_eq_zero_of_variance_zero`; `pairCumulant_local` and `pairCumulant_local_above` prove the pair cumulant is unchanged by an untouched block of strands below or above the bonds, for words that split into disjoint blocks (locality for an appended nucleon; locality across an untouched intermediate nucleon is measured exactly at A ≤ 4 in `sequential_capture_locality_probe.py`; its algebraic half is proved: `rangeWord_mul_twH` and `transportedBond_comm` show a transported bond Q·V↑·Q⁻¹ commutes with the untouched block it crosses, and the Markov move that slides that block out is now proved too, for strands passing over the block and for strands passing under it: `insHom h t p` opens a gap of n + 1 strands above strand p for any `GapTransport` t, sending every crossing over the gap to its transported form P·σ·P⁻¹, and `towerTr_insHom_mul` proves tr(insHom Z · M↑ᵖ⁺¹) = tr Z · tr M for every Z and every M in H_n (via the decomposition H_{k+1} = H_k + H_k σ_k H_k, `twH_succ_le_ocSpan`); `towerTr_insHom_over_mul` and `towerTr_insHom_under_mul` instantiate it with P = σ_p⋯σ_{p+n} and P = σ_p⁻¹⋯σ_{p+n}⁻¹. The word identity is proved too: `insHom_overBond` and `insHom_underBond` show that a bond word (transport run, core V, reverse run; `bondWord`) of length j + k maps to the bond of length j + (n + 1) + k when the gap opens at p = a + j, and `towerTr_overBond_block` / `towerTr_underBond_block` give tr(long bond · block) = tr(short bond) · tr(block). That the production words of `hecke_flint.bond` have this shape is a reading of the code (gens 3i+2 … 3j−2, core at 3j−1), not a Lean statement). Not in Lean: the polynomial divisibility of the defect by 1 + hz − z², and the leading coefficient m·h⁶ of the quotient; both are exact checks in `sequential_capture_variance_probe.py`. No bound on the quotient at all orders is claimed. Issue #11084.

## rem:tau-M-asymptotic-rep-theory-interpretation (`folio/quantum-observable-universe/mass-endomorphism/tau-M-asymptotic-rep-theory-interpretation.ts`)

### note 2026-11-20

Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: every chapter strict): ([Habiro completion ≡ Gröbner–Shirshov residue spectral sum (equivalence)](#prop:habiro-residue-sum-equivalence))

## lem:topological-mass-cat-eigenspace (`folio/quantum-observable-universe/mass-endomorphism/topological-mass-cat-eigenspace.ts`)

### note 2026-12-07

Statement restated (owner approved): the *-compatibility hypothesis is replaced by (S), self-adjointness of the descent idempotent for the Frobenius inner product, and alpha is read in End_C(A_{n+1}) by left multiplication. The Lean declaration cat_eigenspace_decomposition does not carry (S) or the trace condition Re(a conj b) = 0, and adds the norms linearly; the formaliser should state the image/kernel orthogonality from (S) and the Pythagorean identity under the trace condition.

## lem:topological-mass-holonomy (`folio/quantum-observable-universe/mass-endomorphism/topological-mass-holonomy.ts`)

### note 2026-12-07

Statement restated (owner approved): premises (a) factorisation of the multiplicative integral over the blow-up decomposition and (b) trivial contribution of the descended integrand on each exceptional disc are now hypotheses, with (c) localisation of the transient part at the blow-up centres and (d) the nonabelian Stokes hypotheses on Sigma_0 named as well. The Lean theorem tm_descended_is_holonomy assumes (a) and Stokes (hfact, hstokes) and derives (b) from naturality under blow-down, collapse of the discs and triviality at a point, so it is finer than the prose on (b); the step 'descended integrand equals alpha on Sigma_0' is not formalised.

### note 2026-10-10

**Lean scope (bean `tmvac`).** The Lean module `lean/QOU/LiftingDescent/tm_descended_is_holonomy.lean` takes the multiplicative integral with values in an arbitrary monoid (holonomies need not commute; the blow-up product is ordered). Multiplicativity over the decomposition, naturality under blow-down, collapse of the exceptional discs to points, and non-abelian Stokes are explicit hypotheses; triviality of the exceptional-disc contributions and the holonomy identity are derived from them. The earlier module assumed the disc triviality directly.

## conj:atom-knot-mass-derivation (`folio/quantum-observable-universe/mass-theory/atom-knot-mass-derivation.ts`)

### refined-framing 2026-11-20

Owner ruling 2026-11-20 (bean `qou-w8cg`): `MassIdentity` required $|B_{\mathrm{pred}} - B_{\mathrm{AME}}| \le B_{\mathrm{AME}}/4$; the largest recorded miss is 19.5 % (⁴⁰Ca), so the bound was sized to the data and is dropped as a fit. `MassIdentity` is now $B_{\mathrm{pred}} \ge 0$, derived in the conjecture class from $B = m_e \cdot M(\mathfrak{h})$ with $m_e, M \ge 0$; the AME comparison is kept as recorded data (`ameRelativeResidual`), with no bound.

### note 2026-11-20

Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): Two hypotheses that appear in the Lean statement are shown there to be free rather than load-bearing: the $E_2$-collapse condition unfolds to $2 = 2$ and is discharged by reflexivity, and the Yekutieli condition is inhabitation of the braid-element type, which the mass identity does not mention.

### note 2026-11-20

Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): The Lean sibling carries one condition the display above leaves implicit: that the certificate under discussion is one the pipeline actually emitted. A `MassDerivationCertificate` is a tuple of numbers, and its type records no provenance — a tuple with a negative $B_{\mathrm{pred}}$ is well-typed. Stated for *every* certificate, the mass identity is false, so the conditional class carries an `IsPipelineDerived` predicate and the theorem takes it as a hypothesis. The ten AME-validated atoms below are proved to satisfy the identity directly, without the class.

### status 2026-11-20

**Demoted to `conjecture` (owner, 2026-11-20, bean `qou-6qbv`; W8, full cascade).** `terms-2-6-higher-operations` and `spectral-sequence-h3-explicit` (formerly `prop:`) state open research claims (the Term 2/6 Wedderburn/residue identifications; the explicit $d_1, d_2$ on $H_3$) whose Lean siblings carried them on context-class fields any instance could satisfy. Both were demoted, and by the conjectural-propagation rule (AGENTS.md §3b) so was every provable block whose `uses[]` cone reaches them. The owner chose the full cascade over dropping citational edges. Label prefix changed to `conj:`. Nothing in the mathematics or the Lean of this block changed.

### note 

**Notation.** The prefactor previously written $\rho$ in this block is the **SDP-solution multiplicity** in the Wedderburn decomposition, an integer $\in \mathbb{Z}_{>0}$. To disambiguate from the distinct **categorical density** $\rho_K \in \mathbb{R}_{>0}$ used in `def:atomic-mass-gb-nf` (CODATA-fit scalar, e.g. $\rho_K^{\mathfrak{p}} \approx 1723.6$), this block uses **$\nu_{\mathrm{SDP}} \in \mathbb{Z}_{>0}$** throughout. The old symbol $\rho$ is reserved (i) for the Hoefsmit irrep representation $\rho_\lambda \colon H_n(q) \to \mathrm{GL}_{d_\lambda}$ and (ii) for $\rho_K$ in `def:atomic-mass-gb-nf`. See `docs/audits/-rho-notation-fix-recommendation.md` for the full notation audit.

### note 2026-05-23

**Historical note — single-term shorthand retired.** An earlier wording wrote $M(\mathfrak{H}) = \nu_{\mathrm{SDP}} \cdot \mathrm{tr}_M(T_w)$ (single term, dropping the tower and Frobenius co-Casimir). That single-term form is **shorthand** for the multi-term sum and is structurally inadequate as a mass formula on its own (single-term fails by 87--100% on $D$, $T$, ${}^3\mathrm{He}$; multi-term without the brane tower reduces error to 36--63%; the multi-term form with the canonical $\mathrm{Li}_2^q$ brane tower reaches $\approx 5\,\mathrm{MeV}$ for $\mathfrak{p}$ at $q_0$). This block uses the multi-term form throughout; the single-term shorthand should not appear elsewhere in the paper.

## rem:atomic-mass-gb-nf-interpretation (`folio/quantum-observable-universe/mass-theory/atomic-mass-gb-nf-interpretation.ts`)

### note 2026-11-20

Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): verified to $3.2 \times 10^{-14}$ in `rho-k-markov-multiplicativity.witness.json`)

## Witnesses

* `rho-k-codata-vs-six-term.witness.json` — $\rho_K^{\mathrm{CODATA}}$ vs $\rho_K^{6\text{-term}}$ table for $A = 1, 2, 3$.
* `rho-k-scaling-structure.witness.json` — leading-order ansatz $\rho_K \approx (Z m_{\mathfrak{p}} + N m_{\mathfrak{n}})/(m_e \cdot |\!\mathrm{tr}_M\!|)$ ($0.14\%$ mean residual); mirror-pair analysis.
* `atomic-tr-m-mpfr-50dps.witness.json` — canonical $\lvert\!\mathrm{tr}_M(\mathrm{NF}_{\mathrm{GS}}(\mathcal{B}_K))\!\rvert$ at $50$ decimal-place precision.
* `atom-mass-atomic-braid.witness.json` — (constituent) form $m_e$-scaled mass renderings.
* `paper-six-term-isotope-sweep.witness.json` — (six-term spectral) $m_e$-scaled mass renderings across all five tower modes.

## prop:block-multiplicativity-v-free (`folio/quantum-observable-universe/mass-theory/block-multiplicativity-v-free.ts`)

### status 2026-12-02

Added `[CommRing R]` proofs for the interleaved-versus-grouped scope laws in `QOU.BraidsAndKnots.BlockMultiplicativityVFree` (`block_multiplicativity_interleaved_pn`, `tr_interleaved_sigma01_sq_sub_grouped`, `markov_interleaved_defect_cleared`, and `tr_borromean_core_interleaved_sub_grouped`) and scoped `mass_at_3A_proper.py::per_generator_V_hat_3A` / `interleaved_block_V_hat_3A` under bean `qou-m45w`.

### status 2026-11-27

**Promoted to `proposition` (2026-11-27, PR #9670 and its follow-up).** Under convention D the producer's $\hat V_g$ is the Markov trace of $\alpha_g\sigma_g + \beta_g$. With that reading the block is proved over a generic ring: `vhat_eq`, `tr_block_word` and `block_multiplicativity_v_free`. The empirical 4-digit table and the Plancherel-weight formula are removed from the statement, because the Plancherel weights do not form a Markov trace. The producer re-buckets interleaved words by generator. That is the scope note in the statement, and it is tracked as bean `qou-m45w`.

### status 

**Conjecture** — empirically verified to 4 digits at $A \in \{2, 3\}$,
classical-limit ($q = 1$) proven via Plancherel duality. Lean class
[`qou:QOU.BraidKnot.BlockMultiplicativityVFree`](https://github.com/litlfred/qou/blob/claude/log-delta-categorical-derivation/folio/quantum-observable-universe/lean/QOU/BraidKnot/BlockMultiplicativityVFree.lean)
axiomatises the q-deformed identity as a Lean *class hypothesis*
(`q_schur_duality_holds_at` predicate field, per AGENTS.md §3b-cond)
— **not a `sorry`**. The file contains 0 sorries; the open
q-deformation step is encoded as a typeclass constraint that
downstream theorems consume via `[Instance]`. Downstream
consequences (the closed-form $B^{(1)}_{\text{dim}}$) are then
fully verified by Lean modulo this single class-axiomatised
conjectural input.

Falsifiability: a single H_12 (${}^{4}$He) computation showing $V^{(12)}_g$ on
a proton block differs from $V^{(6)}_g$ on the same proton block by
more than $10^{-3}$ at $q_0$ refutes the conjecture. The ${}^{4}$He H_12
character sum requires $> 12$ GB RAM on commodity hardware and
~5 minutes; deferred to a Rust geck_pfeiffer kernel port
or a larger-RAM host.

## conj:brane-tower-z-habiro (`folio/quantum-observable-universe/mass-theory/brane-tower-z-habiro.ts`)

### caveat 2026-11-24

Formalisation audit (`qou-x60n`, `qou-z9ws`): `2026-08-30-context-classes-hand-adjudicated.lean` inhabits `ZHabiroConvergenceClass` (`MassTowerOpenProblemsClasses`) with the zero function and `M = 1`.

### status 2026-06-07

**Split status (half-open): algebraic Cauchy-limit claim survives; n⋆ level-selection refuted.** Two independent claims live in this block. (1) The algebraic claim — that the brane tower Φ_mass^trans(β) = Σ Φ_q(z_i) has a Cauchy limit in the z-Habiro topology — remains OPEN (untouched). (2) The companion claim that a level-selection rule n⋆($\mathfrak{h}$) picks the physical truncation depth was REFUTED across six probed families (scalar, operator-valued, multiplicity-refined, pair-knot product, pair-knot Markov-trace, and the regularization sweep): no uniform n⋆ closes the AME gap — see the Yekutieli-truncation failure (D: ~22%, T: ~17000%) recorded in the block body and the linked `conj:mass-endomorphism` §'Two distinct convergence problems'. Report the two claims separately; do not cite the refuted n⋆ rule as live. (Conjecture-triage 2026-06-07.)

## conj:dilogarithm-archimedean-limit (`folio/quantum-observable-universe/mass-theory/dilogarithm-archimedean-limit.ts`)

### status 2026-07-24

**Part A CLOSED (Lean-proved sorry-free).** The elementary $q\to1^-$ convergence $(1-q)\log\Phi_n(x;q)\to\mathrm{Li}_2(x)$ is now fully proved for all $x\in(0,1)$: the `ArchimedeanLimit x` typeclass is inhabited off $x=0$ by `archimedeanLimit_Ioo` in `QOU.Archimedean.DilogPartAConvergence` (B3.5). The Tauberian/Riemann-sum$\to$integral exchange is discharged via the telescoping error bound `riemann_error_bound`, the tail bound `tail_bound`, and $\int_0^1 -\log(1-xu)/u\,du=\mathrm{Li}_2(x)$ (`integral_zero_one_eq_LiTwo`), with $q^n\le e^{-n(1-q)}$ (`pow_le_exp_neg_mul`) controlling the $\varepsilon$-$\delta$ tail. The unconditional consumer form `partialProduct_to_LiTwo_Ioo` wires it into downstream use. Part A no longer contains open content; **the conjecture's remaining open content is entirely Part B** — the substrate continuation $q\to1^+$ and the $x\to1^-$ cross-cusp uniformity. Landed via #4157 (supersedes the #4106 Riemann-sum route).

### note 2026-07-25

**Part B remains the genuine open content — and why it is hard.** Part A closes only the elementary $q\to1^-$ convergence for fixed $x\in(0,1)$. Part B — the substrate continuation $q\to1^+$ (to $q_0\approx1.11$) and the $x\to1^-$ uniformity — is untouched, and it is not more of the same estimate: there the factors $1-xq^k$ **change sign**, so the poles of $\Phi_n$ approach the $\mathrm{Li}_2$ branch cut and the Frobenius-pairing pole cancellation must do real work. The conjecture as a whole (the full Faddeev/Kashaev cross-cusp statement) stays open.

### note 2026-07-19

**Part A ingredients (superseded by the 2026-07-24 closure above).** Two analytic ingredients of Part A (the elementary $q\to1^-$ side) landed sorry-free in `QOU.Archimedean.DilogReflection`: the dilogarithm derivative `hasDerivAt_LiTwo` ($d/dx\,\mathrm{Li}_2 = -\log(1-x)/x$, which Mathlib lacked), and the integral representation `LiTwo_eq_integral` ($\mathrm{Li}_2(x)=\int_0^x -\log(1-t)/t$) — the integral-representation bottleneck named in the 2026-06-07 Part-A audit. The Euler reflection `LiTwo_reflection'` also landed.

## rem:habiro-precision-ladder-equivalence-context (`folio/quantum-observable-universe/mass-theory/habiro-precision-ladder-equivalence-context.ts`)

### note 2026-11-20

Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): corrections of `conj:tau-M-asymptotic-rep-theory` are

### note 2026-11-20

Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): $p_p$ is ([`habiro-coefficients-atomic.witness.json`](../../../computations/habiro/habiro-coefficients-atomic.witness.json)):

## prop:habiro-precision-ladder-equivalence (`folio/quantum-observable-universe/mass-theory/habiro-precision-ladder-equivalence.ts`)

### note 2026-05-28

**Scope note.** A historical 'precision ladder' wrote the $q$-deformed observables as a product $\prod_k (1 + c_k (b\hbar_q^2)^k)$ and identified per-rung coefficients $c_k$. Those $c_k$ are **not** the Taylor coefficients of the exact Habiro sum: the genuinely-derived expansion (e.g. the $\mathrm{tr}_M$ form, `conj:tau-M-asymptotic-rep-theory`) is derived only at low order ($k=1$ via the Kashiwara $\tilde f_1$ matrix element), and the higher $c_k$ used to reach experiment-grade accuracy were tuned against the experimental value, not evaluated from the integer $a_m$. They depend on the (unproven) choice of intermediate form and are excluded from the canonical chain. What this proposition asserts is only the **integrality and finiteness** of the $a_m$ — which is verified — not any bridge from the $a_m$ to those ladder $c_k$.

### note 2026-08-08

Moved out of the published prose (one-voice sweep): the parenthetical used to read "exact algebraic values at the substrate q_0 recorded in the audit ledger, not here". The audit ledger is a repo record a reader cannot reach, so the prose now says only that the exact algebraic values at $q_0$ are not reproduced here; the ledger remains where those values live.

## conj:knot-mass-formula-unified (`folio/quantum-observable-universe/mass-theory/knot-mass-formula-unified.ts`)

### status 2026-12-01

Demoted from theorem to conjecture: uses `conj:knot-factor-frobenius-pairing` (owner: propagation runs both ways; owner card 2026-12-01, "fix remainign"). The block has no proof, and its Lean assumes the formula as a structure field. Flip back when `conj:knot-factor-frobenius-pairing` is proved and the formula is derived rather than assumed.

## conj:mass-endomorphism-tower (`folio/quantum-observable-universe/mass-theory/mass-endomorphism-tower.ts`)

### note 2026-11-30

Open flags as work items (owner directive 2026-11-30: "acknowledge inconsistencies or open questions where appropriate in the text. And make sure they are also work items."): this two-term form is still the production formula's conjecture; the derived replacement is def:mass-tower-colour-fidelity (PR #10538, provisionally adopted). Refuted/underived parts are listed in the caveat above. Its binding magnitude and the derived form's binding are tracked in bean qou-splp; the derivation epic is qou-mfx2. Register: docs/audits/2026-11-30-mtower-open-flags.md.

### caveat 2026-11-30

**Conjecture, not proposition (owner, 2026-11-30: "be honest in paper. if needs to be a conj. make it so"; and option 1 "Minimal correction (Recommended)" for the false sentence).** REFUTED: (i) that $z^2$ for pairs follows from the Markov-trace factorisation. The grouped two-slot cumulant vanishes identically, so $z^2$ is the disconnected moment, and the connected pair term has coefficient 1 (Lean `QOU.SchurWeyl.MTowerF2.markovWeights_two_slot_factor`, `QOU.MTower.F2Exact.ursell_pair_coefficient_one`). (ii) Invariance: the per-generator $\hat V_i$ is not conjugation-invariant, so the formula is not well defined on a vortex (a conjugacy class) (F3, `f3_presentation_invariance_probe.out.txt`); it is not invariant under the Markov moves (F5, `f5_stabilization_audit_probe.out.txt`). UNDERIVED: (iii) the descended term $|\prod \hat V_i|$; (iv) applying $\mathrm{Li}_2^q$ to $|\hat V_i|$ (a choice; the functional-calculus alternative is undefined on the proton's standard-block spectrum); (v) the flow integral by which the derivation sketch introduces $\mathrm{Li}_2^q$, rather than deriving it from def:mass-identity. Lean carrier: `MassEndomorphismTowerConj` (instance-free class, §3b) and the conditional `mass_pos_of_conj`; `mass_endomorphism_positive` (positivity of the expression under its hypotheses) is unchanged. The boxed formula and the production code are unchanged. Source: F11 audit §I10, `docs/audits/2026-11-30-mtower-consistency-audit.md`.

### status 2026-11-30

Derivation status (F9, epic qou-mfx2; owner ruling 2026-11-30 "Record the gap as open"): $\mathrm{Li}_2^q$ here is not derived from def:mass-identity. What the Markov tower does derive, and what stays open, is in sec:mtower-derivation-status, ending with rem:mtower-derivation-gap.

### refined-framing 2026-11-20

**Positivity is now stated on a bounded domain (owner ruling D1, 2026-11-20).** `MassPositivityHyp` used to assume Li_2^q(-x) <= 0 for every x >= 0. This block's own series sum z^n/(n [n]_q) has a finite radius, so no function equal to it can satisfy that. The hypothesis now carries a bound rho and assumes the sign only on [0, rho). Both theorems add `ArgumentsBelow`: every single and pair norm fed to Li_2^q is below rho. The radius and the sign on [0, rho) remain hypotheses; neither is computed or proved here. lean-direct exit 0; axioms propext, Classical.choice, Quot.sound.

### note 2026-11-20

**Which trace and which weights (bean qou-j11h, from #2481).** Read from the producer `computations/habiro/habiro_exact_mass_endomorphism.py`: the descended term is the regular-representation reading (each V_i^full is a Wedderburn-weighted sum over the three n=3 blocks), not the Jones-Markov trace. The weights are q-deformed `dim_q(lambda)^2/[3]_q!` with the symmetric q-dimension (`dim_q((2,1)) = [2]_q`), then divided by their sum so they add to 1. They are not the classical `d_lambda^2/|S_3|` that item (1) of the 2026-06-22 note names; item (3) of that note is the one that matches the code. This is a record of what the producer does, not a ruling on which weights the proposition should use (the Molien ruling covers Phi_k only). The Lean sibling is trace- and weight-agnostic: V_i is data. On 2026-11-20 its pair sum was changed from adjacent pairs to all pairs i<j, to match this block's boxed formula and the producer; the two agree for at most two generators. lean-direct exit 0; both theorems use only propext, Classical.choice and Quot.sound.

### refined-framing 2026-08-29

**Re-formalized (convention D + Li_2^q; bean qou-p046).** The prior `proton_electron_ratio` theorem carried a provably-FALSE `sorry`: `frobeniusNorm : R -> R` was an arbitrary unconstrained function, so at n=0 the mass reduced to `frobeniusNorm(1)` (empty product = 1, empty sums = 0), and `frobeniusNorm := fun _ => -1` refutes the claimed `q > 1 -> massPoly > 0`. That theorem is REMOVED and replaced by two PROVED, sorry-free results — `mass_endomorphism_nonneg` and `mass_endomorphism_positive`: the mass formula is >= 0 (and > 0 when its descended trace term is > 0) under an explicit `MassPositivityHyp` — a genuine (non-negative) Frobenius norm plus the bounded-Rogers dilog sign `Li_2^q(-x) <= 0` for x >= 0. Two further legacy defects were fixed in the same pass: (1) the Markov parameter `markovParamPoly v = 1/(v + v^-1) = sqrt(q)/(q+1)` was EXCISED convention C — replaced by `markovZD q = q^3/(q^2+1)` (convention D, owner ruling 2026-08-15); (2) the Faddeev `quantumDilogPoly q z = 1 - q^-1 z` (the `Phi_q` truncation, refuted 2026-06-18 for isospin-symmetry incompatibility and mirror-nucleus pathologies) was replaced by an ABSTRACT bounded `Li_2^q : R -> R` passed in as data — matching the .md's abstract `Li_2^q`, with no series formalised. The Lean now matches the .md boxed formula (descended term minus the two `Li_2^q` sums, `z^2` pair weight, convention D). Verified `lean`-direct exit 0, axiom-clean (propext, Classical.choice, Quot.sound; no `sorryAx`). The numerical proton-electron ratio is NOT a Lean claim — it stays the compute witness (`habiro_exact_mass_endomorphism.py`).

### refined-framing 2026-06-22

**Trace-convention + dilog reconciliation (z-Habiro thread).** Reconciled against the channel-level audit (PR #2481) and the Phi_q-wire refutation verdict (2026-06-18). (1) The descended term |prod V_i^full| is the REGULAR-REPRESENTATION (Wedderburn) trace tr_reg = sum_lambda (d_lambda^2/|S_3|) chi_lambda — the trace of the left-multiplication endomorphism (def:hecke-mass-element) — NOT the Jones-Markov trace tr_M = prod V_i^std (they differ ~10% at q_0: tr_reg ~ 0.960 vs tr_M ~ 1.065 for the proton); the term-1 label is corrected in the body. (2) The boxed proposition and the production pipeline (canonical_plus_multibrane, tower_mode=li2q) use the bounded symmetric -Li_2^q(-|V_i|); the explanatory term-bullets, the Application section, and the block title still display the SUPERSEDED Faddeev Phi_q (the root-of-unity face — it blows up to 1e2-1e6 at the physical |V_i^full| and is diagnostic-only). Updating those displays to li2q awaits an mp recompute. (3) Weights are the q-deformed (dim_q)^2/[3]_q! per the production code, not the classical d_lambda^2/|S_3|. See the bounded-Rogers-continuation direction doc + the 2026-06-18 verdict.

### note 2026-08-08

**§7c base-ring note (order-tier specialisation).** This block's Lean file **already implements the §7c split explicitly** and the order-sensitive half is the point of the block. `QOU.MassEndomorphism.Pre` is pre-archimedean and generic (`{R : Type u} [Field R]`, with the `q`-dilogarithm and Frobenius norm as abstract `R -> R` data); the order-tier positivity theorems (`mass_endomorphism_nonneg` / `mass_endomorphism_positive`) are specialised to an ordered field (`[Field R] [LinearOrder R] [IsStrictOrderedRing R]`) because the non-negativity `0 <= massPoly` genuinely needs the ordering. That order typeclass is forced by the statement rather than chosen. See the 2026-08-29 note for the removal of the earlier `ℝ`-side `proton_electron_ratio` sorry (which this note previously described).

## prop:mtower-q-base (`folio/quantum-observable-universe/mass-theory/mtower-q-base.ts`)

### status 2026-11-30

F9 (epic qou-mfx2, PR #10489); owner 2026-11-30 "make sure written up in apper what is proeved/conjecrueded"; claim table `computations/probes/mtower/f9_claim_table.md`. Lean re-verified 2026-11-30: lean-direct exit 0, no sorry, axioms propext/Classical.choice/Quot.sound. (1): `QCalculus/BraidKnot/QDilogCoeffHasSum.lean` (`hasSum_coeff`). (2), (3): `QCalculus/BraidKnot/MTowerPrefactor.lean` (`radial_weights_hasSum`, `markov_param_convD`), new in F9. The product form of $-\mathrm{Li}_2^q(-x)$ is identified with the series by the uniqueness statement of prop:mtower-radial-trace-log (forced coefficients).

## prop:quantum-dilog-convergence (`folio/quantum-observable-universe/mass-theory/quantum-dilog-convergence.ts`)

### status 2026-06-18

**Promoted from infrastructure to proposition (2026-06-18).** The Multipliable statement `QOU.MassEndomorphism.PhiQConvergence.quantumDilog_multipliable` is proved sorry-free (via `summable_q_inv_geometric` + `quantumDilog_factors_nonzero` + `Real.multipliable_one_add_of_summable`); this block elevates it to a first-class theorem. It is the convergence half of `conj:brane-tower-z-habiro` that survives the n⋆ refutation. Does NOT wire to the production mass table (see conj:mass-endomorphism-tower, which uses the bounded −Li₂^q form at the physical z = |V̂_i| < 1).

## rem:quantum-dilogarithm-stratified-partial-argument (`folio/quantum-observable-universe/mass-theory/quantum-dilogarithm-stratified-partial-argument.ts`)

### note 2026-11-21

Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: break each loop): ([Frobenius duality of strata](#prf:spectral-sequence-collapse) "§Frobenius duality of strata")

### note 2026-11-20

Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: every chapter strict): ; see
[Plancherel weights define a probability distribution: $\sum_\lambda w_\lambda = 1$, $0 \leq w_\lambda \leq 1$](#prop:plancherel-weight-boundedness)

### note 2026-11-20

Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): it is `QOU.BraidKnot.gbDepth`, the supremum of the hook length over the cells of $\lambda$

### refined-framing 

**Corrected, and the correction *repairs* Step 4 rather than breaking
it.** This displayed condition read
"whenever $k + \ell \neq N$", followed by *"the self-dual pairing
$Z^{(k)} \times Z^{(N-k)} \to R$ is the **Poincaré duality of
curvature-rank strata**"* — an **anti-diagonal** duality, imported
from [`prf:spectral-sequence-collapse`](#prf:spectral-sequence-collapse)
"§Frobenius duality of strata", where the same claim has now been
refuted in place.

The strata here are spans of central primitive idempotents, and
distinct idempotents **annihilate each other**: for any linear
functional $\varphi$,
$\varphi(e_\lambda e_\mu) = \varphi(\delta_{\lambda\mu} e_\lambda)$.
So the pairing on that basis is $\mathrm{diag}(\tau(e_\lambda))$ —
**diagonal**, with every stratum self-dual and every *distinct* pair
annihilating. Measured exactly in $\mathbb{Q}(q)$ at $n = 3$ on the
corpus's own idempotents: all six off-diagonal entries identically
$0$, diagonal nonzero, completeness self-test
$\sum_\lambda \tau(e_\lambda) = 1$
([`centre_frobenius_pairing_is_diagonal_probe.py`](../../../computations/probes/centre_frobenius_pairing_is_diagonal_probe.py)).

**Step 4 needs the diagonal form and does not follow from the
anti-diagonal one.** It argues that $\phi_q^{(k)}(z_i) \in Z^{(k)}(A)$
pairs to zero with any $T_w$ whose $Z^{(k)}$-projection vanishes. That
is precisely $\langle Z^{(k)}, Z^{(\ell)}\rangle = 0$ for
$k \neq \ell$. Under the old anti-diagonal condition the pairing was
licensed to be **non**-zero at $\ell = N - k$, so Step 4's truncation
did not follow from Step 1 as written whenever $N - k \leq
k_\star(T_w)$. The correction closes that hole.

**Still open, and not repaired here:** Step 4 pairs a central
$\phi_q^{(k)}$ against a general $T_w \in A$, not against a central
element, so "$T_w$ has zero projection on $Z^{(k)}$" has to be read as
a statement about $T_w$'s Wedderburn *blocks*. That reading is
plausible — $e_\lambda$ central idempotent gives
$\tau(e_\lambda a) = \tau(e_\lambda a e_\lambda)$ — but it is not
stated in the block, and it is a different question from the one
corrected here.

### caveat 2026-08-26

Step 1's orthogonality condition was corrected from `k + ℓ ≠ N` (anti-diagonal) to `k ≠ ℓ` (diagonal) — bean `qou-xsv8`. The correction *repairs* Step 4, which needs the diagonal form and did not follow from the anti-diagonal one. The in-prose note states the mathematics; this records the provenance.

## rem:rho-k-graded-expansion-accuracy (`folio/quantum-observable-universe/mass-theory/rho-k-graded-expansion-accuracy.ts`)

### note 2026-11-15

Moved verbatim from the Statement, Significance and Production wiring sections of `prop:rho-k-graded-expansion` (owner ruling 2026-11-15: data and fits go in remarks, not statements).

## prop:rho-k-graded-expansion (`folio/quantum-observable-universe/mass-theory/rho-k-graded-expansion.ts`)

### note 2026-11-20

Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): The script `rho-k-markov-multiplicativity.witness.json` numerically verifies the

 (see `atomic-braid-mass-paper-formula.witness.json` and the `rho-k-pair-gen-extension.witness.json` table).

### note 2026-08-08

The open $H_{3A}$ re-weighting correction mentioned in the prose (per-generator volumes currently carry the static $H_3$-weight convention) is scoped in `docs/audits/2026-05-25-h3-vs-h3a-legacy-bug-audit.md` §7 Tier 2. That audit is a branch-local working note and is deliberately not cited from the published prose.

### note 2026-11-20

Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: every chapter strict): ([binding scale](#conj:binding-scale-catalan))

### note 2026-11-20

Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: every chapter strict): Per [atomic braid mass](#thm:wedderburn-mass-formula),

### note 2026-11-20

Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: every chapter strict): , [Catalan binding](#conj:binding-scale-catalan)

### note 2026-11-20

Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: every chapter strict): from the [unified knot mass formula](#conj:knot-mass-formula-unified)

### note 2026-11-20

Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: every chapter strict): from [Wedderburn mass](#thm:wedderburn-mass-formula)

## conj:tau-M-asymptotic-rep-theory (`folio/quantum-observable-universe/mass-theory/tau-M-asymptotic-rep-theory.ts`)

### status 2026-12-07

Reclassified from proposition to conjecture (owner approved, group B pass 2): the N=1 envelope and the N=2 factor are asserted, not computed. The former proof block prf:tau-M-asymptotic-rep-theory is retired to fsh-guts; the parts it did prove (baseline at q = 1, one-dimensional triviality, evenness in hbar_q of the factorised form, the reading c_2 = -1) are kept as the Evidence paragraph.

### note 2026-11-24

Updated `computation` reference from the retired N=2 exploratory script to `computations/probe_q_beta_operator_valued_N3.py` (`computations/q-beta-operator-valued-N3.witness.json`).

### refined-framing 2026-06-24

Realigned to the canonical $u$-ladder ($u_\lambda = b_\lambda\hbar_q^2$, matching prop:q-beta-categorical-precision-ladder + production q_beta_kashiwara_n2_mev). Proved: $c_0 = 0$, 1-d triviality, the $N=1$ coupling $b$ (Hoefsmit $\tilde f_1$), the bar-even seed $c_2 = -1$ (PR #1602), and $\hbar_q$-parity. The rungs $c_k$ ($k \geq 3$) are generated by the proved $q$-Bessel recursion (prop:q-beta-c-k-recursion-from-habiro-q-difference; QBesselContiguityRecurrence.qbessel_second_order_recurrence, sorry-free); only the kernel $R(q,\xi)$/order $\nu$ is open (the $s5$-$so_3$ keystone). Production mass uses only the $N=1$ envelope + $c_2 = -1$.

### note 2026-06-24

The archived four-anchor cross-check (_deprecated/probes/probe_tau_M_four_anchors.py) over-stated 'four independent constructions': only Kashiwara genuinely computes the $N=1$ coupling $b$ (Habiro asserts it by the residue-sum equivalence). Its JM '$c_1 = 0$' (diagonal $J_k$; the $O(\hbar_q^2)$ quantity $p_2/2 = h^2$ mis-indexed as a higher rung) and Macdonald '$c_1 = 165.6$' (un-normalised $O(1)$ zonal norm $\to 20/9$, not $1 + O(\hbar_q^2)$) are compute artefacts, not refutations. The anchors are complementary structural pictures of one ladder.

### note 2026-11-20

Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: every chapter strict): from [Hoefsmit seminormal matrix for $V_{(2,1)}$ + Markov-symmetrized cos character](#prop:hoefsmit-V21-cos-symmetrization)

## thm:wedderburn-mass-formula (`folio/quantum-observable-universe/mass-theory/wedderburn-mass-formula.ts`)

### note 2026-11-20

Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: every chapter strict): the quantum 3-integer   ([degree-2 weight](#prop:degree-two-baryon-weight)),*

### note 2026-11-20

Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: every chapter strict): ([degree-2 weight](#prop:degree-two-baryon-weight))

### note 2026-11-21

Moved out of the prose by the voice-leak drain (qou-d4kh, W14b, 2026-11-21): Lean names for the facts stated in the prose: `extremal_exhausts_iff_n_le_three` (extremal blocks exhaust the partition lattice iff n ≤ 3), `non_extremal_irreps_at_n_eq_four`, `adjacentChain_twice_lt_allPairs_twice`, and `QOU.Mass.WedderburnMassFormulaCoefficients.beta3_of_beta2` (2β₃ + β₂ + 6 = 0).

### note 2026-11-20

Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: every chapter strict): ([degree-2 weight](#prop:degree-two-baryon-weight))

## rem:diagrammatic-double-magic-lr-fusion-context (`folio/quantum-observable-universe/observations/diagrammatic-double-magic-lr-fusion-context.ts`)

### note 2026-11-20

Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): Empirical Yamanouchi enumeration ([`lr_fusion_self_conj_test.py`](../../../computations/lr_fusion_self_conj_test.py)).

## rem:q-beta-gamma-gamma-canonical-derivation (`folio/quantum-observable-universe/stochastic-mechanics/q-beta-gamma-gamma-canonical-derivation.ts`)

### note 2026-11-24

Removed dangling `computation` reference to the retired exploratory script `computations/probe_q_beta_high_precision_ck.py`; the categorical derivation steps summarized here are carried by `prop:hoefsmit-V21-cos-symmetrization`, `prop:markov-trace-frobenius-selection`, `prop:hecke-1d-irrep-closed-form-character`, `conj:tau-M-asymptotic-rep-theory`, and `prop:q-beta-categorical-precision-ladder`.

### note 2026-11-20

Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): The ambiguity, left open by [`probe_q_beta_high_precision_ck.py`](../../computations/probe_q_beta_high_precision_ck.py), is settled

[`probe_q_beta_gamma_gamma_derivation.py`](../../computations/probe_q_beta_gamma_gamma_derivation.py) runs the categorical-derivation chain end-to-end. The N=2

A Lean-level proof requires formalising the 3-fold Markov closure
