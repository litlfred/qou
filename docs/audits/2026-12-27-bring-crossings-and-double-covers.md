# Crossings and symmetric double covers of Bring's surface (2026-12-27)

Item of the epic `qou-geoc`; bean `qou-geov`. Labels: **Lean** (no `sorry`), **computed** (exact symbolic check), **by hand** (no second reader), **cited**. No measured value is used, nothing here is a new ruling, and no page of the paper changes.

litlfred, 2026-12-27 12:38Z: *"crossings I guess are in the quadratic extensions of brings?"*

## Answers

1. The crossings σ and σ⁻¹ need q, and not only δ = q + q⁻¹. They live over the quadratic extension, and swapping q with q⁻¹ swaps them.
2. Bring's surface carries a natural loop value δ whose extension is the square root of one symmetric function of the coordinates. By hand, the cover it gives is the symmetric double cover with 60 corner sites.
3. No unbranched double cover of Bring's surface keeps its full symmetry. For a given set of branch points, at most one double cover does.

## 1. Crossings (Lean, `QOU.BringsSurface.BringLoopValue`)

Let e be a cup-cap with e² = δe, σ = q − e and σ' = q⁻¹ − e.

- `crossing_inverse`: σσ' = 1.
- `crossing_sum`: σ + σ' = δ − 2e, which contains only δ.

## 2. A loop value on the surface

On Bring's surface the first three elementary symmetric functions of the coordinates vanish, so the coordinates are the roots of x⁵ + ax + b. Put D = 256a⁵ + 3125b⁴ and δ = 2(3125b⁴ − 256a⁵)/D.

| Statement | Standing |
|---|---|
| b·Δ² = b·D, with Δ the product of the differences of the coordinates; so D = Δ² where b is regular | Lean, `vandermonde_sq`, `vandermonde_sq_of_regular` |
| q = (125b² + 16a²W)²/(5D) and its conjugate are inverse, with sum δ, where W² = −5a | Lean, `loop_value` |
| D²(δ² − 4) = −5a·(1600a²b²)² | Lean, `different_sq` |
| The extension is by √(−5a). It branches at the 24 simple zeros of a, the pentagon centres, and has genus 19 | by hand (Bézout and Riemann–Hurwitz) |
| q = 1 at pentagon centres, q = −1 at corners, q = 0 or ∞ at edge midpoints | by hand |
| S₅-invariant loop values form a family, so this one is a choice | by hand |

The paper's q(p) = 1 + |⟨L, F⁺⟩|(p) is real and at least 1. It is a different function, and its extension is two separate copies of the surface.

## 3. Symmetric double covers (Lean, `QOU.BringsSurface.BringSymmetricDoubleCovers`)

Connected unbranched double covers are the nonzero classes of H¹(Bring, 𝔽₂) (classical).

- `no_invariant_class`: a class fixed by S₅ is zero.
- `no_invariant_class_even`: a class fixed by the two even permutations S² and SA is zero.
- `twisted_unique`: two classes that differ from their translates by the same cocycle are equal.

The proof transports the action to 𝔽₂⁸ through `BringH1ModTwo` and checks its 256 vectors.

## Literature

- **Item 3 is not new for S₅.** Theta characteristics form a torsor over H¹(Bring, 𝔽₂). An invariant one exists, so `no_invariant_class` is equivalent to its uniqueness. That uniqueness is due to Braden and Northover (2012) and is discussed in Braden and Disney-Hogg, *Bring's curve: Old and New*, arXiv 2208.13692, §5. The repository also has it in Lean as `unique_S5_invariant_quadRefinement`. New here: the direct proof on classes and the branched case.
- **Invariant characteristics in general:** Disney-Hogg, *The Parity of Invariant Characteristics*, arXiv 2606.20938.
- **The discriminant** of x⁵ + ax + b is classical.
- **Not found:** a source for the loop value δ of section 2 or its genus-19 cover. Two web searches on 2026-12-27; this is not a claim that none exists.

## What stays open

- The step from the identity to the genus-19 cover is not in Lean.
- Nothing here selects a graph for nucleons, or explains why the paper's q should be this function.
