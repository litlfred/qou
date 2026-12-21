# Vacuum loop extension, the mirror, the transpose and the half-twist: what the owner's reviews claimed and what checks

Thread: "Solve global inverse problem on aether filtrations". Issue #14116, PR #14117.
These are the checks on the owner's two reviews (13 Dec 2026), which came with 15 uploaded PDFs.

## 1. Proved in Lean (sorry-free; axioms at most propext, Classical.choice, Quot.sound)

`QOU/Core/VacuumLoopExtension.lean` works over any commutative ring `R` and divides by nothing.

- `S = R[X]/(X² + dX + 1)` is free of rank 2, with basis `1, q`.
  - Its unit is `q⁻¹ = −q − d`.
  - The mirror `q ↦ q⁻¹` is an `R`-algebra involution.
- `h = q − q⁻¹ = 2q + d` satisfies `h² = d² − 4` and `σ(h) = −h`.
- `q ∈ span_R{1, h}` holds if and only if 2 is a unit in `R`.
  - So without ½ the ring `R[h]/(h² − (d² − 4))` sits in `S` with index 2.
- `h = (q + 1)·ħ_q` holds exactly, where `ħ_q = 1 − q⁻¹`.
  - The mirror maps `ħ_q` to `−q·ħ_q`.
  - The review's "h = q ħ_q up to a q^{1/2} shift" is wrong; no half power of `q` enters.
- When `d² − 4 = r²` and `2r` is a unit, `e = (r + h)/(2r)` is an idempotent and the mirror exchanges `e` with `1 − e`.
  - This is the only place a division appears, and it is a hypothesis.
- The Kauffman step: adjoin `A` with `A² = −q`.
  - Then `A⁻¹ = −A q⁻¹`, and Kauffman's loop `−A² − A⁻²` equals `q + q⁻¹ = −d`.
  - So the tower `ℤ[d] ⊂ ℤ[q^±] ⊂ ℤ[A^±]` is two free rank-2 steps.

`QOU/Core/HeckeTranspose.lean` (new):

- `σ ↦ h − σ = −σ⁻¹` preserves the Hecke relation `(σ − q)(σ + q⁻¹) = 0` at the same `q`.
- It is an involution, and it exchanges the two characters `q` and `−q⁻¹`.

Already in the corpus and not repeated:

- `T2HeckeEigenvalues.character_eigenvalue`: the eigenvalues of `σ` are `q` and `−q⁻¹`.
- `n32_mirror_hecke_bar_isomorphism…`: `σ ↦ σ⁻¹` carries the relation at `(q, q⁻¹)` to the relation at `(q⁻¹, q)`.
- `T2LoopParameterLift.loop_parameter_lift` already gives `q⁻¹ = −(q + d)` and `(2q + d)² = d² − 4` for a root given inside `S`.
  - The new file adds the ring's existence, its freeness, the involution and the index-2 fact.

**Three different maps, kept apart.**

1. The mirror `σ ↦ σ⁻¹` is an isomorphism `H_n(q) → H_n(q⁻¹)`. It changes the parameter and does not swap `σ`'s eigenvalues.
2. The transpose `σ ↦ −σ⁻¹` is an automorphism of `H_n(q)`. It does swap the eigenvalues `q` and `−q⁻¹`, and it exchanges the trivial and sign representations.
3. The Galois involution of `S` is the mirror restricted to scalars.

Jones 1987, Note 4.6 (checked in the uploaded scan) is map 2, the Young-diagram transpose, written `g_i ↦ −q g_i⁻¹` in Jones's convention `g² = (q−1)g + q`. It is not the mirror. A citation of Note 4.6 for "mirror = Galois" is wrong.

## 2. Literature claims, checked against the PDFs

