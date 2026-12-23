import MathlibExt.AdaptedMetric
import QOU.Transcendental.MathlibExt.ContactManifold
import QOU.Transcendental.MathlibExt.ManifoldFormBundle
import Mathlib.Analysis.Calculus.ContDiff.FiniteDimension

/-!
# Beltrami fields and Reeb fields on 3-manifolds

The correspondence of Etnyre and Ghrist, on a smooth 3-manifold `M` without boundary, σ-compact and Hausdorff
(so on every closed 3-manifold). For a Riemannian metric `g` and a volume form `μ` the curl of a field `X` is
defined by `d (g (X, ·)) = μ (curl X, ·, ·)`.

* `isContactForm_of_beltrami`, `reeb_of_beltrami`: if `X` has no zero and `curl X = f X` with `f` nowhere
  zero, then `g (X, ·)` is a contact form and its Reeb field is `X / g (X, X)`;
* `exists_beltrami_of_contact`: the Reeb field of a smooth contact form `α` has curl equal to itself for some
  smooth Riemannian metric, with `α = g (R, ·)`, and the volume form `α ∧ dα`.

Archimedean step: T3 `exists_beltrami_of_contact`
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

/-- The value of the wedge of a 1-form and a 2-form on three vectors. -/
theorem wedge_apply (α : ManifoldForm I M ℝ 1) (β : ManifoldForm I M ℝ 2) (x : M)
    (u v w : TangentSpace I x) : ManifoldForm.wedge α β x ![u, v, w] =
      α x ![u] * β x ![v, w] - α x ![v] * β x ![u, w] - α x ![w] * β x ![v, u] :=
  ReebVector.wedge12_apply (R := ℝ) (α x).toAlternatingMap (β x).toAlternatingMap ![u, v, w]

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
  rcases smul_eq_zero.1 h2 with h4 | h4
  · exact h.volume x (ContinuousAlternatingMap.toAlternatingMap_injective (ReebVector.eq_zero_of_frame e c h4))
  · exact h.field x h4

/-- The Reeb field is characterised by its two equations. -/
theorem IsContactForm.eq_reeb [FiniteDimensional ℝ E] (hE : Module.finrank ℝ E = 3)
    (hα : α.IsContactForm) {x : M} {r : TangentSpace I x} (h1 : α x ![r] = 1)
    (h2 : ∀ w, α.extDeriv x ![r, w] = 0) : r = hα.reeb hE x :=
  ReebVector.eq_reeb _ h1 h2

theorem IsContactForm.form_reeb [FiniteDimensional ℝ E] (hE : Module.finrank ℝ E = 3)
    (hα : α.IsContactForm) (x : M) : α x ![hα.reeb hE x] = 1 :=
  ReebVector.oneForm_reeb (a := (α x).toAlternatingMap) (b := (α.extDeriv x).toAlternatingMap) _

theorem IsContactForm.extDeriv_reeb [FiniteDimensional ℝ E] (hE : Module.finrank ℝ E = 3)
    (hα : α.IsContactForm) (x : M) (w : TangentSpace I x) : α.extDeriv x ![hα.reeb hE x, w] = 0 :=
  ReebVector.contract_reeb (a := (α x).toAlternatingMap) (b := (α.extDeriv x).toAlternatingMap) _ w

