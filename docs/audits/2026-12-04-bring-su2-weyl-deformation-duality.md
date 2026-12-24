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

## Addendum (2026-12-04): rotating Bring into `SU(2)`, and what survives `q`-deformation

The owner's follow-up asks for the construction that takes the quadric
`x₁² + x₂² + x₃² + x₄² = 1`, passes to complex coordinates, and "rotates" Bring into `SU(2)`,
keeping the group structure under deformation quantization, and whether the
[Frobenius pairing](../../folio/quantum-observable-universe/quantum-universes/frobenius-pairing.md)
and the [categorical Dirac operator](../../folio/quantum-observable-universe/quantum-observable-universes/categorical-dirac-operator.md)
can be tracked through it.

### Literature (read first)

- Podleś \cite{podles1995}, Theorem 2.1: for `q ∈ (−1, 1) ∖ {0}` the subgroups of `SU_q(2)` are
  exactly `SU_q(2)`, `U(1)` and the cyclic `ℤ_n`. Proposition 2.4: at `q = −1` the list also has
  `β⁻¹(W)` for `W` tetrahedral, octahedral and icosahedral (case h, `I_φ`). Read from the arXiv
  PDF, Section 2.
- Kirillov–Ostrik \cite{kirillov-ostrik2002}: at roots of unity, "finite subgroups" of quantum
  `SU(2)` are commutative algebras in the fusion category of `\widehat{sl}_2` at level `k`; they are
  classified by ADE graphs, and `E₈` occurs at `k = 28`, `q = e^{πi/30}`, `30` the Coxeter number
  of `E₈`.
- Woronowicz \cite{woronowicz1987}: the Haar state `h_q` of `SU_q(2)` is invariant under the unitary
  antipode `R` and is a KMS state for the modular automorphism, not a trace.
- Dąbrowski–Landi–Sitarz–van Suijlekom–Várilly \cite{dabrowski-landi-sitarz-vansuijlekom-varilly2005}:
  a Dirac operator on `SU_q(2)` equivariant under `U_q(su(2)) ⊗ U_q(su(2))` with the classical
  spectrum.

### Results

| # | Statement | Label |
|---|---|---|
| R9 | Bring lies in the hyperplane `Σ xᵢ = 0 ≅ ℂ⁴` on the null quadric `Σ xᵢ² = 0`. In matrix coordinates that quadric is `det M = 0` (rank-one `2×2` matrices, the cone over `ℙ¹ × ℙ¹`), and the smooth fibre `Σ xᵢ² = 1` is `det M = 1`, i.e. `SL(2, ℂ)`, with real points `S³ = SU(2)`. So "rotating Bring into `SU(2)`" is the deformation `Σ xᵢ² = ε`, from the cone carrying Bring (`ε = 0`) to the group (`ε ≠ 0`). Bring itself sits on the `ε = 0` cone, not on the group. | **Derived** (coordinate identity) |
| R10 | `S₅` acts on this family by real permutation matrices, so it preserves `Σ xᵢ²` and the real sphere `S³`. On the hyperplane its determinant is the sign (the permutation representation is this `4`-dimensional piece plus the trivial line). Even elements act in `SO(4) = (SU(2) × SU(2))/±1` by `M ↦ g M h⁻¹`, with `A₅` acting through `2 ⊗ 2'` of `2I`. Odd elements reverse orientation, so they exchange the two `SU(2)` factors (left ↔ right multiplication, i.e. composition with `M ↦ M⁻¹`). This is the same swap `T₁ ↔ T₂` as R4 and R7, now on the group. | **Derived** |
| R11 | The `A₅` symmetry does not survive deformation quantization as a group of symmetries for `0 < |q| < 1`: by Podleś Theorem 2.1 the only finite subgroups of `SU_q(2)` there are cyclic, so `2I` is not a quantum subgroup. It does survive at `q = −1` (Podleś Prop. 2.4(h)) and, in the module-category sense, at `q = e^{πi/30}` (Kirillov–Ostrik, `E₈` at level 28). So "preserve the group structure" is possible only at those special `q`. | **Derived** (cited theorems) |
| R12 | Frobenius pairing. The corpus pairing on `𝒪(SU(2))` is the Haar `L²` pairing; its `q`-version is `⟨a, b⟩_q = h_q(ab)`. The parity of R10 becomes the unitary antipode `R`, an anti-automorphism. Since `h_q ∘ R = h_q`, it sends `⟨a, b⟩_q` to `⟨R(b), R(a)⟩_q`, the opposite pairing. Because `h_q` is KMS rather than tracial, the opposite pairing equals the original only after the modular automorphism. So the parity is a symmetry of the `q`-Frobenius pairing up to the modular twist, and an exact symmetry only at `q = 1`. | **Derived** from Woronowicz; the reading of the twist as a "parity anomaly" is a **Reading** |
| R13 | Dirac operator. The DLSSV operator commutes with the two-sided `U_q(su(2))` action, so it is compatible with the `q`-image of the even part (`SO(4)`). An orientation-reversing symmetry classically sends the Dirac operator on `S³` to its negative, and the `SU(2)` spectrum is symmetric, so the odd part acts on the spectrum. For `q ≠ ±1` there is no `2I` to act (R11), so restricting the Dirac spectrum to `A₅`-invariants is defined only at `q = 1`, `q = −1`, or through the `E₈` module category at level 28. Not checked: whether the corpus's categorical Dirac operator `q⁻¹∇ + (1 − q⁻¹)ι_ξ∇` agrees with DLSSV. | **Conditional** on that identification; no Lean class yet, so it is **not wired** |

