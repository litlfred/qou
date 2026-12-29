import QOU.Transcendental.HyperbolicVolume.Neumann.Tube.TubePole
import QOU.Transcendental.HyperbolicVolume.Neumann.Tube.TubeForm
import QOU.Transcendental.HyperbolicVolume.Neumann.Tube.InvTurn
import QOU.Transcendental.HyperbolicVolume.Neumann.Tube.DivInvariant
import QOU.Transcendental.HyperbolicVolume.Neumann.Tube.SheetOfLift
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.PoleStokes
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.CurveResidue

/-!
# The singular curves contribute their torsion

Archimedean step: T3 TurnSection.TubeFrame.Form.integral_div
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology Set MeasureTheory Function
open QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

attribute [local instance] mobiusAction

/-- **The integral of the correction is the torsion of the singular curves.** -/
theorem TurnSection.TubeFrame.Form.integral_div {Γ : Subgroup SL2C} [Countable Γ] {D : Set (Fin 3 → ℝ)} (hD : D ⊆ upperHalfSpace)
    (h : IsFundamentalDomain Γ D hypVolume) (hfree : ∀ γ : Γ, ∀ p ∈ upperHalfSpace, γ • p = p → γ = 1) {S : TurnSection Γ} {F : S.TubeFrame}
    (E : F.Form) : IntegrableOn (div E.W) D ∧ ∫ p in D, div E.W p = -(Real.pi * Complex.I / 2 * S.torsion) := by
  have hlo := S.isOpen_compl_link h
  have hlm : ∀ j x, S.E j x • origin ∈ S.link := fun j x => S.curve_mem_link j x
  have hself : ∀ {β : (Fin 3 → ℝ) → SL2C} {U : Set (Fin 3 → ℝ)}, (∀ i j, ContDiffOn ℝ 2 (fun q => β q i j) U) → IsOpen U → ∀ y ∈ U,
      ∀ i j, ContDiffAt ℝ 2 (fun q => β q i j) y := fun h1 h2 y hy i j => (h1 i j).contDiffAt (h2.mem_nhds hy)
  have hP : ∀ j x, Nonempty (PoleChart E.W S.link (fun x => S.E j x • origin)
      (fun x => Real.pi * Complex.I * formH (S.E j x) (pathDeriv (S.E j) x)) x) := fun j x => by
    obtain ⟨C⟩ := S.chart j x
    have hC : C.Ψ ![x, 0, 0] = S.E j x • origin := by
      rw [← C.base _ C.mem]
      rcases C.curve x C.mem with e | e
      · rw [e]
      · rw [e, neg_smul_origin]
    obtain ⟨U, σ, hU, hUT, hσ⟩ := exists_sheet_of_lift F.isOpen F.lift _ (F.link_subset (hlm j x))
    obtain ⟨O, hO1, hO, hO2⟩ := mem_nhds_iff.1 ((E.W_near _ (hlm j x)).and (hσ.isOpen.mem_nhds hU))
    have hOU : O ⊆ U := fun q hq => (hO1 hq).2
    refine exists_tubePole C S.lift hO (by rw [hC]; exact hO2) (fun a b => (hσ.smooth a b).mono hOU) (fun p hp hl => ?_) (fun p hp hp' β hβ => ?_)
      (fun a b => (S.smooth j a b).continuous) fun y hy => ?_
    · obtain ⟨ζ, hζ⟩ := F.turn p (hUT (hOU hp)) hl
      obtain ⟨v, hv⟩ := exists_inv_turn hζ
      exact ⟨v, SameFrame.trans (Or.inl hv) ((hσ.same p (hOU hp)).mul_right _)⟩
    · filter_upwards [hO.mem_nhds hp, hlo.mem_nhds hp', hβ.eventually] with q a b c
      exact (hO1 a).1 b.2 σ β (hσ.isLift (hOU a)) c
    · have h1 : S.IsCurveFrame (S.E j y • origin) (S.E j y) := ⟨j, y, 1, one_mem _, (one_smul _ _).symm, Or.inl (one_mul _).symm⟩
      exact (h1.sameFrame hfree (F.curve _ (hlm j y))).trans (hσ.same _ (hOU hy))
  have hper : ∀ j, Periodic (fun x => Real.pi * Complex.I * formH (S.E j x) (pathDeriv (S.E j) x)) 1 := fun j x => by
    have h1 : pathDeriv (S.E j) (x + 1) = pathDeriv (fun x => S.E j (x + 1)) x := funext fun a => funext fun b =>
      (deriv_comp_add_const (fun x => S.E j x a b) 1 x).symm
    have h2 : ∀ a b, ContDiff ℝ 2 fun x => (S.deck j * S.E j x) a b := fun a b => contDiff_mul_left (S.deck j) (S.smooth j) a b
    have h3 := eventually_eq_or_neg (u := fun x => S.E j (x + 1)) (v := fun x => S.deck j * S.E j x) (p := x)
      (fun a b => ((S.smooth j a b).continuous.comp (continuous_add_const 1)).continuousAt) (fun a b => (h2 a b).continuous.continuousAt)
      (Eventually.of_forall (S.closed j))
    have h4 : formH (S.E j (x + 1)) (pathDeriv (S.E j) (x + 1)) = formH (S.deck j * S.E j x) (pathDeriv (fun x => S.deck j * S.E j x) x) := by
      rw [h1]
      rcases h3 with e | e
      · have e1 : pathDeriv (fun x => S.E j (x + 1)) x = pathDeriv (fun x => S.deck j * S.E j x) x := funext fun a => funext fun b =>
          Filter.EventuallyEq.deriv_eq (e.mono fun z hz => by simp only [hz])
        rw [e1, show S.E j (x + 1) = _ from e.self_of_nhds]
      · have e1 : pathDeriv (fun x => S.E j (x + 1)) x = pathDeriv (fun x => -(S.deck j * S.E j x)) x := funext fun a => funext fun b =>
          Filter.EventuallyEq.deriv_eq (e.mono fun z hz => by simp only [hz])
        rw [e1, show S.E j (x + 1) = _ from e.self_of_nhds, pathDeriv_neg, formH_neg]
    show _ * formH (S.E j (x + 1)) _ = _
    rw [h4, formH_mul_left (S.deck j) (S.smooth j) x]
  obtain ⟨h1, h2⟩ := setIntegral_div_of_poles hD h hfree (c := fun j x => S.E j x • origin) (fun j => S.continuous_point j) (fun j x => TurnSection.point_mem _)
    (fun j => ⟨⟨S.deck j, S.deck_mem j⟩, fun x => S.point_add_one j x⟩) (fun j k x y γ e => S.embedded j k x y γ γ.2 e)
    (Λ := S.link) (fun p => by
      rw [S.mem_link]
      exact ⟨fun ⟨j, x, γ, hγ, e⟩ => ⟨j, x, ⟨γ, hγ⟩, e⟩, fun ⟨j, x, γ, e⟩ => ⟨j, x, γ, γ.2, e⟩⟩)
    hlo S.volume_link (W := E.W) (fun i p hp => (E.W_smooth p hp i).contDiffWithinAt) E.W_inv
    (fun γ p hp => by
      have hp' : γ • p ∈ upperHalfSpace \ S.link := ⟨(mobiusSMul_mem_iff (γ : SL2C) p).2 hp.1, fun hl => hp.2 ((S.smul_mem_link γ p).1 hl)⟩
      exact (div_of_invariant (γ : SL2C) hp.1 (E.W_smooth _ hp') (by filter_upwards [hlo.mem_nhds hp] with q hq using E.W_inv γ q hq)).2)
    E.K_compact E.K_subset E.W_supp (fun j x => by
      obtain ⟨γ, hγ⟩ := (S.mem_link_iff _).1 (hlm j x)
      exact ⟨γ, E.arcs_subset hγ⟩)
    (fun j => continuous_const.mul (continuous_formH_path (S.smooth j))) hper hP
  refine ⟨h1, h2.trans ?_⟩
  simp only [intervalIntegral.integral_const_mul, TurnSection.torsion, Finset.mul_sum]
  exact congrArg Neg.neg (Finset.sum_congr rfl fun j _ => (intervalIntegral.integral_const_mul _ _).trans (by ring))

end QOU.HyperbolicVolume.Neumann
