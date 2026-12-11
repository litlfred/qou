# Bring's S₃ cover and W(G₂) inside the octonion G₂ (bean `qou-mdod`)

Issue [#11184](https://github.com/litlfred/qou/issues/11184). Parent status doc:
[`2026-12-03-bring-gaps-status.md`](2026-12-03-bring-gaps-status.md) §"Reading logged: S3
monodromy and W(G2)".

**Question.** The degree-3 Bring cover `f : M₀ → ℂP¹` (ramified `(2,1)` over the 12 icosahedral
vertices) has monodromy group `S₃ = W(A₂) = W(SU(3))`, and `W(G₂) ≅ S₃ × ℤ/2` as abstract groups
(`BringResolventWeyl.lean`). Does the cover's `S₃`, together with the `S₅` parity, *realise*
`W(G₂)` inside the octonion colour group `G₂ = Aut(𝕆) ⊃ SU(3) = Stab(e₁)`? If so, from what?

## Preregistration (written before any computation or Lean in this tranche)

P1. **Octonion side, expected positive.** `W(G₂)` lifts to `Aut(𝕆)` as a split subgroup:
`σ ↦ sgn(σ)·P_σ` on the three complex lines of `e₁^⊥ ≅ ℂ³` (a homomorphism `S₃ → SU(3)`, since
`det = sgn³·sgn = 1`), times the involution `κ` that fixes a quaternion subalgebra `H ∌ e₁` and is
`−1` on `H^⊥` (so `κ(e₁) = −e₁`, `κ` acts on `ℂ³` as complex conjugation). Prediction: both are
signed permutations of the octonion basis that preserve the multiplication table, they commute, and
on the 2-dimensional Cartan of `SU(3)` (rotations `θ` in the three lines with `Σθ = 0`) they act as
`S₃` permuting `θ` and `κ` acting as `−1`, i.e. faithfully as the full `W(G₂)`.

P2. **Orbifold monodromy, expected negative.** `W(G₂)` (order 12, no element of order 5) is not a
quotient of the orbifold fundamental groups `Δ(2,4,5)` (Bring/S₅), `Δ(2,5,5)` (Bring/A₅) or
`Δ(2,3,5)` (icosahedral sphere/A₅): any homomorphism kills the order-5 generator, and the image has
order ≤ 2. So the link cannot be a monodromy of the symmetry quotient; the `S₃` lives only on the
12-punctured sphere and the parity enters as a symmetry, not a loop.

P3. **Cover side, expected Conditional.** Bring's canonical model lies on the smooth quadric
`Σxᵢ = Σxᵢ² = 0` in `ℙ³`, so it has exactly two trigonal series `g¹₃` (the two rulings). `S₅` cannot
preserve both rulings (that would map `S₅` into `PGL₂ × PGL₂`, and `S₅` is not a finite subgroup of
`PGL₂(ℂ)`), so the odd elements swap the two `g¹₃` and `A₅` fixes each. The pair of monodromy groups
then carries `S₃ ≀ ℤ/2` (order 72), and `W(G₂)` appears as the centraliser of a parity involution
(a transposition `τ`), i.e. the diagonal `S₃` times `⟨τ⟩`. This needs Riemann existence (monodromy ↔
curves) and the two-ruling fact, neither formalised, so the realisation is **Conditional**, and it
involves a choice (`τ`, unique up to conjugacy).

Labels: P1 would be Derived (pure algebra). P2 a scope-(b) negative (invariant: no element of
order 5 in `W(G₂)`). P3 Conditional. Nothing here is Derived about physics; the identification
"two `g¹₃` ↔ quark `3`, antiquark `3̄`; parity ↔ charge conjugation `κ`" is a Reading.

## Literature (checked first)

- **Two trigonal maps and the parity swap.** Braden and Disney-Hogg, *Bring's curve: old and new*
  ([arXiv:2208.13692](https://arxiv.org/abs/2208.13692)), §2.1 Prop. 2.9 identifies the quadric
  containing Bring's canonical model with `ℙ¹ × ℙ¹`, and §2.3 after Prop. 2.15 states: *"the action
  of `A₅` does not interchange the two copies of `ℙ¹`, but odd-parity elements in `S₅` do"*, and
  *"the transposition interchanges the two copies"*. Edge, *Bring's curve*, J. London Math. Soc. (2)
  18 (1978) 539–545, §5–6 (pp. 543–544): Bring lies on the quadric, and each regulus cuts a `g¹₃`
  whose Jacobian set has 12 points. Edge does not state the parity swap. The general fact (a
  non-hyperelliptic genus-4 curve whose canonical quadric is smooth has exactly two `g¹₃`, one per
  ruling) is classical; see Hartshorne, *Algebraic Geometry*, Ch. IV §5 (canonical curves of genus 4). A self-contained reason for the swap:
  if `S₅` preserved both rulings it would map to `PGL₂(ℂ) × PGL₂(ℂ)`, each projection has kernel
  `⊇ A₅` because `S₅` is not a finite subgroup of `PGL₂(ℂ)`, so `A₅` would act trivially on the
  quadric, which it does not.
- **`W(G₂)` lifts to `G₂`.** Gerasimov, Lebedev and Oblezin, *Normalizers of maximal tori and real
  forms of Lie groups* ([arXiv:1811.12867](https://arxiv.org/abs/1811.12867)), Thm 2.1 (p. 3), citing
  Curtis–Wiederhold–Williams (1974) and Adams–He (2017): for complex simple `G` the normaliser
  sequence `1 → H → N(H) → W → 1` splits only in a listed set of cases, which includes type `G₂`.
  The compact form is not covered by that statement; the Lean below exhibits the splitting
  directly in `Aut(𝕆)`.
- **`SU(3) = Stab(e)` in `G₂`, and the involutions.** Baez, *The Octonions*, Bull. AMS 39 (2002)
  ([arXiv:math/0105155](https://arxiv.org/abs/math/0105155)) §4.1: `G₂` acts transitively on unit
  imaginary octonions with stabiliser `SU(3)`. Günaydin–Gürsey, *Quark structure and octonions*,
  J. Math. Phys. 14 (1973) 1651: the colour `SU(3)` and the `3 ⊕ 3̄` split of `e^⊥ ⊗ ℂ`.
- **Bring's curve and `G₂` / octonions together.** A search ("Bring's curve G2 octonions Weyl
  group") returned no paper linking the two. Absence in a web search is not proof that none
  exists.

## Results

Lean: [`QOU/BringsSurface/BringG2WeylOctonion.lean`](../../folio/quantum-observable-universe/lean/QOU/BringsSurface/BringG2WeylOctonion.lean),
`lean -DautoImplicit=false -s 65536` exit 0 against its rebuilt import cone; `#print axioms` on
every main declaration gives `[propext, Classical.choice, Quot.sound]`. No `sorry`, no axiom, no
`native_decide`.

| Prediction | Outcome | Label |
|---|---|---|
| P1 octonion lift | **Confirmed.** `liftS3 : S₃ → Aut(𝕆)` (sign-twisted line permutations of `e₁^⊥ ≅ ℂ³`, a monoid hom, each an algebra automorphism fixing `e₁`) and `kappa` (`+1` on `span(1,e₂,e₃,e₅)`, `−1` on `e₁,e₄,e₆,e₇`, an automorphism and involution, `e₁ ↦ −e₁`) commute; `weylLift : S₃ × ℤ/2 →* End 𝕆`. `cartan θ` (rotation by `θ_a` in line `a`) is a derivation when `Σθ = 0` (only this direction is proved); conjugation acts by `θ ↦ θ∘σ⁻¹` and `θ ↦ −θ`, faithfully. So `W(G₂) = N(T)/T` is realised by an explicit split subgroup of `G₂ = Aut(𝕆)`, sitting over the corpus's colour `SU(3) = Stab(e₁)`. | Derived (algebra) |
| P2 orbifold monodromy | **Confirmed negative.** `W(G₂) ≅ D₁₂` has no element of order 5, so `Δ(2,4,5)` (Bring/S₅) maps onto a subgroup of order ≤ 2, and `Δ(2,3,5)`, `Δ(2,5,5)` map trivially. | scope-(b), invariant: no order-5 elements |
| P3 cover side | **Conditional.** Class `BringTrigonalPair` (monodromy of the degree-3 cover onto `S₃`; the second trigonal map's monodromy conjugate to it). `realisation_of_trigonalPair`: the `G₂`-local system `liftS3 ∘ mono₁` has monodromy all of `liftS3(S₃)`, the second is its conjugate, and with `kappa` every element of the `W(G₂)` lift is reached. The centraliser of the parity swap in `G ≀ ℤ/2` is the diagonal (`prodComm_fixed_iff`). | Conditional (Riemann existence; two rulings, Braden–Disney-Hogg §2.3) |

### What this does and does not show

- The `W(G₂)` realisation lives entirely on the octonion side. The cover contributes only a
  surjection `π₁(ℙ¹ ∖ 12) → S₃`; composing with `liftS3` gives a flat `SU(3) ⊂ G₂` local system
  (it is the sign-twisted pushforward `f_*ℂ ⊗ ε`, which has determinant 1).
- The `ℤ/2` factor is **not** produced by the cover. It cannot be a monodromy (P2), and `kappa`
  commutes with the monodromy of *any* degree-3 cover, so "the `S₅` parity is `kappa`" is an
  identification, not a derivation. It stays a **Reading**: the two trigonal maps (swapped by the
  parity) ↔ `3` and `3̄` (swapped by `kappa`, colour conjugation).
- What would have to hold for the link to become Derived: a construction on Bring itself that
  produces a `G₂`-structure (not just an `S₃`-monodromy) on which the odd elements of `S₅` act by an
  element of `N_{G₂}(T)` in the non-identity coset of `W(A₂)`. Nothing in the corpus or the
  literature checked supplies one.

Bean `qou-mdod` stays open with this content; the link is now split into a Derived octonion half,
a Conditional cover half, and a Reading for the parity identification.