### What this means for the owner's question

- The rotation exists and is classical (R9, R10). The S₅ parity on the pentad, on the two icosahedral
  `SO(3)`s and on `SU(2)` is one and the same left/right swap.
- Under deformation quantization the group structure that carries Bring's symmetry is preserved only
  at special `q` (R11). For generic `q`, what survives is the two-sided `U_q(su(2))` symmetry, the
  Haar pairing, and the parity as the antipode, up to the modular twist (R12).
- So the Frobenius pairing can be tracked through; the Dirac operator can be tracked through only
  after identifying the corpus operator with DLSSV (R13).

### Next test

1. Compare the categorical Dirac operator with the DLSSV operator on `𝒪(SU_q(2))`.
2. At `q = 1`, compute which Dirac eigenspaces of `S³` carry `A₅`-invariants under the twisted
   action of R10 (`2I` acting on the left through `2` and on the right through `2'`). Then compare
   with the `E₈` module category at level 28. No prediction is registered yet: the twisted
   left/right action is not the diagonal one that the `E₈` Molien series
   `(1 + t³⁰)/((1 − t¹²)(1 − t²⁰))` counts, so that series cannot be quoted as the answer.

## Addendum 2 (2026-12-04): the scan, the Dirac match (B), parity as antipode (C)

### A. Scan for icosahedral-at-`q₀` claims

I searched `folio/quantum-observable-universe` (`.md`, `.lean`) and `docs/audits` for 2I or A₅
appearing near `q₀`, `SU_q`, `U_q`, a quantum group or a Hecke algebra. Then I read each hit.
**No hit asserts a quantum subgroup `2I ⊂ SU_q(2)` at `q₀`.** The keystone audits
(2026-06-16 infinite-dimensional realization, 2026-06-24 Step-1 gate) and
`WLambdaMTCLocalizationObligation.lean` all take the classical quotient `S³/2I` first and bring
`q` in afterwards, through Chern–Simons / Witten–Reshetikhin–Turaev data and the
Lawrence–Zagier / Habiro continuation to `q₀`. The `q₀` in
`BringThetaCharacteristicsSymplectic.lean` is a quadratic refinement, not the aether parameter.
Rule recorded in the keystone ledger: **quotient first, then quantize.**
Scope: this is a co-occurrence search, so a claim written without those words would not be found.

### B. Matching the categorical Dirac operator to Dąbrowski–Landi–Sitarz–van Suijlekom–Várilly

Literature (read: arXiv math/0411609 v2, §§3–5). The DLSSV operator acts on
`H = L²(SU_q(2), h) ⊗ ℂ²`. It commutes with a left **and** a right `U_q(su(2))` action
(Def. 3.2, §5). It is diagonal on `|j μ n ↑↓⟩` with eigenvalues linear in `j` (eq. 5.3).
Under (5.7) its spectrum is that of the round `S³`, `2j + 3/2` with multiplicity `(2j+1)(2j+2)`
and `−(2j + 1/2)` with multiplicity `2j(2j+1)`. §5 notes that the `q`-integer candidate
`d_j = 2[2j+1]/(q + q⁻¹)` gives unbounded commutators `[D, π(a)]`.

