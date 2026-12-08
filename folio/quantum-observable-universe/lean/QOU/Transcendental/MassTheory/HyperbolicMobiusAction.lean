import QOU.Transcendental.MassTheory.HyperbolicMobiusAction.PoincareExt

/-!
# The Poincaré extension of `SL(2, ℂ)` to `H³`, and the invariance of `hypVolume`

`QOU.Transcendental.MassTheory.HyperbolicVolumeMeasure` defines `hypVolume = dx dy dz / z³`
on upper half-space and proves it invariant under horizontal translation and dilation;
`HyperbolicVolumeInversion` adds the inversion in the unit sphere and the height-fixing
linear isometries. Those are maps, not a group action. This file supplies the action.

**The action.** A matrix `g = [[a, b], [c, d]] ∈ SL(2, ℂ)` acts on a point
`p = (x, y, t)` of upper half-space by the quaternion formula of the Poincaré extension

    g · w = (a w + b)(c w + d)⁻¹,       w = x + y i + t j ∈ ℍ,

with `ℂ ⊂ ℍ` as `u + v i` (Beardon §4.1, Ratcliffe §4.4). The algebra is
`QOU.Core.MobiusDivisionRing.mob`, whose composition law holds over any ring;
in coordinates it is `QOU.Core.QuaternionPoincare.HorizontalEmbedding.poincareExt`.

* `poincareExt g p` — the formula, read back in coordinates `Fin 3 → ℝ`.
* `den_ne_zero` — on the slice `{w | w.imK = 0, w.imJ > 0}` (the image of `H³`) the
  denominator `c w + d` never vanishes when `ad − bc = 1`: its `j`- and `k`-components
  are `t · Re c` and `t · Im c`.
* `poincareExt_mul` — **composition law** on `H³`: `(g h) · p = g · (h · p)`.
* `poincareExt_one`, `poincareExt_mapsTo` — the identity acts trivially; `H³` is mapped to
  itself.
* `hypVolume_poincareExt_image` — **every element of `SL(2, ℂ)` preserves `hypVolume`**:
  `hypVolume (g · A) = hypVolume A` for measurable `A ⊆ H³`.

The proof of the last two goes through the Bruhat decomposition
(`QOU.Core.MobiusDivisionRing.eq_translation_matS_diagonal_translation`): every
`g` is a product of translations `T(s)` (`w ↦ w + s`, a horizontal translation), the
element `S` (`w ↦ −w⁻¹`, the inversion in the unit sphere followed by the reflection
`x ↦ −x`) and diagonals `Δ(c, c⁻¹)` (`w ↦ c w c`, the linear map scaling the height by
`|c|²` and rotating the horizontal plane by `arg c²`). Each generator's invariance is
the corpus's own: `hypVolume_add_left`, `hypVolume_inversion_image`,
`hypVolume_linear_image`, and `hypVolume_linear_image_scale` below. Measurability of the
images uses the Lusin–Souslin theorem (`MeasurableSet.image_of_continuousOn_injOn`).

The action as a `MulAction` and the volume of a quotient `H³/Γ` are in
`QOU.Transcendental.MassTheory.HyperbolicManifoldVolume`.

Archimedean (ℝ, ℂ, ℍ over ℝ): the Lebesgue measure, change of variables — §7c, §7e.
The ring-first algebra (the quaternion formula, `den_ne_zero`, the Bruhat induction,
`preservesSlice`, the composition law, the generators in coordinates) is in
`QOU.Core.QuaternionPoincareExtension`, over a commutative ring with the field steps as
named hypotheses, and `QOU.Core.MobiusDivisionRing`. The measure steps are a chain of
modules under `HyperbolicMobiusAction/`, one archimedean step each.

Archimedean step: T3 hypVolume_poincareExt_image

No `sorry`, no axiom, no empirical input.

-- Ref: [beardon1983] §4.1 (the Poincaré extension; the quaternion formula)
-- Ref: [ratcliffe] §4.4 (Möbius transformations of upper half-space), §4.6 (the volume)
-- Ref: [thurston1978] Ch. 1 (the upper half-space model and its isometries)
-/

namespace QOU.Archimedean.HyperbolicMobius

open MeasureTheory Set
open QOU.Archimedean.HyperbolicVolume

/-- **`hypVolume` is `SL(2, ℂ)`-invariant.** For `g` of determinant one and a measurable
`A ⊆ H³`, the Poincaré extension of `g` carries `A` to a set of the same hyperbolic
volume. This is what makes `dx dy dz / z³` the hyperbolic volume rather than one density
among many. -/
theorem hypVolume_poincareExt_image {g : Matrix (Fin 2) (Fin 2) ℂ} (hg : g.det = 1)
    {A : Set (Fin 3 → ℝ)} (hA : MeasurableSet A) (hAH : A ⊆ upperHalfSpace) :
    hypVolume (poincareExt g '' A) = hypVolume A :=
  (isVolumeIsometry_poincareExt hg).hypVolume_image A hA hAH

end QOU.Archimedean.HyperbolicMobius
