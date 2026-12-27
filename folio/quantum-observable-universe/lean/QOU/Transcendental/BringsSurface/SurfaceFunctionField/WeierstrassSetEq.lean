/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.MathlibExt.RiemannSurfaceField.ExistsBiholoEquiv
import QOU.Transcendental.MathlibExt.RiemannSurfaceField.FinrankPolesLEZero
import QOU.Transcendental.MathlibExt.CompactSurface.Genus
import QOU.MathlibExt.RiemannHurwitz.FiniteAutomorphisms

set_option autoImplicit false

/-!
# Weierstrass points on a compact Riemann surface: `weierstrassSet_eq`

Archimedean step: T3 `weierstrassSet_eq`
-/

open Filter Topology RiemannRoch
open QOU.BringsSurface.ReyesCaroccaWeierstrass QOU.BringsSurface.ReyesCaroccaCorrected
open scoped Manifold ContDiff

namespace RiemannSurfaceField

/-- The Weierstrass points of a compact Riemann surface are the Weierstrass points of its field of meromorphic functions. -/
theorem weierstrassSet_eq (X : CompactRiemannSurface) :
    weierstrassSet ℂ (CompactSurface.Mero X.X) (genus X) = CompactSurface.ord '' {p : X.X | IsWeierstrass (genus X) p} := by
  haveI : IsManifold 𝓘(ℂ) 1 X.X := X.manifold.of_le (by exact_mod_cast le_top)
  obtain ⟨e, -, he⟩ := exists_mero_equiv X.X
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
  ext ν
  constructor
  · rintro ⟨h1, h2⟩
    obtain ⟨p, rfl⟩ := CompactSurface.mem_curvePoints_iff_ord.1 h1
    exact ⟨p, (hW p).2 h2, rfl⟩
  · rintro ⟨p, hp, rfl⟩
    exact ⟨CompactSurface.ord_mem p, (hW p).1 hp⟩

end RiemannSurfaceField
