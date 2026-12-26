import QOU.Transcendental.HyperbolicVolume.Annulus.Push
import QOU.Transcendental.HyperbolicVolume.Cusped.CuspCore
import QOU.Transcendental.HyperbolicVolume.Unknot.NotHyperbolicOfCircleProd
import QOU.Transcendental.MathlibExt.CoveringAnnulus
import QOU.Transcendental.MathlibExt.AnnulusHomotopy
import QOU.Transcendental.MathlibExt.CuspSmearing.CurveInCusp

/-!
# A hyperbolic 3-manifold with cusps contains no essential annulus

Let `M = Γ \ H³`, where `Γ` acts freely, with a system of cusps. Let `f : S¹ × [0, 1] → M` be a continuous map
with both boundary circles in the open cusps, such that the first boundary circle is not contractible in `M`.
Then `f` is homotopic, with the boundary fixed, to a map with all values in the open cusps.

**Why.** Lift `f` to the strip `ℝ × [0, 1]`. The shift by `1` is an element `γ ≠ 1` of `Γ`. Each boundary line of
the strip lies in one horoball, and `γ` fixes the cusp of this horoball. Only `1` fixes two cusps, so both lines lie
at the same cusp. Now push the strip into the horoball of this cusp, along the geodesics to its ideal point. This
push fixes the boundary lines and commutes with `γ`, so it is a homotopy in `M`.

Archimedean step: T3 CuspSystem.annulus_homotopicRel
-/

set_option autoImplicit false

noncomputable section

namespace QOU.HyperbolicVolume

open Set QOU.FluidDynamics unitInterval MathlibExt.CuspChains MathlibExt.CoveringAnnulus

/-- **No essential annulus.** An annulus with its boundary in the cusps, whose core is not contractible, is
homotopic into the cusps with its boundary fixed. -/
theorem CuspSystem.annulus_homotopicRel {Γ S M : Type} [Group Γ] [MulAction Γ S] [MulAction Γ H3]
    [TopologicalSpace M] {φ : Γ → SL2} {pt : S → Option ℂ} {κ : S → ℝ} (h : CuspSystem φ pt κ)
    (hfree : ∀ (γ : Γ) (y : H3), γ • y = y → γ = 1) {p : C(H3, M)} (hc : IsCoveringMap p)
    (hs : Function.Surjective p) (hp : ∀ y y', p y = p y' ↔ ∃ γ : Γ, γ • y = y')
    (f : C(AddCircle (1 : ℝ) × I, M)) (h0 : ∀ z, f (z, 0) ∉ cuspCore p pt κ 0)
    (h1 : ∀ z, f (z, 1) ∉ cuspCore p pt κ 0)
    (hf : ¬ (f.comp ((ContinuousMap.id _).prodMk (ContinuousMap.const _ 0))).Nullhomotopic) :
    ∃ g : C(AddCircle (1 : ℝ) × I, M), (∀ x, g x ∉ cuspCore p pt κ 0) ∧
      f.HomotopicRel g {x | x.2 = 0 ∨ x.2 = 1} := by
  haveI : IsIsometricSMul Γ H3 := ⟨fun γ => Isometry.of_dist_eq fun y y' => by
    rw [← h.act, ← h.act, dist_smulH]⟩
  obtain ⟨H, -, h2⟩ := h.toHoro
  -- the points of `H³` over the open cusps are the points of the open horoballs
  have hout : ∀ y, p y ∉ cuspCore p pt κ 0 → ∃ c, horo (cuspVec pt κ c) y < 0 := fun y hy => by
    by_contra hn
    exact hy ⟨y, fun c => by rw [neg_zero]; exact not_lt.1 fun hlt => hn ⟨c, hlt⟩, rfl⟩
  have hin : ∀ c y, horo (cuspVec pt κ c) y < 0 → p y ∉ cuspCore p pt κ 0 := by
    rintro c y hy ⟨y', hy', e⟩
    obtain ⟨γ, rfl⟩ := (hp y y').1 e.symm
    have := hy' (γ • c)
    rw [neg_zero, H.inv γ c y] at this
    exact this.not_gt hy
  obtain ⟨F, γ, hγ, hF, hsh⟩ := exists_lift_annulus hc hs hp f hf
  obtain ⟨c, a, ha, hγc, hca⟩ := H.exists_of_curve (γ := γ) (u := fun s => F (s, 0))
    (F.continuous.comp (continuous_id.prodMk continuous_const)) (fun s => hsh s 0)
    fun s => hout _ (by rw [hF]; exact h0 _)
  obtain ⟨c', a', ha', hγc', hca'⟩ := H.exists_of_curve (γ := γ) (u := fun s => F (s, 1))
    (F.continuous.comp (continuous_id.prodMk continuous_const)) (fun s => hsh s 1)
    fun s => hout _ (by rw [hF]; exact h1 _)
  obtain rfl : c = c' := by
    by_contra hne
    exact hγ (h2 hfree γ c c' hne hγc hγc')
  obtain ⟨R, hR0, hR1, hRfix, hRγ⟩ := h.exists_push hfree c (max a a')
  let G : C(I × (ℝ × I), M) := ⟨fun x => p (R (x.1, F x.2)), p.continuous.comp
    (R.continuous.comp (continuous_fst.prodMk (F.continuous.comp continuous_snd)))⟩
  obtain ⟨g, hg, hfg⟩ := exists_homotopyRel_annulus f G.continuous
    (fun τ s t => by
      show p (R (τ, F (s + 1, t))) = p (R (τ, F (s, t)))
      rw [hsh, hRγ γ τ _ hγc]
      exact ((hp _ _).2 ⟨γ, rfl⟩).symm)
    (fun s t => by
      show p (R (0, F (s, t))) = _
      rw [hR0, hF])
    (fun τ s t ht => by
      show p (R (τ, F (s, t))) = _
      rw [hRfix, hF]
      rcases ht with rfl | rfl
      · exact (hca s).trans (le_max_left _ _)
      · exact (hca' s).trans (le_max_right _ _))
  refine ⟨g, fun x => ?_, hfg⟩
  obtain ⟨z, t⟩ := x
  induction z using QuotientAddGroup.induction_on with
  | H s =>
    have e : g ((s : AddCircle (1 : ℝ)), t) = p (R (1, F (s, t))) := hg s t
    show g ((s : AddCircle (1 : ℝ)), t) ∉ _
    rw [e]
    exact hin c _ ((hR1 _).trans_lt (max_lt ha ha'))

end QOU.HyperbolicVolume
