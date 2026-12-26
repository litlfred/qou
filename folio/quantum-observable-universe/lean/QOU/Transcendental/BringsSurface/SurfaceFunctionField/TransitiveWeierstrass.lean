/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.MathlibExt.RiemannSurfaceField.ExistsBiholoEquiv
import QOU.Transcendental.MathlibExt.RiemannSurfaceField.FinrankPolesLEZero
import QOU.Transcendental.MathlibExt.CompactSurface.Genus
import QOU.Transcendental.MathlibExt.CompactSurface.ProjectiveModels.IsCurveBringIff
import QOU.Transcendental.MathlibExt.CompactSurface.ProjectiveModels.IsCurveKlein
import QOU.MathlibExt.RiemannHurwitz.FiniteAutomorphisms

set_option autoImplicit false

/-!
# Weierstrass points on a compact Riemann surface: `transitive_weierstrass`

-- Ref: [braden-disney-hogg-2022] Braden, Disney-Hogg, Bring's curve: old and new, §§2–5.

Archimedean step: T3 `transitive_weierstrass`
-/

open Filter Topology RiemannRoch MulAction
open QOU.BringsSurface.ReyesCaroccaWeierstrass QOU.BringsSurface.ReyesCaroccaCorrected
open scoped Manifold ContDiff

namespace RiemannSurfaceField

/-- **Compact Riemann surfaces of genus `g > 2` with `g³ - g` Weierstrass points that the automorphism group permutes transitively.** The
automorphism group is finite, and either `g = 4` and the surface is Bring's curve, or `g = 3` and the surface is Klein's quartic, or
`g = 3` and the automorphism group is the symmetric group `S₄`. Here `g` is the dimension of the space of holomorphic differentials, and
`p` is a Weierstrass point if some function that is not constant has its only pole at `p`, of order at most `g`.

Cited result: s40879-023-00706-0#theorem:3.4 -/
theorem transitive_weierstrass (X : CompactRiemannSurface) (hg : 2 < genus X)
    (hcard : {p : X.X | IsWeierstrass (genus X) p}.ncard = genus X ^ 3 - genus X)
    (htrans : ∀ p q : X.X, IsWeierstrass (genus X) p → IsWeierstrass (genus X) q → ∃ φ : biholo X.X, φ • p = q) :
    Finite (biholo X.X) ∧ ((genus X = 4 ∧ IsCurve X bringEqs) ∨ (genus X = 3 ∧ IsCurve X {CompactSurface.kleinQuartic}) ∨
      (genus X = 3 ∧ Nonempty (biholo X.X ≃* Equiv.Perm (Fin 4)))) := by
  haveI : IsManifold 𝓘(ℂ) 1 X.X := X.manifold.of_le (by exact_mod_cast le_top)
  obtain ⟨e, -, he⟩ := exists_mero_equiv X.X
  obtain ⟨Ψ, -, hord⟩ := exists_biholo_equiv X.X
  let Φ : biholo X.X ≃* (CompactSurface.Mero X.X ≃ₐ[ℂ] CompactSurface.Mero X.X) := Ψ.trans (AlgEquiv.autCongr e.symm)
  have hΦ : ∀ φ F, Φ φ F = e.symm (Ψ φ (e F)) := fun _ _ => rfl
  obtain ⟨_, _, _, _, _, _, _⟩ := CompactSurface.exists_functionField X.X
  have hG := CompactSurface.genus_eq (X := X)
  set g := genus X
  have hW : ∀ p, IsWeierstrass g p ↔ IsWeierstrassPoint ℂ g (CompactSurface.ord p) := fun p => by
    refine e.symm.toEquiv.exists_congr fun f => ?_
    have h1 : ∀ q, CompactSurface.ord q (e.symm f) = MeroFun.ordAt q f := fun q => by rw [← he, e.apply_symm_apply]
    refine and_congr (not_congr ⟨?_, ?_⟩) (and_congr (by rw [← h1]; rfl) ⟨fun h ν hν hne => ?_, fun h q hq => ?_⟩)
    · rintro ⟨c, rfl⟩
      exact ⟨c, (e.symm.commutes c).symm⟩
    · rintro ⟨c, hc⟩
      exact ⟨c, e.symm.injective ((e.symm.commutes c).trans hc)⟩
    · obtain ⟨q, rfl⟩ := CompactSurface.mem_curvePoints_iff_ord.1 hν
      exact (h q fun h2 => hne (by rw [h2])).trans_eq (h1 q).symm
    · rw [← h1]
      exact h _ (CompactSurface.ord_mem q) fun h2 => hq (CompactSurface.ord_injective h2)
  have hset : weierstrassSet ℂ (CompactSurface.Mero X.X) g = CompactSurface.ord '' {p : X.X | IsWeierstrass g p} := by
    ext ν
    constructor
    · rintro ⟨h1, h2⟩
      obtain ⟨p, rfl⟩ := CompactSurface.mem_curvePoints_iff_ord.1 h1
      exact ⟨p, (hW p).2 h2, rfl⟩
    · rintro ⟨p, hp, rfl⟩
      exact ⟨CompactSurface.ord_mem p, (hW p).1 hp⟩
  obtain ⟨hfin, h⟩ := transitive_aut (k := ℂ) (E := CompactSurface.Mero X.X) (by rw [← hG]; exact hg)
    (by rw [← hG, hset, Set.ncard_image_of_injective _ CompactSurface.ord_injective, hcard])
    (by
      rw [← hG, hset]
      rintro _ ⟨p, hp, rfl⟩ _ ⟨q, hq, rfl⟩
      obtain ⟨φ, hφ⟩ := htrans q p hq hp
      refine ⟨Φ φ, funext fun F => ?_⟩
      rw [← hφ, ← he, ← he, hΦ, e.apply_symm_apply, hord])
  refine ⟨Finite.of_equiv _ Φ.symm.toEquiv, ?_⟩
  rw [← hG] at h
  rcases h with ⟨h1, ⟨s⟩⟩ | ⟨h1, u, v, h2⟩ | ⟨h1, x, t, h2⟩
  · exact .inr (.inr ⟨h1, ⟨Φ.trans s⟩⟩)
  · exact .inr (.inl ⟨h1, CompactSurface.isCurve_klein (hG.symm.trans h1) h2⟩)
  · obtain ⟨ζ, hζ⟩ := exists_primitiveRoot (k := ℂ) (by norm_num : 5 ≠ 0)
    exact .inl ⟨h1, CompactSurface.isCurve_bring_iff.2 ⟨_, h2.isBring hζ (by norm_num) (by norm_num) (by norm_num)⟩⟩

end RiemannSurfaceField
