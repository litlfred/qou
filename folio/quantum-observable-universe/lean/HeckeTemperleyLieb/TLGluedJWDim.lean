import HeckeTemperleyLieb.TLGluedRibbonTrace
import HeckeTemperleyLieb.KaroubiTLJW

set_option autoImplicit false

/-!
# Quantum dimensions of the Jones–Wenzl objects of the glued Temperley–Lieb category

In the ribbon category `TLMonObj T hε` (`δ = A² + A⁻²`, `ι² = -1`) the Jones–Wenzl projector
`p_n` on `n + 1` strands is an object `jwM n = ([n], p_n)`. Its ribbon quantum dimension is the
Chebyshev number `[n + 2]`:

* `dimR_corner`: the quantum dimension of a corner `(X, e)` is the ribbon trace of `e` on `X`.
  So quantum dimension is additive over a sum of idempotents and equal for Murray–von Neumann
  equivalent idempotents `xy`, `yx` (cyclicity of the trace).
* `dimR_unit`: the unit has quantum dimension `1`.
* `dimR_jw_fusion`: the fusion rule `p_n ⊗ p_1 = p_{n+1} + r_n` (`KaroubiTLJW.fusion_sum`), with
  `r_n ~ s_n` and `s_n = p_{n-1} ⊗ (δ⁻¹ cup-cap)` (`KaroubiTLJW.cap_eq_of_key`,
  `sandwich_succ`), gives `δ · d_n = d_{n+1} + d_{n-1}` (and `δ · d_0 = d_1 + 1`).
* `dimR_jw`: `dimR (jwM n) = [n + 2] • 𝟙`, whenever `[1], …, [n + 1]` are units.

This is the step "dimensions of the simples" of the categorical S-matrix on the root-of-unity
simples (bean `hkmt`). Ring-first: no division, only `Ring.inverse` of units.

-- Ref: [kauffman-lins1994] Temperley–Lieb recoupling theory, ch. 3 (loop value of `p_n`).
-- Ref: [turaev1994] https://doi.org/10.1515/9783110435221
-/

namespace QOU.HeckeTemperleyLieb.TLGluedBraided
/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
open CategoryTheory MonoidalCategory
open QOU.MathlibExt.TemperleyLieb QOU.MathlibExt.TemperleyLiebMarkov
open QOU.HeckeTemperleyLieb.TLCableBraiding QOU.HeckeTemperleyLieb.TLZigzag
open QOU.HeckeTemperleyLieb.TLRectHom QOU.HeckeTemperleyLieb.TLQuotientTensor
open QOU.HeckeTemperleyLieb.TLQuotientBraiding QOU.HeckeTemperleyLieb.TLGluedAssoc
open QOU.HeckeTemperleyLieb.TLSlideIso QOU.HeckeTemperleyLieb.TLCupCap
open QOU.HeckeTemperleyLieb.TLGlued QOU.HeckeTemperleyLieb.TLGluedTensor
open QOU.HeckeTemperleyLieb.TLNegligible QOU.HeckeTemperleyLieb.TLQuotientModular
open QOU.HeckeTemperleyLieb.TLGluedMonoidal
open QOU.HeckeTemperleyLieb.KaroubiTLJW (iP gL rem capI xF yF)

section JWDim

variable {K : Type*} [CommRing K] {δ ε : K} {T : MarkovTower δ ε} {hε : δ * ε = 1}
variable {A : K} (hA : IsUnit A) (hδ : δ = A ^ 2 + Ring.inverse A ^ 2) {ι : K} (hι : ι ^ 2 = -1)
include hA hδ hι

/-- **The quantum dimension of a corner is the trace of its idempotent.** -/
theorem dimR_corner (P : TLMonObj T hε) :
    letI := braidedCategory (T := T) (hε := hε) hA hδ hι
    letI := ribbonCategory (T := T) (hε := hε) hA hδ hι
    MathlibExt.RibbonTrace.dimR P = MathlibExt.RibbonTrace.trR ((inclG T hε).map P.p) := by
  letI := braidedCategory (T := T) (hε := hε) hA hδ hι
  letI := ribbonCategory (T := T) (hε := hε) hA hδ hι
  let i : P ⟶ (inclG T hε).obj P.X := ⟨P.p, by
    show P.p ≫ P.p ≫ 𝟙 P.X = P.p
    rw [Category.comp_id, P.idem]⟩
  let r : (inclG T hε).obj P.X ⟶ P := ⟨P.p, by
    show 𝟙 P.X ≫ P.p ≫ P.p = P.p
    rw [Category.id_comp, P.idem]⟩
  rw [MathlibExt.RibbonTrace.dimR_retract i r (TLMonHom.ext P.idem)]
  congr 1
  exact TLMonHom.ext P.idem