| Claim in review | Verdict |
|---|---|
| Snyder–Tingley 0810.0084: half-twist gives `Ξ_X : X → X*` | Wrong. The half-twist maps `V → V^{Ct}`, where `Ct: x ↦ t x t⁻¹` is a coalgebra anti-automorphism; `R = (t⁻¹⊗t⁻¹)Δ(t)` and the ribbon element is `t⁻²`. |
| Snyder–Tingley: obstruction is cohomological, Z/2 on simples | Inaccurate. Ribbon elements of `U_q(g)` are `s(φ) X⁻²` with `φ` a character of `P/Q` of order ≤ 2 (Thm 5.11). For `U_q(sl2)` no half-ribbon element has `t⁻²` equal to the standard ribbon element (Thm 5.17). |
| Morrison–Peters–Snyder 0808.0764: `A² = q`, so a fourth root is needed | Wrong. The crossing is `i q^{1/2} id − i q^{−1/2}(cup–cap)`, so `A = i q^{1/2}` and `A² = −q`. The loop is `[2]_q = q + q⁻¹`. |
| Etingof–Kazhdan q-alg/9506005 | Correct as cited: a field of characteristic 0, `k[[h]]`. |
| Kauffman 1987: loop `−A² − A⁻²` | Correct (Prop. 2.5, curl factor `−A³`). |
| Jones 1987, Note 4.6 = mirror/Galois | Wrong. It is the transpose automorphism (map 2 above). |

**Wrong arXiv ids in the first review.**

| id given | actual paper |
|---|---|
| math/9907034 (as Blanchet) | Hitchin, Lectures on special Lagrangian submanifolds |
| 1610.08174 (as Bruillard et al.) | an SKA radio-astronomy paper on AGN |
| 1305.7368 | "Why MgFeGe is not a superconductor" |

The second batch has the intended papers:

- Beliakova–Blanchet math/0006227 (modular categories of types B, C, D);
- Beliakova–Blanchet–Contreras 1411.4232 (spin modular categories);
- Bruillard–Galindo–Hagge–Ng–Plavnik–Rowell–Wang 1603.09294 (fermionic modular categories, 16-fold way).

## 3. Notation audit (report only)

- The register already names the Hecke amplitude `q − q⁻¹` as `h_A` and fixes `ħ_q = (q − 1)/q`.
- Bare `h = q − q⁻¹` appears in 215 `.md` files, against 40 that write `h_A`.
- 25 `.md` files use both bare `h` and `ħ_q`.
- In Lean, 109 files write `h` for `q − q⁻¹`.
- No bare Planck `h` was found.

The loop-value rename `d → δ` collides with three existing uses of `δ`:

- the first-order variation `d + δε` in `prop:loop-parameter-lift`;
- the coaction in the new comodule files;
- the Kronecker delta.

The sweep waits until PR #14160 merges; that PR uses `d` in four Higgs/EW blocks and five Lean docstrings, and its thread agreed to this order.

## 4. Gap A: braidings on Temperley–Lieb over any ring (third review)

`QOU/Core/TLBraidingQuadratic.lean`, sorry-free.

Let `e₁, e₂` satisfy `eᵢ² = δeᵢ`, `e₁e₂e₁ = e₁` and `e₂e₁e₂ = e₂`, and set `σᵢ = α + βeᵢ`.

- The R-III defect is `σ₁σ₂σ₁ − σ₂σ₁σ₂ = β(α² + δαβ + β²)(e₁ − e₂)`. This identity holds in every algebra.
- Suppose `β` is a unit and `e₁ − e₂` has no torsion. Then R-III holds iff `u = α/β` solves `u² + δu + 1 = 0`.
- The standard 2×2 representation `e₁ = [[δ,1],[0,0]]`, `e₂ = [[0,0],[1,δ]]` works over every commutative ring and has no such torsion, so there the iff holds with no extra hypothesis.
- R-II holds with an explicit inverse: `(u + e)(u⁻¹ + e) = 1`, where `u⁻¹ = −u − δ`.
- `σ − σ⁻¹ = u − u⁻¹ = h` and `h² = δ² − 4`.
  - Over a reduced ring with a faithful algebra, `σ = σ⁻¹` iff `δ² = 4`.
  - In general, `σ = σ⁻¹` implies `δ² = 4`, and `δ² = 4` only gives `(σ − σ⁻¹)² = 0`.
- For real `q > 1`, the discriminant equals `(q − q⁻¹)²`, which is positive. So the extension splits over ℝ.
  - It is a square in ℚ(q₀). It is a rational square only if `q₀` is rational, so the relay's wording "rational square" is not right as stated.

Corrections to the review's algebra:

