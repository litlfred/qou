# Group-scheme and formal-group infrastructure: inventory, layered plan, layer 1 (2026-12-05)

**Asked by:** ofri (generation-symmetry thread: "we'll need group schemes, group algebras, formal group schemes and all of that infrastructure defined, or essentially already doing it with the categorical setup").
**Status tags:** `[classical]` published; `[corpus]` already in this repo (file named); `[derived]` my deduction; `[open]` unproved. Literature citations are from memory of the standard references and are not yet checked against `library/`.
**What this PR contains:** this note, plus one new sorry-free Lean file, `MathlibExt/AffineGroupPoints.lean` (layer 1). No content blocks, no compute, no numerical input.

## 0. Short answer

The corpus already has most of the *formal-group* and *torsor/descent* infrastructure, and the rational-associator Lean over ℚ. What it lacked was the bridge that makes "group scheme" a first-class object: the **group structure on the functor of points of a commutative Hopf algebra** (Mathlib has `HopfAlgebra`, `Grp_`, `Hopf_` and the monoid algebra, but not the convolution group `Hom_alg(H, S)`). Layer 1 supplies it, together with the diagonalizable group `D(Γ)` and `𝔾_m(S) ≃ Sˣ`. Everything else in the plan is a stack of structures and conditional classes on top of that, nothing requires a new axiom.

## 1. Inventory

### 1.1 Mathlib (rev in `.lake/packages/mathlib`, Lean 4.24.0), measured by `ls` and `grep`

| Topic | In Mathlib | Notes |
|---|---|---|
| Hopf algebra, bialgebra, antipode | yes: `HopfAlgebra`, `Bialgebra`, `comulAlgHom`, `counitAlgHom`, `RingTheory/HopfAlgebra/{Basic,MonoidAlgebra,TensorProduct}` | antipode anti-multiplicativity is a Mathlib TODO; the corpus proves it (`MathlibExt/HopfAntipodeAntimul.lean`) |
| Group algebra as Hopf algebra | yes: `MonoidAlgebra` instances (`comul_single`, `antipode_single`) | |
| Categories of (co)monoid/Hopf objects | yes: `CategoryTheory/Monoidal/{Mon_,Grp_,CommGrp_,Bimon_,Hopf_}`, `Algebra/Category/{BialgCat,CommBialgCat,HopfAlgCat}` | no link from these to a group-valued functor on `CommAlgCat` |
| Group structure on `H →ₐ[R] S` | **no** | added in layer 1 |
| Schemes, Spec | yes (`AlgebraicGeometry`) | no group schemes (`ls AlgebraicGeometry \| grep -i group` is empty) |
| Formal group laws | **no** (`MvPowerSeries.subst` exists) | corpus has them, below |
| Torsors, Čech `H¹`, descent | partial (`NonabelianCohomology.H1`, sites, sheaves) | corpus adds effective descent, below |

### 1.2 Corpus (`folio/quantum-observable-universe/lean/`), sorry counts checked by `grep -c`

| Layer | File | What it gives |
|---|---|---|
| Formal group laws | `QOU/LiftingDescent/FormalGroupLaw.lean` | `FormalGroupLaw R ι` (any finite dimension, non-commutative allowed), base change, `IsLift`, `additive`, `affine` (non-commutative), sorry-free |
| | `FormalGroupLawComul.lean` | `R⟦X⟧` as a complete Hopf algebra; `comul_coassoc` **is** associativity of `F` |
| | `Distributions.lean`, `Cartier.lean`, `PBW*.lean` | `Dist(G)`, convolution, the Cartier step (Leitner 2005 Prop. 4.2.7); `Leitner2005/` and `UGB/` packages |
| | `MultiplicativeFormalGroup.lean`, `Core/MultiplicativeFormalGroupDomain.lean`, `Gm*.lean` | `Ĝ_m` (`x+y+xy`), local-group radius lemma, log/exp, automorphisms |
| Torsors and descent | `MathlibExt/CocycleTorsor.lean`, `TorsorDescent.lean`, `TorsorObstruction.lean` | torsor glued from a 1-cocycle; converse; lifting obstruction along a central extension |
| | `MathlibExt/StackGerbe.lean`, `CechGerbe.lean`, `CechColimit.lean`, `CechH2…` | descent of morphisms, `Tors(A)` gerbe axioms, Čech `H²` across covers |
| Associators | `QOU/BraidsAndKnots/RationalAssociator/*` (about 60 files; `UniversalDK`, `HexagonUniversal`, `GRTClosure`, `GroupLikeK`, `FurushoHexagon`, `Prop57Cocycle`, …) | truncated Drinfeld–Kohno algebras over ℚ, hexagon and pentagon actions, `GRT` closure under the group law (5.16), group-likeness over `K` |
| Functional equations | `QOU/FunctionalEquations/ShiftCocycle.lean` | the ℤ²-cocycle condition for two commuting equations (necessary condition only) |
| Tannaka / categorical set-up | `quantum-universes/tannaka-dual`, `tannaka-krein-reconstruction`, `Torsion/*` | statement level, mostly conditional classes |
| **Group-valued points** | `MathlibExt/AffineGroupPoints.lean` (**this PR**) | see layer 1 |

Note: `docs/audits/2026-12-05-group-scheme-view-of-continuation-and-associators.md` (PR 12072, closed unmerged) is the literature note this plan depends on; the associator audit is PR 12059 (open).

## 2. Layered plan

Rule for every layer: classes and structures first; no `instance` where the instance is not proved; wiring to physics only as a Conditional row with a compiled class.

