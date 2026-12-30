import QOU.Transcendental.MathlibExt.ReebFlow.Beltrami.WedgeApply

/-!
# Beltrami, step 2 of 12: `IsRotationalBeltrami.isContactForm`

The overview is in the first step, `QOU.Transcendental.MathlibExt.ReebFlow.Beltrami.WedgeApply`.

Archimedean step: T3 IsRotationalBeltrami.isContactForm
-/

set_option autoImplicit false

open Set Bundle Topology ContDiff

open scoped Manifold

noncomputable section

namespace ManifoldForms

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ E H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M]

namespace ManifoldForm

/-- `X` is a rotational Beltrami field for the metric `g` and the volume form `μ`: `g (X, ·)` is the
1-form `α`, and `curl X = f X` with `f` nowhere zero, that is `dα = f μ (X, ·, ·)`. The form `μ` and the field
`X` have no zero. -/
structure IsRotationalBeltrami (g : ∀ x : M, TangentSpace I x →L[ℝ] TangentSpace I x →L[ℝ] ℝ)
    (μ : ManifoldForm I M ℝ 3) (X : ∀ x : M, TangentSpace I x) (f : M → ℝ) (α : ManifoldForm I M ℝ 1) :
    Prop where
  form_eq : ∀ x v, α x ![v] = g x (X x) v
  curl_eq : ∀ x v w, α.extDeriv x ![v, w] = f x * μ x ![X x, v, w]
  factor : ∀ x, f x ≠ 0
  volume : ∀ x, μ x ≠ 0
  field : ∀ x, X x ≠ 0

variable {g : ∀ x : M, TangentSpace I x →L[ℝ] TangentSpace I x →L[ℝ] ℝ} {μ : ManifoldForm I M ℝ 3}
  {X : ∀ x : M, TangentSpace I x} {f : M → ℝ} {α : ManifoldForm I M ℝ 1}

/-- **A rotational Beltrami field gives a contact form.** -/
theorem IsRotationalBeltrami.isContactForm [FiniteDimensional ℝ E] (hE : Module.finrank ℝ E = 3)
    (h : IsRotationalBeltrami g μ X f α) (hg : ∀ x v, v ≠ 0 → 0 < g x v v) : α.IsContactForm := by
  intro x h0
  let e : Module.Basis (Fin 3) ℝ (TangentSpace I x) := Module.finBasisOfFinrankEq ℝ E hE
  let c := (μ x).toAlternatingMap
  -- `μ (X, v, w) = 0` for all `v, w`
  have h1 : ∀ v w, μ x ![X x, v, w] = 0 := fun v w => by
    have hp := (hg x _ (h.field x)).ne'
    have hz : μ x ![X x, X x, w] = 0 := (μ x).map_eq_zero_of_eq _ (i := 0) (j := 1) rfl (by decide)
    have hz' : μ x ![X x, v, X x] = 0 := (μ x).map_eq_zero_of_eq _ (i := 0) (j := 2) rfl (by decide)
    have hw := wedge_apply α α.extDeriv x (X x) v w
    have hs : α.extDeriv x ![v, X x] = -α.extDeriv x ![X x, v] :=
      ReebVector.two_antisymm (α.extDeriv x).toAlternatingMap _ _
    rw [h0, hs] at hw
    simp only [h.form_eq, h.curl_eq, hz] at hw
    have hz'' : μ x ![X x, X x, v] = 0 := (μ x).map_eq_zero_of_eq _ (i := 0) (j := 1) rfl (by decide)
    rw [hz''] at hw
    have : g x (X x) (X x) * f x * μ x ![X x, v, w] = 0 := by
      have h00 : (0 : TangentSpace I x [⋀^Fin 3]→L[ℝ] ℝ) ![X x, v, w] = 0 := rfl
      have hw' := h00.symm.trans hw
      linear_combination -hw'
    exact (mul_eq_zero.1 this).resolve_left (mul_ne_zero hp (h.factor x))
  have h2 := ReebVector.cramer e c (X x)
  have h3 : ∀ i, c (Function.update e i (X x)) = 0 := fun i => by
    fin_cases i
    · have : Function.update (⇑e) 0 (X x) = ![X x, e 1, e 2] := by funext i; fin_cases i <;> simp
      exact (congrArg c this).trans (h1 _ _)
    · have : Function.update (⇑e) 1 (X x) = ![X x, e 0, e 2] ∘ Equiv.swap 0 1 := by
        funext i; fin_cases i <;> simp [Equiv.swap_apply_def]
      refine (congrArg c this).trans ((c.map_perm _ _).trans ?_)
      rw [show c ![X x, e 0, e 2] = 0 from h1 _ _, smul_zero]
    · have : Function.update (⇑e) 2 (X x) = ![X x, e 1, e 0] ∘ Equiv.swap 0 2 := by
        funext i; fin_cases i <;> simp [Equiv.swap_apply_def]
      refine (congrArg c this).trans ((c.map_perm _ _).trans ?_)
      rw [show c ![X x, e 1, e 0] = 0 from h1 _ _, smul_zero]
  simp only [h3, zero_smul, Finset.sum_const_zero] at h2
  rcases eq_zero_or_eq_zero_of_smul_eq_zero h2 with h4 | h4
  · exact h.volume x (ContinuousAlternatingMap.toAlternatingMap_injective (ReebVector.eq_zero_of_frame e c h4))
  · exact h.field x h4

end ManifoldForm

end ManifoldForms

end
