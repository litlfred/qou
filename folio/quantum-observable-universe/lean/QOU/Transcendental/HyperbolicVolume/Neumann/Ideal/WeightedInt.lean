import QOU.Transcendental.HyperbolicVolume.Cusped.IdealVertices
import QOU.Transcendental.MathlibExt.StraightDegree.Cusped.WeightedCocycle
import QOU.Transcendental.MathlibExt.StraightDegree.Hyperbolic.NullPlanes
import QOU.Transcendental.HyperbolicVolume.Smearing.Action
import QOU.Transcendental.HyperbolicVolume.Moebius.SmulVMul
import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Straight.VolCoordPt

/-!
# The signed integral of a bounded density over a simplex with ideal vertices

Archimedean step: T3 wint_props
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open MeasureTheory Set
open MathlibExt.OrderedConeCocycle MathlibExt.StraightDegree
open QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.DevelopedTets
open QOU.FluidDynamics QOU.HyperbolicVolume Mat2 SLtwo

/-- The density `κ` relative to the hyperbolic volume. -/
noncomputable def relDensity (κ : (Fin 3 → ℝ) → ℂ) (y : H3) : ℂ := κ (coordPt y) * (coordPt y 2 : ℂ) ^ 3

/-- The integral of the density `κ` over the simplex with the vertices `V`, with the sign of its orientation. -/
noncomputable def wint (κ : (Fin 3 → ℝ) → ℂ) (V : Fin 4 → ℝ × ℂ × ℝ) : ℂ :=
  ∫ y, (deg Hyperbolic.volForm V (liftH y) : ℂ) * relDensity κ y ∂H3.vol

