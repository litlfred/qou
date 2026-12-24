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

/-- **The points of the plane sextic, the canonical class and the invariant theta characteristic on the Riemann surface of Bring's curve.**
Let `X` be a Riemann surface of Bring's curve. Its field of meromorphic functions is `ℂ(x, y)` with
`x (y⁵ + 1) + (x y)² - x⁴ y - 2 y³ = 0`, the equation of Hulek and Craig. There are four points `a`, `b`, `c`, `d` with
`div x = 3a + 2b - 4c - d` and `div y = a - b - 3c + 3d`. So `a` and `b` are the points `[0 : 0 : 1]` and `[0 : 1 : 0]` of the plane
sextic, and `c` and `d` are the two points over its singular point `[1 : 0 : 0]`. Let `v₁ = y³ - x`, `v₂ = x y² - 1`, `v₃ = y - x²`,
`v₄ = y (x² - y)`, with `v₁ v₂ + v₃ v₄ = 0`, let `L' = 2b + c` be the poles of `v₁ / v₃`, and let `L = 2d + b` be the poles of
`v₃ / v₂`, the projections to the two rulings of this quadric. Then:

* `K = a + 2b + 3c` is a canonical divisor, and it is equivalent to `L + L'`;
* `5 (L' - L)` is the divisor of a function;
* `Θ = 3a + b - c` is a theta characteristic, equivalent to `3 (L' - L) + L`, and every biholomorphic map leaves its class invariant;
* there is a biholomorphic map `σ` of order 5 such that every theta characteristic with a class that `σ` leaves invariant is equivalent
  to `Θ`. So `Θ` is the only theta characteristic with an invariant class.

Such a surface exists, by `BringSurface.exists_bring_surface`.

Cited result: s40879-023-00706-0#proposition:2.8

Cited result: s40879-023-00706-0#theorem:5.11

Cited result: s40879-023-00706-0#proposition:5.12 -/
theorem bring_theta : ∃ (σ : biholo X.X) (x y : MeroFun X.X) (a b c d : X.X) (A B C D L L' K Θ : X.X →₀ ℤ),
    IntermediateField.adjoin ℂ {x, y} = ⊤ ∧ x * (y ^ 5 + 1) + (x * y) ^ 2 - x ^ 4 * y - 2 * y ^ 3 = 0 ∧
      (a ≠ b ∧ a ≠ c ∧ b ≠ c) ∧ (a ≠ d ∧ b ≠ d ∧ c ≠ d) ∧
      (A = Finsupp.single a 1 ∧ B = Finsupp.single b 1 ∧ C = Finsupp.single c 1 ∧ D = Finsupp.single d 1) ∧
      (∀ p, MeroFun.ordAt p x = ((3 : ℤ) • A + (2 : ℤ) • B - (4 : ℤ) • C - D) p ∧
        MeroFun.ordAt p y = (A - B - (3 : ℤ) • C + (3 : ℤ) • D) p) ∧
      (L' = (2 : ℤ) • B + C ∧ L = (2 : ℤ) • D + B ∧ K = A + (2 : ℤ) • B + (3 : ℤ) • C ∧ Θ = (3 : ℤ) • A + B - C) ∧
      IsPolar ((y ^ 3 - x) / (y - x ^ 2)) L' ∧ IsPolar ((y - x ^ 2) / (x * y ^ 2 - 1)) L ∧
      IsCanonical 4 K ∧ IsPrincipal (K - (L + L')) ∧
      IsPrincipal ((5 : ℤ) • (L' - L)) ∧ IsPrincipal (Θ - ((3 : ℤ) • (L' - L) + L)) ∧
      IsPrincipal ((2 : ℤ) • Θ - K) ∧ (∀ φ : biholo X.X, IsPrincipal (Θ.mapDomain (φ • ·) - Θ)) ∧
      orderOf σ = 5 ∧ σ • a = a ∧
      ∀ D : X.X →₀ ℤ, IsPrincipal ((2 : ℤ) • D - K) → IsPrincipal (D.mapDomain (σ • ·) - D) → IsPrincipal (D - Θ) := by
  obtain ⟨F, z, pt, Ψ, -, -, hz, -, hpt, h⟩ := bring_model X hX
  obtain ⟨σ, x, y, a, b, c, d, _, _, _, _, L, L', K, Θ, h1, h2, ⟨h3, h4, h5⟩, ⟨h6, h7, h8⟩, ⟨rfl, rfl, rfl, rfl⟩, hdiv, ⟨hL', hL, hK, hΘ⟩,
    p1, p2, p3, p4, p5, p6, p7, p8, hσ, hσa, p9⟩ := hz.theta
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
  have ho : ∀ p f, MeroFun.ordAt p f = (pt p).1 f := fun p f => by rw [hpt]
  have hE' : ∀ (D : curvePoints ℂ (MeroFun X.X) →₀ ℤ) p, E.symm D p = D (pt p) := fun D p => by
    obtain ⟨D, rfl⟩ := E.surjective D
    rw [E.symm_apply_apply, hE]
    exact ((Finsupp.equivMapDomain_apply pt D (pt p)).trans (by rw [pt.symm_apply_apply])).symm
  refine ⟨Ψ.symm σ, x, y, pt.symm a, pt.symm b, pt.symm c, pt.symm d, _, _, _, _, E.symm L, E.symm L', E.symm K, E.symm Θ, h1, h2,
    ⟨ne h3, ne h4, ne h5⟩, ⟨ne h6, ne h7, ne h8⟩, ⟨rfl, rfl, rfl, rfl⟩, fun p => ?_, ⟨?_, ?_, ?_, ?_⟩, ?_, ?_, ?_, ?_, ?_, ?_, ?_,
    fun φ => ?_, ?_, ?_, fun D h6 h7 => ?_⟩
  · obtain ⟨d1, d2⟩ := hdiv (pt p)
    rw [ho, ho, d1, d2, ← hE', ← hE']
    simp only [← hs, map_sub, map_add, map_zsmul, and_self]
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
  · rw [← hσ]; exact orderOf_injective Ψ.symm.toMonoidHom Ψ.symm.injective σ
  · exact pt.injective (by rw [h, Ψ.apply_symm_apply, pt.apply_symm_apply, hσa])
  · rw [isPrincipal_iff hpt, ← hE, map_sub, map_zsmul, E.apply_symm_apply] at h6
    rw [isPrincipal_iff hpt, ← hE, map_sub, hm, Ψ.apply_symm_apply] at h7
    rw [isPrincipal_iff hpt, ← hE, map_sub, E.apply_symm_apply]
    exact p9 _ h6 h7

end RiemannSurfaceField
