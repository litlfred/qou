# Generation index and the τ closure T(2,6): which invariant separates τ from μ

Narrowing note, 2026-12-19. This follows the τ word ruling (owner card 2026-12-18: τ = σ₀⁶σ₁⁻¹, closure T(2,6)) and the C0 rename (#15838). Everything here is exact, computed by `decide` in Lean with no fitting.

## The question

`genIndex` in `QOU/BringsSurface/LinkAnnulusGenerationIndex.lean` gave e, μ, C0 ↦ 0, 1, 2. The same file proves that T(2,6) has index 1, the muon's class (`torus_genIndex`). Which invariant in the corpus, if any, separates the τ closure T(2,6) from the muon's T(2,4)?

## Why the index collapses

`genIndex` is a count: the number of relative orientations whose link bounds no annulus. Every T(2,2k) with k ≥ 2 bounds an annulus in the antiparallel orientation and none in the parallel one, so it has index 1.

The Alexander profile the index is computed from does separate the two: T(2,4) gives (1, 0) and T(2,6) gives (2, 0) (`torus_profiles`). The count forgets the parallel genus (`genIndex_forgets_parallel_genus`). This is structural, not numerical: under hypotheses H1-H3 of the file, index 1 holds for the whole torus family, not just these two links.

## Invariants on e = σ₀σ₁σ₀, μ = σ₀⁴σ₁⁻¹, τ = σ₀⁶σ₁⁻¹

All are proved by `decide` in §5b of the file, with no axioms.

| Invariant (corpus function) | e | μ | τ | Separates μ, τ? | Bounded to 3 values? |
|---|---|---|---|---|---|
| components | 2 | 2 | 2 | no | — |
| `genIndex` | 0 | 1 | 1 | **no** | yes |
| parallel Seifert genus (`braidSeifertGenus`) | 0 | 1 | 2 | yes | no: T(2,2k) gives k − 1 (`torus_braid_genus`, k ≤ 8) |
| linking number | 1 | 2 | 3 | yes | no: grows with k |
| lk mod 3 | 1 | 2 | 0 | yes | yes by construction; T(2,8) repeats the electron's 1 (`lk_mod_three_repeats_at_T28`) |
| lift components in the 3-fold cover (`liftComponents`) | 1 | 1 | 3 | yes | two-valued; collides e and μ |
| order of the image in PSL(2,5) (`pslOrder ∘ img5`) | 2 | 3 | 5 | yes | values in {1, 2, 3, 5} (orders in A₅) |
| Jones polynomial (Table 3 rows, `building-block-knots-table3-data`) | — | L4a1 row | L6a3 row | yes (different polynomials) | no |

## Reading

1. **Every complete link invariant separates T(2,4) from T(2,6).** These include the parallel genus, the linking number and the Jones polynomial. None of them is bounded to three values on two-component 3-braid closures. On the torus family each grows linearly in k. So none of them gives a three-generation bound the way `genIndex` did with C0.
2. **The bounded candidates each fail in a stated way.**
   - lk mod 3 gives e, μ, τ ↦ 1, 2, 0. Its three values come from choosing the modulus 3, and T(2,8) returns to the electron's value. Picking the modulus because there are three generations would be selection against the target.
   - The PSL(2,5) order gives 2, 3, 5, all distinct. It is a conjugacy invariant of the braid word, not of the closed link (not Markov invariant), so it depends on the 3-strand word chosen.
3. **Net:** under the ruled τ word, no corpus invariant of the closed link is both three-valued and separating. The three-valued generation index needs C0 to put τ in class 2. With T(2,6) the only separations come from unbounded invariants, or from bounded ones that carry a choice: the modulus 3, or the braid word rather than the link.

This is a scope-(a) negative. It does not exclude a three-valued link invariant outside the corpus that separates the family. It says the corpus's own candidates do not.

## Not checked

- Signature and crossing number were not computed in Lean here. For T(2,2k) they are standard (|σ| = 2k − 1 in the parallel orientation, crossing number 2k) and also grow with k.
- `orientedGenus` reads exponents in the window [−4, 4] only. For k ≥ 4 the Alexander-route profile is truncated (T(2,8) reads (2, 0)). The braid route (`torus_braid_genus`) is the one valid to k = 8.