/-- **The signed integral** of a bounded density is defined for all simplices with finite or ideal vertices. It is alternating, a cocycle, and invariant
under every group that preserves the density. -/
theorem wint_props {κ : (Fin 3 → ℝ) → ℂ} (hm : AEStronglyMeasurable (relDensity κ) H3.vol) {B : ℝ} (hB : ∀ y, ‖relDensity κ y‖ ≤ B) :
    (∀ w : Fin 4 → H3 ⊕ Option ℂ, Integrable (fun y => (deg Hyperbolic.volForm (lift ∘ w) (liftH y) : ℂ) * relDensity κ y) H3.vol) ∧
      (∀ w : Fin 4 → H3 ⊕ Option ℂ, ¬ Function.Injective w → wint κ (lift ∘ w) = 0) ∧
      (∀ (w : Fin 4 → H3 ⊕ Option ℂ) (π : Equiv.Perm (Fin 4)), wint κ (lift ∘ w ∘ π) = ((Equiv.Perm.sign π : ℤ) : ℂ) * wint κ (lift ∘ w)) ∧
      (∀ u : Fin 5 → H3 ⊕ Option ℂ, ∑ j : Fin 5, (-1 : ℂ) ^ (j : ℕ) * wint κ (lift ∘ u ∘ j.succAbove) = 0) ∧
      ∀ {G : Type} [Group G] (ψ : G →* SL2), (∀ g y, relDensity κ (smulH (ψ g) y) = relDensity κ y) → ∀ g (w : Fin 4 → H3 ⊕ Option ℂ),
        wint κ (lift ∘ smulV (ψ g) ∘ w) = wint κ (lift ∘ w) := by
  -- the ideal points as ideal vertices of the geometry
  have mk : ∀ {G : Type} [Group G] (ψ : G →* SL2), ∃ (_ : MulAction G H3) (_ : MulAction G (Option ℂ)) (J : Hyperbolic.geom.Ideal H3.vol G (Option ℂ)),
      (∀ (g : G) y, g • y = smulH (ψ g) y) ∧ (∀ (g : G) (b : Option ℂ), g • b = smulB (ψ g) b) ∧ J.b = liftB := fun {G _} ψ => by
    letI a1 : MulAction G H3 := MulAction.compHom H3 ψ
    letI a2 : MulAction G (Option ℂ) :=
      { smul := fun g b => smulB (ψ g) b
        one_smul := fun b => by show smulB (ψ 1) b = b; rw [map_one, smulB_one]
        mul_smul := fun g h b => by show smulB (ψ (g * h)) b = smulB (ψ g) (smulB (ψ h) b); rw [map_mul, smulB_mul] }
    refine ⟨a1, a2, idealVertices (φ := ψ) (pt := id) (fun γ y => rfl) fun γ c => rfl, fun g y => rfl, fun g b => rfl, rfl⟩
  have hl : (lift : H3 ⊕ Option ℂ → _) = Sum.elim liftH liftB := funext fun x => by cases x <;> rfl
  have hint : ∀ w : Fin 4 → H3 ⊕ Option ℂ, Integrable (fun y => (deg Hyperbolic.volForm (lift ∘ w) (liftH y) : ℂ) * relDensity κ y) H3.vol := fun w => by
    obtain ⟨_, _, J, -, -, hJ⟩ := mk (1 : Unit →* SL2)
    have h1 := (J.vol_cocycle Hyperbolic.nullPlanes).1 w
    have h2 : Integrable (fun y => ((J.dg w y : ℝ) : ℂ) * relDensity κ y) H3.vol := (h1.ofReal.bdd_mul hm (Filter.Eventually.of_forall hB)).congr (Filter.Eventually.of_forall fun y => mul_comm _ _)
    refine h2.congr (Filter.Eventually.of_forall fun y => ?_)
    show ((J.dg w y : ℝ) : ℂ) * _ = _
    rw [hl, ← hJ, Complex.ofReal_intCast]; rfl
  have hw : ∀ {G : Type} [Group G] [MulAction G H3] [MulAction G (Option ℂ)] (J : Hyperbolic.geom.Ideal H3.vol G (Option ℂ)), J.b = liftB →
      ∀ w, J.wvol (relDensity κ) w = wint κ (lift ∘ w) := fun {G _ _ _} J hJ w => by
    rw [hl, ← hJ]; rfl
  refine ⟨hint, ?_⟩
  have key : ∀ {G : Type} [Group G] [MulAction G H3] [MulAction G (Option ℂ)] (J : Hyperbolic.geom.Ideal H3.vol G (Option ℂ)), J.b = liftB →
      ∀ w, Integrable (fun y => (J.dg w y : ℂ) * relDensity κ y) H3.vol := fun {G _ _ _} J hJ w => by
    have := hint w
    rw [hl, ← hJ] at this; exact this
  obtain ⟨_, _, J, -, -, hJ⟩ := mk (1 : Unit →* SL2)
  obtain ⟨k1, -, k3, k4⟩ := J.weighted_cocycle Hyperbolic.nullPlanes (key J hJ)
  refine ⟨fun w h => by rw [← hw J hJ]; exact k1 w h, fun w π => ?_, fun u => ?_, fun {G _} ψ hψ g w => ?_⟩
  · rw [← hw J hJ, ← hw J hJ]; exact k3 w π
  · refine Eq.trans (Finset.sum_congr rfl fun j _ => ?_) (k4 u)
    rw [← hw J hJ]
  · obtain ⟨_, _, J', h1, h2, hJ'⟩ := mk ψ
    obtain ⟨-, k2, -⟩ := J'.weighted_cocycle Hyperbolic.nullPlanes (key J' hJ')
    rw [← hw J' hJ', ← hw J' hJ', ← k2 g (fun y => by rw [h1]; exact hψ g y) w]
    congr 1
    funext i
    show smulV (ψ g) (w i) = g • w i
    cases w i with
    | inl y => exact congrArg Sum.inl (h1 g y).symm
    | inr b => exact congrArg Sum.inr (h2 g b).symm

end QOU.HyperbolicVolume.Neumann
