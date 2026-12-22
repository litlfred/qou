import QOU.Transcendental.MathlibExt.PoincareLemma
import QOU.Transcendental.MathlibExt.PullbackSmooth

/-!
# Smooth forms on an open set of a normed space

Let `U` be an open subset of a real normed space `E` and `F` a real normed space.  A smooth
`F`-valued form on `U` is stored as a function on `E` that vanishes outside `U`, so that forms
on `U` are a submodule of a space of functions and two forms are equal when they agree on `U`.
This file gives the exterior derivative, the pullback along a smooth map and the composition of
the values with a continuous linear map, as linear maps that commute with one another.

* `SmoothForms.smoothForms`: the space of smooth forms.
* `SmoothForms.d`, `SmoothForms.d_d`: the exterior derivative and `d² = 0`.
* `SmoothForms.pull`, `SmoothForms.pull_pull`: the pullback and its functoriality.
* `SmoothForms.postcomp`: composition of the values with a linear map.
* `SmoothForms.d_pull`, `SmoothForms.d_postcomp`: compatibility with `d`.

Archimedean step: T3 `SmoothForms.d_pull`
-/

namespace MathlibExt.SmoothForms

open ManifoldForms Set TopologicalSpace
open scoped Topology ContDiff

variable {E E' E'' : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup E'] [NormedSpace ℝ E'] [NormedAddCommGroup E''] [NormedSpace ℝ E'']
  (F : Type*) [NormedAddCommGroup F] [NormedSpace ℝ F]

/-- The smooth `F`-valued forms of degree `n` on the open set `U`, extended by zero. -/
def smoothForms (U : Opens E) (n : ℕ) : Submodule ℝ (E → E [⋀^Fin n]→L[ℝ] F) where
  carrier := {η | ContDiffOn ℝ ∞ η U ∧ ∀ x ∉ U, η x = 0}
  zero_mem' := ⟨contDiffOn_const, fun _ _ => rfl⟩
  add_mem' h h' := ⟨h.1.add h'.1, fun x hx => by
    rw [Pi.add_apply, h.2 x hx, h'.2 x hx, add_zero]⟩
  smul_mem' c _ h := ⟨h.1.const_smul c, fun x hx => by rw [Pi.smul_apply, h.2 x hx, smul_zero]⟩

variable {F} {U : Opens E} {V : Opens E'} {W : Opens E''} {n : ℕ}

@[ext]
theorem ext {η ζ : smoothForms F U n} (h : ∀ x ∈ U, η.1 x = ζ.1 x) : η = ζ := by
  refine Subtype.ext (funext fun x => ?_)
  by_cases hx : x ∈ U
  · exact h x hx
  · rw [η.2.2 x hx, ζ.2.2 x hx]

open Classical in
/-- The smooth form given by a function that is smooth on `U`. -/
noncomputable def ofFun (η : E → E [⋀^Fin n]→L[ℝ] F) (h : ContDiffOn ℝ ∞ η U) :
    smoothForms F U n :=
  ⟨(U : Set E).indicator η, h.congr fun _ hx => indicator_of_mem hx _,
    fun _ hx => indicator_of_notMem hx _⟩

theorem ofFun_apply {η : E → E [⋀^Fin n]→L[ℝ] F} (h : ContDiffOn ℝ ∞ η U) {x : E} (hx : x ∈ U) :
    (ofFun η h).1 x = η x :=
  indicator_of_mem hx _

theorem ofFun_eventuallyEq {η : E → E [⋀^Fin n]→L[ℝ] F} (h : ContDiffOn ℝ ∞ η U) {x : E}
    (hx : x ∈ U) : (ofFun η h).1 =ᶠ[𝓝 x] η :=
  Filter.eventuallyEq_of_mem (U.isOpen.mem_nhds hx) fun _ hy => ofFun_apply h hy

theorem contDiffAt (η : smoothForms F U n) {x : E} (hx : x ∈ U) : ContDiffAt ℝ ∞ η.1 x :=
  η.2.1.contDiffAt (U.isOpen.mem_nhds hx)

theorem differentiableAt (η : smoothForms F U n) {x : E} (hx : x ∈ U) :
    DifferentiableAt ℝ η.1 x :=
  (contDiffAt η hx).differentiableAt (by simp)

theorem contDiffOn_d (η : smoothForms F U n) : ContDiffOn ℝ ∞ (extDeriv η.1) U :=
  Poincare.contDiffOn_extDeriv U.isOpen η.2.1 (by simp)

theorem minSmoothness_two_le : minSmoothness ℝ 2 ≤ (∞ : WithTop ℕ∞) := by
  rw [minSmoothness_of_isRCLikeNormedField]
  exact WithTop.coe_le_coe.2 (le_top : (2 : ℕ∞) ≤ ⊤)

/-- The exterior derivative on smooth forms. -/
noncomputable def d : smoothForms F U n →ₗ[ℝ] smoothForms F U (n + 1) where
  toFun η := ofFun (extDeriv η.1) (contDiffOn_d η)
  map_add' η ζ := by
    ext1 x hx
    rw [ofFun_apply _ hx, Submodule.coe_add, Submodule.coe_add, Pi.add_apply, ofFun_apply _ hx,
      ofFun_apply _ hx, extDeriv_add (differentiableAt η hx) (differentiableAt ζ hx)]
  map_smul' c η := by
    ext1 x hx
    rw [ofFun_apply _ hx, Submodule.coe_smul, Submodule.coe_smul, Pi.smul_apply, ofFun_apply _ hx,
      extDeriv_smul]
    rfl

theorem d_apply (η : smoothForms F U n) {x : E} (hx : x ∈ U) : (d η).1 x = extDeriv η.1 x :=
  ofFun_apply (contDiffOn_d η) hx

theorem d_d (η : smoothForms F U n) : d (d η) = 0 := by
  ext1 x hx
  rw [d_apply _ hx, (Filter.eventuallyEq_of_mem (U.isOpen.mem_nhds hx) fun _ hy =>
    d_apply η hy).extDeriv_eq]
  exact extDeriv_extDeriv_apply (contDiffAt η hx) minSmoothness_two_le

theorem contDiffOn_pull {φ : E → E'} (hφ : ContDiffOn ℝ ∞ φ U) (h : MapsTo φ U V)
    (η : smoothForms F V n) : ContDiffOn ℝ ∞ (pullback φ η.1) U :=
  contDiffOn_pullback (by simp) U.isOpen hφ h η.2.1

/-- The pullback of smooth forms along a smooth map. -/
noncomputable def pull (φ : E → E') (hφ : ContDiffOn ℝ ∞ φ U) (h : MapsTo φ U V) :
    smoothForms F V n →ₗ[ℝ] smoothForms F U n where
  toFun η := ofFun (pullback φ η.1) (contDiffOn_pull hφ h η)
  map_add' η ζ := by
    ext1 x hx
    rw [ofFun_apply _ hx, Submodule.coe_add, Submodule.coe_add, Pi.add_apply, ofFun_apply _ hx,
      ofFun_apply _ hx]
    rfl
  map_smul' c η := by
    ext1 x hx
    rw [ofFun_apply _ hx, Submodule.coe_smul, Submodule.coe_smul, Pi.smul_apply, ofFun_apply _ hx]
    rfl

theorem pull_apply {φ : E → E'} (hφ : ContDiffOn ℝ ∞ φ U) (h : MapsTo φ U V)
    (η : smoothForms F V n) {x : E} (hx : x ∈ U) :
    (pull φ hφ h η).1 x = (η.1 (φ x)).compContinuousLinearMap (fderiv ℝ φ x) :=
  ofFun_apply (contDiffOn_pull hφ h η) hx

theorem d_pull {φ : E → E'} (hφ : ContDiffOn ℝ ∞ φ U) (h : MapsTo φ U V)
    (η : smoothForms F V n) : d (pull φ hφ h η) = pull φ hφ h (d η) := by
  ext1 x hx
  rw [d_apply _ hx, pull_apply _ _ _ hx, d_apply _ (h hx),
    show extDeriv (pull φ hφ h η).1 x = _ from
      (ofFun_eventuallyEq (contDiffOn_pull hφ h η) hx).extDeriv_eq]
  exact extDeriv_pullback (hφ.contDiffAt (U.isOpen.mem_nhds hx)) minSmoothness_two_le
    (differentiableAt η (h hx))

/-- The pullback along a map that is the identity on `U`. -/
theorem pull_of_eqOn_id {φ : E → E} (hφ : ContDiffOn ℝ ∞ φ U) (h : MapsTo φ U U)
    (hid : ∀ x ∈ U, φ x = x) (η : smoothForms F U n) : pull φ hφ h η = η := by
  ext1 x hx
  have h₁ : φ =ᶠ[𝓝 x] id := Filter.eventuallyEq_of_mem (U.isOpen.mem_nhds hx) hid
  rw [pull_apply _ _ _ hx, h₁.fderiv_eq, hid x hx, fderiv_id]
  rfl

/-- Pullback is functorial; the maps need only agree on `U`. -/
theorem pull_pull {φ : E → E'} (hφ : ContDiffOn ℝ ∞ φ U) (h : MapsTo φ U V) {ψ : E' → E''}
    (hψ : ContDiffOn ℝ ∞ ψ V) (h' : MapsTo ψ V W) {θ : E → E''} (hθ : ContDiffOn ℝ ∞ θ U)
    (h'' : MapsTo θ U W) (hc : ∀ x ∈ U, θ x = ψ (φ x)) (η : smoothForms F W n) :
    pull φ hφ h (pull ψ hψ h' η) = pull θ hθ h'' η := by
  ext1 x hx
  have h₁ : θ =ᶠ[𝓝 x] ψ ∘ φ := Filter.eventuallyEq_of_mem (U.isOpen.mem_nhds hx) hc
  have h₂ : fderiv ℝ (ψ ∘ φ) x = (fderiv ℝ ψ (φ x)).comp (fderiv ℝ φ x) :=
    fderiv_comp x ((hψ.contDiffAt (V.isOpen.mem_nhds (h hx))).differentiableAt (by simp))
      ((hφ.contDiffAt (U.isOpen.mem_nhds hx)).differentiableAt (by simp))
  rw [pull_apply _ _ _ hx, pull_apply _ _ _ (h hx), pull_apply _ _ _ hx, h₁.fderiv_eq, hc x hx, h₂]
  rfl

variable {F' : Type*} [NormedAddCommGroup F'] [NormedSpace ℝ F']

theorem contDiffOn_postcomp (T : F →L[ℝ] F') (η : smoothForms F U n) :
    ContDiffOn ℝ ∞ (fun x => T.compContinuousAlternatingMap (η.1 x)) U :=
  (ContinuousLinearMap.compContinuousAlternatingMapCLM ℝ E F F' (ι := Fin n) T).contDiff
    |>.comp_contDiffOn η.2.1

/-- Composition of the values of a form with a continuous linear map. -/
noncomputable def postcomp (T : F →L[ℝ] F') : smoothForms F U n →ₗ[ℝ] smoothForms F' U n where
  toFun η := ofFun _ (contDiffOn_postcomp T η)
  map_add' η ζ := by
    ext1 x hx
    refine (ofFun_apply (contDiffOn_postcomp T (η + ζ)) hx).trans ?_
    rw [Submodule.coe_add, Submodule.coe_add, Pi.add_apply, Pi.add_apply,
      ofFun_apply (contDiffOn_postcomp T η) hx, ofFun_apply (contDiffOn_postcomp T ζ) hx]
    exact ContinuousAlternatingMap.ext fun v => map_add T _ _
  map_smul' c η := by
    ext1 x hx
    refine (ofFun_apply (contDiffOn_postcomp T (c • η)) hx).trans ?_
    rw [Submodule.coe_smul, Submodule.coe_smul, Pi.smul_apply, Pi.smul_apply,
      ofFun_apply (contDiffOn_postcomp T η) hx]
    exact ContinuousAlternatingMap.ext fun v => map_smul T _ _

theorem postcomp_apply (T : F →L[ℝ] F') (η : smoothForms F U n) {x : E} (hx : x ∈ U) :
    (postcomp T η).1 x = T.compContinuousAlternatingMap (η.1 x) :=
  ofFun_apply (contDiffOn_postcomp T η) hx

theorem d_postcomp (T : F →L[ℝ] F') (η : smoothForms F U n) :
    d (postcomp T η) = postcomp T (d η) := by
  ext1 x hx
  rw [d_apply _ hx, postcomp_apply _ _ hx, d_apply _ hx,
    show extDeriv (postcomp T η).1 x = _ from
      (ofFun_eventuallyEq (contDiffOn_postcomp T η) hx).extDeriv_eq]
  have h := ((ContinuousLinearMap.compContinuousAlternatingMapCLM ℝ E F F' (ι := Fin n)
    T).hasFDerivAt.comp x (differentiableAt η hx).hasFDerivAt).fderiv
  refine (congrArg ContinuousAlternatingMap.alternatizeUncurryFin h).trans ?_
  ext v
  simp [extDeriv, ContinuousAlternatingMap.alternatizeUncurryFin_apply]

theorem pull_postcomp {φ : E → E'} (hφ : ContDiffOn ℝ ∞ φ U) (h : MapsTo φ U V)
    (T : F →L[ℝ] F') (η : smoothForms F V n) :
    pull φ hφ h (postcomp T η) = postcomp T (pull φ hφ h η) := by
  ext1 x hx
  rw [pull_apply _ _ _ hx, postcomp_apply _ _ hx, postcomp_apply _ _ (h hx), pull_apply _ _ _ hx]
  rfl

end MathlibExt.SmoothForms
