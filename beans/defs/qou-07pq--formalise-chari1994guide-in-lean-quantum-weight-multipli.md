---
# qou-07pq
$schema: bean/1.0.0
title: 'Formalise chari1994guide in Lean (prop:quantum-weight-multiplicities, provedIn)'
status: completed
type: task
priority: normal
tags:
    - result-completeness
    - lean-formalisation
    - provedin-citation
created_at: 2026-12-11T14:40:00Z
updated_at: 2026-12-23T13:55:00Z
parent: qou-pcit
---

`prop:quantum-weight-multiplicities` (`folio/quantum-observable-universe/eightfold-way/quantum-weight-multiplicities.ts`) is provedIn **chari1994guide**: Ch. 10, §10.1 (generic q; after Lusztig and Rosso 1988, Thm 2).

Owner 2026-12-11, verbatim: "external citation counts as a proof.... but then needs bean to formalize in lean" (rule landed in #13421).

## Lean today

- No lean.ref.
- Block caveat: Lean pending: needs highest-weight module types for $\mathcal{U}_q(\mathfrak{g})$ (Verma modules and their integrable quotients); no front yet. Tracked in bean 07pq.

The block's caveat already says "Tracked in bean 07pq", but no such bean existed. This bean takes that id so the reference resolves.

## Done when

Lean proves the statement chari1994guide gives at the locator above, in the form the block uses, with no empirical values and no new axioms; lean.ref points at it; the block's caveat is updated. If part of the statement is out of reach, say which part and why in the block caveat.

## 2026-12-19 18:58Z claimed
Claimed by thread "Finish library ingests and translations" (coordinator assignment). First step: read chari1994guide Ch. 10 locator and check what Mathlib has for U_q(g) highest-weight modules.

## 2026-12-22 — taken over by thread "Prove cited quantum-group results in Lean" (quiet since 2026-12-19; lane R5-N1)
Measured on main 25651c4f38: `quantum_weight_multiplicities_and_uq_casimir`, the block's lean.ref (validation leanok, bean qou-bfmq completed), takes `h_int_form : ∀ lam μ, qMult lam μ = clMult lam μ` as a hypothesis. That is the cited conclusion itself, so clause (iii) is not a proof of it; only the sl2 module identities and the Casimir value are proved. `MathlibExt.UqSl2Classification` does prove that every simple finite-dimensional U_q(sl2)-module is some V_(ε,n).
Next: complete reducibility and the character statement for sl2, then type A. The leanok flag goes to the owner on a card.

## 2026-12-22 — sl2 case proved (branch claude/project-thread-ulzdgk, ab3fb1d80, issue #17388)
- Complete reducibility: `UqSl2Mod.QRep.isSemisimpleModule` (MathlibExt/UqSl2CompleteReducibility.lean), q not a root of unity, 2 ≠ 0.
- Tensor product rule: `UqSl2Mod.clebsch_gordan` (MathlibExt/UqSl2ClebschGordan.lean), over a commutative ring in which q^n − q^-n is a unit for n ≥ 1; same summands as `Sl2Mod.clebsch_gordan`. Weight spaces agree with sl2: `wt_V_iff`, `wt_cgDom_iff`.
Not proved: any g of rank ≥ 2. Size of the gap: Lean has no U_q(g) for a general Cartan matrix, no Verma modules or integrable quotients, no Lusztig integral form, and no Weyl character formula to compare with. Type A by Schur–Weyl would need U_q(gl_n) acting on tensor powers and the double centraliser theorem.
The misleading `leanok` on prop:quantum-weight-multiplicities is on an owner card (2026-12-22); not changed yet.

## 2026-12-22 — any finite type, reduced to Weyl's theorem (thread "Prove cited quantum-group results in Lean")
Two new files, compiled with standard axioms only. Not pushed yet, so that the branch matches the owner's open card; bundle: /mnt/project-files/quantum-group-lane/weight-multiplicities.bundle (applies on claude/project-thread-ulzdgk e128f23f2).
- `MathlibExt/QuantumWeightModule.lean`, `QWt.exists_lattice`: weight modules of U_q(g) over a ring with q a unit (q = 1 allowed; Serre relations included). A highest-weight module over the fraction field of a principal ideal domain A has a free lattice, and every base change A → B is a highest-weight module with the same weight multiplicities.
- `MathlibExt/QuantumWeightMultiplicity.lean`, `QWt.weight_multiplicity_classical`: if highest-weight g-modules of weight λ over k (q ↦ 1) are simple, the multiplicities of the U_q(g)-module are those of the g-module.
Open for the block: Weyl's theorem in that form (the hypothesis; no version for general g in the repo or Mathlib), existence and classification of L_q(λ), complete reducibility and the tensor product rule beyond sl2.
Size of the first gap in type A: root vectors x_ij from the Serre relations, the gl_n Casimir (`casimir_commute`, CasimirConnectionFlatness.lean), and its values on dominant weights.

## 2026-12-22 — sl(n+1): multiplicities, simplicity, uniqueness proved (thread "Prove cited quantum-group results in Lean")
In the same bundle, not pushed; standard axioms only.
- `MathlibExt/TypeACasimir.lean`, `casimirY_f`: [Y, f_k] = f_k h_k for Y = sum of y_ij x_ij, from the Chevalley-Serre relations.
- `MathlibExt/WeylSimplicity.lean`: `isSimple_of_casimir` (any symmetrisable Cartan matrix, given such a Y), `isSimple_typeA`, `weight_multiplicity_typeA`. The hypothesis named in the note above is discharged in type A.
- `MathlibExt/QuantumSimplicity.lean`: `isSimple_quantum_typeA`, `exists_iso_typeA`: highest-weight U_q(sl(n+1))-modules are simple, and unique for each weight.
Scope: K is the field of fractions of a PID A in which q specialises to 1 in characteristic 0 (q an indeterminate, or a transcendental number over the field Q(q)). The block says "q not a root of unity"; an algebraic q such as 2 is not covered and would need the centre of U_q(g).
Open for the block: existence of L_q(λ) for every dominant λ; complete reducibility (via the contragredient dual) and the tensor product rule beyond sl2 (the coproduct must respect the Serre relations); algebraic q; types other than A, which need only the operator Y.
Correction: QuantumSl2UniversalR.lean has 445 lines, not 480.

## 2026-12-22 — the whole proposition for sl(n+1), transcendental q (thread "Prove cited quantum-group results in Lean")
PR #17416 carries the files up to `40db9f875` (owner tap 17:30Z). A follow-up set is finished and local: bundle /mnt/project-files/quantum-group-lane/weight-multiplicities.bundle, on top of `40db9f875`; to be pushed after #17416 merges, for a second pull request that needs its own card.
`MathlibExt/QuantumGenericTypeA.lean` collects it, for a field L of characteristic 0 and q in L transcendental over Q: simplicity, uniqueness, classification (one simple module for each dominant weight), complete reducibility, classical weight multiplicities, classical tensor product rule. Standard axioms only.
Layers: QuantumWeightReducibility (dual module), QuantumWeightTensor (coproduct and Serre relations, simply laced, any commutative ring), QuantumTensorRule, QuantumFundamentalModules (existence, any unit q), QuantumClassification, QuantumFieldExtension.
Still open for the block as stated: algebraic q that is not a root of unity; types other than A.

## 2026-12-22 — block flag corrected
Owner card tap 18:02:16Z, option "Mark as cited, not proved": `prop:quantum-weight-multiplicities` goes from leanok to stub, because its Lean theorem assumes the equality of multiplicities. Local commit, goes up with the second pull request. The sl(n+1), q transcendental case is proved (`MathlibExt/QuantumGenericTypeA.lean`). Open: q algebraic and not a root of unity; other types.

## 2026-12-22 — sl_(r+1), every q that is not a root of unity: classification, weight multiplicities, tensor rule proved (local branch k-columns-local)
Over any field of characteristic 0, algebraic q included (e.g. q = 2). Axioms: propext, Classical.choice, Quot.sound.
- `QWt.classification_notRoot`, `QWt.finrank_notRoot` (`BraidKnotOctonion/QuantumWeightNotRootOfUnity.lean`)
- `QWt.tensor_reducible_notRoot`, `QWt.tensor_rule_notRoot` (`BraidKnotOctonion/QuantumTensorRuleNotRoot.lean`)
Route: tensor space is a semisimple weight module by Schur-Weyl duality (`tens_reducible`); its weight spaces and its spaces of highest-weight vectors (numbers of standard tableaux) have the same dimension at q and at the variable t of L(t); reduction at t = q gives f_q <= f_t; the sums agree, so f_q = f_t. No R-matrix, no central elements, no Shapovalov determinant.
Layer size: 6 files, 1933 lines (QuantumTensorWeightModule, QuantumTensorReducible, QuantumWeightNotRootOfUnity, QuantumTensorRuleNotRoot, MathlibExt/QuantumWeightCounting, MathlibExt/QuantumWeightIntertwiner). Bundle: /mnt/project-files/quantum-group-lane/k-columns.bundle.

### Still open
1. Complete reducibility of EVERY finite-dimensional weight module at an algebraic q (type A). For generic q it is `isCompl_transcendental`. A plan, not checked in Lean: it is enough that an extension of the trivial module by a simple L(mu) splits; L(mu), mu in the root lattice, is a summand of L(nu) (x) L(nu)* for deep nu (count: V^(x)m (x) L(nu) has as many highest-weight vectors of weight nu as V^(x)m has vectors of weight 0, and each summand has at most that many); and a self-extension of L(nu) splits by weights. Estimate 800-1200 lines.
2. The other simple types: needs the classical input (highest-weight modules simple at q = 1) and a replacement for Schur-Weyl duality.
The block stays cited (`provedIn` chari1994guide); its status note is updated on the branch.

## 2026-12-22 — sl_(r+1): complete reducibility of every finite-dimensional weight module, every q that is not a root of unity (local branch k-columns-local)
Any field of characteristic 0, algebraic q included. Axioms: propext, Classical.choice, Quot.sound. This closes open item 1 of the previous note.
- `QWt.isSimple_notRoot`, `QWt.exists_isCompl_notRoot`, `QWt.prim_eq_notRoot` (`BraidKnotOctonion/QuantumReducibleNotRoot.lean`)
- General form, any simply-laced symmetric Cartan datum: `QWt.isSimple_of_tensor`, `QWt.exists_isCompl_of_tensor` (`MathlibExt/QuantumWeightDual.lean`). Inputs: every dominant weight has a simple module, and tensor products of two simple modules are completely reducible.
Route: (a) an extension of the trivial module by a simple S splits once S acts nontrivially N (x) S -> N for some simple N; (b) such N exists for every S with a root weight: N = L(nu), nu deep, by counting the weight nu in N (x) S twice, where dim L(nu)_(nu-beta) is stable for deep nu; (c) duals from the antipode; (d) a highest-weight module of length two contradicts (a) by dimensions. No R-matrix, no central element, no character formula.
Layer size: 6 files, 2170 lines (MathlibExt/QuantumWeight{Quotient,Invariant,Splitting,Stability,Dual}, BraidKnotOctonion/QuantumReducibleNotRoot); the earlier estimate was 800-1200.
With this the whole statement of prop:quantum-weight-multiplicities is proved for sl_(n+1).

### Still open
The other simple types: (1) existence of the simple modules and complete reducibility of L (x) L' at q for types D, E; (2) types that are not simply laced (the coproduct on `QWt` is written for a_ij in {0,-1}). The block stays cited (`provedIn` chari1994guide).

## 2026-12-23 - proved for every semisimple type (not merged yet)
`QuantumWeight.quantum_weight_multiplicities` (MathlibExt/QuantumCasimir/WeylInvariance.lean): for a Cartan matrix of finite type and q in a field of characteristic 0 that is not a root of unity (algebraic q included): a simple module for every dominant weight, uniqueness, classification of the simple modules, complete reducibility, the weight multiplicities of the Lie algebra over any field of characteristic 0, invariance under simple reflections, and the tensor product rule. Axioms: propext, Classical.choice, Quot.sound. No hypothesis is left beyond `FinType a d` and a_ij <= 0; `finType_G2` shows that G2 qualifies.
Size of each layer (19 files, about 4,700 lines, in MathlibExt/QuantumCasimir/):
- Lusztig's form on words, dual bases, quantum Casimir, simplicity: WordForm, CanonicalElement, PreModule, Casimir, SlTwo, LoweringVanish, RadicalVanish, Simplicity.
- simplicity at q = 1 by the trace-form Casimir: RootSpaces, TraceCasimir, FiniteType, ClassicalSimplicity.
- existence: SerreRadical, VermaForm, SimpleQuotient, Existence.
- the theorem: Tensor, AllTypes, WeylInvariance.
Strangler debt: no new admit; the ratchets are being run on the final head.
Simplification: the general theorem contains the type A results for q not a root of unity (BraidKnotOctonion/QuantumWeightNotRootOfUnity, QuantumTensorRuleNotRoot, QuantumReducibleNotRoot) and those for transcendental q (MathlibExt/QuantumGenericTypeA). They could be retired to fsh-guts with the owner's consent; nothing was moved.
Next: the owner's card for the PR, after PR 17838 merges (same branch).

## 2026-12-23 - on the new main, owner's card posted
Branch claude/project-thread-ulzdgk at 646180cee2b, rebased on main after PR 17838 merged. KG-UPDATE PASS; 14 strangler ratchets clean vs 14c1b512ba; no admit. Six field entries in docs/audits/base-ring-exceptions.json, each with its reason. The trace-form Casimir and the specialisation at q now hold over every commutative Q-algebra.

## 2026-12-23 (01:55Z) - card renewed
Branch claude/project-thread-ulzdgk at f357984bc69, merged with main dfed577d1c. The owner's card now covers this proof and the R-matrix batch (one PR). KG-UPDATE PASS, 14 strangler ratchets clean, paper-preflight pass.

## 2026-12-23 - on the combined card
Branch claude/project-thread-ulzdgk 9b5f4b4afe8, one owner card with qou-86jb. 14 strangler ratchets clean, KG-UPDATE PASS.

## 2026-12-23 — PR #18094

Weight multiplicities, complete reducibility and tensor products of U_q(g) for every finite type, q not a root of unity, are in PR #18094 (`MathlibExt/QuantumCasimir/`). Owner card tap 2026-12-23 07:22Z: "Open it, merge when checks pass" (DR-2417). Close after the merge.

## 2026-12-23 - closed
PR #18094 merged at 13:50:48Z (69fd273de97). Evidence: `QuantumWeight.quantum_weight_multiplicities`, the ref of `prop:quantum-weight-multiplicities`, validation leanok; axioms propext, Classical.choice, Quot.sound; no sorry.
