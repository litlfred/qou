/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.MathlibExt.ManifoldFormsPullback
import MathlibExt.ReebVector

set_option autoImplicit false

/-!
# Contact forms on `3`-manifolds and their Reeb field

Mathlib has no contact geometry (bean qou-vspi). `MathlibExt/ContactForms.lean` defines the
contact condition for a `1`-form on a real normed space; this file states it for a `1`-form on a
manifold, over any nontrivially normed field `𝕜`, using the manifold forms of
`QOU.Transcendental.MathlibExt.ManifoldForms` (`ManifoldForm`, `ManifoldForm.extDeriv`) and the
wedge of `QOU.Transcendental.MathlibExt.ManifoldFormsPullback`.

Archimedean step: T3 `IsContactForm.pullback`   the contact condition is invariant under pullback
along a map with surjective differential (geometric step: naturality of `d` on manifolds,
`extDeriv_pullback_eqOn`).

## What is built (sorry-free, no axiom)

* `ManifoldForm.IsContactForm α`: `(α ∧ dα) x ≠ 0` at every point. For a manifold modelled on a
  `3`-dimensional space this is the contact condition; in dimension `2n + 1 > 3` the condition is
  `α ∧ (dα)^n ≠ 0`, which needs iterated wedges (not built).
* `ManifoldForm.IsContactForm.reeb hE hα`: on a manifold modelled on a space of finrank `3`, the
  Reeb field `x ↦ R x`. It is the pointwise algebraic Reeb vector `ReebVector.reeb`
  (`MathlibExt/ReebVector.lean`, over any commutative ring once the volume of `α ∧ dα` on a frame
  is a unit; here `𝕜` is a field and `α ∧ dα ≠ 0`, so it is), so its characterisation is the
  algebra: `ReebVector.oneForm_reeb` (`α x (R x) = 1`), `ReebVector.contract_reeb`
  (`ι_{R x} (dα x) = 0`) and `ReebVector.eq_reeb` (uniqueness) apply to it as they stand.
* **`ManifoldForm.IsContactForm.pullback`**: the contact condition is invariant under pullback
  along a `C^r` map (`minSmoothness 𝕜 2 ≤ r`) whose differential is surjective at every point,
  between boundaryless manifolds, given the differentiability of `α`'s chart representations
  that naturality of `d` needs. So a local diffeomorphism pulls a contact form back to a contact
  form. The proof is naturality of `d` (`extDeriv_pullback_eqOn`), naturality of `∧`
  (`cpullback_wedge`) and `ReebVector.compContinuousLinearMap_eq_zero_iff`.

The standard example `dz − y dx` on `ℝ³`, with Reeb field `∂_z`, is
`QOU.Transcendental.MathlibExt.ContactManifoldR3`.

## What is NOT built

* Regularity of the Reeb field (`ContMDiff` as a section of the tangent bundle); the field is
  pointwise.
* `α ∧ (dα)^n` in dimension `2n + 1 > 3`; Darboux; Gray stability; the contact distribution as a
  subbundle (its fibre `ker (α x)` has finrank `2` pointwise, as in `ContactForms`).
-/

open Set QOU.Core.AlternatingFormPullback
open scoped Manifold Topology

namespace ManifoldForms

variable {𝕜 E E' : Type*} [NontriviallyNormedField 𝕜]
  [NormedAddCommGroup E] [NormedSpace 𝕜 E]
  [NormedAddCommGroup E'] [NormedSpace 𝕜 E']
  {H : Type*} [TopologicalSpace H] {I : ModelWithCorners 𝕜 E H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M]
  {H' : Type*} [TopologicalSpace H'] {J : ModelWithCorners 𝕜 E' H'}
  {N : Type*} [TopologicalSpace N] [ChartedSpace H' N]

namespace ManifoldForm

/-- `α` is a contact form: `α ∧ dα` vanishes nowhere. (For a manifold modelled on a
`3`-dimensional space; see the module docstring for higher dimension.) -/
def IsContactForm (α : ManifoldForm I M 𝕜 1) : Prop :=
  ∀ x : M, ManifoldForm.wedge α α.extDeriv x ≠ 0

/-- **The Reeb field** of a contact form on a manifold modelled on a space of finrank `3`: at each
`x`, the unique `r` with `α x r = 1` and `ι_r (dα x) = 0` (`ReebVector.oneForm_reeb`,
`ReebVector.contract_reeb`, `ReebVector.eq_reeb`), computed in the frame
`Module.finBasisOfFinrankEq` of the tangent space. -/
noncomputable def IsContactForm.reeb [FiniteDimensional 𝕜 E] (hE : Module.finrank 𝕜 E = 3)
    {α : ManifoldForm I M 𝕜 1} (hα : α.IsContactForm) (x : M) : TangentSpace I x :=
  ReebVector.reeb (Module.finBasisOfFinrankEq 𝕜 E hE) (α x).toAlternatingMap
    (α.extDeriv x).toAlternatingMap
    (isUnit_iff_ne_zero.mpr fun h0 ↦ hα x (ContinuousAlternatingMap.toAlternatingMap_injective
      ((ReebVector.vol_eq_zero_iff _ _ _).mp h0)))

variable [I.Boundaryless] [J.Boundaryless]

/-- **Pullback of a contact form along a map with surjective differential is contact.** For
`f : M → N` of class `C^r` (`minSmoothness 𝕜 2 ≤ r`) between boundaryless `C^r` manifolds, with
`mfderiv f x` surjective at every `x`, and a contact form `β` on `N` whose chart representations
are differentiable at the image points, `f^* β` is a contact form on `M`. -/
theorem IsContactForm.pullback {r : WithTop ℕ∞} [IsManifold I r M] [IsManifold J r N]
    (hr : minSmoothness 𝕜 2 ≤ r) {f : M → N} (hf : ∀ x, ContMDiffAt I J r f x)
    (hsurj : ∀ x, Function.Surjective (mfderiv I J f x)) {β : ManifoldForm J N 𝕜 1}
    (hβd : ∀ x, DifferentiableAt 𝕜 (β.inChart (f x)) (extChartAt J (f x) (f x)))
    (hβ : β.IsContactForm) :
    (ManifoldForms.ManifoldForm.pullback (I := I) f β).IsContactForm := by
  intro x hx
  have hd := extDeriv_pullback_eqOn (I := I) hr (S := univ) (fun x _ ↦ hf x) β
    (fun x _ ↦ hβd x) x (mem_univ x)
  have hw := congrFun (cpullback_wedge (fun _ ↦ ManifoldForms.wedge (E := E))
    (fun _ _ _ ↦ rfl) (fun _ ↦ ManifoldForms.wedge (E := E')) (fun _ _ _ ↦ rfl) f
    (mfderiv I J f) β β.extDeriv) x
  have h0 : (ManifoldForm.wedge β β.extDeriv (f x)).compContinuousLinearMap
      (mfderiv I J f x) = 0 := by
    have : ManifoldForm.wedge (ManifoldForms.ManifoldForm.pullback (I := I) f β)
        (ManifoldForms.ManifoldForm.pullback (I := I) f β).extDeriv x = 0 := hx
    rw [ManifoldForm.wedge, hd] at this
    exact hw.trans this
  exact hβ (f x) ((ReebVector.compContinuousLinearMap_eq_zero_iff (M := E) (M' := E')
    (ManifoldForm.wedge β β.extDeriv (f x)) (mfderiv I J f x) (hsurj x)).mp h0)

end ManifoldForm

end ManifoldForms
