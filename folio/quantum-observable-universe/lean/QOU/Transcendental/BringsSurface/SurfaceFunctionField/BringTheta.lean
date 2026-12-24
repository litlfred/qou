/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.BringsSurface.SurfaceFunctionField.BringWeierstrass

set_option autoImplicit false

/-!
# Bring's curve as a Riemann surface: `bring_theta`

-- Ref: [braden-disney-hogg-2022] Braden, Disney-Hogg, Bring's curve: old and new, §§2–5.

Archimedean step: T3 `bring_theta`
-/

open Filter Topology RiemannRoch MvPolynomial MulAction BringWeierstrassPoints Equiv EquivariantBijection

open scoped Manifold ContDiff

namespace RiemannSurfaceField

open QOU.BringsSurface.ReyesCaroccaWeierstrass QOU.BringsSurface.ReyesCaroccaCorrected

variable (X : CompactRiemannSurface) (hX : IsCurve X bringEqs)

include hX

/-- **The canonical class and the invariant theta characteristic on the Riemann surface of Bring's curve.** Let `X` be a given Riemann surface of Bring's curve.
There are three points `a`, `b`, `c`, the poles of two meromorphic functions `t` and `w` of degree 3, and a biholomorphic map `σ` of order 5, such that:

* `a + 2b + 3c` is a canonical divisor, and it is equivalent to `L + L'`, with `L' = 2b + c` the poles of `t` and `L = a + 2c` the
  poles of `w`;
* `5 (L' - L)` is the divisor of a function;
* `Θ = 3a + b - c` is a theta characteristic, equivalent to `3 (L' - L) + L`, and every biholomorphic map leaves its class invariant;
* a theta characteristic with a class that `σ` leaves invariant is equivalent to `Θ`.

Cited result: s40879-023-00706-0#proposition:2.8 (part; missing: that `a`, `b`, `c` are the points with these names in the source)

Cited result: s40879-023-00706-0#theorem:5.11 (part; missing: the same statement)

Cited result: s40879-023-00706-0#proposition:5.12 (part; missing: the same statement, that `2d + b`, which is `L` in the source, is
equivalent to `a + 2c`, and that `t` and `w` are the two projections of the quadric that contains the canonical curve) -/
theorem bring_theta : ∃ (σ : biholo X.X) (t w : MeroFun X.X) (a b c : X.X) (A B C L L' K Θ : X.X →₀ ℤ),
    orderOf σ = 5 ∧ σ • a = a ∧ a ≠ b ∧ a ≠ c ∧ b ≠ c ∧
      A = Finsupp.single a 1 ∧ B = Finsupp.single b 1 ∧ C = Finsupp.single c 1 ∧
      L' = (2 : ℤ) • B + C ∧ L = A + (2 : ℤ) • C ∧
      K = A + (2 : ℤ) • B + (3 : ℤ) • C ∧ Θ = (3 : ℤ) • A + B - C ∧
      IsPolar t L' ∧ IsPolar w L ∧ IsCanonical 4 K ∧ IsPrincipal (K - (L + L')) ∧
      IsPrincipal ((5 : ℤ) • (L' - L)) ∧ IsPrincipal (Θ - ((3 : ℤ) • (L' - L) + L)) ∧
      IsPrincipal ((2 : ℤ) • Θ - K) ∧ (∀ φ : biholo X.X, IsPrincipal (Θ.mapDomain (φ • ·) - Θ)) ∧
      ∀ D : X.X →₀ ℤ, IsPrincipal ((2 : ℤ) • D - K) → IsPrincipal (D.mapDomain (σ • ·) - D) → IsPrincipal (D - Θ) := by
  obtain ⟨F, z, pt, Ψ, -, -, hz, -, hpt, h⟩ := bring_model X hX
  obtain ⟨σ, t, w, a, b, c, A, B, C, L, L', K, Θ, h1, h2, h3, h4, h5, rfl, rfl, rfl, hL', hL, hK, hΘ, p1, p2, p3, p4, p5, p6, p7,
    p8, p9⟩ := hz.theta
  obtain ⟨E, hE⟩ : ∃ E, E = Finsupp.domCongr (M := ℤ) pt := ⟨_, rfl⟩
  have hs : ∀ ν : curvePoints ℂ (MeroFun X.X), E.symm (Finsupp.single ν 1) = Finsupp.single (pt.symm ν) 1 := fun ν =>
    E.symm_apply_eq.2 (by
      rw [hE]
      exact ((Finsupp.equivMapDomain_single pt _ _).trans (by rw [pt.apply_symm_apply])).symm)
  have hm : ∀ (φ : biholo X.X) (D : X.X →₀ ℤ), E (D.mapDomain (φ • ·)) = move (Ψ φ) (E D) := fun φ D => by
    rw [hE]
    change Finsupp.equivMapDomain pt _ = Finsupp.mapDomain _ (Finsupp.equivMapDomain pt D)
    rw [Finsupp.equivMapDomain_eq_mapDomain, Finsupp.equivMapDomain_eq_mapDomain, ← Finsupp.mapDomain_comp, ← Finsupp.mapDomain_comp]
    exact congrArg (Finsupp.mapDomain · D) (funext fun p => h φ p)
  have ne : ∀ {x y : curvePoints ℂ (MeroFun X.X)}, x ≠ y → pt.symm x ≠ pt.symm y := fun hxy e => hxy (pt.symm.injective e)
  refine ⟨Ψ.symm σ, t, w, pt.symm a, pt.symm b, pt.symm c, _, _, _, E.symm L, E.symm L', E.symm K, E.symm Θ, ?_, ?_, ne h3, ne h4,
    ne h5, rfl, rfl, rfl, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, fun φ => ?_, fun D h6 h7 => ?_⟩
  · rw [← h1]; exact orderOf_injective Ψ.symm.toMonoidHom Ψ.symm.injective σ
  · exact pt.injective (by rw [h, Ψ.apply_symm_apply, pt.apply_symm_apply, h2])
  · rw [hL', ← hs, ← hs, map_add, map_zsmul]
  · rw [hL, ← hs, ← hs, map_add, map_zsmul]
  · rw [hK, ← hs, ← hs, ← hs, map_add, map_add, map_zsmul, map_zsmul]
  · rw [hΘ, ← hs, ← hs, ← hs, map_sub, map_add, map_zsmul]
  · rwa [isPolar_iff hpt, ← hE, E.apply_symm_apply]
  · rwa [isPolar_iff hpt, ← hE, E.apply_symm_apply]
  · rwa [isCanonical_iff hpt, ← hE, E.apply_symm_apply]
  · rwa [isPrincipal_iff hpt, ← hE, ← map_add, ← map_sub, E.apply_symm_apply]
  · rwa [isPrincipal_iff hpt, ← hE, ← map_sub, ← map_zsmul, E.apply_symm_apply]
  · rwa [isPrincipal_iff hpt, ← hE, ← map_sub, ← map_zsmul, ← map_add, ← map_sub, E.apply_symm_apply]
  · rwa [isPrincipal_iff hpt, ← hE, ← map_zsmul, ← map_sub, E.apply_symm_apply]
  · rw [isPrincipal_iff hpt, ← hE, map_sub, hm, E.apply_symm_apply]
    exact p8 _
  · rw [isPrincipal_iff hpt, ← hE, map_sub, map_zsmul, E.apply_symm_apply] at h6
    rw [isPrincipal_iff hpt, ← hE, map_sub, hm, Ψ.apply_symm_apply] at h7
    rw [isPrincipal_iff hpt, ← hE, map_sub, E.apply_symm_apply]
    exact p9 _ h6 h7

end RiemannSurfaceField
