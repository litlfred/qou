import BraidKnotOctonion.BringCover
import QOU.Transcendental.BringsSurface.BringSurfaceExists
import QOU.Transcendental.MathlibExt.CompactSurface.ProjectiveModels.IsCurveBringIff
import QOU.Transcendental.MathlibExt.CompactSurface.Genus
import QOU.Transcendental.MathlibExt.RiemannSphere.EulerGenus

/-!
# The Euler characteristic of Bring's surface

`IsCurve X bringEqs` says that the compact Riemann surface `X` is embedded in `ℙ⁴` with image Bring's curve
`Σ xᵢ = Σ xᵢ² = Σ xᵢ³ = 0`.

* `bring_surface_euler`: such a surface exists, and every one has genus four and Euler characteristic `-6` in singular homology.
* `hochschildDim`: the dimension of `⊕ Hⁱ(Ω^(i + n))` for a curve, by the theorem of Hochschild, Kostant and Rosenberg the dimension
  of the Hochschild homology of degree `n`.
* `bring_euler_every_item`: the two together with the Hochschild numbers `2, 4, 4` and their alternating sum `-6`.
-/

set_option autoImplicit false
set_option synthInstance.maxHeartbeats 400000

open Polynomial RiemannRoch CompactSurface MathlibExt.EulerCharFinite MathlibExt.MayerVietorisChains MathlibExt.SingularAffine
open QOU.BringsSurface.ReyesCaroccaWeierstrass QOU.BringsSurface.ReyesCaroccaCorrected

namespace QOU.BraidKnotOctonion.BringEuler

universe u v

