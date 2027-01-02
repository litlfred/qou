import QOU.Transcendental.MathlibExt.CompactSurface.SurfaceWeights
import QOU.Transcendental.MathlibExt.CompactSurface.SurfaceAutomorphisms
import QOU.Transcendental.MathlibExt.CompactSurface.ProjectiveModels

/-!
# Compact Riemann surfaces with simple Weierstrass points in one orbit

`reyesCaroccaThm2`: let `X` be a compact Riemann surface of genus at least 3. All Weierstrass
points of `X` have weight 1 and the automorphisms of `X` permute them transitively if and only if
`X` is Bring's curve, of genus 4, or one of the quartics `𝒞_t`, of genus 3, with `t ≠ 0, 3`.

Archimedean step: T3 reyesCaroccaThm2
-/

set_option autoImplicit false

open Set RiemannRoch
open QOU.BringsSurface.ReyesCaroccaWeierstrass QOU.BringsSurface.ReyesCaroccaCorrected

namespace CompactSurface

/-- **Reyes-Carocca 2022, Theorem 2**, corrected at `t = 3`.
Cited result: arxiv-2211.08164v2#theorem:2 -/
theorem reyesCaroccaThm2 : ReyesCaroccaThm2 := by
  intro X hg
  obtain ⟨_, _, _, _, _, _, _⟩ := exists_functionField X.X
  have hgen : QOU.BringsSurface.ReyesCaroccaCorrected.genus X =
      RiemannRoch.genus ℂ (Mero X.X) := genus_eq
  rw [hgen] at hg
  have hg1 : 1 ≤ RiemannRoch.genus ℂ (Mero X.X) := by omega
  have hplace : ∀ P : X.X, ∃ p : Place (chart₁ ℂ (Mero X.X)) (chart₂ ℂ (Mero X.X)),
      (pord p : Mero X.X → ℤ) = ord P := fun P =>
    (mem_curvePoints_iff.1 (ord_mem P)).imp fun p hp => hp.symm
  have hpoint : ∀ p : Place (chart₁ ℂ (Mero X.X)) (chart₂ ℂ (Mero X.X)), ∃ P : X.X,
      (pord p : Mero X.X → ℤ) = ord P := fun p =>
    mem_curvePoints_iff_ord.1 (pord_mem_curvePoints (k := ℂ) p)
  have hset : ∀ P : X.X, weight X P ≠ 0 ↔
      ord P ∈ weierstrassSet ℂ (Mero X.X) (RiemannRoch.genus ℂ (Mero X.X)) := fun P => by
    obtain ⟨p, hp⟩ := hplace P
    rw [weight_eq hp, ← hp, ← isWeierstrass_iff_weight_ne hg1, isWeierstrass_iff_mem]
    exact Iff.rfl
  have hsimple : (∀ P, weight X P ≠ 0 → weight X P = 1) ↔
      (weierstrassSet ℂ (Mero X.X) (RiemannRoch.genus ℂ (Mero X.X))).ncard =
        RiemannRoch.genus ℂ (Mero X.X) ^ 3 - RiemannRoch.genus ℂ (Mero X.X) := by
    rw [← simple_iff_ncard hg1]
    constructor
    · intro h p
      obtain ⟨P, hP⟩ := hpoint p
      rw [← weight_eq hP]; exact h P
    · intro h P
      obtain ⟨p, hp⟩ := hplace P
      rw [weight_eq hp]; exact h p
  have htrans : (∀ P Q, weight X P ≠ 0 → weight X Q ≠ 0 →
        ∃ φ : X.X ≃ₜ X.X, IsBiholomorphism φ ∧ φ P = Q) ↔
      ∀ ν ∈ weierstrassSet ℂ (Mero X.X) (RiemannRoch.genus ℂ (Mero X.X)),
        ∀ ν' ∈ weierstrassSet ℂ (Mero X.X) (RiemannRoch.genus ℂ (Mero X.X)),
          ∃ σ : Mero X.X ≃ₐ[ℂ] Mero X.X, ν' = fun f => ν (σ f) := by
    constructor
    · intro h ν hν ν' hν'
      obtain ⟨P, rfl⟩ := mem_curvePoints_iff_ord.1 hν.1
      obtain ⟨Q, rfl⟩ := mem_curvePoints_iff_ord.1 hν'.1
      exact exists_biholomorphism_iff.1 (h P Q ((hset P).2 hν) ((hset Q).2 hν'))
    · intro h P Q hP hQ
      exact exists_biholomorphism_iff.2 (h _ ((hset P).1 hP) _ ((hset Q).1 hQ))
  rw [hsimple, htrans, and_comm, weierstrass_transitive_iff hg, hgen, isCurve_bring_iff]
  refine or_congr Iff.rfl (and_congr_right fun h3 => ?_)
  constructor
  · rintro ⟨t, x, y, h, h0, h1⟩
    obtain ⟨h4, h5⟩ := (isCurve_quartic_iff h3).2 ⟨x, y, h⟩
    exact ⟨t, h4, h0, h1, h5⟩
  · rintro ⟨t, h4, h0, h1, h5⟩
    obtain ⟨x, y, h⟩ := (isCurve_quartic_iff h3).1 ⟨h4, h5⟩
    exact ⟨t, x, y, h, h0, h1⟩

end CompactSurface
