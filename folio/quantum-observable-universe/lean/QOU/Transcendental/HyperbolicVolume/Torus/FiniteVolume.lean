import QOU.Transcendental.HyperbolicVolume.Annulus.NoEssentialAnnulus
import QOU.Transcendental.HyperbolicVolume.Torus.NoEssentialTorus
import QOU.Transcendental.HyperbolicVolume.ThickThin.ExistsCuspSystem

/-!
# Hyperbolic 3-manifolds of finite volume contain no essential annulus and no essential torus

Let `M = Γ \ H³` be a hyperbolic 3-manifold of finite volume. Then `M` has a system of cusps with a compact core `K`,
such that each annulus and each torus that is not degenerate moves into the complement of `K`:

* an annulus with both boundary circles outside `K`, whose core is not contractible in `M`, is homotopic into the
  complement of `K`, with its boundary fixed;
* a torus that is injective on the fundamental group is homotopic into the complement of `K`.

If `M` is compact and there are no cusps, then `K = M`, so there is no such torus.

Archimedean step: T3 exists_core_annulus_torus
-/

set_option autoImplicit false

noncomputable section

namespace QOU.HyperbolicVolume

open Set QOU.FluidDynamics unitInterval MathlibExt.CoveringTorus

/-- **No essential annulus and no essential torus, for finite volume.** -/
theorem exists_core_annulus_torus {Γ M : Type} [Group Γ] [MulAction Γ H3] [TopologicalSpace M] {φ : Γ →* SL2}
    (act : ∀ γ y, smulH (φ γ) y = γ • y) (hfree : ∀ (γ : Γ) (y : H3), γ • y = y → γ = 1) {p : C(H3, M)}
    (hc : IsCoveringMap p) (hs : Function.Surjective p) (hp : ∀ y y', p y = p y' ↔ ∃ γ : Γ, γ • y = y')
    {F : Set H3} (hF : MeasurableSet F) (hFt : H3.vol F ≠ ⊤) (hcov : ∀ y, ∃ γ : Γ, γ • y ∈ F) :
    ∃ (S : Type) (_ : MulAction Γ S) (pt : S → Option ℂ) (κ : S → ℝ),
      CuspSystem φ pt κ ∧ IsCompact (cuspCore p pt κ 0) ∧ (IsEmpty S → cuspCore p pt κ 0 = univ) ∧
      (∀ f : C(AddCircle (1 : ℝ) × I, M), (∀ z, f (z, 0) ∉ cuspCore p pt κ 0) →
        (∀ z, f (z, 1) ∉ cuspCore p pt κ 0) →
        ¬ (f.comp ((ContinuousMap.id _).prodMk (ContinuousMap.const _ 0))).Nullhomotopic →
        ∃ g : C(AddCircle (1 : ℝ) × I, M), (∀ x, g x ∉ cuspCore p pt κ 0) ∧
          f.HomotopicRel g {x | x.2 = 0 ∨ x.2 = 1}) ∧
      ∀ f : C(AddCircle (1 : ℝ) × AddCircle (1 : ℝ), M),
        (∀ m n : ℤ, (f.comp (slope m n)).Nullhomotopic → m = 0 ∧ n = 0) →
        ∃ g : C(AddCircle (1 : ℝ) × AddCircle (1 : ℝ), M), (∀ x, g x ∉ cuspCore p pt κ 0) ∧ f.Homotopic g := by
  have hK : Kleinian φ :=
    { free := fun γ y e => hfree γ y ((act γ y).symm.trans e)
      fin := fun r => by
        haveI : IsIsometricSMul Γ H3 := ⟨fun γ => Isometry.of_dist_eq fun y y' => by
          rw [← act, ← act, dist_smulH]⟩
        have := MathlibExt.Smearing.finite_dist_le (fun y => by
          obtain ⟨e, he, hpe⟩ := hc.isLocalHomeomorph y
          obtain ⟨r, hr, hb⟩ := Metric.isOpen_iff.1 e.open_source y he
          exact ⟨r, hr, hpe ▸ e.injOn.mono hb⟩) (fun γ y => ((hp y _).2 ⟨γ, rfl⟩).symm) hfree basePt r
        simpa only [act] using this }
  obtain ⟨S, i, pt, κ, h⟩ := hK.exists_cuspSystem act hF hFt hcov
  refine ⟨S, i, pt, κ, h, (h.cuspCore_props hc hs hp).1 0, fun hS => ?_, fun f h0 h1 hf =>
    h.annulus_homotopicRel hfree hc hs hp f h0 h1 hf, fun f hf => h.torus_homotopic hfree hc hs hp f hf⟩
  refine eq_univ_of_forall fun x => ?_
  obtain ⟨y, rfl⟩ := hs x
  exact ⟨y, fun c => hS.elim c, rfl⟩

end QOU.HyperbolicVolume
