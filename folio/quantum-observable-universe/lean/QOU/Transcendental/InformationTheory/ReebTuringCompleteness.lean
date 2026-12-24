import QOU.Transcendental.InformationTheory.ReebTuringUndecidable
import QOU.Transcendental.MathlibExt.ReebFlow.Beltrami.ExistsBeltramiOfContact

/-!
# Reeb flows are Turing complete

`reeb_turing_completeness`: the four items of `prop:reeb-turing-completeness-classical` in one statement.

1. A rotational Beltrami field `X` on a 3-manifold gives a contact form, with Reeb field `X / g(X, X)`.
2. Every smooth contact form on a σ-compact Hausdorff 3-manifold arises in this way, with curl factor `1`.
3. Every finite Turing machine is simulated by the Reeb flow of a smooth contact form on the 3-sphere.
4. For one such Reeb flow and one open set, reachability is not computable.

Archimedean step: T3 reeb_turing_completeness
-/

set_option autoImplicit false

open Set Turing Bundle ContDiff
open scoped Manifold

noncomputable section

namespace QOU.InformationTheory

open Nat.Partrec (Code)
open MathlibExt.ReebSphere MathlibExt.SliceFlow MathlibExt.LipschitzFlow MathlibExt.ReversibleTape
  MathlibExt.TapeBlocks
open ManifoldForms ManifoldForms.ManifoldForm

universe u v

/-- **Reeb flows are Turing complete.** The manifold in the first two items is any smooth 3-manifold without
boundary; σ-compact and Hausdorff are needed for the second item only. The contact forms of the last two are
on the unit sphere of `ℂ²`. In both, every point has exactly one orbit, defined for all times, and orbits that
start on the sphere stay on it. -/
theorem reeb_turing_completeness {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V]
    [FiniteDimensional ℝ V] {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ V H}
    [I.Boundaryless] {M : Type*} [TopologicalSpace M] [ChartedSpace H M] [IsManifold I ∞ M]
    (hV : Module.finrank ℝ V = 3) :
    (∀ (g : ∀ x : M, TangentSpace I x →L[ℝ] TangentSpace I x →L[ℝ] ℝ) (μ : ManifoldForm I M ℝ 3)
      (X : ∀ x : M, TangentSpace I x) (f : M → ℝ) (α : ManifoldForm I M ℝ 1),
      (∀ x v, v ≠ 0 → 0 < g x v v) → IsRotationalBeltrami g μ X f α →
        ∃ hα : α.IsContactForm, ∀ x, hα.reeb hV x = (g x (X x) (X x))⁻¹ • X x) ∧
    (SigmaCompactSpace M → T2Space M → ∀ (α : ManifoldForm I M ℝ 1) (hα : α.IsContactForm),
      α.IsSmoothForm ∞ → ∃ g : ContMDiffRiemannianMetric I ∞ V (TangentSpace I : M → Type _),
        IsRotationalBeltrami (fun x => g.inner x) (ManifoldForm.wedge α α.extDeriv) (hα.reeb hV)
          (fun _ => 1) α) ∧
    (∀ (Γ : Type u) (Λ : Type v) [Inhabited Γ] [Inhabited Λ] [Finite Γ] [Finite Λ] (T : TM0.Machine Γ Λ),
      ∃ (α : E → E →L[ℝ] ℝ) (R : E → E) (U : Set E) (place : Conf Γ Λ → E),
        ContDiff ℝ ∞ α ∧ IsContact α ∧ ContDiff ℝ ∞ R ∧ IsReeb α R ∧ IsOpen U ∧
        Function.Injective place ∧ (∀ x, place x ∈ disc) ∧
        (∀ p, ∃! φ : ℝ → E, φ 0 = p ∧ ∀ t, HasDerivAt φ (R (φ t)) t) ∧
        (∀ φ : ℝ → E, φ 0 ∈ sphere → (∀ t, HasDerivAt φ (R (φ t)) t) → ∀ t, φ t ∈ sphere) ∧
        (∀ (x : Conf Γ Λ) (φ : ℝ → E), φ 0 = place x → (∀ t, HasDerivAt φ (R (φ t)) t) →
          ∀ x', step T x = some x' → ∃ s, 0 < s ∧ φ s = place x' ∧ ∀ t ∈ Ioo 0 s, φ t ∉ disc) ∧
        ∀ (l : List Γ) (φ : ℝ → E), φ 0 = place (start l) → (∀ t, HasDerivAt φ (R (φ t)) t) →
          ((∃ t, 0 ≤ t ∧ φ t ∈ U) ↔ (TM0.eval T l).Dom)) ∧
    ∃ (α : E → E →L[ℝ] ℝ) (R : E → E) (U : Set E) (a b : ℕ → ℕ) (c : ℚ),
      ContDiff ℝ ∞ α ∧ IsContact α ∧ ContDiff ℝ ∞ R ∧ IsReeb α R ∧ IsOpen U ∧
      Computable a ∧ Computable b ∧ (∀ n, 0 < b n) ∧ (∀ n, over (a n / b n) c ∈ disc) ∧
      (∀ p, ∃! φ : ℝ → E, φ 0 = p ∧ ∀ t, HasDerivAt φ (R (φ t)) t) ∧
      (∀ φ : ℝ → E, φ 0 ∈ sphere → (∀ t, HasDerivAt φ (R (φ t)) t) → ∀ t, φ t ∈ sphere) ∧
      (∀ (n : ℕ) (φ : ℝ → E), φ 0 = over (a n / b n) c → (∀ t, HasDerivAt φ (R (φ t)) t) →
        ((∃ t, 0 ≤ t ∧ φ t ∈ U) ↔ (Code.eval (Denumerable.ofNat Code n) 0).Dom)) ∧
      ¬ ComputablePred fun n : ℕ => ∃ φ : ℝ → E, φ 0 = over (a n / b n) c ∧
        (∀ t, HasDerivAt φ (R (φ t)) t) ∧ ∃ t, 0 ≤ t ∧ φ t ∈ U := by
  refine ⟨fun g μ X f α hg h => ⟨h.isContactForm hV hg, h.reeb_eq hV hg⟩,
    fun _ _ α hα hs => exists_beltrami_of_contact hV hs hα, fun Γ Λ _ _ _ _ T => ?_,
    exists_reeb_reachability_not_computable⟩
  obtain ⟨α, R, U, place, hα, hc, hR, hRs, hRt, hreeb, hU, hinj, hdisc, hret, H, -⟩ :=
    exists_reeb_simulation T
  obtain ⟨C, hC⟩ := exists_lipschitz hR hRs
  refine ⟨α, R, U, place, hα, hc, hR, hreeb, hU, hinj, hdisc, fun p => ?_,
    fun φ h0 hφ => mem_sphere_of_tangent hRt hφ h0, fun x φ h0 hφ => (hret x φ h0 hφ).1, H⟩
  obtain ⟨φ, h0, hφ⟩ := exists_integralCurve hR hRs p
  exact ⟨φ, ⟨h0, hφ⟩, fun ψ hψ => integralCurve_unique hC hψ.2 hφ (hψ.1.trans h0.symm)⟩

end QOU.InformationTheory
