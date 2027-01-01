import QOU.Transcendental.HyperbolicVolume.Neumann.Existence.ExistsKleinian
import QOU.Transcendental.HyperbolicVolume.Neumann.Cycle.DomainOfCoord
import QOU.Transcendental.VolumeConjecture.HyperbolicVolume

/-!
# A quotient of `ℍ³` by a group with a fundamental domain has a hyperbolic volume

The tilings of `ℍ³` by ideal tetrahedra are written in real coordinates, with `poincareExt` as the action of `SL(2, ℂ)`. This file carries such a
quotient to `HasHyperbolicVolume`.

Archimedean step: T3 `hasHyperbolicVolume_of_isFundamentalDomain`
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume

open Set MeasureTheory Topology QOU.FluidDynamics QOU.Core.DevelopedTets QOU.HyperbolicVolume.Neumann
open QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.QuaternionPoincare QOU.Core.MobiusDivisionRing

attribute [local instance] mobiusAction

/-- **The quotient of `ℍ³` by a group that acts freely and has a fundamental domain** has the hyperbolic volume of that domain. -/
theorem hasHyperbolicVolume_of_isFundamentalDomain {X : Type} [TopologicalSpace X] {G : Subgroup SL2C} [Countable G]
    {D : Set (Fin 3 → ℝ)} (hDU : D ⊆ upperHalfSpace) (hD : IsFundamentalDomain G D hypVolume)
    (hfree : ∀ γ : G, ∀ p ∈ upperHalfSpace, γ • p = p → γ = 1)
    {q : ↥(upperHalf : Set (Fin 3 → ℝ)) → X} (hq : IsQuotientMap q)
    (orb : ∀ x y, q x = q y ↔ ∃ γ ∈ G, poincareExt (γ : SL2C) x.1 = y.1) {v : ℝ} (v0 : 0 ≤ v)
    (hv : quotientVolume G = ENNReal.ofReal v) : HasHyperbolicVolume X v := by
  obtain ⟨φ, hφ, hK, hact, hactG⟩ := exists_kleinian hD hfree
  letI : MulAction G H3 := 
    { smul := fun γ y => smulH (φ γ) y
      one_smul := fun y => (congrArg (smulH · y) (map_one φ)).trans (smulH_one y)
      mul_smul := fun γ δ y => (congrArg (smulH · y) (map_mul φ γ δ)).trans (smulH_mul _ _ y) }
  have act : ∀ (γ : G) y, smulH (φ γ) y = γ • y := fun _ _ => rfl
  haveI : IsIsometricSMul G H3 := ⟨fun γ => Isometry.of_dist_eq fun y y' => by rw [← act, ← act, dist_smulH]⟩
  have free : ∀ (γ : G) (y : H3), γ • y = y → γ = 1 := hK.free
  -- the quotient by the orbits is a covering, and it is `X`
  obtain ⟨-, hcov⟩ := MathlibExt.CuspChains.isCoveringMap_of_finite_dist_le free (y₀ := basePt) fun r => hK.fin r
  let p : H3 → X := q ∘ vecHomeo
  have hp : IsQuotientMap p := hq.comp vecHomeo.isQuotientMap
  have porb : ∀ y y', p y = p y' ↔ ∃ γ : G, γ • y = y' := fun y y' => by
    have e : ∀ (γ : G) (y : H3), poincareExt ((γ : SL2C) : _) (vecHomeo y).1 = (vecHomeo (γ • y)).1 := fun γ y =>
      (mobiusSMul_of_mem (coordPt_mem y)).symm.trans (hactG γ y)
    refine (orb _ _).trans ⟨fun ⟨γ, hγ, h⟩ => ⟨⟨γ, hγ⟩, vecHomeo.injective (Subtype.ext ((e ⟨γ, hγ⟩ y).symm.trans h))⟩, ?_⟩
    rintro ⟨γ, rfl⟩
    exact ⟨γ, γ.2, e γ y⟩
  let M := Quotient (MulAction.orbitRel G H3)
  let e : M ≃ₜ X :=
    { toFun := Quotient.lift p fun y y' (h : (MulAction.orbitRel G H3).r y y') => ((porb y' y).2 h).symm
      invFun := fun x => Quotient.mk _ (Function.surjInv hp.surjective x)
      left_inv := fun x => by
        induction x using Quotient.inductionOn with
        | h y => exact Quotient.sound ((porb _ _).1 (Function.surjInv_eq hp.surjective (p y)).symm)
      right_inv := fun x => Function.surjInv_eq hp.surjective x
      continuous_toFun := hp.continuous.quotient_lift _
      continuous_invFun := hp.continuous_iff.2 (continuous_quotient_mk'.congr fun y =>
        Quotient.sound ((porb _ _).1 (Function.surjInv_eq hp.surjective (p y)))) }
  have pcov : IsCoveringMap p := e.comp_isCoveringMap hcov
  -- a set that meets every orbit once
  obtain ⟨T, hT, hi, hu⟩ := (quot_of_act (p := ⟨p, hp.continuous⟩) act pcov hp.surjective porb).exists_section
  have hTu : ∀ y, ∃! γ : G, γ • y ∈ T := fun y => by
    obtain ⟨t, ht, hty⟩ : p y ∈ p '' T := hu ▸ mem_univ _
    obtain ⟨γ, rfl⟩ := (porb y t).1 hty.symm
    refine ⟨γ, ht, fun δ hδ => ?_⟩
    have h1 : δ • y = γ • y := hi hδ ht (((porb y _).2 ⟨δ, rfl⟩).symm.trans ((porb y _).2 ⟨γ, rfl⟩))
    have h2 := free (γ⁻¹ * δ) y (by rw [mul_smul, h1, inv_smul_smul])
    exact (inv_mul_eq_one.1 h2).symm
  have inj : Function.Injective φ := fun γ δ h => Subtype.ext (by rw [← hφ, ← hφ, h])
  refine ⟨φ.range, ⟨p, hp.continuous⟩, ?_, pcov, hp.surjective, fun y y' => (porb y y').trans ?_, T, hT, fun y => ?_, ?_, v0⟩
  · rintro _ ⟨γ, rfl⟩ y hy
    rw [free γ y hy, map_one]
  · exact ⟨fun ⟨γ, h⟩ => ⟨φ γ, ⟨γ, rfl⟩, h⟩, fun ⟨_, ⟨γ, rfl⟩, h⟩ => ⟨γ, h⟩⟩
  · obtain ⟨γ, h1, h2⟩ := hTu y
    exact ⟨⟨φ γ, γ, rfl⟩, h1, fun ⟨_, δ, rfl⟩ h => Subtype.ext (congrArg φ (h2 δ h))⟩
  · obtain ⟨h1, h2⟩ := isFundamentalDomain_coordPt hDU hD fun γ y => hactG γ y
    letI : MeasurableSpace G := ⊤
    haveI : MeasurableSMul G H3 :=
      { measurable_const_smul := fun γ => (isometry_smul H3 γ).continuous.measurable
        measurable_smul_const := fun _ => measurable_from_top }
    haveI : SMulInvariantMeasure G H3 H3.vol := ⟨fun γ A hA =>
      (MathlibExt.StraightDegree.Hyperbolic.sym (φ γ)).1.measure_preimage hA.nullMeasurableSet⟩
    rw [(IsFundamentalDomain.mk' hT.nullMeasurableSet hTu).measure_eq h1, h2, ← hv, quotientVolume]
    exact (hD.covolume_eq_volume).symm

end QOU.HyperbolicVolume