- The review writes `S = R[q]/(q² − δq + 1)` with `[2]_q = δ`. With the loop `δ = −A² − A⁻²` that Kauffman and Gannon–Negron use, the root satisfies `u² + δu + 1 = 0`. The review's `+δ` loop belongs to the rescaled idempotent `−e`.
- "Étale iff chirality is non-degenerate" needs care. Étale means `δ² − 4` is a unit, while `σ ≠ σ⁻¹` only needs `δ² − 4 ≠ 0` (over a reduced ring). The two agree over a field.

Literature, checked against the PDFs:

- The paper cited as "Negron 2021" is Gannon–Negron, arXiv 2104.12821.
  - Its §6.1, Lemma 6.1, writes `c = af + b` and solves the half-braiding equation with `coev`.
  - It gets `ab = 1` and `d = −(a² + a⁻²)`, with four solutions `±ζ^{±1/2}`, over ℂ.
  - Our result works over any ring and leaves `β` free (it is a rescaling). The `±` in their answer is the overall sign.
- Morrison–Peters–Snyder 1501.06869 (trivalent categories) does classify the braidings of their trivalent categories (§8). ✓
- Alqady 2603.28970: over ℂ at generic `q`, the functor `TL ⊠ TL^rev ⊠ Rep(ℤ/2) → Z(TL)` induced by the braiding and the ℤ/2-grading is a monoidal equivalence.
  - It is braided only after the braiding is twisted by a bicharacter. The review leaves this twist out.

## 5. End(1) is not ℤ[δ] in general; components and gluing

- `ℤ[δ]` is End(1) only for the free Temperley–Lieb category on one self-dual generator. More generators give more closed-diagram scalars: several loops, and theta and tetrahedral values.
- When `1 = ⊕ 1ᵢ` splits by orthogonal idempotents, End(1) is the product `∏ End(1ᵢ)`.
  - ENO, "On fusion categories" (math/0203060), §2.4: in a multi-fusion category every simple object lies in exactly one `C_{ij}`.
  - The category is indecomposable exactly when the `C_{ij}` link the components. Indecomposable then forces all the `C_{ij}` to have the same global dimension, which is a compatibility condition.

`QOU/Core/ComponentChirality.lean`, sorry-free:

- Over `A₁ × A₂`, a root is a pair of roots, one per factor (`root_prod_iff`). So chirality is chosen one component at a time.
- Over a connected domain the only roots are `u` and `u'`, so a choice is a single sign.
- A ring map from `A₁ × A₂` to a domain kills one of the two factors. So when two components merge at a later filtration stage `B`, the maps run `B → A₁` and `B → A₂`.
- Gluing rule (`mixed_chirality_obstruction`): if a root of `B` restricts to `u` on one component and to `u'` on the other, then `h = 2u + δ` vanishes on one of the two. Away from the ramified locus, components that later merge must carry the same chirality.
  - This is the ℤ/2-torsor descent condition: a family of signs glues exactly when it is constant on each connected piece of the limit.
  - It is a statement about compatible root choices. It does not compute the limit of End(1).

Not yet done: the corpus does not compute its own filtration-limit End(1), so whether it is connected is open. A standard observation, not formalised here: a braiding forces `C_{ij} = 0` for `i ≠ j`. For `X ∈ C_{ij}` we have `1_i ⊗ X = X` but `X ⊗ 1_i = 0`. So a braided multi-fusion category is a direct sum over its unit components.

## 6. Chirality along the causality filtration

`QOU/PreTranscription/T2CausalChiralitySheaf.lean` (sorry-free) builds on the corpus's causal prefix site, `prop:trace-prefix-causal-site` (`T0PrefixCausalSite.lean`). That site is a distributive lattice of causal histories with `⊥`, and it is covered by finite joins.

Definitions:

- A *vacuum presheaf* assigns a commutative ring `A a` to each stage, with ring maps restricting along `a ≤ b`, and a loop value `δ` that is stable under restriction.
- A chirality choice at stage `a` is a root of `u² + δu + 1` in `A a`.

Results:

- `roots_binaryGluing`: suppose the vacuum rings glue over binary joins, i.e. `A(a ⊔ b) = A a ×_{A(a⊓b)} A b`. Then two choices that agree on the overlap glue to exactly one choice on the union.
- `roots_isJoinSheaf`: if the vacuum rings form a sheaf for the finite-join coverage, then the chirality choices form a sheaf too.

