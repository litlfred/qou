# Why degree five: status of the Bring / SU(2) deformation work, and four forcings of 5

Owner question (2026-12-04, voice-typed, reading chosen): the stalled swarm worked on the
deformation of Bring's surface and SU(2), with branches over surfaces of degree up to five, and not
every symmetry was used. Review that work and give its status. The degree-five branch "has to come
from something interesting and useful": a solvability / Galois issue, maybe the Drinfeld associator
or the pentagon; "2 is commutative, 3 non-commutative, 5 associative"; link to `ℝ → ℂ → ℍ → 𝕆` in a
categorical version, and to `Aut(τ)`.

Lean: [`QOU/BringsSurface/DegreeFiveForcing.lean`](../../folio/quantum-observable-universe/lean/QOU/BringsSurface/DegreeFiveForcing.lean).
Mathlib-only imports. `lean -DautoImplicit=false -s 65536` exit 0 (about 100 s, most of it the 512
pentagon cases). `#print axioms`: `[propext, Classical.choice, Quot.sound]` (`cd_ladder`:
`[propext]`). No `sorry`, no axiom, no `native_decide`. No measured number enters any statement.

## 1. Status of the earlier Bring work (as of 2026-12-04 16:00Z)

| Item | Where | State |
|---|---|---|
| Degree-`d` `A₅`-covers of the icosahedral sphere over the 12-vertex orbit: `d = 1` sphere, `d = 2` genus 5 (Wiman), `d = 3` genus 4 (Bring, great dodecahedron) | `IcosahedralBranchedCoversG2.lean`, bean `qou-khmu` (gap G2) | merged; **why `d = 3` is open** (owner card on G2 never answered) |
| The `d = 2` and `d = 3` covers are related: genus 5 is the quadratic resolvent of the Bring cover; their fibre product (Galois closure, `S₃`) has genus 13 | `BringResolventWeyl.lean` | merged |
| `S₅` least genus 4, unconditional for map surfaces (any number of dart orbits) | `S5MapLeastGenus.lean`, `S5TorusUnconditional.lean` (#11159) | merged; topological step (`qou-gu23`) only on the non-map route |
| Chevalley–Weil `H¹ = 2(W ⊗ sgn)` for `(0;2,4,5)` | `ChevalleyWeilS5.lean` (#11153) | merged, Conditional on Lefschetz formula |
| "Deformation between Bring and SU(2)": Bring is rigid as an `S₅`-curve; what deforms is the `A₄` singularity `ℂ²/(ℤ/5)` (Brieskorn), and Bring is the Bring–Jerrard slice of the `W(A₄) = S₅` Chevalley quotient. The quadric `Σxᵢ² = ε` goes from Bring's cone (`ε = 0`) to `SL(2,ℂ) ⊃ SU(2)` (`ε ≠ 0`) | #11197, #11209, audit `2026-12-04-bring-su2-weyl-deformation-duality.md` | merged; R8 (this is "the" deformation) is a Reading |
| `S₅` parity on the pentad is the `√5` Galois swap, not complex conjugation | `BringA4ChevalleySlice.lean` | merged, Derived |
| `2I` is not a quantum subgroup of `SU_q(2)` for `0 < |q| < 1` (Podleś); survives only at `q = −1` and in the `E₈` module category at level 28 | same audit, R11 | cited theorems |
| `S₅ ↛ G₂` except through the sign; a `ℤ/5`-twisted `N(T)` structure exists (order-600 group, genus-16 cover) | PR #11195, bean `qou-mdod` | **open PR** |
| `S₅ × C₂` through `2I` on the Bring cone: the reflection is `−1`, chirality-blind | PR #11335, bean `qou-h0zz` | **open PR** |
| Even lepton ladder `T(2,2k)` passes the `S₅` order test exactly for `k = 1, 2, 3` (e, μ, τ); `T(2,8)` fails | PR #11313 | **open PR**; μ and τ pass (only `T(2,8)` fails); three generations stays Conditional on `EquivariantGenerationBridge` |

**Symmetries not yet exploited.** (a) The full `S₅ × C₂` on the degree-3 cover: only `A₅` is
equivariant there, odd elements swap the two trigonal maps (two rulings). (b) The Galois group of
`ℚ(√5)` as a symmetry of the pentagon data (§4 below). (c) Coble's `W(E₈)/±1` on the 120
tritangent planes (prior art only). (d) The degree-5 covers of the icosahedral sphere, i.e. the
action of `A₅` on 5 points (§2, next step).

## 2. Galois: five is the least non-solvable degree (Derived, Lean)

- `least_nonsolvable_symmetric_degree`: `Sₙ` is solvable for `n ≤ 4` and not for `n ≥ 5`. The
  `n = 4` case is proved here (`S₄ ⊳ A₄ ⊳ V₄ ⊳ 1`, by `decide`); `n ≥ 5` is Mathlib.
- `alternating_five_hom_trivial`: every homomorphism `A₅ → Sₙ`, `n ≤ 4`, is trivial. So 5 is the
  least degree of a faithful (transitive) action of the simple group `A₅`.

Reading of the Bring chain. A cover with non-solvable monodromy has degree at least 5, and degree 5
with full `S₅` monodromy forces genus at least 4 (corpus, `S5MapLeastGenus`), attained only by
Bring. So **Bring is the least-genus curve carrying the least non-solvable symmetric group.** This
is the abstract reason for "degree 5": Bring's curve is `{p₁ = p₂ = p₃ = 0} ⊂ ℙ⁴`, the
Bring–Jerrard normal form of the general quintic, and the quintic is the first equation whose
Galois group can be non-solvable (Abel–Ruffini).

Not yet done: the degree-5 `A₅`-covers of the icosahedral sphere (`ℙ¹/A₄ → ℙ¹/A₅`, Klein's
resolvent quintic). This is the natural "degree-five branch" next to the `d = 2, 3` covers already
in Lean.

## 3. Bracketings and spherical triangles: where 2, 3, 5 come from (Derived, Lean)

- `bracketings_low`: two objects have 1 bracketing, three have 2 (one associator), four have
  `catalan 3 = 5` (Mac Lane's pentagon). In a monoidal category, commutativity is a question about
  2 objects (the braiding), associativity about 3 (the associator), and its coherence about 4,
  whose 5 bracketings are the pentagon. This is the precise form of "2 commutative, 3 associator,
  5 pentagon".
- `spherical_two_three_iff`: `1/2 + 1/3 + 1/r > 1` iff `r ≤ 5`. The `(2,3,r)` triangle group is
  finite exactly for `r = 3, 4, 5` (tetrahedral, octahedral, icosahedral), Euclidean at `r = 6`,
  hyperbolic from `r = 7` (Klein's quartic). So **5 is the last prime for which `(2,3,p)` is
  spherical**, and the icosahedral `2I ⊂ SU(2)` is the end of the list.
- `coxeter_braid_three_iff`: `1/3 + 1/k > 1/2` iff `k ≤ 5`, the inequality in Coxeter's theorem
  that `B₃/⟨⟨σ₁ᵏ⟩⟩` is finite (orders 24, 96, 600 for `k = 3, 4, 5`; Coxeter 1957, cited, not
  formalised). The order-600 group is the one that appeared in PR #11195.
- `bring_signature_hyperbolic`: Bring's `(2,4,5)` is hyperbolic.

## 4. The pentagon forces `√5` (Derived, Lean)

Fusion rule `τ ⊗ τ = 1 ⊕ τ`, multiplicity free, gauge fixed so that `F`-moves with a unit leg are
`1`. Unknowns: `F^{τττ}_τ = [[A, B], [C, D]]` and `F^{τττ}_1 = E`, over an arbitrary field.

- `isPentagon_fibF_iff`: Mac Lane's pentagon over all `2⁹ = 512` label choices is equivalent to
  twelve polynomial equations (proved, not generated outside Lean).
- `fib_pentagon_iff`: those equations hold iff `E = 1`, `A² + A = 1`, `D = −A`, `BC = A`.
- `pentagon_forces_sqrt_five`: `(2A + 1)² = 5`, and the quantum dimension `d = A⁻¹` satisfies
  `d² = d + 1`. So the base field must contain `√5`.
- `fib_pentagon_exists`: conversely every `s` with `s² = 5` (and `2 ≠ 0`) gives a solution.
- `fib_galois_swap`: `A ↦ −1 − A` (`√5 ↦ −√5`) carries solutions to solutions: Fibonacci ↔ Yang–Lee.

Classical facts used only as context (cited): Ostrik (2003) showed the only rank-2 fusion
categories are the pointed ones `Vec_{ℤ/2}^ω` and these two, so `n ≥ 2` in `τ ⊗ τ = 1 ⊕ nτ` has no
solution. Fibonacci is realised as `(G₂)₁` and as `SO(3)₃`.

**The link.** The smallest pentagon solution that is not a group (non-pointed) needs `√5`. The
`√5` swap is exactly the `S₅` parity on Bring's pentad (`BringA4ChevalleySlice`, R4), and
`ℚ(√5)` is the character field of `A₅` (values `(1 ± √5)/2` on 5-cycles). Also, Fibonacci has
non-integer dimension `d = φ`, so **it has no fibre functor `τ` to vector spaces**: `Aut⊗(τ)` does
not exist for it. In this sense the first "non-Tannakian" pentagon solution is the golden one. The
chain pentagon ⇒ `√5` ⇒ `A₅` / icosahedral ⇒ degree 5 ⇒ Bring is a sequence of proved links plus
the classical facts named above; the reading that QOU's own associator is this one is **not**
claimed.

## 5. Cayley–Dickson in categorical form (Derived, Lean; with an honest negative)

`cd_ladder`: on the basis sign table of the doubling `(a,b)(c,d) = (ac − d̄b, da + bc̄)`,
dimension `2ⁿ`, `n = 0..4`: commutativity holds iff `n ≤ 1`, associativity iff `n ≤ 2`,
alternativity iff `n ≤ 3` (Hurwitz's theorem at the level of these three properties).

Categorical version (Albuquerque–Majid 1999; corpus `PentagonTwistAssociator.lean`,
`OctonionCocycle.lean`): `e_x e_y = F(x,y) e_{x⊕y}` on `(ℤ/2)ⁿ`. Then `ℍ` is commutative in the
symmetric category with braiding `R = F(x,y)F(y,x)` (a bicharacter), and `𝕆` is associative in the
category with associator `φ = dF`, which satisfies the pentagon automatically (`d² = 0`). A check
outside Lean (not committed) also finds that the hexagons hold for every `n`, `R` is a bicharacter
only for `n ≤ 2`, and `F` is a 2-cocycle only for `n ≤ 2`.

**Negative.** Every Cayley–Dickson `φ` is a coboundary, so the doubling never produces a
cohomologically new pentagon solution, and nothing in `ℝ → ℂ → ℍ → 𝕆` forces the number 5. The
"5" of the owner's pattern is the 5 bracketings of four objects (§3); the first pentagon solution
that forces something new is Fibonacci (§4), and the bridge from octonions to it is `G₂ = Aut(𝕆)`
with `(G₂)₁` Fibonacci (cited).

## Next steps

1. The degree-5 branch proper: Lean model of the `A₅`-cover `ℙ¹/A₄ → ℙ¹/A₅` (degree 5, monodromy
   `A₅` on 5 cosets) next to the `d = 2, 3` covers; compute its Galois closure and compare with
   Bring.
2. ~~`(2,3,5)` versus Bring's `(2,4,5)`: the index-2 relation between the `A₅` and `S₅` orbifolds.~~
   Done: [`2026-12-04-icosahedral-bring-index-two.md`](2026-12-04-icosahedral-bring-index-two.md).
3. Whether QOU's associator tower (`RationalAssociator`, degree `d` steps) at a root of unity
   contains the Fibonacci solution (needs owner input: it would be a core-definition question).