/-- **A rotational Beltrami field is a positive multiple of a Reeb field**: the Reeb field of `g (X, ·)` is
`X / g (X, X)`. -/
theorem IsRotationalBeltrami.reeb_eq [FiniteDimensional ℝ E] (hE : Module.finrank ℝ E = 3)
    (h : IsRotationalBeltrami g μ X f α) (hg : ∀ x v, v ≠ 0 → 0 < g x v v) (x : M) :
    (h.isContactForm hE hg).reeb hE x = (g x (X x) (X x))⁻¹ • X x := by
  symm
  refine IsContactForm.eq_reeb hE _ ?_ fun w => ?_
  · rw [h.form_eq, map_smul, smul_eq_mul, inv_mul_cancel₀ (hg x _ (h.field x)).ne']
  · have hz : μ x ![X x, X x, w] = 0 := (μ x).map_eq_zero_of_eq _ (i := 0) (j := 1) rfl (by decide)
    refine (ReebVector.leftLin_apply (α.extDeriv x).toAlternatingMap w _).symm.trans ?_
    rw [map_smul]
    have : ReebVector.leftLin (α.extDeriv x).toAlternatingMap w (X x) = 0 :=
      (ReebVector.leftLin_apply _ _ _).trans ((h.curl_eq x _ _).trans (by rw [hz, mul_zero]))
    rw [this, smul_zero]

/-! ### The converse -/

/-- A 1-form at a point as a continuous linear map. -/
def lin (a : E [⋀^Fin 1]→L[ℝ] ℝ) : E →L[ℝ] ℝ :=
  a.toContinuousMultilinearMap.toContinuousLinearMap 0 0

theorem lin_apply (a : E [⋀^Fin 1]→L[ℝ] ℝ) (v : E) : lin a v = a ![v] := by
  change a (Function.update 0 0 v) = _
  congr 1; funext i; fin_cases i; simp

theorem contDiffOn_apply {k : ℕ} {s : Set E} {A : E → E [⋀^Fin k]→L[ℝ] ℝ} (hA : ContDiffOn ℝ ∞ A s)
    (v : Fin k → E) : ContDiffOn ℝ ∞ (fun z => A z v) s :=
  ((ContinuousMultilinearMap.apply ℝ (fun _ : Fin k => E) ℝ v).contDiff.comp
    (ContinuousAlternatingMap.toContinuousMultilinearMapLI (𝕜 := ℝ) (E := E) (F := ℝ)
      (ι := Fin k)).contDiff).comp_contDiffOn hA

variable [I.Boundaryless] [IsManifold I ∞ M]

/-- A form in a chart, through the trivialisation of the tangent bundle. -/
theorem inChart_apply {k : ℕ} (η : ManifoldForm I M ℝ k) (x₀ : M) {z : E}
    (hz : z ∈ (extChartAt I x₀).target) (v : Fin k → E) :
    η.inChart x₀ z v = η ((extChartAt I x₀).symm z)
      (fun i => (trivializationAt E (TangentSpace I) x₀).symmL ℝ ((extChartAt I x₀).symm z) (v i)) := by
  have : IsManifold I 1 M := IsManifold.of_le (n := ∞) (by simp)
  have hy : (extChartAt I x₀).symm z ∈ (chartAt H x₀).source := by
    rw [← extChartAt_source (I := I)]; exact (extChartAt I x₀).map_target hz
  rw [TangentBundle.symmL_trivializationAt hy, (extChartAt I x₀).right_inv hz, mfderivWithin_range_eq]
  rfl

variable [FiniteDimensional ℝ E]

/-- The Reeb vector in a chart. -/
def chartReeb (b : Module.Basis (Fin 3) ℝ E) (α : ManifoldForm I M ℝ 1) (x₀ : M) (z : E) : E :=
  (lin (α.inChart x₀ z) (ReebVector.reebRaw b (α.extDeriv.inChart x₀ z).toAlternatingMap))⁻¹ •
    ReebVector.reebRaw b (α.extDeriv.inChart x₀ z).toAlternatingMap

omit [FiniteDimensional ℝ E] in
theorem chart_ne_zero (b : Module.Basis (Fin 3) ℝ E) (hα : α.IsContactForm) (x₀ : M) {z : E}
    (hz : z ∈ (extChartAt I x₀).target) :
    lin (α.inChart x₀ z) (ReebVector.reebRaw b (α.extDeriv.inChart x₀ z).toAlternatingMap) ≠ 0 := by
  intro h0
  have : IsManifold I 1 M := IsManifold.of_le (n := ∞) (by simp)
  set y := (extChartAt I x₀).symm z with hy
  set e := trivializationAt E (TangentSpace I) x₀ with he
  have hye : y ∈ e.baseSet := by
    rw [he, TangentBundle.trivializationAt_baseSet, ← extChartAt_source (I := I)]
    exact (extChartAt I x₀).map_target hz
  let b' : Module.Basis (Fin 3) ℝ (TangentSpace I y) :=
    b.map (e.continuousLinearEquivAt ℝ y hye).symm.toLinearEquiv
  have hb' : ∀ i, b' i = e.symmL ℝ y (b i) := fun i => rfl
  have h1 : ReebVector.vol b (α.inChart x₀ z).toAlternatingMap
      (α.extDeriv.inChart x₀ z).toAlternatingMap = 0 := by
    rw [← ReebVector.oneForm_reebRaw]; exact (lin_apply (E := E) _ _).symm.trans h0
  rw [ReebVector.vol, ReebVector.wedge12_apply] at h1
  refine hα y (ContinuousAlternatingMap.toAlternatingMap_injective
    (ReebVector.eq_zero_of_frame b' _ ?_))
  have h2 : (⇑b' : Fin 3 → TangentSpace I y) = ![b' 0, b' 1, b' 2] := by
    funext i; fin_cases i <;> rfl
  rw [h2]
  refine (wedge_apply α α.extDeriv y _ _ _).trans ?_
  have c1 : ∀ u, α.inChart x₀ z ![u] = α y ![e.symmL ℝ y u] := fun u => by
    rw [inChart_apply α x₀ hz]; congr 1; funext i; fin_cases i; rfl
  have c2 : ∀ u w, α.extDeriv.inChart x₀ z ![u, w] = α.extDeriv y ![e.symmL ℝ y u, e.symmL ℝ y w] :=
    fun u w => by rw [inChart_apply _ x₀ hz]; congr 1; funext i; fin_cases i <;> rfl
  rw [hb', hb', hb', ← c1, ← c1, ← c1, ← c2, ← c2, ← c2]
  exact h1

theorem chartReeb_eq (hE : Module.finrank ℝ E = 3) (b : Module.Basis (Fin 3) ℝ E) (hα : α.IsContactForm)
    (x₀ : M) {z : E} (hz : z ∈ (extChartAt I x₀).target) :
    (trivializationAt E (TangentSpace I) x₀).continuousLinearMapAt ℝ ((extChartAt I x₀).symm z)
      (hα.reeb hE ((extChartAt I x₀).symm z)) = chartReeb b α x₀ z := by
  have : IsManifold I 1 M := IsManifold.of_le (n := ∞) (by simp)
  have hn := chart_ne_zero b hα x₀ hz
  set y := (extChartAt I x₀).symm z with hy
  set e := trivializationAt E (TangentSpace I) x₀ with he
  have hye : y ∈ e.baseSet := by
    rw [he, TangentBundle.trivializationAt_baseSet, ← extChartAt_source (I := I)]
    exact (extChartAt I x₀).map_target hz
  have c1 : ∀ u, α.inChart x₀ z ![u] = α y ![e.symmL ℝ y u] := fun u => by
    rw [inChart_apply α x₀ hz]; congr 1; funext i; fin_cases i; rfl
  have c2 : ∀ u w, α.extDeriv.inChart x₀ z ![u, w] = α.extDeriv y ![e.symmL ℝ y u, e.symmL ℝ y w] :=
    fun u w => by rw [inChart_apply _ x₀ hz]; congr 1; funext i; fin_cases i <;> rfl
  have h : e.symmL ℝ y (chartReeb b α x₀ z) = hα.reeb hE y := by
    refine IsContactForm.eq_reeb hE hα ?_ fun w => ?_
    · rw [← c1, ← lin_apply, chartReeb, map_smul, smul_eq_mul, inv_mul_cancel₀ hn]
    · rw [← e.symmL_continuousLinearMapAt (R := ℝ) hye w, ← c2, chartReeb]
      refine (ReebVector.leftLin_apply (α.extDeriv.inChart x₀ z).toAlternatingMap _ _).symm.trans ?_
      rw [map_smul, ReebVector.leftLin_apply, ReebVector.contract_reebRaw, smul_zero]
  rw [← h, e.continuousLinearMapAt_symmL hye]

/-- **Every Reeb field is a rotational Beltrami field.** For a smooth contact form `α` on a σ-compact
Hausdorff 3-manifold there is a smooth Riemannian metric `g` with `g (R, ·) = α` for the Reeb field `R`, and
the curl of `R` for `g` and the volume form `α ∧ dα` is `R` itself. -/
theorem exists_beltrami_of_contact [SigmaCompactSpace M] [T2Space M] (hE : Module.finrank ℝ E = 3)
    (hs : α.IsSmoothForm ∞) (hα : α.IsContactForm) :
    ∃ g : ContMDiffRiemannianMetric I ∞ E (TangentSpace I : M → Type _),
      IsRotationalBeltrami (fun x => g.inner x) (ManifoldForm.wedge α α.extDeriv) (hα.reeb hE)
        (fun _ => 1) α := by
  have : IsManifold I 1 M := IsManifold.of_le (n := ∞) (by simp)
  have : IsManifold I (∞ + 1) M := by
    rw [show (∞ + 1 : WithTop ℕ∞) = ∞ from rfl]; infer_instance
  have : ContMDiffVectorBundle ∞ E (TangentSpace I : M → Type _) I :=
    TangentBundle.contMDiffVectorBundle (n := ∞)
  let b := Module.finBasisOfFinrankEq ℝ E hE
  have hA : ∀ x₀, ContDiffOn ℝ ∞ (fun z => lin (α.inChart x₀ z)) (extChartAt I x₀).target := fun x₀ =>
    contDiffOn_clm_apply.2 fun v => by simp only [lin_apply]; exact contDiffOn_apply (hs x₀) _
  have hB : α.extDeriv.IsSmoothForm ∞ := hs.extDeriv (r := ∞)
    (by rw [minSmoothness_of_isRCLikeNormedField]; exact WithTop.coe_le_coe.2 (le_top : (2 : ℕ∞) ≤ ⊤)) (by simp) (by simp)
  have hraw : ∀ x₀, ContDiffOn ℝ ∞
      (fun z => ReebVector.reebRaw b (α.extDeriv.inChart x₀ z).toAlternatingMap) (extChartAt I x₀).target :=
    fun x₀ => (((contDiffOn_apply (hB x₀) _).smul contDiffOn_const).sub
      ((contDiffOn_apply (hB x₀) _).smul contDiffOn_const)).add
      ((contDiffOn_apply (hB x₀) _).smul contDiffOn_const)
  have hR : ∀ x₀, ContDiffOn ℝ ∞ (chartReeb b α x₀) (extChartAt I x₀).target := fun x₀ =>
    (((hA x₀).clm_apply (hraw x₀)).inv fun z hz => chart_ne_zero b hα x₀ hz).smul (hraw x₀)
  have base : ∀ x₀ : M, (trivializationAt E (TangentSpace I) x₀).baseSet = (extChartAt I x₀).source :=
    fun x₀ => by rw [TangentBundle.trivializationAt_baseSet, extChartAt_source]
  have go : ∀ {W : Type _} [NormedAddCommGroup W] [NormedSpace ℝ W] (x₀ : M) (u : M → W) (w : E → W),
      ContDiffOn ℝ ∞ w (extChartAt I x₀).target →
      (∀ z ∈ (extChartAt I x₀).target, u ((extChartAt I x₀).symm z) = w z) →
      ContMDiffOn I 𝓘(ℝ, W) ∞ u (trivializationAt E (TangentSpace I) x₀).baseSet := by
    intro W _ _ x₀ u w hw huw
    rw [base]
    have hφ : ContMDiffOn I 𝓘(ℝ, E) ∞ (extChartAt I x₀) (extChartAt I x₀).source := by
      rw [extChartAt_source]; exact contMDiffOn_extChartAt
    refine (hw.contMDiffOn.comp hφ fun y hy => (extChartAt I x₀).map_source hy).congr fun y hy => ?_
    have := huw _ ((extChartAt I x₀).map_source hy)
    rwa [(extChartAt I x₀).left_inv hy] at this
  obtain ⟨g, hg⟩ := MathlibExt.AdaptedMetric.exists_metric (I := I) (F := E)
    (V := (TangentSpace I : M → Type _)) (fun x => (lin (E := E) (α x) : TangentSpace I x →L[ℝ] ℝ)) (fun x => hα.reeb hE x)
    (fun x => (lin_apply (E := E) _ _).trans (hα.form_reeb hE x))
    (fun x₀ => go x₀ _ _ (hA x₀) fun z hz => by
      ext v
      rw [lin_apply, inChart_apply α x₀ hz]
      refine (lin_apply (E := E) _ _).trans ?_
      congr 1; funext i; fin_cases i; rfl)
    (fun x₀ => go x₀ _ _ (hR x₀) fun z hz => chartReeb_eq hE b hα x₀ hz)
  refine ⟨g, fun x v => ((hg x v).trans (lin_apply (E := E) _ _)).symm, fun x v w => ?_, fun _ => one_ne_zero, hα,
    fun x h0 => ?_⟩
  · rw [one_mul, wedge_apply, hα.form_reeb hE, hα.extDeriv_reeb hE,
      show α.extDeriv x ![v, hα.reeb hE x] = 0 from
        (ReebVector.two_antisymm (α.extDeriv x).toAlternatingMap _ _).trans
          ((congrArg Neg.neg (hα.extDeriv_reeb hE x v)).trans neg_zero)]
    ring
  · have h1 : lin (E := E) (α x) (hα.reeb hE x) = 1 := (lin_apply (E := E) _ _).trans (hα.form_reeb hE x)
    exact zero_ne_one ((map_zero (lin (E := E) (α x))).symm.trans
      ((congrArg (lin (E := E) (α x)) h0).symm.trans h1))

end ManifoldForm

end ManifoldForms
