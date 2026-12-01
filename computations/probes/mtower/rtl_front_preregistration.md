# R-TL front pre-registration: prove "Rep U_q(sl₂) ≃ Karoubi(TL(−[2]))" concretely

2026-12-01. Owner, verbatim: *"prive R-TL as t"* (prove R-TL as a theorem). The lead assigned the
front to F20 (coordinator), F18 and F16.

**Concrete statement (no Mathlib U_q(sl₂)).** At generic q:
- Hom_{U_q}(V^{⊗n}, V^{⊗m}) is the commutant of the explicit Δ^{(n)}(K), Δ^{(n)}(E), Δ^{(n)}(F) on
  (𝕜²)^{⊗n}.
- The functor ρ : TL(δ) → Vect (δ = −[2]_q) is faithful and full onto these commutants.
- The Karoubi step follows via the Jones–Wenzl idempotents and Mathlib `Idempotents.Karoubi`.

## Steps

| step | owner | claim |
|---|---|---|
| (1) | F18 | TL hom-spaces as planar matchings (Fintype); composition with loops ↦ δ; associativity; card = Catalan |
| (2) | F20 | ρ on diagrams (a product over arcs of cap / cup / identity); functoriality; image ⊆ commutant |
| (3) | F16 | injectivity of ρ at generic q (Gram / meander determinant, or Jones–Wenzl) |
| (4) | F20 | surjectivity: commutant ⊆ span ρ(TL), via weight spaces / the dimension count |
| (5) | F20 | Karoubi: Jones–Wenzl idempotents, Krull–Schmidt, the V^{⊗n}-generated subcategory ≃ Karoubi(TL) |

Small n first (n ≤ 4), then general n.

## First deliverable (this PR): (4) at n = 2, 3, directly

Claim C4: if M commutes with the polynomial-scaled generators q·Δ(E), q·Δ(F) and q²·Δ(K) (these
are nonzero scalar multiples of the U_q generators, so the hypotheses are equivalent), then:
- for n = 2, M ∈ span{1, U};
- for n = 3, M ∈ span{1, U₁, U₂, U₁U₂, U₂U₁}.

With `F12nTL.TL3_faithful` (#10708) this gives TL₃ ≅ End_{U_q}(V^{⊗3}) as a theorem. The
Clebsch–Gordan dimension count is no longer cited.

Genericity hypotheses are stated as the explicit nonvanishing of the irreducible polynomials that
the certificates divide by. They are recorded in the results.