| # | Statement | Label |
|---|---|---|
| B1 | The corpus operator `𝒟 = q⁻¹∇ + (1 − q⁻¹)ι_ξ∇` acts on `A`, and DLSSV acts on `A ⊗ ℂ²`. The corpus definition has no spinor module, so the two cannot be equal as defined. | **Derived** (type mismatch); scope (a) |
| B2 | The Reeb direction survives deformation. The Reeb field of `SU(2)` generates the Hopf `U(1)`, and `U(1)` is a quantum subgroup of `SU_q(2)` for every `q` (Podleś Thm 2.1(b)). Its coaction grades `𝒪(SU_q(2))`, and the grading derivation `∂` (weight `n` ↦ `n`) is defined at `q₀`. It commutes with DLSSV's `D`, because `D` commutes with the right `U_q` action. | **Derived** |
| B3 | Candidate bridge: `∇ ↦ D_DLSSV`, `ι_ξ∇ ↦ ∂`. This gives `𝒟_q = q⁻¹ D + ℏ_q ∂` with `ℏ_q = 1 − q⁻¹`, eigenvalues `q⁻¹ d_j^{↑↓} + ℏ_q n`, and a Zeeman-type splitting of each `j`-level by the Reeb weight. `[∂, π(a)]` is bounded (the generators have weight `±1`), so the commutators stay bounded. The eigenvalues grow linearly in `j` when `2q⁻¹ > ℏ_q` (taking `|n| ≲ j`), i.e. `q < 3`, which holds at `q₀`. | **Conditional** on the identification; the range of `n` per level is not checked against DLSSV eq. (4.3); no Lean class, not wired |
| B4 | Bring side. Bring has a unique `S₅`-invariant spin structure (even, Arf 0; `unique_S5_invariant_quadRefinement`, Lean, on `main`). Bring's canonical quadric `Σ xᵢ² = 0` restricted to `Σ xᵢ = 0` is non-degenerate (rank 4). A genus-4 curve has an even theta characteristic with a section iff its canonical quadric is a cone (classical; Arbarello–Cornalba–Griffiths–Harris). So the `S₅`-invariant Dirac operator on Bring has **zero kernel**. | **Derived** (the classical criterion is cited, not formalized) |

Classical recovery (remark): B3 at `q = 1` is the round-sphere Dirac spectrum, and the `ℏ_q ∂`
term is the form of a Zeeman shift along the Hopf fibre.

### C. Parity as the unitary antipode (for `qou-mdod`)

With Woronowicz's generators (`u = [[α, −qγ*], [γ, α*]]`, \cite{woronowicz1987-twisted-su2}), the
antipode gives `S(α) = α*`, `S(γ) = −qγ`, `S(γ*) = −q⁻¹γ*`. So `S²(α) = α`, `S²(γ) = q²γ` and
`S²(γ*) = q⁻²γ*`.

| # | Statement | Label |
|---|---|---|
| C1 | On the `U(1)` quotient (`γ ↦ 0`, `α ↦ z`) the antipode is `z ↦ z⁻¹` and `S² = id`. So the parity of R10 is **exact** on the Reeb/torus direction at every `q`. The `q^{±2}` failure (the modular twist of R12) lives only in the horizontal `γ` directions. | **Derived** |
| C2 | `z ↦ z⁻¹` is `−1` on the Cartan. In `W(G₂) = S₃ × ℤ/2` the central `−1` is the element that sends `3 ↔ 3̄`, i.e. colour conjugation `κ`. So parity-as-antipode realises "`−1` on a Cartan" exactly at `q₀`. It does not by itself give `κ`: on the rank-1 torus of `SU(2)`, `−1` is already the Weyl reflection. Telling `κ` apart needs a rank-2 torus, the `SU(3) ⊂ G₂` of `qou-mdod`. | **Reading**; `qou-mdod` stays open |
| C3 | Combined with R4: the one `S₅` parity acts as the `√5` Galois swap on the pentad, as `T₁ ↔ T₂` on the two icosahedral `SO(3)`s, and as the antipode on `SU_q(2)`, exact on the torus and twisted off it. | **Derived** for each piece; the identification of the three as "one parity" is R10 |