This puts the owner's compatibility requirement in precise form. Pieces that are separate at one stage and joined later must agree on their overlap. When the overlap ring is a domain, the only choices are `u` and `−u − δ` (§5), so agreement amounts to one sign per overlap. This is descent for the ℤ/2-torsor of roots, restricted to the finite-join coverage.

What is assumed and not proved:

- That the corpus's vacuum rings actually glue (the fibre-product condition) is a hypothesis here. The corpus has not computed `End(1)` stage by stage.

Prior art (all in `folio/references`, except Christensen–Crane):

| Source | What it gives |
|---|---|
| Birkhoff 1937 | finite distributive lattices are lattices of down-sets |
| Nielsen–Plotkin–Winskel 1981 | event structures; configurations ordered by prefix |
| Diekert 1990 | trace monoids and their prefix order |
| Bombelli–Lee–Meyer–Sorkin 1987 | causal sets |
| Christensen–Crane, *Causal sites as quantum geometry* (J. Math. Phys. 46, 2005; gr-qc/0410104) | sites built from causal order |
| Johnstone 2002 (*Elephant*, C2.1) | coverages and the sheaf condition |

The Christensen–Crane arXiv id was checked against arxiv.org. Its journal reference is recalled, not checked, and it has no `folio/references` entry yet.

## 7. Is "the vacuum ring is a sheaf" an extra axiom? (owner question 2026-12-13 18:48Z)

**Finding: it is not derivable from skein locality; locality gives the other direction.**

- Skein and picture locality is a colimit statement: the skein module or category of a union is a relative tensor product (coequalizer) of the pieces. References: Morrison–Walker blob complex \cite{morrison-walker2011-blob}; excision for factorization homology \cite{ben-zvi-brochier-jordan2018-integrating}. That is a cosheaf of modules or categories, covariant in the prefix. It says nothing about `End(1)` as a ring, and gives no restriction maps.
- In the covariant direction, unital ring maps `End(1_a) → End(1_b)` cannot merge components: a ring map from `A₁ × A₂` to a domain kills one factor (`ComponentChirality.ringHom_prod_kills_factor`, sorry-free). So "components that are disconnected now and connect later" cannot be modelled by the inclusions alone.
- It needs restriction maps `End(1_b) → End(1_a)` for `a ≤ b` (a presheaf), which the corpus does not supply yet. Given those, the gluing rule for chirality is a theorem (`mixed_chirality_obstruction`), and the full sheaf property of the ring implies the sheaf property of the roots (`roots_isJoinSheaf`).
- Minimal new statement, if the owner wants one: (R) a presheaf of commutative rings on the prefix site with restriction maps preserving `δ`; (G) roots glue: roots on `a` and `b` that agree on `a ∧ b` come from a unique root on `a ∨ b`. (G) is weaker than the ring being a sheaf. No axiom is added here; it is the owner's call.
- Caveat: the Freedman–Nayak–Walker–Wang paper (0806.1926) is not in `library/` under that id; not checked.

## 8. H¹(Bring, ℤ/2), theta characteristics, vertex operators (owner questions 18:55Z, 18:56Z)

Bring's curve X: genus 4, Aut = S₅, X/S₅ = ℙ¹ with signature (2,4,5) (6 = 120·(1 − 1/2 − 1/4 − 1/5)). H¹(X, ℤ/2) = (ℤ/2)⁸: 256 ℤ/2-torsors (unramified double covers), and 256 theta characteristics (136 even, 120 odd), which are a torsor under it.

**Lean (`QOU/BringsSurface/BringQuadric.lean`, no sorry).** On Σxᵢ = 0 the quadric Σxᵢ² has Gram matrix I + J with det 5 (`gram_det`). So the canonical model lies on a smooth quadric (char ≠ 2, 5). By the classical criterion (ACGH Ex. IV.F; Dolgachev CAG 5.5, cited, not formalised) Bring's curve has **no vanishing even theta characteristic**. The quadric's two rulings give two g¹₃'s; transpositions act on the 4-dim standard representation as reflections (det −1), so odd permutations swap the rulings and A₅ fixes each.

