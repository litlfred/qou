/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import Mathlib.Topology.Compactification.OnePoint.Sphere
import QOU.Transcendental.MathlibExt.RiemannHurwitzHolomorphic.Formula
import QOU.Transcendental.MathlibExt.RiemannSphere.MeroMap
import QOU.Transcendental.MathlibExt.RiemannSphere.SumMult
import QOU.Transcendental.MathlibExt.SphereEuler

/-!
# The Euler characteristic of a compact Riemann surface

For a compact Riemann surface `X` whose space of holomorphic differentials has dimension `g`,

  `χ(X) = 2 - 2 g`

in singular homology (`euler_genus`). Coefficients may be taken in any commutative Artinian ring `k`: the
homology modules have finite length, and the alternating sum of their lengths is `ℓ(k) (2 - 2 g)`.
Artinian is the weakest hypothesis under which these lengths are finite, since a point has `H₀ = k`.

**Why.** Take a non-constant meromorphic function `F`. It is a holomorphic map of some degree `d` to the
sphere, which has Euler characteristic `2`, so `χ(X) = 2 d - ∑ (e_x - 1)` by Riemann–Hurwitz. The
divisor of `dF` has degree `2 g - 2`, and this degree is `∑ (e_x - 1) - 2 d`, since the poles of `F`
number `d` with multiplicity.

No triangulation of `X` is used.

Archimedean step: T3 euler_genus
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.RiemannSphere

open Set Topology Filter MathlibExt.EulerCharFinite MathlibExt.SingularOpenMayerVietoris
  MathlibExt.MayerVietorisChains MathlibExt.SingularAffine MathlibExt.SingularChainsBridge
  MathlibExt.RiemannHurwitzHolomorphic CompactSurface
open scoped Manifold ContDiff
open QOU.BringsSurface.ReyesCaroccaWeierstrass QOU.BringsSurface.ReyesCaroccaCorrected

local notation "χ" => EulerCharExactSequence.eulerChar

/-- **The Euler characteristic of a compact Riemann surface is `2 - 2 g`.** -/
theorem euler_genus (k : Type) [CommRing k] [IsArtinianRing k] (X : CompactRiemannSurface) :
    FinLen (fullCpx k (singular X.X)) ∧ ∃ M, Bdd (fullCpx k (singular X.X)) M ∧ ∀ M', M ≤ M' →
      χ (fullCpx k (singular X.X)) M' =
        EulerCharExactSequence.len (k := k) k * (2 - 2 * (genus X : ℤ)) := by
  haveI : IsManifold 𝓘(ℂ) 1 X.X := X.manifold.of_le (by exact_mod_cast le_top)
  haveI : IsManifold 𝓘(ℂ) 1 Sphere := (isManifold).of_le (by exact_mod_cast le_top)
  obtain ⟨_, _, _, _, _, _, _⟩ := exists_functionField X.X
  have hF := RiemannRoch.coordinate_not_const (k := ℂ) (E := Mero X.X)
  set F := algebraMap (Polynomial ℂ) (Mero X.X) Polynomial.X with hFdef
  have hne : ∃ a b, meroMap F a ≠ meroMap F b := by
    by_contra hc
    push_neg at hc
    obtain ⟨x₀⟩ := (inferInstance : Nonempty X.X)
    have hF0 : F ≠ 0 := fun h => hF ⟨0, by rw [map_zero, h]⟩
    by_cases h : ∀ x, 0 ≤ ord x F
    · exact hF (const_of_ord_nonneg h)
    · push_neg at h
      obtain ⟨x, hx⟩ := h
      have h1 : ∀ y, ord y F < 0 := fun y => by
        by_contra h2
        have h3 := hc y x
        rw [(meroMap_eq _ _).2 (not_lt.1 h2), (meroMap_eq _ _).1 hx] at h3
        exact OnePoint.coe_ne_infty _ h3
      refine hF0 (inv_eq_zero.1 ?_)
      obtain ⟨c, hc'⟩ := const_of_ord_nonneg (F := F⁻¹) fun y => by
        rw [ord_inv hF0]; have := h1 y; omega
      have h4 := ord_inv hF0 x₀
      have h5 := h1 x₀
      by_contra h6
      have h7 : c ≠ 0 := fun h8 => h6 (by rw [← hc', h8, map_zero])
      have h9 := (ord_mem (X := X.X) x₀).2.2 c h7
      rw [hc'] at h9
      omega
  obtain ⟨d, -, h2, h3, h4, h5, -, M, h7, -, h9⟩ :=
    riemann_hurwitz k (mdifferentiable_meroMap F) hne
  have hsum := sum_mult h4 (h2 infinity).1 h3
  rw [(h2 infinity).2] at hsum
  -- the sphere
  have e : Sphere ≃ₜ Metric.sphere (0 : EuclideanSpace ℝ (Fin (2 + 1))) 1 :=
    onePointEquivSphereOfFinrankEq (ι := Fin (2 + 1)) (V := ℂ) (by
      rw [Complex.finrank_real_complex, Fintype.card_fin])
  obtain ⟨-, M₂, -, hS⟩ := MathlibExt.SphereEuler.euler_sphere k 2
  refine ⟨h5, max M M₂, h7.mono (le_max_left _ _), fun M' hM' => ?_⟩
  have h10 := h9 M' ((le_max_left _ _).trans hM')
  rw [eulerChar_eq (chainHomotopyEquiv k e.toHomotopyEquiv),
    hS M' ((le_max_right _ _).trans hM')] at h10
  linear_combination h10 - EulerCharExactSequence.len (k := k) k * hsum

end MathlibExt.RiemannSphere

end
