# Confinement level of a GS basis without a ground ring: literature map and candidate statement

**Date:** 2026-12-12 · **Scope:** (a) analysis only. Nothing is wired, no Lean class is added,
nothing in `computations/` or `content/` changes. Everything marked **Candidate** is a
proposal for the owner, not a result. Measured values play no role.

Prompted by the owner: the confinement level of a Gröbner–Shirshov (GS) basis is defined after
the fibre functor τ (in `H_n(q)` over a ground ring), but should have a meaning in the braided
monoidal setting; the corpus already has an ILP in the quantum-pressure material; the sibling
thread has just made the Reeb pressure categorical (PR #13851, `ReebPressureBraided.lean`).

## 0. Literature-first status

Searched: the corpus (docs, content, Lean), `library/INDEX.md`, and the web (standard search;
only titles and URLs came back). **Update 2026-12-12 (§11): eight arXiv papers were uploaded by
the owner and read; those citations are now checked. The remaining rows of §2 are still from
memory.** `arxiv.org` is blocked in this
container, so no abstract was read. The "JWST little red dots" bond analogy is not in the
corpus and was not searched; it is treated as the owner's motivating picture only.

## 1. What the corpus means by "confinement level" (read, not derived)

* `ilp-solution-count-unwrap` (`knots-particles-confinement/`): the confinement level ℓ indexes
  the filtration `J^ℓ(q)` of `H_n(q)`. `N_ℓ(K,q)` is the number of integer solutions
  `x ∈ ℤ_{≥0}^M` of the Frobenius positivity ILP `G(q) x ≥ 0` inside `J^ℓ(q)`. NF-depth is the
  coarsest ℓ with `N_ℓ = 1`.
* The word "GS filtration" names **three inequivalent objects, all excluded as bridges to
  partition depth**: `2026-08-16-three-gb-filtrations-one-name`,
  `2026-08-26-no-shift-rescues-the-word-partition-bridge`,
  `2026-08-26-the-unit-coefficient-excludes-gs-definable-filtrations` (the unit has
  `τ(e_λ) ≠ 0` for every central idempotent, so any filtration spanned by normal forms drags
  `1` to the bottom).
* `graded-markov-trace-from-gs-filtration`: the Markov trace descends to `J^ℓ/J^{ℓ+1}` only
  where `J^{ℓ+1} ⊆ rad tr_M`. At `z = q³/(q²+1)` the radical is the blocks with three or more
  rows.

So the monomial-order dependence is not a presentation nuisance: it is the reason the existing
levels do not match the Wedderburn (partition) structure. That is the strongest internal
argument for a basis-free definition.

## 2. Ranked literature map

Held = present in `library/` (checked against `INDEX.md`). Nothing below the first two rows is
held. "Upload" = the owner would need to add it under `uploads/`.

| # | Source | Why it applies | Held? |
|---|---|---|---|
| 1 | Conti–Traverso 1991, *Gröbner bases and integer programming* (AAECC-9); Sturmfels, *Gröbner Bases and Convex Polytopes*, AMS 1996 (ch. 4 test sets, state polytope, Gröbner fan) | **Closest match to the owner's ILP-vs-GS link.** An integer program is solved by a Gröbner basis of a toric ideal; the choice of term order is a vertex of the state polytope; the Gröbner fan and universal Gröbner basis are the order-independent objects. The corpus pairs a GS filtration with an ILP without citing this. | no, upload |
| 2 | Ostrik 2005 (slq2, non-semisimple) and Lusztig 2003 | Negligible tensor ideal and semisimplification: the canonical, basis-free level structure at roots of unity. | **held** |
| 3 | Lusztig 1984/1985, two-sided cells and the a-function; Kazhdan–Lusztig 1979 | The filtration of `H_n` by two-sided cell ideals is canonical (no monomial order) and for `S_n` is the dominance/row-count order. The only filtration in the literature that matches the partition grading. | partly (Lusztig 2003 only) |
| 4 | Elias–Khovanov 2010; Elias–Williamson 2016 (Soergel calculus); Libedinsky; Rouquier (2-braid group) | Categorification of Hecke algebra whose Hom spaces have a basis-free (light leaves) and a positivity statement; cell ideals appear as thick tensor ideals. | no, upload |
| 5 | Dotsenko–Khoroshkin 2010 (*Gröbner bases for operads*, Duke 153); Bremner–Dotsenko (*Algebraic operads: an algorithmic companion*, 2016); Loday–Vallette, *Algebraic Operads* (ch. 8); Hoffbeck 2010 (properads) | Gröbner bases beyond associative algebras: shuffle operads, with the diamond lemma stated for tree monomials. Bridge from "monomial basis of an algebra" to "basis of a Hom-set in a symmetric monoidal presentation". | no, upload |
| 6 | Guiraud–Malbos 2009 (TAC 22), 2012 *Coherence in monoidal track categories*; Burroni 1993; Lafont 1995, 2003; Gaussent–Guiraud–Malbos 2015 (*Coherent presentations of Artin monoids*, Compositio); Alleaume 2016 (linear rewriting, oriented Brauer) | Rewriting directly in (linear) monoidal categories via polygraphs; critical branchings give the coherence cells; Artin monoids are the braid case. This is the correct home of "GS basis without a ground ring". | no, upload |
| 7 | Bokut–Chen 2014 (*Gröbner–Shirshov bases and their calculation*); Bokut–Shiao 2001 (Coxeter groups) | Already cited in `HeckeGSThree.lean` / `HeckeCompletion.lean` (Bokut–Shiao family). Source of the basis-dependent definition being replaced. | cited in Lean; not found in `INDEX.md` |
| 8 | Stanley 1988 (differential posets); Fomin 1994 (dual graded graphs); Lam (q-deformed / Hecke versions, to verify) | The **up/down operators on a graded graph** with `DU − UD = 1`; Young's lattice. The q-tower of the owner's remark is the Bratteli/Young graph with `D U − q U D`-type relations. Discrete Laplacian `U D + D U` appears naturally. | no, upload |
| 9 | Etingof–Nikshych–Ostrik 2005 (*On fusion categories*), FP dimension | Perron–Frobenius dimension as the unique positive eigenvector of the fusion matrix: the LP/cone statement at the level of `K_0`. | no, upload |
| 10 | Joyal–Street 1993 (braided tensor categories) | Free braided category on one object is the braid groupoid; supplies the braided side without a ring. | already on the survey's target list (`strand-tracking-survey`) |

Priority uploads: rows 1, 6, 4, 5 in that order.

## 3. Problem statement

**Basis-dependent (corpus).** Fix `A = H_n(q)` with a monomial order. A GS basis gives normal
forms; `J^ℓ` is a chosen filtration; the confinement level of a normal form is its index.
Different orders give different `J^•` (Gröbner fan), and none of the three readings matches the
idempotent grading (§1).

**What should be invariant.** Under change of term order the quantities that survive are those
of the **Gröbner fan**: the set of initial ideals and their common refinement, the universal
Gröbner basis, and the ILP optimum value. The level as presently defined is not among them.

## 4. Candidate basis-free definition (Candidate, unverified)

Let `(𝒞, ⊗, σ)` be a braided monoidal category generated by one object `V` with
`(σ−q)(σ+q⁻¹)=0` in `End(V⊗V)`, and `𝒦 = Kar(𝒞)` its idempotent completion (Krull–Schmidt,
canonical up to isomorphism; this is the categorical replacement for "choose primitive
idempotents", and uses no ground-ring basis).

1. **Level filtration.** Let `𝓘_ℓ ⊂ 𝒦` be the tensor ideals (thick, closed under ⊗ with any
   object) generated by an object `X`; order them by inclusion. At generic `q` these are
   indexed by upper sets of the fusion/Bratteli poset (partitions under dominance). Define
   `lvl(X) := min{ℓ : id_X factors through an object of 𝓘_ℓ}`. At roots of unity the same
   definition gives the negligible-ideal filtration (Ostrik, held).
2. **Basis-free ILP.** Let `K_0^+(𝒦) ≅ ℤ_{≥0}^{Irr}` be the positive cone of the Grothendieck
   semiring and `ℓ_λ` the linear functionals `x ↦ (multiplicity pairing with L_λ)` weighted by
   the categorical trace. The constraint `G x ≥ 0` is membership of `[X]` in the dual cone.
   `N_ℓ` is the number of lattice points of that cone supported on `𝓘_ℓ` with fixed image under
   the quantum-dimension functional. Gröbner/Conti–Traverso is then the statement that any
   ordering choice used to *compute* `N_ℓ` is a vertex of the state polytope, while `N_ℓ`
   itself is order-independent.
3. **Relation to the existing definition.** If the candidate is right, the corpus `J^ℓ` should
   be replaced by `𝓘_ℓ`'s image in `H_n(q)`, which is the cell-ideal filtration (row 3). This
   would explain why all three GS-defined filtrations fail (§1): they are order-dependent
   proxies for an order-independent filtration that is not monomial.

**Not shown:** that `𝓘_ℓ` coincides with `J^ℓ` for any order (§1 says it does not), that
`N_ℓ` reproduces the corpus counts (the 84 proton solutions), or that the construction
survives the convention-D degeneracy `y_(1³)=0`. Each is a testable follow-up. The candidate
also presupposes semisimplicity at generic `q`.

## 5. Does `σ² = hσ + 1` as a critical pair give it?

Short answer: **no, not by itself.** With one generator the rule `σσ → hσ+1` has a single
overlap `σσσ`, and both reductions end at `(h²+1)σ + h`. It is confluent. The level structure
comes from the **two-generator overlaps**: `σ_iσ_iσ_{i+1}`-type compositions. For three strands
the defining relations are already a GS basis (`HeckeGSThree`, six irreducible words); from
`H_4(q)` on, the Bokut–Shiao family is needed (`hecke_not_gs_basis_of_three_le`). So the first
level structure that is not trivial is the S-polynomial table (PR #11281), not the quadratic
relation.

What the quadratic relation does contribute is the **number `h`**: it is the absorption
coefficient of the rule, and the sibling's `reebOp_sq_hecke` shows it is also the pressure at
the monodromy: `reebOp (σ²) = (σ − σ⁻¹)² = h²`, a ring identity, no basis. So `h` is already
basis-free data attached to the critical pair; the level is not.

## 6. The up/down q-tower reading (owner's remark), stated carefully

`reebOp u = u + u⁻¹ − 2` is the discrete second difference acting on the weight grading
(`u^x ↦ (u + u⁻¹ − 2)u^x`). On the Bratteli graph of `H_•(q)` (add or remove a box, `n → n±1`)
the corresponding operator is the graph Laplacian built from the up and down operators
`U, D`. **Candidate:** an "adiabatic cable" is a connected subgraph of the Bratteli graph on
which the Laplacian acts with a constant eigenvalue (one pressure regime), i.e. a union of
cells where the level `lvl` is constant and the ILP count `N_ℓ` is unchanged by `U` and `D`.
Locking to a local regime then means invariance of `N_ℓ` under moves inside the cable. This is
precisely a statement in the language of differential posets (row 8). **No claim is made that
the Laplacian eigenvalue equals the Reeb pressure on the graph**; that is the content of the
open class `BondLengthIsPressure` and of this candidate.

## 7. Verdict and next steps

1. Literature supports the direction: the order-free ILP (Conti–Traverso, Sturmfels), the
   order-free filtration (Lusztig cells / thick tensor ideals) and the rewriting-in-monoidal-
   categories framework (Guiraud–Malbos, Dotsenko–Khoroshkin) all exist; the corpus uses none
   of them yet.
2. The existing GS filtrations are provably not the right object (three audits), which is the
   reason to adopt §4.
3. Suggested tests before any Lean: (i) at `n ≤ 5` compare `𝓘_ℓ` with the three `J^•`
   readings; (ii) recompute `N_ℓ` for the proton word via cone lattice points and compare with
   the stored count; (iii) check Laplacian-constancy on Young's lattice for `n ≤ 6`.
4. Owner uploads needed: Sturmfels 1996 (or Conti–Traverso), Guiraud–Malbos 2009/2012,
   Gaussent–Guiraud–Malbos 2015, Elias–Williamson 2016, Dotsenko–Khoroshkin 2010, Stanley 1988,
   Fomin 1994.

## 8. The ground ring is `End(1)`, and `[[q]]` versus `[[h]]` (owner question)

In a braided monoidal category the only ring one is allowed to use is `k := End(1)`, which is
commutative (Eckmann–Hilton). The Hecke relation `(σ−q)(σ+q⁻¹)=0` then says `q` and
`h = q − q⁻¹` are elements of `End(1)`; "without reference to `R`" means "over `End(1)`".

* `[[q−1]]`, `[[ħ]]` (`q = e^ħ`) and `[[h]]` are the **same complete local ring** in characteristic
  0: `h = 2 sinh ħ = 2ħ + O(ħ³)` has an invertible leading term, so `k[[h]] = k[[ħ]] = k[[q−1]]`.
  They differ only in coordinates; `h` is the coordinate in which `σ² = hσ + 1` and the monodromy
  pressure `h²` are polynomial, so it is the natural one here. The non-complete version is the
  Laurent ring `k[q^{±1}]`, which is where roots of unity (non-semisimple points) live; the
  completion at `h = 0` sees only the classical point `q = 1`.
* So the candidate setting is **`𝒞` linear over `End(1) ⊇ k[[h]]`, deformation of the symmetric
  (`q = 1`) category**. The `h`-adic filtration of `End(1)` then gives a grading by `h`-order. The
  Reeb pressure at the monodromy is `h²`, i.e. it has `h`-order 2.
* **Candidate (not shown):** the confinement level is the `h`-adic order at which an ILP
  solution or a normal-form coefficient first becomes non-trivial. This is plausible because
  the Drinfeld `D_ℏ` category is in the corpus (KZ associator), but it conflicts with the
  fact that the Wedderburn splitting needs `q` generic, not formal: an `h`-adic filtration
  sees `H_n` as a deformation of `k[S_n]`, the idempotent grading sees the generic fibre.
  Whether the two filtrations agree is a test (compare for `n ≤ 5`), not an assumption.
* The unit-coefficient obstruction (§1) is stated in `End(1)`-linear terms: `τ(e_λ) ≠ 0` is a
  unit statement in `k((h))`, which is why it survives this move.

## 9. Pre-transcription classification (from the strangler thread, 2026-12-12)

`scripts/pre-transcription-audit.py` classifies a module by regex over comment-stripped code; the
highest-stage match wins. T4 and T3 (Matrix, `[Field]`, `ModuleCat`, `LinearMap`, `→ₗ[`,
`[Module`, `Submodule`, `TensorProduct`) are not allowed in a new module; T2 (`[CommRing]`,
`[Preadditive]`, `[Linear]`, `Polynomial`, `ℤ`, `ℚ`, …) is allowed only without T3/T4 tokens.
Classification of the candidate's statements, scope (a), a heuristic classifier and not a proof
of basis-freedom:

| Statement | Stage | Condition |
|---|---|---|
| Graph with nonnegative weights | T0 | weights in an ordered monoid/semiring (`[AddCommMonoid]`, `[OrderedSemiring]`); any `ℤ`/`ℚ` or `[CommRing R]` gives T2 |
| Cone lattice points | T2 | stated as a subset of `ι → ℤ` or `ι →₀ ℕ`; avoid `Submodule`, `→ₗ` |
| Krull–Schmidt completion, multiplicities `ι →₀ ℕ` | T0 or T2 | `[Preadditive]`, `[Linear R]`, idempotent completion; no `ModuleCat`/`Module` |
| ILP over `End(𝟙)` | T2 | state in `[Preadditive C] [Linear R C]` form with `R := End 𝟙`; `Module.End` and `LinearMap.trace` are T3 |

Any module that must say `Module.End` or `Matrix` belongs in an existing tracked T3/T4 home or
needs a `Strangler-admit:` line in the PR body.

## 10. Electrical-network test of the dual-cone ILP (from the SM-36 thread, PR 13817)

Checked by that thread against its three probes, not against the dual-cone ILP itself. Scope (a).

| Network | Fits the cone shape (Laplacian `Σ c_e (e_i−e_j)(e_i−e_j)ᵀ`, `c_e ≥ 0`)? | Integer lattice points? |
|---|---|---|
| FCC unit-conductance | yes | yes (`c_e` integer) |
| Bratteli tower | yes | no: conductances are real Markov ratios |
| Tait, unit-conductance arm | yes | yes |
| Tait, Goeritz-signed arm | **no**: negative `c_e`, indefinite Laplacian | — |

* Y–Δ, `c_ab = c_a c_b/(c_a+c_b+c_c)`, preserves the cone but **not** integer lattice points; neither does
  Kron reduction. So "integer conductances as lattice points" needs divided-power or
  cleared-denominator conductances. This matches the corpus rule "Lean is ring-first, with divided
  powers, no fractions" and is a constraint on the candidate, not a refutation.
* The network's terminal condition shorts a whole slot. That is a different constraint from the
  per-pair dual cone, so the candidate must keep the two apart.
* Consequence for §4: the ILP count `N_ℓ` is a lattice-point count only in the integer-conductance
  fragment (FCC, Tait unit arm). For the Bratteli tower it is a polytope volume, not a count.

## 11. Checked citations and what they say (read 2026-12-12)

Light ingest (owner rule 2026-12-04): bibliography entries in `folio/references/` with access
status, no full text in public qou. Files were read from `/mnt/project-files/arxiv-gs-lit/`.
The arXiv-hosted reference checker (`scripts/check-references-bib.ts`) could not run here (the
platform module is missing), so `references.bib` was not regenerated.

**Corrections to §2.**
* `1203.5053` is **Dotsenko–Khoroshkin, *Quillen homology for operads via Gröbner bases*** (v3,
  2013), not unidentified.
* `1403.3620` is **not** Elias–Williamson; the uploaded file is a lattice-QCD paper on graphene.
  *Soergel calculus* is already in the bibliography as `elias-williamson2016-soergel-calculus`
  (arXiv 1309.0865, per that entry). The Elias–Williamson row of §2 stays unread.
* Already in the bibliography and not duplicated: `guiraud-malbos2018` (arXiv 1402.2587, the
  Squier survey), `etingof-nikshych-ostrik2002` (math/0203060).
* New entries: `dotsenko-khoroshkin2010`, `dotsenko-khoroshkin2011-resolutions`,
  `dotsenko-khoroshkin2013-quillen`, `guiraud-malbos2009-finite-derivation-type`,
  `ara-et-al2025-polygraphs`, `elias-khovanov2010-soergel-diagrammatics`.

**What each says about a basis-free GS level and the rewriting side** (abstracts, introductions
and the cited sections; not a full proof-level read).
1. **Dotsenko–Khoroshkin, Gröbner bases for operads (0812.4069).** The introduction states the
   exact obstruction: the usual definition needs a monomial basis of the free monoid *and an
   ordering compatible with the monoidal product*, and for symmetric operads no such ordered basis
   is known. Their remedy is to change the monoidal category (shuffle composition) so that a
   compatible ordering exists, and they prove an operadic Diamond Lemma and Buchberger
   algorithm. This is the closest published precedent for "a GS basis in a monoidal setting
   without a ground-ring basis", but it still uses an ordering; it moves the choice into the
   category, it does not remove it.
2. **Dotsenko–Khoroshkin, Free resolutions (0912.4895) and Quillen homology (1203.5053).** A GS
   basis gives a "monomial replacement" of an algebra in any such monoidal category, with a
   combinatorial resolution and a deformed differential (Anick's resolution for associative
   algebras). Relevant to the candidate: the homological invariants (Quillen homology classes) are
   independent of the order, while the basis is not. That supports defining the level through an
   invariant of the algebra rather than through the normal forms.
3. **Guiraud–Malbos (0810.1442; survey 1402.2587).** Rewriting for n-categories via polygraphs;
   confluence is checked on **critical branchings**, and a convergent presentation has a homotopy
   basis generated by them (their Prop. 4.3.4 per the text); Squier's theorem recovered. In this
   language the S-polynomial table is the list of critical branchings and the `σ² → hσ+1` check
   in §5 is the trivial critical branching. Reidemeister moves for braids and knots are named in
   their introduction as a case of the framework.
4. **Ara–Burroni–Guiraud–Malbos–Métayer–Mimram, *Polygraphs* (2312.00429).** The contents list
   **linear rewriting** (§6, including "Linear Bases Induced by Monomial Orders", §6.3),
   **coherence in monoidal categories**, and **coherence in symmetric and braided monoidal
   categories** (§12.5), and linear polygraphs (§18.3). This is the framework that contains the
   candidate setting (braided, `End(1)`-linear) directly. §6.3 is where a monomial order
   *induces* a linear basis: the order is an auxiliary choice there too.
5. **Elias–Khovanov (0902.4700).** The Soergel bimodule category of `S_n` presented by planar
   diagrams with local generators and local relations, categorifying `H_n`; the Kazhdan–Lusztig
   basis appears through the Grothendieck group (their text cites Soergel's theorem). It gives a
   diagrammatic, ring-free-in-spirit presentation of the Hecke category, but the cell ideals
   themselves are not discussed in the part read.
6. **Etingof–Nikshych–Ostrik (math/0203060), §8.** Frobenius–Perron theorem applied to a unital
   based ring of finite rank (Lusztig's sense): the multiplication matrices of the simple basis
   have nonnegative entries, so each simple has a Perron eigenvalue, giving an algebra
   homomorphism `A → ℝ`. This is the checked version of the "LP/cone optimum at the level of
   `K_0`" in §4: the cone is `K_0^+` of a *based ring*, whose distinguished basis is the set of
   simples and is canonical, not chosen.

**Net effect on the candidate (§4).** Nothing read contradicts it, and nothing proves it.
The literature confirms the *problem* (order-dependence is acknowledged in the opening of
Dotsenko–Khoroshkin) and supplies two frameworks for the braided monoidal side (polygraphs;
shuffle monoidal categories). It does **not** supply a definition of a level that is independent
of the order for Hecke algebras; the cell-ideal filtration remains the only candidate, and
Graham–Lehrer (held) is the next thing to read for it.

**Still missing:** Conti–Traverso, Sturmfels, Stanley, Fomin (not on arXiv); the real
Elias–Williamson *Soergel calculus* PDF.

## 12. Ribbon twist, writhe and jets; operads; orderings (added 2026-12-12; scope (a), nothing wired)

**12.1 Twist jets (ħ-direction, q = e^ħ).** Checked in the corpus: `T0FullTwist.lean` (θ natural automorphism of the identity with balancing θ_{X⊗Y} = (θ_X⊗θ_Y)∘c∘c; full twist acts by θ_D θ_A⁻¹θ_B⁻¹θ_C⁻¹) and new `T0TwistJetOrders.lean` (T0, sorry-free, lean-direct exit 0): `mono_comm_tensorHom` (monodromy commutes with f⊗g), `balance_swap`, `mono_eq_defect` (M_{X,Y} = (θ_X⊗θ_Y)⁻¹ ≫ θ_{X⊗Y}).
Standard (not corpus-checked) U_q(sl2) values: θ_j = q^{2j(j+1)} = exp(ħC_j), C_j = 2j(j+1). On V_k ⊂ V_{j1}⊗V_{j2}: C_k − C_{j1} − C_{j2} = 4 J₁·J₂ =: Ω.
| order | content | what it says |
|---|---|---|
| 0 | θ_j = 1 | twist trivial; balancing trivial |
| 1 | ħC | Δ(C) = C⊗1 + 1⊗C + Ω, Ω = 4J₁·J₂ the infinitesimal braiding (Casimir tensor); this is the Lie-level balancing |
| 2 | ħ²C²/2 | cross term Ω(C₁+C₂): consistent because C is central, equivalently θ and M commute (Lean `mono_comm_tensorHom`); no new datum |
| 3 | ħ³C³/6 | same: all higher jets of θ are powers of order 1; nothing new from the twist alone |
So for a central Casimir twist the jets stop producing new data after order 1 (flatness = [C,Ω]=0). New data in ħ appears only from the associator (Φ_KZ: ζ(2)[t₁₂,t₂₃] at order ħ²), not from θ. Open: whether non-Casimir (non-central-exponential) twists occur in QU/QOU; not checked.

**12.2 Writhe.** Corpus block `divided-power-and-q-exponential-tangent-dictionary` says the degree-one quotient I/I² of the augmentation ideal on B₃ recovers the abelianised writhe readout (gh−1) ≡ δ_g+δ_h mod I². So writhe is the order-1 jet in the group/augmentation-ideal direction, while θ's jets above are in the ħ direction; they are different directions. Link between the weak-vertex writhe w and this is not checked.

**12.3 Operads (owner question).** QU/QOU is braided, not symmetric; the symmetric-group-action loss flagged for Dotsenko–Khoroshkin concerns symmetric operads. No braided-operad Gröbner source was read.

**12.4 Orderings (probe `computations/probes/hecke_gs_orders/`, preregistered).** H_3/H_4/H_5, all deglex orders on generators: n! normal words and the Coxeter-length Hilbert series in every order; minimal leading-monomial sets differ (n=4: 7 or 8; n=5: 13..20); intersection over orders is only {σ_i²}. Graded Tor of the nilCoxeter gr (exact mod 32003): N_3 Tor_1..4 = 2,3,4,5; N_4 Tor_1..3 = 3,6,10 (deg ≤ 8); Anick counts are ≥ Tor in every order and never reach Tor_2 = 6 in H_4 (min 7). So Tor of the filtered-graded object is an order-free invariant and a candidate level; leading monomials only bound it. Caveats: own Anick enumerator, internal degree cap, n=5 Tor not run.

**12.5 N-table leads tried against the twist lemmas (2026-12-12; scope (a)).**
- **N30 meson (works, partly).** `mono_on_singlet` + `twist_unit` give, ring-free, M_{X,Y} ≫ f = (θ_X⁻¹⊗θ_Y⁻¹) ≫ f for every singlet map f : X⊗Y → 𝟙, with θ_𝟙 = 𝟙. The row's `q^{−16/3}` therefore reduces to the single datum θ_W = q^{8/3}, i.e. θ = q^{(λ,λ+2ρ)} with (λ,λ+2ρ) = 8/3 for the SL₃ fundamental (same convention as θ_j = q^{2j(j+1)} for sl₂, where (ω,ω+α) = 3/2 at j=1/2; consistent, not Lean-proved). Not proved: the value of θ_W, and that W̄ is the dual in the corpus sense.
- **N13 Markov / quantum trace (not reached).** The Markov II move is the ribbon identity "partial trace of the braiding = twist", which needs duals and a pivotal trace. The T0 lemmas have neither; `mono_pair_commute` does not supply it. Missing lemma: ptr(β_{X,V}) = θ_X, on top of `T0PivotalTorsor`.
- **N8 / N2 / N29 writhe and framing (not reached, same missing lemma).** Framing ±1 of the closed σ^{±1} is the twist exponent only through that same partial-trace identity. The N8 antiparticle inconsistency (Route A vs mirror word) is not affected by any twist lemma.
- **SM rows 28-29, compute, eightfold:** no corpus row found that uses twist jets; nothing tested.

## 13. Monodromy `M_{X,Y}`, `P¹∖{0,1,∞}`, Kim and Grothendieck–Teichmüller (scope (a); nothing wired)

**Question (owner, 2026-12-12).** How does `M_{X,Y} = β_{X,Y} ≫ β_{Y,X}` relate to Kim's work on the étale
`π₁` of `P¹∖{0,1,∞}`?

**Corpus search (run 2026-12-12).** Bibliography, `library/`, `docs/audits/`, and `folio/quantum-observable-universe/`
for Kim, Selmer, Chabauty, Belyi and Grothendieck–Teichmüller. Held and relevant:
`drinfeld1991-gal-qbar`, `furusho2010`, `brown-motivic-p1-three-points`, `kim2020-arith-cs1` (bibliography),
and the ingested `drinfeld1991-quasitriangular`, `arxiv-math-0702128v3` (Pentagon and hexagon equations),
`motivicperiodsandp1minus3pointsv3`. Prior in-repo work:
`docs/audits/2026-11-27-grt-action-pentagon-derivation.md` (GRT acts on associators; `GRTAction.lean`),
`docs/audits/2026-12-05-rational-associator-adelic-poles-variety.md`. **Not held:** any of Kim's
unipotent-Albanese / Selmer-variety papers; no Kim Selmer text was found in `library/`.

**The relation.**

* *Checked in the corpus* (Drinfeld 1991, `library/drinfeld1991-quasitriangular`; Furusho 2010): the
  associator `Φ` is a group-like element satisfying pentagon and hexagon, and `GT`/`GRT` act on the set of
  associators (`GRTAction.lean`, `pentagon_act`, sorry-free).
* *Proved here, `T0FullTwist.cyclic_braid_cube`:* the full twist equals `(M_{A,B} ⊗ id_C) ≫ M_{A⊗B,C}`. In
  `π₁(M₀,₄) = π₁(P¹∖{0,1,∞})` (free on two generators = pure braids `P₃` modulo centre) this is the product
  relation: two generators are `M_{A,B}` and `M_{B,C}`, the third loop is `M_{A⊗B,C}`, and `θ` is the central
  part.
* *From memory, not checked against a text held here:* (i) Belyi's theorem and the Galois action
  `Gal(Q̄/Q) → GT` on the profinite `π₁` of `P¹∖{0,1,∞}` (Drinfeld 1991 states the embedding; the
  library copy was read only for the `GRT` formula); (ii) Kim's use of the unipotent completion of this `π₁`
  with its Galois action to cut out rational/integral points by Selmer varieties (M. Kim, *The motivic
  fundamental group of P¹∖{0,1,∞} and the theorem of Siegel*, Invent. Math. 2005; *The unipotent Albanese map
  and Selmer varieties for curves*, Publ. RIMS 2009; both unverified against the papers); (iii) that the
  lowest term of the unipotent `Φ_KZ` is `ζ(2)[t₁₂,t₂₃]`, the jet in §12.1 (Brown's motivic paper, held, is the
  place to check).

**What this does and does not give.** The braided-side statement (`M` as a pure-braid loop; twist as the central
loop) is Lean-proved with no ring. The arithmetic side (Galois action, Selmer varieties) is not formalised
and nothing in this repository uses it. No claim is made that Kim's `π₁`-level constraints bear on the
confinement level; that is an untested question, not a result. Open follow-up if wanted: read Brown
(`motivicperiodsandp1minus3pointsv3`) for the `π₁^{dR}` / unipotent statement and Kim 2005/2009 once ingested
(not held; needs the owner to upload or to allow the fetch).

## 14. Correction: the Drinfeld isomorphism and ribbon pivotal structure already exist (2026-12-12)

An earlier statement in this thread said the Drinfeld isomorphism `u_V`, the pivotal structure
`u∘θ` and its monoidality were missing and would need building. **That was wrong.** All three are in
the repository, sorry-free: `MathlibExt.drinfeldIso` and `drinfeldIso_naturality`
(`MathlibExt/PivotalCategory.lean`), `QOU.MathlibExt.twist_drinfeld_monoidal` and the instance
`pivotalOfRibbon` (pivotor `θ ≫ drinfeldIso`; `BraidKnotOctonion/BraidedTensorDual.lean`), and
`qTrRight_eq_qTrWith_twist` (`BraidKnotOctonion/CategoricalSMatrix.lean`): under `pivotalOfRibbon` the
right trace is the braided closure with `θ` inserted. Found by reading `MathlibExt/` before building.

**Convention (`MathlibExt/Ribbon.lean`, `BalancedCategory`):** balancing is
`θ_{X⊗Y} = β_{X,Y} ≫ β_{Y,X} ≫ (θ_X ⊗ θ_Y)` (diagrammatic order); the trace inserts `θ`, not `θ⁻¹`.

**What is still missing** is only the kink lemma, `ptrRight β_{V,V} = θ_V^{±1}` for `pivotalOfRibbon`
(the sign is not settled); `T0CurlIsTwist.CurlIsTwist` states it as a Conditional class (no instance).
Both sets (pivotal structures, twists) are torsors under monoidal automorphisms of `𝟭 C`, so the
statement is a compatibility, not a consequence of the ribbon axioms alone.

## 15. Lead tracker (bean `qou-nqnx`; PR 13853, issue 13852)

Statuses: proved / Conditional / negative / open. Threads are named by title; ids are in bean `qou-nqnx`.
"Mine" = this thread (Categorify GS confinement level without R).

| # | Lead | Owner | Status | Commit / Lean names | Next step |
|---|------|-------|--------|---------------------|-----------|
| 1 | Basis-free confinement: dual-cone ILP | mine | Conditional (statement + Lean cone lemmas) | 28972ff63; `ConfinementConeILP` (`Feasible`, `lapForm_nonneg`, `ydelta_not_integral`) | test on a second example beyond the electrical network |
| 2 | Twist jets, orders 1-2 | mine | proved (T0) | `T0TwistJetOrders` (`mono_on_singlet`, `mono_pair_commute`, `twist_unit`, `sl2_defect_top`) | order 3 is C³/6, nothing new; associator needed |
| 3 | Kink lemma: ptr β_{V,V} = θ_V^{±1} (`CurlIsTwist`) | mine | **positive half proved** (sorry-free, lean-direct exit 0, axioms propext/choice/Quot.sound); negative half open | `T0KinkLemma`: `ptrRight_braiding_eq_twist`, `ptrRight_stabilise_twist`; convention: positive twist, pivotor `θ ≫ drinfeldIso`, trace inserts θ | negative curl `ptr β⁻¹ = θ⁻¹`: needs balancing + `twist_dual` |
| 4 | N13 Markov II | N-table thread | Conditional on #3 | `ptrRight_stabilise_pos/neg` | N-table thread to consume |
| 5 | N8 / N2 / N29 framing readings | N-table thread | Conditional on #3 | same | same |
| 6 | N30 meson θ_W = q^(8/3) | N-table thread | Conditional (class `ColourTwistValue`, no instance) | 44dbd4a16; `T2ColourTwistValue.meson_singlet_scalar` | derive θ_W from the Casimir (#12) |
| 7 | N32 framing normalisation | N-table thread | open, not tested here | none | route via #3 |
| 8 | N46 Gröbner/Tor bound | N-table thread | open | `computations/probes/hecke_gs_orders` | n=5 Tor, non-deglex orders |
| 9 | N24 positivity | N-table thread | open, not tested here | none | check against the ILP cone (#1) |
| 10 | E3 / E4 / E8 jets (eightfold) | eightfold thread | open, not tested here | none | apply jets of θ |
| 11 | Kim / Grothendieck-Teichmüller | mine | audit section only (§13) | c2d36f517 | ingest Kim 2005/2009 (not held) |
| 12 | Casimir / Cartan in braided terms | Cartan thread | open | none yet | thread "Prove twist-Casimir and Cartan in braided terms" |
| 13 | Order-2/3 associator jet | mine | open | none | Φ_KZ term ζ(2)[t12,t23] |
| 14 | Tor / Quillen at n=5 | mine | partial (N3, N4 done) | `probe/tor.py`, f2dfbb8ca | run n=5 |
| 15 | QU/A and symmetric operads | mine | negative for the obstruction (braided, not symmetric) | audit §12.3 | none |
| 16 | Reeb pressure remarks | fluid thread (PR 13851) | open | `ReebPressureBraided` (sibling PR) | cross-link after PR 13851 merges |
| 18 | J^ℓ vs unipotent (I-adic) | mine | negative: a_k = 1,3,3,3.. (n=3), 1,6,12,12.. (n=4), not the length series (§15.2) | `probes/hecke_gs_orders/iadic.py` | dual-cone test (rows 1, 9) |
| 17 | Scorecard / SM rows | SM and scorecard threads | open | none | consume #2, #3, #6 |

### 15.1 Result: J^ℓ versus I^ℓ (n = 3, 4) is ill-posed at generic q (2026-12-12; scope (a))

Asked: is the corpus filtration `J^ℓ` the image of the I-adic filtration `I^ℓ` (augmentation ideal of the
pure braid group algebra), the unipotent-dual filtration of §12? **Argued, not computed:** at generic `q`,
`H_n(q)` is semisimple, so every two-sided ideal `I` satisfies `I² = I` and the I-adic filtration of
`H_n(q)` is constant after one step. There is nothing to compare `J^ℓ` with. Two further reasons the
literal comparison cannot be run: `J^ℓ` is not a canonical object (it depends on the GS order, §12.4), and
it is a length / NF-depth filtration, whereas `I^ℓ` is a nilpotence filtration.

What is well posed instead (not run): (a) the `(q−1)`-adic filtration of the lattice `H_n` over `ℤ[q^{±1}]`
localised at `q = 1`, which is the jet order of §12.1 and is basis-free; compared with the NF-length
filtration of each GS order, at `n = 3, 4`; (b) the I-adic filtration of `ℚ[P_n]` itself (before the Hecke
quotient), whose associated graded is the Drinfeld–Kohno algebra. Status: open, not tested; tracker row 18.

### 15.2 Results of the two well-posed variants (2026-12-12; scope (a); nothing wired)

**(a) (q−1)-adic filtration of the lattice.** Not a filtration worth comparing: it is scaling by `(q−1)^k`.
Replaced by the measurable quantity below (preregistered before running, `PREREG.md` addendum 3).

**(a′) I-adic image in `H_n(e^ħ)`, measured** (`computations/probes/hecke_gs_orders/iadic.py`, exact mod
32003, regular representation): `a_k` = rank of the `ħ^k`-coefficients of length-`k` products of
`(A_ij − 1)`. n=3: `1,3,3,3,3,3,3` (k ≤ 6). n=4: `1,6,12,12,12,12` (k ≤ 5). The Coxeter-length series are
`1,2,2,1` and `1,3,5,6,5,3,1`. **No match**: the I-adic graded image stabilises and does not terminate with
length. So the unipotent (I-adic) filtration is not the NF-length filtration of any GS order, in this measure.
Caveats in `RESULTS.md`.

**(b) I-adic filtration of `ℚ[P_n]` itself.** *From memory, not computed here:* Quillen/Kohno give
`gr ℚ[P_n] = U(t_n)`, the universal enveloping algebra of the Drinfeld–Kohno Lie algebra. For n=3,
`P_3 ≅ F_2 × ℤ`, so the graded dimensions are the coefficients of `1/((1−x)(1−2x))`: `1,3,7,15,…`. The
image in `H_3` (rank 3 from degree 1 on) is a quotient of that; the Hecke relation kills most of it.
Consequence for the lead: the unipotent filtration is real on the braid side (it is the jet order) and
dies in the Hecke quotient; a basis-free definition of the confinement level would have to be built on the
dual cone (§1-§3), not on `I^ℓ`. Status: negative for `J^ℓ = I^ℓ`; open for a direct dual-cone test.


### 15.3 Kink lemma, positive half (2026-12-12)

`QOU/PreTranscription/T0KinkLemma.lean` proves `ptr_V (β_{V,V}) = θ_V` for `pivotalOfRibbon`
with no hypothesis. Proof: the pivotor is `θ ≫ drinfeldIso`; `rightDualIso_hom_evaluation` turns
the Drinfeld evaluation into `β_{V,V^*} ≫ ε_V`; the hexagon, naturality of the braiding against
`η`, and the snake identity show the kink with that evaluation is `id_V`; naturality of `θ` and
of the braiding moves the remaining `θ_V` out. Sign: **θ, not θ⁻¹** (positive twist, balancing
`θ_{X⊗Y} = M_{X,Y} ∘ (θ_X ⊗ θ_Y)`). Consequence: Markov II with framing
`ptr_V(stabilise β β_{V,V}) = β ∘ (id_X ⊗ θ_V)` holds unconditionally (`ptrRight_stabilise_twist`),
which is the positive-crossing hypothesis that N13 and the N8/N2/N29 framing readings used.
The negative curl (`β⁻¹`, `θ⁻¹`) is not proved; the `CurlIsTwist` class keeps both fields.

### 15.4 Dual-cone candidate: what it is invariant under (2026-12-12)

`QOU/PreTranscription/T2ConeInvariance.lean` (sorry-free, lean-direct exit 0) proves two
invariances of the integer-point set `F(g)` of the dual cone of rows `g`: positive row rescaling
(`feasible_rowScale`, i.e. rescaling a Wedderburn block by a positive `y_λ`) and relabelling of the
lattice generators by a bijection (`feasible_reindex`). So, **for the candidate**, only the rows
carry content and the generators' labelling does not. Scope (a). Not shown, and still the open
claim: that the corpus Frobenius-positivity rows are a canonical family independent of the GS
basis. A non-permutation unimodular change of basis does not preserve nonnegativity of
coordinates, so no invariance under it is claimed.

### 15.5 Frobenius-positivity rows are order-independent (n = 3, 4) — result (2026-12-12)

Probe `computations/probes/hecke_gs_orders/frows.py` (PREREG addendum 4 written first; exact in ℚ at
q = 2, Markov parameter z = q³/(q²+1), convention D; trace checked: `tr(ab) = tr(ba)` on all 576 pairs
at n = 4, `tr(σ₁) = z`, `tr(σ₁σ₂) = z²`). For every ranking of the generators (2 at n = 3, 6 at n = 4)
the GS normal forms (actual NF: a word is kept iff its image is independent of the images of smaller
words) are 6 resp. 24 words, **every image is a single `T_w`** (0 non-reduced), the NF depths are the
Coxeter lengths (`0,1,1,2,2,3` and `0,1,1,1,2,2,2,2,2,3×6,4×5,5×3,6`), and the sorted Gram matrices
`G_ij = tr_M(b_i b_j)` are **identical across all orders** (equal up to simultaneous row/column
permutation).

Reading (scope (a): q = 2 only, n ≤ 4, deglex orders from generator rankings only, no other monomial
orders): the corpus ILP rows are not an artefact of the GS order, and the NF-depth filtration is the
Coxeter-length filtration for every such order. What does vary with the order is the set of leading
monomials (earlier probe: 7 vs 8 at n = 4), not the normal-form basis. This weakens the "chosen
filtration" reading of the confinement level: the length filtration is canonical given the crossing
generators. It does **not** show it is basis-free in the braided-category sense (it uses the generating
crossings), nor that it equals any cell filtration.

### 15.6 Tor for n = 5 (nilCoxeter N₅) — result

PREREG addendum 5 predicted Tor₁ = 4 and Tor₂ = 10 (internal degree ≤ 4). Measured (`tor.py`, mod 32003):
`Tor_{1,1} = 4`, `Tor_{2,2} = 7` (4 squares + 3 commutations), `Tor_{2,3} = 3` (braid relations):
total 10 as predicted. Consistent with the Coxeter presentation being minimal at n = 5. Higher Tor and
Anick counts at n = 5 not run.

### 15.7 Free parameters of the associator per degree (from the held source, marked)

Source: Brown, *Motivic periods and P¹∖{0,1,∞}* (`library/motivicperiodsandp1minus3pointsv3`, §5):
the elements `σ_{2n+1} = ad(x₀)^{2n}(x₁) + (higher depth)` freely generate a graded Lie subalgebra
`g ⊂ Lie(₀Π₁)(ℚ)` (Thm 1.2), e.g. `σ₃ = [x₀,[x₀,x₁]] + [x₁,[x₁,x₀]]`; rational associators form a
torsor under the corresponding group. Degree counted in the letters `x₀, x₁`. Dimensions of `g` per
degree (computed here as the free Lie algebra on generators of degrees 3, 5, 7, …, from
`1/(1 − Σ t^{2k+1}) = ∏ (1 − tⁿ)^{−gₙ}`):

| degree | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 | 10 | 11 | 12 |
|---|---|---|---|---|---|---|---|---|---|---|---|
| free parameters `dim gₙ` | 0 (scale μ only) | 1 (σ₃) | 0 | 1 (σ₅) | 0 | 1 (σ₇) | 1 ([σ₃,σ₅]) | 1 (σ₉) | 1 ([σ₃,σ₇]) | 2 | 2 |

So at order 2 the associator has no free parameter beyond the scale; at order 3 exactly one (σ₃);
order 4 none. **Correction:** an earlier note in this audit/chat said the first free associator
parameter is σ₃ "at degree 4"; by the table it is degree 3 in the `x₀, x₁` word length (the shift I
quoted came from counting the modification of `Φ` one order up). The freeness of the σ's is a theorem
of Brown (resting on Deligne/Goncharov); relations of Ihara–Takao type appear only in the depth-graded
object. Whether our braided `QU` realises these parameters is not shown.

### 15.8 N30 weight-formula route (scope (a), Conditional)

`QOU/PreTranscription/T2WeightFormulaTwist.lean` (lean-direct clean, axioms propext/Classical.choice/Quot.sound, no sorry).

- **Proved:** the sl₃ weight arithmetic `weight3 a b = 3(λ,λ+2ρ)` on the Dynkin labels: 8, 8, 18, 20 for 3, 3̄, 8, 6 (`decide`); and the reduction `WeightTwist T W t 8 ∧ WeightTwist T W' t 8 ⇒ ColourTwistValue T W W' t`.
- **Assumed (Conditional class `WeightTwist`, no instance):** `θ_W = t⁸ • 𝟙` and `θ_{W'} = t⁸ • 𝟙` with `t³ = q`. This is the whole remaining content; it needs the q-Casimir of U_q(sl₃) acting by `q^{(λ,λ+2ρ)}`.
- **Cited, not re-proved:** the classical sl₃ Casimir value 3C = 8 on the fundamental (PR 13751, `Sl3QuadraticCasimir.lean`). Eightfold thread is retrying the q-Casimir with K_{ω_i} adjoined; N30 stays open until then.

## 16. Jet orders 0–3 of Frobenius duality, Haar invariance and the observability axioms (owner question 18:02Z; scope (a), nothing wired)

**Literature first.** Read in the corpus (not re-derived): `quantum-universes/haar-integral-hypotheses.md` (finite-dim Hopf: nonzero integral, unique up to scalar, Larson–Sweedler 1969; normalised integral iff cosemisimple, Sweedler 1969; O_q(G) generic q cosemisimple, Klimyk–Schmüdgen; fails at roots of unity), `quantum-universes/frobenius-pairing.md` (pairing = ∫∘μ, non-degenerate ⇔ snake identities), `qou-axioms-physical-reading.md` (rigidity; non-degenerate integration; observability Hom(1,Ad A)=0; measurability c₁=c₂=0; volume constraint). The held-library INDEX grep for Haar/Larson/Sweedler returned nothing; those three are cited from the corpus block, not read here. "Jet order" is the ħ-expansion, q = e^ħ, as in §12.1.

**Lean (T2, lean-direct clean, axioms propext/Classical.choice/Quot.sound, no sorry): `QOU/PreTranscription/T2JetOrderAxioms.lean`.**
- `isUnit_add_nilpotent_mul`: G₀ invertible ⇒ G₀ + ε·N invertible for central nilpotent ε in any ring (any jet truncation).
- `leftInvertible_of_mod`: B·A = 1 + ε·N ⇒ A has a left inverse (so is injective).
- `qint_symm`: [n] is invariant under q ↔ q̄. `qint_two_jet`: [2] = 2 + ħ²; `qint_three_jet`: [3] = 3 + 4ħ² (q = e^ħ truncated at order 3; orders 1 and 3 vanish; order 2 = (n³−n)/6).

| axiom | order 0 | order 1 | order 2 | order 3 |
|---|---|---|---|---|
| **Frobenius duality** (non-degenerate ∫∘μ; snake identities) | Gram invertible: the whole content | forced (lifts uniquely up to the nilpotent correction; Lean: `isUnit_add_nilpotent_mul`); for O_q(SU(2)) the Haar weight 1/[2j+1] has **no** order-1 term (`qint_symm`) | forced: weight 1/[n] = 1/n − (n²−1)ħ²/(6n)… no free parameter (checked n=2,3 by `qint_two_jet`, `qint_three_jet`) | forced and again **zero** (bar-even) |
| **Rigidity** (ev, coev, snake) | existence of duals | no obstruction (same lemma: snake composite = 1 + nilpotent) | same | same |
| **Observability** Hom(1,Ad A)=0 | the condition | stays zero: `leftInvertible_of_mod` (kernel cannot appear in a nilpotent thickening) | same | same; carries **no** ħ-datum |
| **Haar invariance** | ∫ unique up to scalar, normalised iff cosemisimple (cited, not Lean-proved here) | not proved here | not proved here | not proved here; fails at roots of unity (ħ-expansion of q = root of unity not formal) |
| **Measurability** c₁ = c₂ = 0 | topological | not proved here; expected deformation-invariant (discrete class) but unchecked | — | — |
| **Volume constraint** (q-det = 1) | det = 1 | not proved here | — | — |

**Reading.** The three axioms that are *open conditions* (non-degenerate form, rigidity, observability) are decided at order 0; jets add no free datum to them. Where jets are visible (the Haar-pairing weights in the SU(2) model) they are bar-even, so odd orders vanish and order 2 is fixed by n. This matches §12.1: the new ħ-data in QOU come from the associator, not from these axioms.
**Negatives and gaps (honest).** (1) Haar invariance order by order, measurability and the volume constraint are **not** Lean-proved here; they are listed as open rows. (2) The `qint` jets are the SU(2) model, not a general QOU. (3) Order-2/3 associator data (ζ(2), ζ(3), §15.7) enter the *pairing of A with itself* only via the associator, not tested here.

**15.8a Update from the eightfold thread (PR 13751, relayed 19:05Z; not re-checked here).** The q-Casimir of U_q(sl₃) is reported proved central in Lean (`UqSl3QuantumCasimir.lean`, `UqSl3CasimirFundamental.lean`; lean-direct exit 0, no sorry) as C = X·M with M = K_{2ε₁} adjoined, given a `TwistCompanion` M. On the fundamental C = m(q²+q⁻²+q⁻⁴)·1, a sum of q^{2(ω₁+ρ,ε_i)} terms, **not** q^{8/3}. Consequence for `WeightTwist`: the twist eigenvalue q^{(λ,λ+2ρ)} is the eigenvalue of the Drinfeld u-element / ribbon element, a different central element, so this Casimir does not discharge θ_W = t⁸. N30 stays Conditional; `WeightTwist` has no instance. The cube-root normalisation and the twist value are unproved. Source of the shape: recall (RFT/Drinfeld–Jimbo); the held library has no quantum-group text.

**15.8b N30 twist value: concrete witness (PR 13751, relayed 19:36Z; file not read line by line).** `UqSl3DrinfeldU.lean` proves, over a ring with q = t³, that the quantum partial trace (K_{2ρ} = diag(q²,1,q⁻²)) of the normalised Jimbo braiding on W⊗W is `t⁸ • 1` (`ribbon_twist`) and the inverse gives `t⁻⁸` (`ribbon_twist_inv`); weight arithmetic `casThirds` repeats mine. Caveat: convention-dependent (coproduct, pivotal), and an explicit matrix scalar, not the abstract u-element. Bridge status: `WeightTwist` remains a Conditional class with no instance, because identifying the matrix model with a `Twist C` on a braided monoidal category is not done; N30 can cite the concrete value under those conventions.

**15.8c Transfer lemma (builds on 15.8b).** `T2KinkWeightTwist.lean` (lean-direct clean, no sorry): `twist_eq_of_ptr` and `twist_eq_smul_of_ptr` — by the proved kink lemma `ptr_V β_{V,V} = θ_V`, any in-category computation `ptr β_{W,W} = t⁸ • 𝟙` gives `θ_W = t⁸ • 𝟙`. PR 13751's `ribbon_twist` is exactly that computation in a matrix model. Missing, and not done: realising that matrix model as a braided pivotal category so the hypothesis holds in it. I did not merge PR 13751 into this branch (its files moved to `QOU/Transcendental/EightfoldWay`, and a merge would pull its whole diff into this PR).
