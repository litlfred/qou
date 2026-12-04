# Bring, SU(2) and Weyl groups: what "deformation" can mean, and which duality is usable

Owner question (2026-12-04, verbatim): *"does brings/su2/ W(G)/Su2 connection help explain the
deformatio between brings and su2? deos it exist on this? do we have dualitt structure we can
explot?"*

Reading chosen: does a chain Bring's curve / Weyl group `W(G)` / `SU(2)` explain how Bring's
surface (symmetry `S₅`, genus 4) is related to `SU(2)` in the corpus, does such a chain already
exist (corpus or literature), and is there a duality to exploit. Builds on
[`2026-12-04-bring-s3-cover-wg2-octonion.md`](2026-12-04-bring-s3-cover-wg2-octonion.md) (PR #11189,
bean `qou-mdod`) and the Bring gaps status doc; does not redo them. The sibling thread exploring a
`G₂`-structure on Bring itself is separate.

## Short answer

1. **There is no deformation of Bring's curve to deform.** As an `S₅`-curve it is rigid:
   `H¹(T) = (4,1) ⊕ (3,2)` has no invariant vector (corpus,
   [`chern-character-and-riemann-roch`](../../folio/quantum-observable-universe/brings-surface/chern-character-and-riemann-roch.md)).
   So "the deformation between Bring and `SU(2)`" cannot be a family of curves.
