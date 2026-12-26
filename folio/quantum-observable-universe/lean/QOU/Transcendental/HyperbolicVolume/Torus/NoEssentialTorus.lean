import QOU.Transcendental.HyperbolicVolume.Annulus.Push
import QOU.Transcendental.HyperbolicVolume.Torus.CommonCusp
import QOU.Transcendental.HyperbolicVolume.Cusped.CuspCore
import QOU.Transcendental.HyperbolicVolume.Unknot.NotHyperbolicOfCircleProd
import QOU.Transcendental.MathlibExt.CoveringTorus
import QOU.Transcendental.MathlibExt.TorusHomotopy
import QOU.Transcendental.MathlibExt.Smearing.FiniteDisplacement

/-!
# A hyperbolic 3-manifold with cusps contains no essential torus

Let `M = Γ \ H³`, where `Γ` acts freely, with a system of cusps. Let `f : S¹ × S¹ → M` be a continuous map that is
injective on the fundamental group: no closed curve of slope `(m, n) ≠ (0, 0)` on the torus has a contractible image.
Then `f` is homotopic to a map with all values in the open cusps.

**Why.** Lift `f` to the plane. The two shifts are commuting independent elements of `Γ`, so they fix a common cusp.
Push the plane into the horoball of this cusp. The push commutes with both elements, so it is a homotopy in `M`.

Archimedean step: T3 CuspSystem.torus_homotopic
-/

set_option autoImplicit false

noncomputable section

namespace QOU.HyperbolicVolume

open Set QOU.FluidDynamics unitInterval MathlibExt.CuspChains MathlibExt.CoveringTorus

/-- **No essential torus.** A torus that is injective on the fundamental group is homotopic into the cusps. -/
theorem CuspSystem.torus_homotopic {Γ S M : Type} [Group Γ] [MulAction Γ S] [MulAction Γ H3]
    [TopologicalSpace M] {φ : Γ →* SL2} {pt : S → Option ℂ} {κ : S → ℝ} (h : CuspSystem φ pt κ)
    (hfree : ∀ (γ : Γ) (y : H3), γ • y = y → γ = 1) {p : C(H3, M)} (hc : IsCoveringMap p)
    (hs : Function.Surjective p) (hp : ∀ y y', p y = p y' ↔ ∃ γ : Γ, γ • y = y')
    (f : C(AddCircle (1 : ℝ) × AddCircle (1 : ℝ), M))
    (hf : ∀ m n : ℤ, (f.comp (slope m n)).Nullhomotopic → m = 0 ∧ n = 0) :
    ∃ g : C(AddCircle (1 : ℝ) × AddCircle (1 : ℝ), M), (∀ x, g x ∉ cuspCore p pt κ 0) ∧ f.Homotopic g := by
  haveI : IsIsometricSMul Γ H3 := ⟨fun γ => Isometry.of_dist_eq fun y y' => by
    rw [← h.act, ← h.act, dist_smulH]⟩
  obtain ⟨H, -, -⟩ := h.toHoro
  have hin : ∀ c y, horo (cuspVec pt κ c) y < 0 → p y ∉ cuspCore p pt κ 0 := by
    rintro c y hy ⟨y', hy', e⟩
    obtain ⟨γ, rfl⟩ := (hp y y').1 e.symm
    have := hy' (γ • c)
    rw [neg_zero, H.inv γ c y] at this
    exact this.not_gt hy
  have hfin := MathlibExt.Smearing.finite_dist_le (fun y => by
    obtain ⟨e, he, hpe⟩ := hc.isLocalHomeomorph y
    obtain ⟨r, hr, hb⟩ := Metric.isOpen_iff.1 e.open_source y he
    exact ⟨r, hr, hpe ▸ e.injOn.mono hb⟩) (fun γ y => ((hp y _).2 ⟨γ, rfl⟩).symm) hfree
  obtain ⟨F, α, β, hαβ, hind, hF, hA, hB⟩ := exists_lift_torus hc hs hp hfree f hf
  obtain ⟨c, hαc, hβc⟩ := h.exists_common_cusp hfree hfin hαβ hind
  obtain ⟨R, hR0, hR1, -, hRγ⟩ := h.exists_push hfree c (-1)
  let G : C(I × (ℝ × ℝ), M) := ⟨fun x => p (R (x.1, F x.2)), p.continuous.comp
    (R.continuous.comp (continuous_fst.prodMk (F.continuous.comp continuous_snd)))⟩
  obtain ⟨g, hg, hfg⟩ := exists_homotopy_torus f G.continuous
    (fun τ s t => by
      show p (R (τ, F (s + 1, t))) = p (R (τ, F (s, t)))
      rw [hA, hRγ α τ _ hαc]
      exact ((hp _ _).2 ⟨α, rfl⟩).symm)
    (fun τ s t => by
      show p (R (τ, F (s, t + 1))) = p (R (τ, F (s, t)))
      rw [hB, hRγ β τ _ hβc]
      exact ((hp _ _).2 ⟨β, rfl⟩).symm)
    (fun s t => by
      show p (R (0, F (s, t))) = _
      rw [hR0, hF])
  refine ⟨g, fun x => ?_, hfg⟩
  obtain ⟨z, w⟩ := x
  induction z using QuotientAddGroup.induction_on with
  | H s =>
    induction w using QuotientAddGroup.induction_on with
    | H t =>
      have e : g ((s : AddCircle (1 : ℝ)), (t : AddCircle (1 : ℝ))) = p (R (1, F (s, t))) := hg s t
      show g ((s : AddCircle (1 : ℝ)), (t : AddCircle (1 : ℝ))) ∉ _
      rw [e]
      exact hin c _ ((hR1 _).trans_lt (by norm_num))

end QOU.HyperbolicVolume