| Layer | Content | Status |
|---|---|---|
| **L1** | `Pts R H S`: group of `S`-points of `Spec H`, `H` commutative Hopf; functoriality `Pts.map`; `D(Γ)`, `𝔾_m(S) ≃* Sˣ` | **done here, sorry-free** |
| L2 | **Dictionary Hopf ↔ FGL**: for a power-series Hopf algebra `R⟦X⟧` (corpus `comul`) the points over a nilpotent-ideal algebra `N` are `Pts` of the formal group; prove `FormalGroupLaw.points N := (N^ι, F)` is a group on `N` with nilpotent coordinates, and `Ĝ_m(N) ≃* 1 + N` | next; needs only `FormalGroupLaw` + a nilpotent-substitution lemma |
| L3 | Torsors and 1-cocycles for `Pts`: for a cover with a section, transition cocycle with values in `Pts R H (O(U∩V))`; reuse `CocycleTorsor`/`TorsorDescent` by specialising the presheaf of groups `A := Pts R H (−)` | needs the `Pts` presheaf over a site of algebras; then the existing descent files apply verbatim |
| L4 | Associator scheme as a closed subscheme: `M(k) ⊂ exp L̂(x,y)(k)`, defined by pentagon and hexagon; `GRT₁` acts; torsor class | the data is in `RationalAssociator/*`; the missing piece is packaging as a functor on ℚ-algebras and a `Torsor` class (not an instance) |
| L5 | Tate curve / Rees setting for the ln-filtration thread: `𝔾_m/q^ℤ` as a quotient of `D(ℤ)`; line bundles with constant multiplier (`ShiftCocycle` ℤ² picture) | needs L1 (`𝔾_m`), `ShiftCocycle`; sufficiency on a free ℤ²-orbit |
| L6 | Tannakian layer: `Aut^⊗` of a fibre functor as `Pts`; torsor of solutions | the heaviest, statement-level classes only |

### What each unlocks (derived; none of these is a result)

- **L1** gives the one place where "group scheme" is a Lean object, so `Hom(D(Γ), G)` can be used as characters; the generation-symmetry thread's finite groups `A₄`, `S₃`, `C₆` appear as `D(Γ)` for abelian `Γ` and as finite constant group schemes (layer L1': `Γ` a finite group, `Spec (Γ → R)`), so "which finite group acts on the three generations" becomes a statement about `Hom_{gp-sch}`, not an enumeration.
- **L2** makes the identity "`Ĝ_m` is the formal completion of `𝔾_m` at 1" a theorem. That is the exact input the ln-filtration thread needs for "ln is additive only on a filtered domain": the filtered domain is `1 + N`.
- **L3 + L5** would turn the `q`-Gamma/Jackson functional-equation threads' "line bundle with constant multiplier on `E_q`" from a literature remark into an object; the class-vanishing question (does a simultaneous solution exist) becomes a `Pic` statement. This is where an open N-table or analytic-continuation question could be *forced*: the degree of the constant-multiplier line bundle on `E_q` is an integer, so it constrains which multiplier families can glue. Not computed here.
- **L4** is what makes "the associator equations are functional equations of the BCH group law" precise; it unlocks nothing numerical by itself (rationally no obstruction theory, `grt₁` freeness is `[open]`).

## 3. Layer 1 (this PR)

`folio/quantum-observable-universe/lean/MathlibExt/AffineGroupPoints.lean`, imports `Mathlib.RingTheory.HopfAlgebra.MonoidAlgebra`, `MathlibExt.HopfAntipodeAntimul`.

- `mulHom f g = (f·g) ∘ Δ`, `oneHom = η ∘ ε`, `antipodeAlgHom` (the antipode as an algebra map when `H` is commutative).
- `mulHom_assoc`, `oneHom_mul`, `mul_oneHom`, `inv_mul`: the group axioms. The proofs use only coassociativity, counit, antipode laws.
- `Pts R H S` with `Group` instance, `Pts.map φ : Pts R H S →* Pts R H S'` for `φ : S →ₐ[R] S'`, functorial (`map_id`, `map_comp`).
- `diagonalizable Γ : (Γ →* Sˣ) ≃* Pts R R[Γ] S` for commutative `Γ`; `gm : Sˣ ≃* Pts R R[ℤ] S`.

Verification: `lean -DautoImplicit=false -s 65536` exit 0; `#print axioms` on `gm`, `mulHom_assoc`, `Pts.map` shows only `propext`, `Classical.choice`, `Quot.sound`. The file is a library file with no content-block sibling, so no `.qa.json` sidecar applies; base ring is a generic commutative ring (§7c), no `ℝ`.

Building note for the next agent: `Mathlib.RingTheory.HopfAlgebra.MonoidAlgebra` and its two predecessors (`Coalgebra.MonoidAlgebra`, `Bialgebra.{Hom,MonoidAlgebra}`) are not in the `lake-cache/qou-v4-24-0` snapshot; they build from source in about a minute with `lean -o` in topological order.

## 4. Not done, and open questions

- `Pts` for non-commutative `H` (quantum groups) is deliberately absent: the antipode is then anti-multiplicative and the points are not a group.
- Commutativity of `Pts` needs cocommutativity of `H`; not stated.
- L2 to L6 above are plans, not claims. No physical wiring is proposed; any later wiring is a Conditional row with a compiled class.
- Literature to fetch and check into `library/`: Demazure–Gabriel; Waterhouse; Milne, *Algebraic Groups*; Hazewinkel, *Formal Groups and Applications*; Lazard 1955; Stacks Project (descent); Lean/Mathlib `Grp_`/`Hopf_` development.
