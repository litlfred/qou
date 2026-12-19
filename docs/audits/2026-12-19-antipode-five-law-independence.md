# Which of the five antipode laws are independent?

**Date** 2026-12-19 · **Bean** `qou-k4zx` (point 1) · **Lean**
[`QOU/Core/AntipodeFiveLawIndependence.lean`](../../folio/quantum-observable-universe/lean/QOU/Core/AntipodeFiveLawIndependence.lean)

## The question

`QOU.FrobeniusHopfData` (`def:frobenius-hopf-aether`, axiom 2) asserts five laws on
the antipode `S`, after `S² = id` was dropped on 2026-12-05:

| # | Lean field | In elements |
|---|---|---|
| 1 | `antipode_anti_mul` | `S(ab) = S(b) S(a)` |
| 2 | `antipode_anti_comul` | `Δ(S x) = S(x₂) ⊗ S(x₁)` |
| 3 | `antipode_unit` | `S(1) = 1` |
| 4 | `antipode_counit` | `ε ∘ S = ε` |
| 5 | `antipode_frobeniusForm` | `λ ∘ S = λ` |

For each, does it follow from the other four plus the rest of the structure (unit
and counit laws, associativity, coassociativity, the Frobenius relation, the two
snake identities for `λ`)? The task asked for five countermodels. Only one exists.

## Result

| Law | Independent? | Evidence | Status |
|---|---|---|---|
| 5 `λ ∘ S = λ` | **yes** | countermodel `formCountermodel` in `FreeFinModuleCat R` | Lean, sorry-free |
| 3 `S(1) = 1` | no, for finite modules over a commutative ring | follows from {1, 5} and from {1, 4} | Lean (`unit_of_antiMul_of_invariant`) |
| 2 anti-comultiplicative | no, over a field | follows from {1, 4} | paper proof below; not in Lean |
| 1 anti-multiplicative | no, over a field | follows from {2, 3} (dual of the above) | paper proof below; not in Lean |
| 4 `ε ∘ S = ε` | no, over a field | follows from {2, 3} | paper proof below; not in Lean |

"Over a field" means: in finite-dimensional vector spaces with the symmetric
braiding, which is where every model in the corpus lives. The derivations use one
step that is not categorical (an injective endomorphism of a finite-dimensional
space is bijective), so **categorical** independence of laws 1-4 in an arbitrary
braided rigid category is not settled. No countermodel is known there, and none is
claimed.

## Law 5: the countermodel

`A = R²` with pointwise product, unit `(1, 1)`, coproduct `Δ(eᵢ) = eᵢ ⊗ eᵢ`, counit
`ε(x, y) = x + y`, antipode the swap `S(x, y) = (y, x)`. This is the corpus's own
`ℤ/2` witness (`QOU.Z2Witness.frobHopfA`) with one change: the Frobenius form is
`λ(x, y) = x − y` instead of `ε`, with copairing `e₀ ⊗ e₀ − e₁ ⊗ e₁`. The snake
identities hold because `λ(eᵢ)` and the copairing coefficient are both `±1` and
multiply to 1.

The swap is an algebra and coalgebra automorphism of a commutative, cocommutative
structure, so laws 1-3 hold, and `ε` is symmetric, so law 4 holds. But
`λ(S e₀) = λ(e₁) = −1 ≠ 1 = λ(e₀)` whenever `2 ≠ 0`. The model lives in plain
`FreeFinModuleCat R`, not in `Rep(ℤ/2)`, because `λ` is not `ℤ/2`-equivariant.

Why it works: `λ` and `ε` are separate fields of the structure and no law ties them
together (`λ` appears only in the snake identities). On group algebras they
coincide, which is why the 2026-09-15 probe on `k[G]` found laws 4 and 5 forcing
each other. That was the blind spot the bean predicted.

## Laws 1-4: the derivations

Fix a finite-dimensional structure over a field `k`. The counit laws and the
Frobenius relation make `⟨x, y⟩ = ε(xy)` a non-degenerate pairing with copairing
`c = Δ(1) = Σ eᵢ ⊗ fᵢ`, `ε(fᵢ eⱼ) = δᵢⱼ`, and `Δ(x) = c(1 ⊗ x) = (x ⊗ 1)c`.
The snake identities make `λ(xy)` non-degenerate too.

**{1, 5} ⇒ 3 and {1, 4} ⇒ 3** (in Lean, over any commutative ring for an
algebra that is finite as a module). With `φ = λ` or `φ = ε` and a copairing
`z = Σ φ(z uᵢ) vᵢ`, invariance gives `φ(z uᵢ) = φ(S uᵢ · S z)`, so
`L w = Σ φ(S uᵢ · w) vᵢ` is a left inverse of `S`. `L` is then surjective, hence
injective (Orzech property), so `S` is bijective. Then `S y = S(y·1) = S(1) S(y)`
for all `y`, and surjectivity gives `S(1) = 1`.

**{1, 4} ⇒ 2.** `S` is bijective (as above). The tensor
`c' = Σ S(fᵢ) ⊗ S(eᵢ)` satisfies `ε(S(eᵢ) S(fⱼ)) = ε(S(fⱼ eᵢ)) = ε(fⱼ eᵢ) = δᵢⱼ`,
so it is again the copairing of `ε`, and `c' = c` by uniqueness. Then
`Σ S(x₂) ⊗ S(x₁) = Σ S(fᵢ x) ⊗ S(eᵢ) = (S(x) ⊗ 1) c' = (S(x) ⊗ 1) c = Δ(S x)`.

**{2, 3} ⇒ 1 and {2, 3} ⇒ 4.** Dualise. On `A*` the transposes give a structure of
the same kind with multiplication `Δ*`, unit `ε*`, comultiplication `μ*`, counit
`η*`. Law 2 for `S` is law 1 for `S*`, and law 3 for `S` is law 4 for `S*`. The two
results above, applied to `A*`, give law 2 for `S*` (law 1 for `S`) and law 3 for
`S*` (law 4 for `S`).

Checked numerically on `M₂(ℚ)` with non-symmetric counits `ε = tr(D ·)` and
anti-automorphisms `S(X) = P Xᵀ P⁻¹`: every sampled `(D, P)` satisfying laws 1
and 4 also satisfied law 2.

## What this changes, and what it does not

Nothing in `def:frobenius-hopf-aether` or `FrobeniusHopfData` is changed. Whether
to state fewer laws is an owner decision. Over a field, laws 1, 4 and 5 (or 2, 3
and 5) carry the same content as all five; law 5 cannot be dropped.

The 2026-09-15 probe's reading 1 (law 1 follows from law 2 alone) is not confirmed:
the derivation here needs law 3 as well, and the probe's group algebras satisfy
law 3 automatically for monomial maps.

## Open (bean `qou-k4zx`)

- Formalise {1, 4} ⇒ 2 and the dual derivations in Lean.
- Categorical independence of laws 1-4 in a general braided rigid category.
- Point 2 of the bean (the braiding instance over-application) is untouched.