## Addendum 3 (2026-12-04): the photon choice and the S³ identification are linked by the basepoint

The owner asked whether fixing the chirality unit `u` through the photon is the same choice as
identifying the hyperplane `S³` with the model cone's quaternions, and whether the two can be
connected.

Lean: `QOU/BringsSurface/BringConeA5Obstruction.lean` (lean-direct exit 0, `#print axioms`
standard three, no `sorry`).

| # | Statement | Label |
|---|---|---|
| D1 | No nontrivial homomorphism from `A₅` to the unit quaternions, over any field with `2 ≠ 0` (`A5_to_unitQuaternion_trivial`). So Bring's `A₅` acts on the model cone by triad-respecting maps only projectively, through `2I`, i.e. modulo `p ↦ −p = M_i(M_i p)`, the Reeb involution. | **Derived (Lean)** |
| D2 | A triad-commuting isometric involution is `±id` (`triadCommuting_involution`). A double transposition acts on the 4-dimensional representation with trace `0`, so it is not `±id`. Hence **under every identification, Bring's `S₅` moves the Reeb triad.** The natural action is two-sided, `p ↦ g p h⁻¹`. | **Derived** (Lean for the involution step; the character value is cited) |
| D3 | The identification of `S³` with the unit quaternions splits into three parts: the left factor (commutes with the triad; acts on `u` by conjugation), the right factor (rotates the triad), and orientation (swaps the two sides). The photon data lives in the **left factor**: the Breit–Wheeler table sends the `σ₀, σ₁` axes to `±i`, the Reeb axis, and leaves a `U(1)` rotation `λ` about it free (`ChiralityPolarizationHopf.lean`). So the photon choice and the identification are not the same choice; the photon fixes 2 of the left factor's 3 dimensions. | **Derived** from corpus Lean |
| D4 | **The connection is the basepoint.** Choosing which point of `S³` is the identity `1` identifies the two `S²`s: the pure quaternions are the tangent space at `1`, the triad axis `M_i` is `i` there, and `u` lives in the same space. Bring's `S₅` has no fixed point on `S³`, since the representation is irreducible. The points with maximal stabilizer are the 10 points `±` (simplex vertices), direction `(1,1,1,1,−4)`, with stabilizer `S₄`. | **Derived** |
| D5 | At a simplex-vertex basepoint, `S₄` acts on the tangent space as the tetrahedral group `T_d`. Maximal point stabilizers (`C₃ᵥ`, order 6) occur at the 4 vertex directions and the 4 face directions. These are **two different orbits, swapped by `u ↦ −u`** (`vtx_not_conj_neg`). So with this basepoint Bring distinguishes `u` from `−u`, the left-handed from the right-handed polarization line. The icosahedral picture cannot do this, because there every orbit is closed under `u ↦ −u`. | **Derived (Lean for the orbit step)**, given the basepoint rule |
| D6 | Joining the two: the photon puts `u` on the Reeb axis `i`. Bring's maximal-stabilizer rule puts `u` on a vertex (or a face) direction of the basepoint tetrahedron. Making both hold is one condition on the identification: align the Reeb axis at the basepoint with a tetrahedral vertex. The photon's free `λ` is then a rotation about that axis, which the stabilizer `C₃ᵥ` cuts down to a finite set (rotations by `2π/3`, plus three mirror planes). | **Conditional** on two selection rules (simplex-vertex basepoint; maximal stabilizer for `u`) and on the corpus reading that Breit–Wheeler "perpendicular" means Hermitian orthogonal |

**Red flag checked: D5 is a labelling, not a prediction.** The map `p ↦ −p` commutes with all of
`S₅`, because it is the scalar `−1`. It carries the quaternion structure with identity `v` to the one
with identity `−v`. On tangent spaces it is `w ↦ −w`, so it swaps vertex and face directions. Hence
"`u` on a vertex" at basepoint `v` and "`u` on a face" at basepoint `−v` describe the same structure.
What D5 does show is that **the global chirality bit is exactly the choice between the two
`S₅`-orbits of basepoints**: the 5 simplex vertices `(1,1,1,1,−4)` or the 5 antivertices
`(−1,−1,−1,−1,4)`. These are different `S₅`-orbits, and nothing in `S₅` exchanges them. So the
bit moves from "which polarization line is left-handed" to "simplex or dual simplex". It is not
fixed. (Derived.)