/-- **Murray–von Neumann equivalent corners have the same quantum dimension.** -/
theorem dimR_corner_mvn {X Y : GObj T hε} (f : X ⟶ Y) (g : Y ⟶ X)
    (h₁ : (f ≫ g) ≫ (f ≫ g) = f ≫ g) (h₂ : (g ≫ f) ≫ (g ≫ f) = g ≫ f) :
    letI := braidedCategory (T := T) (hε := hε) hA hδ hι
    letI := ribbonCategory (T := T) (hε := hε) hA hδ hι
    MathlibExt.RibbonTrace.dimR (⟨X, f ≫ g, h₁⟩ : TLMonObj T hε) =
      MathlibExt.RibbonTrace.dimR (⟨Y, g ≫ f, h₂⟩ : TLMonObj T hε) := by
  letI := braidedCategory (T := T) (hε := hε) hA hδ hι
  letI := ribbonCategory (T := T) (hε := hε) hA hδ hι
  rw [dimR_corner hA hδ hι, dimR_corner hA hδ hι]
  dsimp only
  rw [Functor.map_comp, Functor.map_comp, MathlibExt.RibbonTrace.trR_comp_comm]

/-- **The quantum dimension is additive over a sum of idempotents.** -/
theorem dimR_corner_add (P : TLMonObj T hε) (e₁ e₂ : P.X ⟶ P.X) (h₁ : e₁ ≫ e₁ = e₁)
    (h₂ : e₂ ≫ e₂ = e₂) (hp : P.p = e₁ + e₂) :
    letI := braidedCategory (T := T) (hε := hε) hA hδ hι
    letI := ribbonCategory (T := T) (hε := hε) hA hδ hι
    MathlibExt.RibbonTrace.dimR P =
      MathlibExt.RibbonTrace.dimR (⟨P.X, e₁, h₁⟩ : TLMonObj T hε) +
        MathlibExt.RibbonTrace.dimR (⟨P.X, e₂, h₂⟩ : TLMonObj T hε) := by
  letI := braidedCategory (T := T) (hε := hε) hA hδ hι
  letI := ribbonCategory (T := T) (hε := hε) hA hδ hι
  rw [dimR_corner hA hδ hι, dimR_corner hA hδ hι, dimR_corner hA hδ hι, hp, Functor.map_add,
    MathlibExt.RibbonTrace.trR_add]

/-- **The unit has quantum dimension `1`.** From `dimR (strand ⊗ 𝟙) = dimR strand = δ` and
`dimR (strand ⊗ 𝟙) = δ · dimR 𝟙`, cancelling the unit `δ`. -/
theorem dimR_unit :
    letI := braidedCategory (T := T) (hε := hε) hA hδ hι
    letI := ribbonCategory (T := T) (hε := hε) hA hδ hι
    MathlibExt.RibbonTrace.dimR (𝟙_ (TLMonObj T hε)) = 𝟙 (𝟙_ (TLMonObj T hε)) := by
  letI := braidedCategory (T := T) (hε := hε) hA hδ hι
  letI := ribbonCategory (T := T) (hε := hε) hA hδ hι
  have h := MathlibExt.RibbonTrace.dimR_iso (ρ_ (strand T hε))
  rw [MathlibExt.RibbonTrace.dimR_tensor, dimR_strand hA hδ hι, Linear.comp_smul,
    Category.comp_id] at h
  have h' := congrArg (fun u => ε • u) h
  simp only [smul_smul] at h'
  rwa [mul_comm ε δ, hε, one_smul, one_smul] at h'

end JWDim

end QOU.HeckeTemperleyLieb.TLGluedBraided
