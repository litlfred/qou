import HeckeTemperleyLieb.TLRectBraided
import QOU.MassTheory.BridgeAFusionSemisimple

/-!
# Bridge A's P1 in the aether's braided Temperley–Lieb category, with no fusion hypothesis

Audit: `docs/audits/2026-12-08-bridge-a-p1-from-aether.md` §2d (bean `qou-xp08`).

`TLRectBraided.kaufBraided` makes `TLCat K δ` a braided monoidal category with the Kauffman
braiding, `β_{1,1} = A + A⁻¹ U` at `δ = −(A² + A⁻²)` (`kaufBraided_one_one`). For one strand
`X = obj δ 1`, `X ⊗ X` is two strands, whose endomorphism algebra is `TL₂(δ)` (`toEndEquiv`).
So the hypothesis `φ : End(X ⊗ X) ≃ₐ K × K` of `crossN_quad` is discharged by
`BridgeAFusionSemisimple.endTwoSplit` as soon as `δ` is a unit, and nothing about the category
is assumed.

## Main statement

* `tl_crossN_quad`: in `(TLCat K δ, kaufBraided A hδ)`, for every `n` and `i ≤ n`, the crossing
  of strands `i, i + 1` on `n + 2` strands satisfies `(σ + A⁻³)(σ − A) = 0`.

Ring-first: `K` a commutative ring, `A` a unit, `δ⁻¹` carried as `c` with `c * δ = 1`.
No measured value enters. No `sorry`, no axiom.
-/

set_option autoImplicit false

namespace QOU.MassTheory.BridgeAFusionTLBraided

open CategoryTheory MonoidalCategory
open QOU.HeckeTemperleyLieb.TLRect
open QOU.MassTheory.BridgeAHeckeTypeFromFusion
open QOU.MassTheory.BridgeAHeckeNStrand
open QOU.MassTheory.BridgeAFusionSemisimple

variable {K : Type*} [CommRing K] {δ : K}

/-- **Hecke type of the aether's TL braiding, every `n`, unconditionally.** -/
theorem tl_crossN_quad (A : Kˣ) (hδ : δ = -((A : K) ^ 2 + ((A⁻¹ : Kˣ) : K) ^ 2))
    (c : K) (hc : c * δ = 1) (n i : ℕ) (hi : i ≤ n) :
    letI := kaufBraided A hδ
    (crossE (obj δ 1) n i -
        algebraMap K (End (tpow (obj δ 1) (n + 1))) (-((A⁻¹ : Kˣ) : K) ^ 3)) *
      (crossE (obj δ 1) n i - algebraMap K _ (A : K)) = 0 := by
  letI := kaufBraided A hδ
  have hβ : braidEnd (obj δ 1) = kaufEl δ A := by
    show End.of _ = _
    rw [kaufBraided_one_one A hδ]
    rfl
  have h := crossN_quad (K := K) (obj δ 1) (endTwoSplit δ c hc) n i hi
  rw [hβ] at h
  have he : endTwoSplit δ c hc (kaufEl δ A) = (-((A⁻¹ : Kˣ) : K) ^ 3, (A : K)) :=
    endTwoSplit_kaufEl δ A hδ c hc
  erw [he] at h
  exact h

end QOU.MassTheory.BridgeAFusionTLBraided