Not derived, and the next step: why the basepoint should be a simplex vertex rather than another
orbit, and whether anything outside `S₅` (the photon product, the Reeb orientation) prefers the
simplex over its dual.

## Addendum 4 (2026-12-04): the leftover bit as a Dynkin end and an energy sign

**Literature.** Michel's theorem (L. Michel 1971; review Gaeta–Morando,
arXiv math-ph/0207002): a point whose isotropy is maximal and isolated in its
stratum is a critical point of every invariant smooth function. Generalized
coherent states (Perelomov; Klyachko, arXiv quant-ph/0206012): the highest-weight
orbit, with parabolic stabilizer, is the "most classical" orbit.

| # | Result | Label | Where |
|---|---|---|---|
| E1 | Stabilizer of `(1,1,1,1,-4)` in S₅ is the S₄ fixing index 4 | Derived | `vtx5_stab_iff` |
| E2 | `vtx5 ∝ ω₄`, `omega1 = (4,-1,-1,-1,-1) ∝ ω₁`; `-ω₁` is in the ω₄ orbit, `ω₁` is not | Derived | `neg_omega1_in_orbit`, `omega1_not_in_orbit` |
| E3 | p₃ = Σx³ is −60 on the simplex orbit and +60 on the dual simplex | Derived | `orbit_cubic_sign` |
| E4 | On Σx=0, Σx²=20 over any ordered field, −60 ≤ p₃ ≤ 60 | Derived | `cubic_le_sixty`, `neg_sixty_le_cubic` |
| E5 | A det −1 map preserves no nonzero basis-determinant volume (char ≠ 2); so ℍ has no S₅-invariant tetraplectic form, only a sign-twisted one | Derived | `no_invariant_volume` |
| E6 | "Largest flag" W(A₂) ⊂ W(A₃) ⊂ W(A₄) gives rules 1 and 2 up to W; the end-node choice (ω₁ vs ω₄, −w₀) is left | Derived given the principle; the principle is Conditional | this addendum |
| E7 | A Landau energy b·p₃ selects the simplex for b > 0 and the dual simplex for b < 0: the chirality bit is the sign of the cubic coupling | Reading (b not derived; Bring sets p₃ = 0) | this addendum |
| E8 | Photon H₃ = Hecke(W(A₂)) sits at step 2 of the flag | Reading | this addendum |

Open: a source for the sign of b. Candidates: convention-D trace, hypercharge
sign (`quaternion-conjugation-orientation`). Bean `qou-mdod` stays open.

## Addendum 5 (2026-12-04): braids onto 2I, the deformed sign, the parameter Klein group

All in `QOU/BringsSurface/BringBraidIcosahedral.lean`, lean-direct exit 0, standard axioms only.

| # | Result | Label | Lean |
|---|---|---|---|
| F1 | Hecke character: σ ↦ q or −q⁻¹ (deformed sign) | Derived | `hecke_char_eigen` |
| F2 | Every character of S₅ squares to 1 (U(1) angles 0, π only) | Derived | `perm_char_sq` |
| F3 | S=[[1,1],[0,1]], T=[[1,0],[−1,1]] satisfy the braid relation over ℤ/5 | Derived | `braid_rel` |
| F4 | a=−S, b=ST satisfy a⁵=b³=(ab)²=−1 | Derived | `icosa_rel` |
| F5 | S, T generate SL(2,𝔽₅), of order 120 | Derived | `generates`, `card_SL` |
| F6 | SL(2,𝔽₅) ≅ 2I, 2I/±1 ≅ A₅: chain B₃ ↠ 2I ⊂ SU(2), 2I ↠ A₅ ⊂ S₅ | Derived (classical, cited, not in Lean) | — |
| F7 | conj ∘ inversion = inversion ∘ conj = bar; inversion fixes the unit circle | Derived | `inversion_comp_conj`, `conj_comp_inversion`, `inversion_fixed_iff` |
| F8 | Unit circle: unitary braid reps (σ* = σ⁻¹); real line: self-adjoint (σ* = σ); the corpus's real q₀ sits on the second locus | Reading (Jones, Wenzl) | — |
| F9 | The photon's B₃ at real q₀ uses the mod-5 map | Not established (image infinite at q₀) | — |