2. **The right Weyl group is `W(A₄) = S₅`, not `W(G₂)`.** `W(G₂)` has no element of order 5
   (PR #11189), so it cannot see the pentad. `S₅` *is* a Weyl group, `W(A₄) = W(SU(5))`, and its
   McKay partner in `SU(2)` is the cyclic group `ℤ/5 = ⟨diag(ζ, ζ⁻¹)⟩`, the corpus pentad.
3. **What does exist is a deformation of a singularity, not of the curve.** Bring's curve is the
   projectivised fibre of the Chevalley quotient `𝔥 → 𝔥/W(A₄)` over the Bring–Jerrard slice
   `{e₂ = e₃ = 0}`. By Brieskorn, `𝔥/W(A₄)` is the base of the semi-universal deformation of the
   `A₄` singularity `x² + y² + z⁵ = 0 = ℂ²/(ℤ/5)`. So Bring parametrises, up to scale and with the
   roots ordered, the Bring–Jerrard deformations `x² + y² + z⁵ + a z + b = 0` of `ℂ²/(ℤ/5)`. That is
   classical mathematics; reading it as the corpus's `SU(2)`-to-Bring link is a **Reading**.
4. **The duality worth exploiting is a Galois one, and it separates the `S₅` parity from colour
   conjugation.** On the pentad, odd permutations act by `ζ ↦ ζ²` (the `√5` swap), and complex
   conjugation `ζ ↦ ζ̄` is realised by *even* permutations only (Lean, below). The two icosahedral
   embeddings `A₅ → SO(3)` (`T₁, T₂`, Galois conjugate over `ℚ(√5)`) are swapped by the parity, and
   `S₅` itself has no 3-dimensional representation: the smallest `S₅`-honest object containing
   them is the 6-dimensional `(3,1,1) = T₁ ⊕ T₂` on `A₅`. So `SU(2)`/`SO(3)` only ever sees `A₅`
   (through `2I`), never `S₅`.

## Preregistration (written before the Lean was compiled)

- P1. Weights: `e₄, e₅` scale by `c⁴, c⁵`; so `(e₄ : e₅) ∈ ℙ(4,5)`, isotropy orders 4 and 5 at the
  two coordinate points. Expected: compiles over any commutative ring.
- P2. Eigen-points: `(0,1,ι,−1,−ι)` (with `ι² = −1`) is on Bring with `(e₄,e₅) = (−1,0)` and
  scaling by `ι` is a 4-cycle; `(1,ζ,…,ζ⁴)` (with `Φ₅(ζ) = 0`) is on Bring with `(e₄,e₅) = (0,1)`
  and scaling by `ζ` is a 5-cycle. Expected: compiles.
- P3. Parity on the pentad: every `τ` with `τσ₅τ⁻¹ = σ₅⁻¹` is even, every `τ` with
  `τσ₅τ⁻¹ = σ₅²` is odd. Expected: true (normaliser `F₂₀`, with `D₁₀ = F₂₀ ∩ A₅` acting by `±1`).
- P4 (cited, not formalised). The `S₅`-quotient is `ℙ(4,5)` with one extra cone point of order 2
  at the discriminant `256 e₄⁵ + 3125 e₅⁴ = 0` (a single point of `ℙ(4,5)`), giving `(0; 2,4,5)` and
  orbit sizes `60, 30, 24`; Riemann–Hurwitz `240 − (60 + 90 + 96) = −6`, genus 4. Expected to agree
  with the independent derivation in `BringOrbifoldSignatures.lean`.

## Literature (checked first)

- **Brieskorn–Slodowy.** Brieskorn, *Singular elements of semi-simple algebraic groups*, ICM Nice
  1970; Slodowy, *Simple singularities and simple algebraic groups*, LNM 815 (1980): the
  semi-universal deformation of an ADE singularity is the adjoint quotient restricted to a slice,
  with base `𝔥/W`. Recent statement and setting: Caradot,
  [arXiv:1807.09640](https://arxiv.org/abs/1807.09640) (quotients of these deformations by diagram
  symmetries). Not re-read in full this session.
- **Folding of reflection groups.** Shcherbak, *Wavefronts and reflection groups*, Russ. Math.
  Surveys 43:3 (1988) 149–194 ([mathnet](https://mathnet.ru/eng/rm1892)): the non-crystallographic
  groups `I₂(5), H₃, H₄` are studied *"by their inclusion into crystallographic ones A₄, D₆, E₈"*.
  This is the classical bridge from `S₅ = W(A₄)` (pentad) to the icosahedral `H₃ = A₅ × ℤ/2` and to
  `H₄ ⊂ W(E₈)` (and so to `2I ⊂ SU(2)` via McKay).
- **E₈ and the icosahedron.** Yang, *Icosahedron, exceptional singularities and modular forms*,
  [arXiv:1511.05278](https://arxiv.org/abs/1511.05278): the `E₈` singularity has two symmetry groups
  (icosahedral and `PSL(2,13)`), so `E₈` is not determined by the icosahedron alone. The corpus
  already records Coble's `W(E₈)/±1` acting on Bring's 120 tritangent planes
  ([`bring-curve-weyl-e8-prior-art`](../../folio/quantum-observable-universe/mass-theory/bring-curve-weyl-e8-prior-art.md)),
  and already says that `E₈` is a different one from the cyclotomic-boundary `E₈`.
- **Bring's curve.** Braden–Disney-Hogg, [arXiv:2208.13692](https://arxiv.org/abs/2208.13692) §2
  (canonical model, quadric, parity swap of the two rulings); Edge, J. LMS (2) 18 (1978).
- **`A₅` and `S₅` representations.** Fulton–Harris, *Representation Theory*, §3.1 and §5.1: the
  two 3-dimensional irreps of `A₅` have characters `(1 ± √5)/2` on 5-cycles, and the self-conjugate
  `S₅` irrep `(3,1,1)` restricts to their sum. Standard; checked by character values below.
- A search for a paper linking Bring's curve, `W(A₄)`-Chevalley slices and `SU(2)` together found
  none. Absence in a search is not proof.

**Bibliography.** New entries `brieskorn1970`, `slodowy1980`, `shcherbak1988`,
`yang2015icosahedron`, `caradot2018` in `folio/references/` (`references.bib` regenerated); existing
`braden-disney-hogg-2022`, `edge1978`, `fulton-harris1991`, `mckay1980graphs`, `klein1888`,
`yang2017`. The papers are not yet ingested into `library/`: `arxiv.org` is blocked by this
container's network policy (proxy 403), and the two books and the ICM note have no open PDF.

## Corpus (what already exists)

| Object | Where | Status |
|---|---|---|
| `A₅ ⊂ SO(3)`, `ℙ¹/A₅ = S²(2,3,5)`, Seifert base of `S³/2I` | [`klein-bring-icosahedral-bridge`](../../folio/quantum-observable-universe/brings-surface/klein-bring-icosahedral-bridge.md) | conjecture; group core proved, residual `η ↔ w` |
| ALE spaces `ℂ²/Γ`, `Γ ⊂ SU(2)`, McKay | [`models-of-qous/ale`](../../folio/quantum-observable-universe/models-of-qous/ale.md) | example family |
| `S₅ ⊃ A₅ ≅ I ⊂ SO(3)` keystone; chirality = `T₁/T₂` | [`s5-so3-keystone` ledger](../coordination/s5-so3-keystone.md) | "verified" row |
| `W(G₂)` in the octonion `G₂`; no order-5 element | PR #11189 | Derived / scope-(b) / Conditional / Reading |
| Newton identities, Bring–Jerrard reduction | `BringNewtonIdealAndConductor50Arithmetic.lean` | Lean |
| Cone orders `(2,4,5)` | `BringOrbifoldSignatures.lean` | Lean |
| `W(E₈)/±1` on tritangent planes | `bring-curve-weyl-e8-prior-art` | prior art |

Not in the corpus before this note: `S₅` read as `W(A₄)` with the Bring–Jerrard slice of its
Chevalley quotient; the McKay partner `ℤ/5 ⊂ SU(2)`; the Brieskorn deformation reading; the
parity-as-`√5`-Galois result.

## Results

Lean: [`QOU/BringsSurface/BringA4ChevalleySlice.lean`](../../folio/quantum-observable-universe/lean/QOU/BringsSurface/BringA4ChevalleySlice.lean).
`lean -DautoImplicit=false -s 65536` exit 0 against the restored Mathlib cache (Mathlib-only
imports); `#print axioms` on the main declarations gives `[propext, Classical.choice, Quot.sound]`
(`orderFive_e4`: `[propext, Quot.sound]`). No `sorry`, no axiom, no `native_decide`. The `decide`
proofs of R4 run over all 120 permutations.

| # | Statement | Label |
|---|---|---|
| R1 | `pₖ, e₄, e₅` scale by `cᵏ, c⁴, c⁵`; Bring is a cone (`powerSum_smul`, `e4_smul`, `e5_smul`, `onBring_smul`). | Derived (algebra) |
| R2 | Order-4 point `(0,1,ι,−1,−ι)`: on Bring, `(e₄,e₅) = (−1,0)`, Bring–Jerrard `t⁵ − t`, and `ι·x = x∘σ₄` with `σ₄` a 4-cycle (`orderFour_*`). | Derived |
| R3 | Order-5 point `(1,ζ,…,ζ⁴)`: on Bring, `(e₄,e₅) = (0,1)`, Bring–Jerrard `t⁵ − 1` (the Milnor fibre of `A₄`), and `ζ·x = x∘σ₅` with `σ₅` the Coxeter 5-cycle (`orderFive_*`). | Derived |
| R4 | On `⟨σ₅⟩`: inversion (`ζ ↦ ζ̄`) is realised, and only by even permutations; squaring (`ζ ↦ ζ²`) is realised, and only by odd ones (`inversion_is_even`, `squaring_is_odd`, `*_realised`). | Derived (finite, `decide`) |
| R5 | `Bring/S₅ ≅ ℙ(4,5)` with cone points `(2,4,5)` from (discriminant, `e₅ = 0`, `e₄ = 0`), orbit sizes 60, 30, 24. Agrees with `BringOrbifoldSignatures.lean`. | Derived modulo Chevalley's theorem (cited) |
| R6 | `𝔥/W(A₄)` is the semi-universal deformation base of `ℂ²/(ℤ/5)`; Bring = marked Bring–Jerrard deformations up to scale; the 24 order-5 points are the Milnor fibre `z⁵ + x² + y² = 1`, whose classical monodromy is the Coxeter element. | Classical (cited: Brieskorn, Slodowy); not formalised |
| R7 | `S₅` has no 2- or 3-dimensional irrep, so no `S₅`-equivariant `SU(2)` or `SO(3)` structure is faithful; `(3,1,1)` restricts to `T₁ ⊕ T₂` on `A₅` (characters `6, −2, 0, 1, 1` on `e, (12)(34), (123)`, the two 5-cycle classes), and odd elements swap `T₁, T₂`. | Derived (character table, cited) |
| R8 | "The deformation from Bring to `SU(2)`" = Brieskorn's family over the Bring slice for `ℤ/5 ⊂ SU(2)`, extended to `2I ⊂ SU(2)` through Shcherbak's `I₂(5) ⊂ A₄`, `H₄ ⊂ E₈`. | **Reading** |

Classical recovery (remark, per the 2026-12-03 standing rule): R5 is Klein's and Bring–Jerrard's
reduction of the quintic seen as the Chevalley quotient of `W(A₄)`; R6 is Brieskorn's theorem; the
monodromy of `t⁵ = 1` being the Coxeter element is the classical simple-singularity monodromy.

## Consequences for the open threads

- **`qou-mdod` (parity = colour conjugation `κ`).** R4 is a sharp structural fact against the
  naive form of that Reading. On the pentad, complex conjugation (the analogue of `3 ↔ 3̄`) is an
  *even* symmetry (it lives in `D₁₀ ⊂ A₅`), while the parity acts as the `√5` Galois swap. So if the
  parity is to be `κ`, `κ` must be modelled as the `√5`-swap `T₁ ↔ T₂`, not as complex conjugation
  on `ℚ(ζ₅)`-valued data. Scope (a): this constrains identifications made through the pentad; it
  does not exclude a `G₂`-structure in which the parity acts by some other element of
  `N_{G₂}(T)`. Passed to the sibling `G₂`-on-Bring thread.
- **Keystone `S₅ ⊃ A₅ ≅ I ⊂ SO(3)`.** R7: the fibre map can only ever be an `A₅` map. The `S₅`
  version is the pair `T₁ ⊕ T₂ = (3,1,1)|_{A₅}`, i.e. two `SO(3)`s swapped by parity. The ledger's
  "chirality = `T₁/T₂`" row is this fact.
- **Klein bridge residual `η ↔ w`.** Not touched.

## What duality can be exploited

| Duality | Usable for | Status |
|---|---|---|
| McKay `ℤ/5 ⊂ SU(2) ↔ A₄`, `2I ⊂ SU(2) ↔ E₈` | Names `S₅ = W(A₄)` as the Weyl group of the pentad's McKay graph | Classical; the corpus use is a Reading |
| Brieskorn `𝔥/W ↔` deformations of `ℂ²/Γ` | Meaning of "deformation" (R6); Bring as marked Bring–Jerrard deformations | Classical; Reading as physics |
| Galois `S₅/A₅ ≅ Gal(ℚ(√5)/ℚ)` | Separates parity from complex conjugation (R4, R7) | **Derived** |
| Shcherbak folding `I₂(5) ⊂ A₄`, `H₃ ⊂ D₆`, `H₄ ⊂ E₈` | The only classical route from `S₅` to `2I ⊂ SU(2)` | Classical; untested in the corpus |
| Langlands `W(G) = W(G^∨)` | Nothing: `A₄`, `G₂`, `E₈` are self-dual up to type | No use |

## Next concrete test

Test whether Shcherbak's folding carries the Bring slice to the icosahedron: the Coxeter plane of
`σ₅` in `𝔥 = ℂ⁴` (eigenvalues `ζ, ζ⁴` versus `ζ², ζ³`) splits `𝔥` into two planes swapped by the
parity (R4). Prediction, to preregister in the follow-up: the image of Bring's 24 order-5 points
in each Coxeter plane is the 12 vertices of an icosahedron's `I₂(5)` projection, and the parity
swaps the two planes as it swaps `T₁, T₂`. If true, that is a Derived map from Bring's pentad
points to the icosahedral `A₅ ⊂ SO(3)` of the Klein bridge; if false, the `S₅`-to-`2I` route goes
only through `E₈` (Coble), and should be recorded as such.