/-- **Bring's surface has genus four and Euler characteristic `-6`**, over every ring `k` that is simple as a module. -/
theorem bring_surface_euler :
    (∃ X : CompactRiemannSurface, IsCurve X bringEqs) ∧
    ∀ X : CompactRiemannSurface, IsCurve X bringEqs → genus X = 4 ∧
      ∀ (k : Type) [CommRing k] [IsSimpleModule k k], FinLen (fullCpx k (singular X.X)) ∧
        ∃ M, Bdd (fullCpx k (singular X.X)) M ∧ ∀ M', M ≤ M' →
          MathlibExt.EulerCharExactSequence.eulerChar (fullCpx k (singular X.X)) M' = -6 := by
  obtain ⟨X₀, h₀, -⟩ := BringSurface.exists_bring_surface
  refine ⟨⟨X₀, h₀⟩, fun X hX => ?_⟩
  obtain ⟨z, hz⟩ := isCurve_bring_iff.1 hX
  have hg : genus X = 4 := by
    obtain ⟨_, _, _, _, _, _, _⟩ := exists_functionField X.X
    rw [CompactSurface.genus_eq]
    exact (hz.genus_eq (by norm_num) (by norm_num)).1
  refine ⟨hg, fun k _ _ => ?_⟩
  haveI : IsArtinianRing k := inferInstanceAs (IsArtinian k k)
  obtain ⟨h1, M, h2, h3⟩ := MathlibExt.RiemannSphere.euler_genus k X
  refine ⟨h1, M, h2, fun M' hM => ?_⟩
  have hl : MathlibExt.EulerCharExactSequence.len (k := k) k = 1 := by simp [MathlibExt.EulerCharExactSequence.len]
  rw [h3 M' hM, hl, hg]; norm_num

/-- The dimension of `⊕ᵢ Hⁱ(Ω^(i + n))` for a curve, with `W` a divisor of the canonical bundle: `h⁰(O) + h¹(W)` in degree `0`, `h⁰(W)` in
degree `1` and `h¹(O)` in degree `-1`. -/
noncomputable def hochschildDim {k : Type u} [CommRing k] (hk : IsField k) {F : Type v} [CommRing F] (hF : IsField F) [Algebra k F] :
    letI := hk.toField
    letI := hF.toField
    ∀ [Algebra k[X] F] [Algebra (RatFunc k) F] [IsScalarTower k[X] (RatFunc k) F] [IsScalarTower k k[X] F]
      [IsScalarTower k (RatFunc k) F] [FiniteDimensional (RatFunc k) F] [Algebra.IsSeparable (RatFunc k) F],
      Divisor (chart₁ k F) (chart₂ k F) → ℤ → ℕ :=
  letI := hk.toField
  letI := hF.toField
  fun W n => if n = 0 then Module.finrank k (L k F (0 : Divisor (chart₁ k F) (chart₂ k F))) + Module.finrank k (H1 k F W)
    else if n = 1 then Module.finrank k (L k F W)
    else if n = -1 then Module.finrank k (H1 k F (0 : Divisor (chart₁ k F) (chart₂ k F))) else 0

set_option maxHeartbeats 1000000 in
/-- **The Euler characteristic of Bring's surface.**
1. Bring's curve in `ℙ⁴(ℂ)` is a compact Riemann surface. It has genus `4`, and its Euler characteristic in singular homology is
   `2 - 2 · 4 = -6`.
2. Over every field in which `10` is a unit, and for every coordinate of the function field, the curve has genus `4` and a canonical
   divisor `W` of degree `6`, so the tangent bundle has degree `-6`. Its Hochschild homology has the dimensions `4, 2, 4` in the
   degrees `-1, 0, 1` and `0` in all others, with the alternating sum `-6`. -/
theorem bring_euler_every_item :
    ((∃ X : CompactRiemannSurface, IsCurve X bringEqs) ∧
      ∀ X : CompactRiemannSurface, IsCurve X bringEqs → genus X = 4 ∧
        ∀ (k : Type) [CommRing k] [IsSimpleModule k k], FinLen (fullCpx k (singular X.X)) ∧
          ∃ M, Bdd (fullCpx k (singular X.X)) M ∧ ∀ M', M ≤ M' →
            MathlibExt.EulerCharExactSequence.eulerChar (fullCpx k (singular X.X)) M' = -6) ∧
    ∀ {k : Type u} [CommRing k] (hk : IsField k) (_ : IsUnit (10 : k)) {F : Type v} [CommRing F] (hF : IsField F) [Algebra k F],
      letI := hk.toField
      letI := hF.toField
      ∀ [Algebra k[X] F] [Algebra (RatFunc k) F] [IsScalarTower k[X] (RatFunc k) F] [IsScalarTower k k[X] F]
        [IsScalarTower k (RatFunc k) F] [FiniteDimensional (RatFunc k) F] [Algebra.IsSeparable (RatFunc k) F]
        {z : Fin 5 → F}, IsBring k z → RiemannRoch.genus k F = 4 ∧
        ∃ W : Divisor (chart₁ k F) (chart₂ k F),
          (∀ D : Divisor (chart₁ k F) (chart₂ k F), Module.finrank k (H1 k F D) = Module.finrank k (L k F (W - D))) ∧
          deg k (-W) = -6 ∧ hochschildDim hk hF W (-1) = 4 ∧ hochschildDim hk hF W 0 = 2 ∧ hochschildDim hk hF W 1 = 4 ∧
          (∀ n, n ∉ Finset.Icc (-1 : ℤ) 1 → hochschildDim hk hF W n = 0) ∧
          ∑ n ∈ Finset.Icc (-1 : ℤ) 1, (-1 : ℤ) ^ n.natAbs * hochschildDim hk hF W n = -6 := by
  refine ⟨bring_surface_euler, fun {k} _ hk h10 {F} _ hF _ => ?_⟩
  letI := hk.toField
  letI := hF.toField
  intro _ _ _ _ _ _ _ z hz
  obtain ⟨hg, h0, h1, W, dual, key, hl, hh, hd⟩ := BringCover.bring_cohomology hk h10 hF hz
  have e1 : hochschildDim hk hF W (-1) = 4 := h1
  have e2 : hochschildDim hk hF W 0 = 2 := by
    show Module.finrank k (L k F (0 : Divisor (chart₁ k F) (chart₂ k F))) + Module.finrank k (H1 k F W) = 2
    rw [h0, hh]
  have e3 : hochschildDim hk hF W 1 = 4 := hl
  refine ⟨hg, W, dual, ?_, e1, e2, e3, fun n hn => ?_, ?_⟩
  · have h := key (-W)
    have h' := key 0
    have : deg k (-W) + deg k W = 0 := by
      rw [← deg_add, neg_add_cancel]
      simp [deg]
    rw [hd] at this
    linarith
  · rw [Finset.mem_Icc] at hn
    unfold hochschildDim
    rw [if_neg (by omega), if_neg (by omega), if_neg (by omega)]
  · rw [show Finset.Icc (-1 : ℤ) 1 = {-1, 0, 1} by decide, Finset.sum_insert (by decide), Finset.sum_insert (by decide),
      Finset.sum_singleton, e1, e2, e3]
    decide

end QOU.BraidKnotOctonion.BringEuler