**Hand argument, not Lean-checked: H¹(X, ℤ/2)^{S₅} = 0 and H¹(X, ℤ/2)^{A₅} = 0.** A non-zero invariant class is a connected double cover Y → X to which the group acts by lifting, an extension E of S₅ by ℤ/2, with Y/E = X/S₅. Since Y → X is unramified, the cone-point generators lift with the same orders 2, 4, 5. In the two non-split double covers 2.S₅^± the A₅ part is SL(2,5), where involutions lift to order 4, so a 4-cycle lifts to order 8. In the extension split over A₅ but not over S₅, transpositions lift to order 4. In the split extension, the only order-2 character of Δ(2,4,5) is sign∘ρ, which is trivial on π₁(X), so Y is disconnected. For A₅, the signature is (2,5,5); the non-split SL(2,5) fails at the involution, and H₁(Δ(2,5,5)) = ℤ/5 has no ℤ/2 character. **Consequences:** at most one S₅-invariant theta characteristic (invariant ones form a torsor under the invariant classes); whether one exists is open here. Any S₅- (or A₅-) equivariant ℤ/2-torsor on Bring, such as a chirality torsor pulled back equivariantly, is trivial. A non-trivial chirality class on Bring must break A₅.

**Canonical class from the vacuum torsor.** None: the vacuum torsor lives over Spec of the vacuum ring, and the corpus has no map from Bring to it. If such a map were S₅-equivariant, the class would be zero by the above.

**3+2 split, −χ = 6, spin factor.** −χ(X) = 2g − 2 = 6 is the Riemann–Hurwitz count above; if the q-ILP capacity is defined as −χ(Bring) the agreement is tautological. No derived tie to the 3+2 split or the conductance spin factor was found. Speculative.

**Vertex operators in terms of H¹(Bring, −).** In the free boson on a genus-g surface, vertex operators e^{ipφ} carry momenta and windings in a lattice and the sectors are indexed by H¹(Σ, ℤ) (Alvarez-Gaumé–Moore–Vafa 1986; Verlinde–Verlinde 1987); fermion sectors are indexed by spin structures, i.e. the theta-characteristic torsor over H¹(Σ, ℤ/2). The corpus vertex words (weak vertex, Yukawa word) are braid-group / Hecke elements; to index them by H¹ classes one needs a homomorphism from π₁(Bring) (or its abelianisation) to the group the words live in, which the corpus does not supply. Reading only; not pursued as a claim.

### 8a. Revised: braid words do reach Bring (owner, 18:58Z: "brings loops - braid words. wsa mapping other way on saddle points then geodesics")

Two corpus constructions go from braid words to geodesics:

- **Saddle → cusp-torus geodesics** (`prop:fivetwo-saddle-sum-rule`, `prop:winding-lattice-norm-form`): a braid word's knot complement, its saddle (tetrahedron shapes), and closed geodesics on the **cusp torus** of that complement, classes (m, ℓ) ∈ ℤ². This lands in H₁ of the cusp torus, not of Bring.
- **Hurwitz dart walk → Bring** (`prop` in `brings-surface/hurwitz-dart-walk-and-chevalley-weil-a5`, Lean `HurwitzDartWalkAndChevalleyWeilA5`): a 3-strand braid word β and a Hurwitz triple τ ∈ S₅³ give a closed cellular walk W(β; τ) on Bring's {5,4} map, built from straight geodesic steps G = AS² and facial turns. A closed cellular walk is a 1-cycle, so it has a class [W(β; τ)] ∈ H₁(Bring, ℤ) ≅ ℤ⁸.

**What this gives.** Every H¹ class φ ∈ H¹(Bring, ℤ/2) (or ℤ) evaluates on a vertex word: β ↦ φ([W(β; τ)]). So vertex words can be *labelled* by H¹ through this pairing, and §8's "the corpus supplies no map" is withdrawn.

**What it does not give.** The map is not a homomorphism of B₃: W depends on β only through the image triple β·τ (a finite Hurwitz orbit), and on the base dart and the optimal-walk atlas. It also breaks S₅ (base dart, τ), as it must: by §8 no non-zero class is S₅-invariant. Writing vertex *operators* as elements of H¹ still needs more; the pairing is a reading until the classes are computed. Next step if wanted: compute [W(β; τ)] mod 2 for the corpus vertex words from the cellular chain complex of the map (30 vertices, 60 edges, 24 faces).

## 8b. H₁(Bring, ℤ/2) classes of corpus words, and the canonical pairing (2026-12-13)

Owner card "Compute the classes mod 2". Probe: `computations/probes/bring_h1_mod2_word_classes_probe.py`
(exact mod-2 bitmasks on the {5,4} complex: 30 vertices, 60 edges, 24 faces; dim H₁ = 8 confirmed).
Not preregistered; it was run at the owner's request.

**Result (scope (a), a negative for an intrinsic class).** The class of `fullClosedWalk β tauBring` is
not an invariant of the vertex word:
- the empty word gets a nonzero class;
- the class depends only on the Hurwitz-image triple (Δ² gives the empty word's class);
- 25 of the 120 darts have minimal-cost walks that are not homologous mod 2, so the class of
  nuc9Pos, nuc11PosA, wDoubleHopf and signedCore8B depends on the choice of walk table (3 possible classes each).

Choice-free words: photon V, V³ (= signedCore6), electron σ₀σ₁σ₀, wTrefoil4, nuc11PosB and signedCore8A.
Their classes are pairwise distinct, apart from electron = wOpenA = wTrefoil4 and V³ = signedCore6.
wOpenB and σ₁ get class 0.

**Canonical pairing (owner question 19:02Z).** The intrinsic home of a closed braid word is H₀:
the cocentre HH₀(Hₙ(q)) = Hₙ/[Hₙ,Hₙ], which is the skein module of the solid torus
(Turaev 1988; Hoste–Kidwell 1990). The Markov trace is a functional on HH₀. The Frobenius pairing
tr_M(xy) pairs HH₀ with the centre HH⁰ = Z(Hₙ), split by partitions with weights y_λ.
Knot convolution (stack, then close) is the product read through this pairing. Bring's H¹ enters only
through the S₅ monodromy, not as a home for single words. This revises §8a's suggestion.

## 8c. Pulling chirality descent back to QU (2026-12-13)

Owner card "QU site, QU-model axioms", then "pullback as far as you can on each. lean prove all".
A QU has no addition, so End(1) is a commutative monoid; the furthest pullback of each piece is:

| piece | level | Lean (`T0ChiralityPullback.lean`) |
|---|---|---|
| causal prefix site | QU (temporal order) | `T0PrefixCausalSite` |
| presheaf of End(1) | QU, as monoids (axiom 4) | `MonoidPresheaf` |
| units and inversion, natural | QU | `units`, `units_res_inv` |
| unit gluing from monoid gluing | QU | `units_binaryGluing` |
| ring presheaf keeping δ (R) | QU model over R (condition 3) | `VacuumPresheaf`, `toMonoidPresheaf` (same presheaf of sets, `rfl`) |
| roots and their gluing (G) | QU model | `ChiralityDescent`, `roots_binaryGluing` |
| root ↦ unit, partner ↦ inverse | links the levels | `rootUnit`, `rootUnit_partner`, `rootUnit_res`, `rootUnit_injective` |

All sorry-free (axioms propext, Quot.sound). Attached to the Lean structures as extension structures `RingFreeQuantumUniverse.CausalVacuum` and `QUModel.CausalChirality` (`QOU/Core/QUModelCausalChirality.lean`; standard axioms incl. Classical.choice from ModuleCat). The prefix lattice and stage presheaf are data: the base structures carry no causal order.

## 8d. Literature for §7–§8c (from the uploads survey, PR #14197)

Source: `docs/audits/2026-12-13-uploads-25-papers-gap-literature.md` (sibling thread). Light ingest only.
- **Covariance of skein gluing.** Goertz, surface skein TQFTs (arXiv 2511.19352), and Freedman–Nayak–Walker–Wang, picture TQFTs (0806.1926), glue skein modules covariantly. This supports the 2026-12-13 answer that a causal open-set filtration gives the copresheaf End(1_a) → End(1_b) for free, while the monoid presheaf of QU axiom (4) is an assumption. Diekert / Cartier–Foata (the trace-monoid case where restriction is free) were not uploaded, so that case is still unchecked.
- **H¹ labels.** Beliakova–Blanchet–Contreras (1411.4232, Thm 3) refine quantum invariants by H¹(M; G) for a group G of invertible objects, splitting off a projective part and a linking-matrix part. Le (math/0004099) has the same splitting for all simple g. Both are modular (root of unity).
- **Generic q₀.** TL at generic q is not modular. Alqady (2603.28970) embeds it in an ultraproduct of modular categories and describes its semisimple Drinfeld centre. A generic analogue of the H¹ refinement would therefore be G-graded / G-crossed (Turaev HQFT). The centre description is a candidate input for the HH₀ ⊗ Z pairing of §8b.

## 8e. The commuting-event case: the presheaf comes for free (Lean)

Owner question 2026-12-13: "do we get presheaf for free with causality open sets filtration". In general no (§8d). There is one case where it does. When the closed diagrams at a stage are freely generated by events that all commute with each other, a stage `a ⊆ E` holds the multisets of events in `a`, and restricting to `a ⊆ b` keeps the events in `a`. Keeping events is additive, so restriction is a monoid map and axiom (4) needs no assumption. This is the abelian case of a trace monoid (Cartier–Foata 1969, Diekert 1990; light citation, not ingested).

`QOU/PreTranscription/T0EventMultisetPresheaf.lean`, sorry-free (axioms propext, Classical.choice, Quot.sound):

| Declaration | Statement |
|---|---|
| `eventPresheaf` | deletion of events is a presheaf of commutative monoids on `Set E` |
| `eventPresheaf_binaryGluing` | it glues along binary unions |
| `eventPresheaf_uniqueInitial` | one section over `∅` |
| `eventPresheaf_isJoinSheaf` | hence a sheaf for finite joins |
| `eventPresheaf_units_binaryGluing` | its units glue, so QU-level chirality descent holds with no assumption |

Scope. This covers only fully commuting events. For a general trace monoid (some events do not commute) deletion of a set of letters is still a monoid map, but gluing needs the two restrictions to agree as traces, not multisets; that case is not proved here.

## 8f. Non-commuting events: histories do not glue, scalars cannot see it (Lean)

Owner 2026-12-13: "lean prove and keep pushing to close gaps". Literature from the sibling uploads thread (PR 14210): Diekert–Métivier 1997, *Partial commutation and traces*, Prop. 2.1 (Projection Lemma) and Prop. 2.2 (Levi); Earnshaw–Sobociński 2023 (traces are string diagrams). Light ingest only.

`QOU/PreTranscription/T0TraceGluing.lean`, sorry-free (axioms propext, Classical.choice, Quot.sound):

| Declaration | Statement |
|---|---|
| `wordPresheaf` | histories (words) under deletion of events form a presheaf; `keep_append`: restriction respects concatenation |
| `wordUniqueGlue_iff` | a section over `a ∪ b` is fixed by its restrictions to `a`, `b` iff `a ⊆ b` or `b ⊆ a` |
| `wordPresheaf_not_binaryGluing` | so histories are not a sheaf for finite joins once two distinct events exist |
| `glue_exists`, `wordPresheaf_glue_exists` | a glue always exists (a shuffle of the two words): only uniqueness fails |
| `scalar_prod_perm`, `scalarRealise_coe` | in any monoidal category a word and any rearrangement give the same scalar in `End(𝟙)`; the realisation factors through multisets |
| `scalar_glues_agree` | the two glues `xy`, `yx` have one scalar |

Consequence for QU axiom (4). The vacuum presheaf takes values in `End(𝟙)`, which is commutative (Eckmann–Hilton, `T0CentreWeights.endUnit_comm`). So if `End(1_a)` is generated by events, those events commute as scalars, and §8e (the commuting case) is the general case. The gap "is the presheaf free?" closes to one assumption: `End(1_a)` is freely generated, as a commutative monoid, by the events in `a`. The failure of gluing is real, but it lives in `End(X)` for `X ≠ 𝟙` (open diagrams), not in the vacuum.

The Projection Lemma and the clique condition are now proved: see §8g.

## 8g. Trace monoids: Projection Lemma and the dependence condition (Lean)

`QOU/PreTranscription/T0TraceProjection.lean`, sorry-free (axioms propext, Classical.choice, Quot.sound). Events commute by a symmetric, irreflexive independence relation `I`; trace equivalence is generated by swapping adjacent independent events.

| Declaration | Statement |
|---|---|
| `proj_eq_of_traceEq` | trace-equivalent histories have the same projection onto every dependent pair |
| `traceEq_of_proj_eq` | **Projection Lemma** (Diekert–Métivier Prop. 2.1, pair form): equal projections onto every dependent pair force trace equivalence |
| `traceUniqueGlue_iff` | **dependence condition**: traces over `a ∪ b` glue uniquely along `a, b` iff no event of `a \ b` depends on an event of `b \ a` |

So a cover glues uniquely exactly when it cuts no dependency. The two ends are the earlier files: `I` total off the diagonal (commuting) gives every cover (§8e); `I` empty gives nested covers only (§8f). The causal reading: a filtration piece may be glued from two earlier pieces without ambiguity exactly when nothing on one side must be ordered against something on the other. This is the compatibility condition the owner asked for on 2026-12-13 ("components disconnected may connect later in filtrtration, need compatavility requirement"). The Projection Lemma is proved here from scratch (no Mathlib trace monoids).

## 8h. Restriction by evaluation (Lean)

Owner 2026-12-13: "Still open: that End(1_a) is generated freely, as a commutative monoid, by the events in a - do we get from QOU axioms?" Answer: no. The QOU axioms impose relations on closed diagrams (a loop is δ, the Hecke quadratic, the Markov trace), so End(1_a) is a quotient, and deleting an event breaks the relation "loop = δ". Restriction is evaluation instead: keep the events in `a` and replace each other event by its scalar value. Owner: "go".

`QOU/PreTranscription/T0EvaluationPresheaf.lean`, sorry-free (axioms propext, Classical.choice, Quot.sound). Events take values `ev : E → M` in a commutative monoid; a section over `a` is (open events in `a`, accumulated scalar).

| Declaration | Statement |
|---|---|
| `evalPresheaf` | restriction by evaluation is a presheaf of commutative monoids, with no assumption on `M` |
| `total_res` | the total scalar is unchanged by restriction (a map to the constant presheaf `M`) |
| `evalPresheaf_binaryGluing` | if `M` is a group (all values invertible) it glues along binary unions |

Two caveats, both stated in the file. Gluing needs cancellation (uniqueness) and division (existence), so for scalars that are not units the scalar part need not glue; this matches the earlier result that the units of the vacuum presheaf glue. And the sections over `∅` are the scalars `M`, not a point, so the empty-cover condition of a join sheaf fails by design: the empty stage still carries the base scalars. The model takes commuting events; that is no loss for End(1) by §8f.

## 8i. Relations that survive restriction (Lean: `T1RelationQuotientPresheaf.lean`)

The other way to keep relations is to impose them on the event monoid and ask that restriction respect them. A relation on multisets of events is *deletion-stable* if, whenever two multisets are related, they stay related after deleting every event outside any stage `a`.

| Lean | Statement |
|---|---|
| `quotientPresheaf` | for a deletion-stable congruence, the quotients of the stages form a presheaf of monoids |
| `deletionStable_loop_forces_trivial` | if a deletion-stable congruence relates a loop event `ℓ` to a distinct event `d`, it also relates the empty multiset to `d` |

Read with `d` the scalar event δ: the relation "loop = δ" can only be deletion-stable if δ = 1. Deleting the loop from a stage that keeps δ leaves "nothing = δ". So the QOU loop relation is not something restriction can respect by deletion. Restriction has to evaluate removed events to scalars, which is §8h. All proofs are sorry-free; axioms are `propext`, `Classical.choice`, `Quot.sound`.

## 8j. Evaluation is the only choice (Lean: `T0EvaluationUnique.lean`)

| Lean | Statement |
|---|---|
| `resEval_unique` | over cancellative scalars, any map on sections that keeps the events in `a` and preserves the total scalar is restriction by evaluation; no monoid-hom or presheaf hypothesis is assumed |
| `deletion_preserves_total_iff` | plain deletion, with the scalar left unchanged, preserves every total over `b` exactly when every event of `b` outside `a` evaluates to `1` |

Together with §8i this answers the question left open in §8h. Once restriction must keep the events in the smaller stage and must not change the total scalar, evaluation is forced; nothing else is available. Dropping an event for free is possible only for events worth `1`, which is the scalar form of "loop = δ forces δ = 1". All proofs are sorry-free; axioms are `propext`, `Classical.choice`, `Quot.sound`.
