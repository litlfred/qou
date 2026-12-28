import Mathlib.Analysis.Calculus.FDeriv.Symmetric
import Mathlib.Analysis.Calculus.ContDiff.Basic
import Mathlib.Analysis.Calculus.FDeriv.Mul

/-!
# The vector fields of a local group action at one point

Let `m : V × V → V` be a product near `0` with unit `0`, and `A : V × E → E` an action near
`(0, o)`. These are the multiplication of a Lie group and its action on a manifold, in charts. An
element `a` of `V` gives the vector field `a* u = ∂_a A(0, u)` (`field`), with the derivative
`D a` at `o` (`fieldDeriv`). The mixed second derivative `M` of `m` gives the bracket
`⁅a, b⁆ = M a b - M b a` (`mixed`).

* `field_mixed`: `⁅a, b⁆* = D a (b*) - D b (a*)` at `o`.
* `metric_invariant`: if the action preserves a metric `g`, then
  `(∂_{a*} g)(v, w) + g(D a v, w) + g(v, D a w) = 0`.
* `endo_invariant`: if the action preserves a field `J` of endomorphisms, then
  `(∂_{a*} J) v = D a (J v) - J (D a v)`.

The proofs differentiate the equations of the action once more. The second derivative is symmetric,
so the order of the group direction and the space direction does not matter.
-/

namespace MathlibExt.LocalAction

open Filter Topology

variable {V E F : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V] [NormedAddCommGroup E]
  [NormedSpace ℝ E] [NormedAddCommGroup F] [NormedSpace ℝ F]

/-- The vector field of `a`. -/
noncomputable def field (A : V × E → E) (a : V) (u : E) : E := fderiv ℝ A (0, u) (a, 0)

/-- The derivative at `o` of the vector field of `a`. -/
noncomputable def fieldDeriv (A : V × E → E) (o : E) (a : V) (v : E) : E :=
  fderiv ℝ (fderiv ℝ A) (0, o) (0, v) (a, 0)

/-- The mixed second derivative of the product. -/
noncomputable def mixed (m : V × V → V) (a b : V) : V :=
  fderiv ℝ (fderiv ℝ m) (0, 0) (0, b) (a, 0)

variable {A : V × E → E} {m : V × V → V} {o : E}

theorem differentiableAt_fderiv {f : V × E → F} {p : V × E} (hf : ContDiffAt ℝ 2 f p) :
    DifferentiableAt ℝ (fderiv ℝ f) p :=
  (hf.fderiv_right (m := 1) le_rfl).differentiableAt le_rfl

/-- `fieldDeriv` is the derivative of `field`. -/
theorem hasFDerivAt_field (hA : ContDiffAt ℝ 2 A (0, o)) (a : V) :
    HasFDerivAt (field A a) (((ContinuousLinearMap.apply ℝ E ((a, 0) : V × E)).comp
      (fderiv ℝ (fderiv ℝ A) (0, o))).comp (ContinuousLinearMap.inr ℝ V E)) o := by
  have h1 : HasFDerivAt (fun u : E => ((0, u) : V × E)) (ContinuousLinearMap.inr ℝ V E) o :=
    (hasFDerivAt_const 0 o).prodMk (hasFDerivAt_id o)
  have h2 := (differentiableAt_fderiv hA).hasFDerivAt.comp o h1
  exact (ContinuousLinearMap.apply ℝ E ((a, 0) : V × E)).hasFDerivAt.comp o h2

theorem fderiv_field (hA : ContDiffAt ℝ 2 A (0, o)) (a : V) (v : E) :
    fderiv ℝ (field A a) o v = fieldDeriv A o a v := by
  rw [(hasFDerivAt_field hA a).fderiv]; rfl

/-- The derivatives in the group direction and in the space direction commute. -/
theorem fieldDeriv_eq (hA : ContDiffAt ℝ 2 A (0, o)) (a : V) (v : E) :
    fieldDeriv A o a v = fderiv ℝ (fderiv ℝ A) (0, o) (a, 0) (0, v) :=
  (hA.isSymmSndFDerivAt (by simp)).eq _ _

/-- The derivative of the partial derivative in the space direction along the group. -/
theorem hasFDerivAt_partial (hA : ContDiffAt ℝ 2 A (0, o)) (v : E) :
    HasFDerivAt (fun g : V => fderiv ℝ A (g, o) (0, v))
      (((ContinuousLinearMap.apply ℝ E ((0, v) : V × E)).comp
        (fderiv ℝ (fderiv ℝ A) (0, o))).comp (ContinuousLinearMap.inl ℝ V E)) 0 := by
  have h1 : HasFDerivAt (fun g : V => ((g, o) : V × E)) (ContinuousLinearMap.inl ℝ V E) 0 :=
    (hasFDerivAt_id 0).prodMk (hasFDerivAt_const o 0)
  have h2 := HasFDerivAt.comp (0 : V) (differentiableAt_fderiv hA).hasFDerivAt h1
  exact (ContinuousLinearMap.apply ℝ E ((0, v) : V × E)).hasFDerivAt.comp 0 h2

/-- The derivative of the orbit map at the unit. -/
theorem hasFDerivAt_orbit (hA : ContDiffAt ℝ 2 A (0, o)) :
    HasFDerivAt (fun g : V => A (g, o)) ((fderiv ℝ A (0, o)).comp (ContinuousLinearMap.inl ℝ V E))
      0 :=
  HasFDerivAt.comp (0 : V) (hA.differentiableAt one_le_two).hasFDerivAt
    ((hasFDerivAt_id 0).prodMk (hasFDerivAt_const o 0))

/-- The derivative at the unit of a map along the orbit of `o`. -/
theorem hasFDerivAt_comp_orbit (hA : ContDiffAt ℝ 2 A (0, o)) (ho : A (0, o) = o) {f : E → F}
    (hf : DifferentiableAt ℝ f o) :
    HasFDerivAt (fun g : V => f (A (g, o)))
      ((fderiv ℝ f o).comp ((fderiv ℝ A (0, o)).comp (ContinuousLinearMap.inl ℝ V E))) 0 := by
  have hf' : HasFDerivAt f (fderiv ℝ f o) (A (0, o)) := by rw [ho]; exact hf.hasFDerivAt
  exact HasFDerivAt.comp (0 : V) hf' (hasFDerivAt_orbit hA)

theorem fderiv_unit (hA : ContDiffAt ℝ 2 A (0, o)) (h0 : ∀ᶠ u in 𝓝 o, A (0, u) = u) (v : E) :
    fderiv ℝ A (0, o) (0, v) = v := by
  have h1 : HasFDerivAt (fun u : E => A (0, u))
      ((fderiv ℝ A (0, o)).comp (ContinuousLinearMap.inr ℝ V E)) o :=
    (hA.differentiableAt one_le_two).hasFDerivAt.comp o
      ((hasFDerivAt_const 0 o).prodMk (hasFDerivAt_id o))
  exact DFunLike.congr_fun (h1.unique ((hasFDerivAt_id o).congr_of_eventuallyEq h0)) v

/-- **An invariant field of endomorphisms.** -/
theorem endo_invariant (hA : ContDiffAt ℝ 2 A (0, o)) (h0 : ∀ᶠ u in 𝓝 o, A (0, u) = u)
    {J : E → E →L[ℝ] E} (hJ : DifferentiableAt ℝ J o)
    (hinv : ∀ᶠ g in 𝓝 (0 : V), ∀ v, J (A (g, o)) (fderiv ℝ A (g, o) (0, v)) =
      fderiv ℝ A (g, o) (0, J o v)) (a : V) (v : E) :
    fderiv ℝ J o (field A a o) v = fieldDeriv A o a (J o v) - J o (fieldDeriv A o a v) := by
  have ho : A (0, o) = o := h0.self_of_nhds
  have h1 := (hasFDerivAt_comp_orbit hA ho hJ).clm_apply (hasFDerivAt_partial hA v)
  have h2 := h1.unique ((hasFDerivAt_partial hA (J o v)).congr_of_eventuallyEq
    (hinv.mono fun g hg => hg v))
  have h3 : J (A (0, o)) (fderiv ℝ (fderiv ℝ A) (0, o) (a, 0) (0, v)) +
      fderiv ℝ J o (fderiv ℝ A (0, o) (a, 0)) (fderiv ℝ A (0, o) (0, v)) =
        fderiv ℝ (fderiv ℝ A) (0, o) (a, 0) (0, J o v) := DFunLike.congr_fun h2 a
  rw [fderiv_unit hA h0, ho] at h3
  rw [fieldDeriv_eq hA, fieldDeriv_eq hA, ← h3, field]
  abel

/-- **An invariant metric.** -/
theorem metric_invariant (hA : ContDiffAt ℝ 2 A (0, o)) (h0 : ∀ᶠ u in 𝓝 o, A (0, u) = u)
    {g : E → E →L[ℝ] E →L[ℝ] ℝ} (hg : DifferentiableAt ℝ g o)
    (hinv : ∀ᶠ h in 𝓝 (0 : V), ∀ v w, g (A (h, o)) (fderiv ℝ A (h, o) (0, v))
      (fderiv ℝ A (h, o) (0, w)) = g o v w) (a : V) (v w : E) :
    fderiv ℝ g o (field A a o) v w + g o (fieldDeriv A o a v) w + g o v (fieldDeriv A o a w) =
      0 := by
  have ho : A (0, o) = o := h0.self_of_nhds
  have h0' := hasFDerivAt_comp_orbit (F := E →L[ℝ] E →L[ℝ] ℝ) hA ho hg
  have h1' := HasFDerivAt.clm_apply h0' (hasFDerivAt_partial hA v)
  have h1 := HasFDerivAt.clm_apply h1' (hasFDerivAt_partial hA w)
  have h2 := h1.unique ((hasFDerivAt_const (g o v w) (0 : V)).congr_of_eventuallyEq
    (hinv.mono fun h hh => hh v w))
  have h3 : g (A (0, o)) (fderiv ℝ A (0, o) (0, v))
      (fderiv ℝ (fderiv ℝ A) (0, o) (a, 0) (0, w)) +
      (g (A (0, o)) (fderiv ℝ (fderiv ℝ A) (0, o) (a, 0) (0, v)) +
        fderiv ℝ g o (fderiv ℝ A (0, o) (a, 0)) (fderiv ℝ A (0, o) (0, v)))
        (fderiv ℝ A (0, o) (0, w)) = 0 := DFunLike.congr_fun h2 a
  rw [fderiv_unit hA h0, fderiv_unit hA h0, ho, ContinuousLinearMap.add_apply] at h3
  rw [fieldDeriv_eq hA, fieldDeriv_eq hA, field]
  linarith

/-- **The bracket.** The commutator of the mixed second derivative of the product goes to minus the
bracket of the vector fields. -/
theorem field_mixed (hA : ContDiffAt ℝ 2 A (0, o)) (h0 : ∀ᶠ u in 𝓝 o, A (0, u) = u)
    (hm : ContDiffAt ℝ 2 m (0, 0)) (hm0 : ∀ᶠ h in 𝓝 (0 : V), m (0, h) = h)
    (hm1 : ∀ᶠ h in 𝓝 (0 : V), m (h, 0) = h)
    (hact : ∀ᶠ p in 𝓝 ((0, 0) : V × V), A (p.1, A (p.2, o)) = A (m p, o)) (a b : V) :
    field A (mixed m a b - mixed m b a) o =
      fieldDeriv A o a (field A b o) - fieldDeriv A o b (field A a o) := by
  have ho : A (0, o) = o := h0.self_of_nhds
  have hm00 : m (0, 0) = 0 := hm0.self_of_nhds
  have hAd : ∀ᶠ p in 𝓝 ((0, o) : V × E), DifferentiableAt ℝ A p :=
    (hA.eventually (by simp)).mono fun p hp => hp.differentiableAt one_le_two
  have hmd : ∀ᶠ p in 𝓝 ((0, 0) : V × V), DifferentiableAt ℝ m p :=
    (hm.eventually (by simp)).mono fun p hp => hp.differentiableAt one_le_two
  have horb : Tendsto (fun h : V => A (h, o)) (𝓝 0) (𝓝 o) := by
    have := (hasFDerivAt_orbit hA).continuousAt.tendsto
    rwa [ho] at this
  -- the derivative in the first group variable
  have key : ∀ a, (fun h : V => field A a (A (h, o))) =ᶠ[𝓝 0]
      fun h => fderiv ℝ A (h, o) (fderiv ℝ m (0, h) (a, 0), 0) := fun a => by
    have t1 : Tendsto (fun h : V => ((0, A (h, o)) : V × E)) (𝓝 0) (𝓝 (0, o)) :=
      tendsto_const_nhds.prodMk_nhds horb
    have t2 : Tendsto (fun h : V => ((0, h) : V × V)) (𝓝 0) (𝓝 (0, 0)) :=
      tendsto_const_nhds.prodMk_nhds tendsto_id
    have t3 : Tendsto (fun h : V => ((h, o) : V × E)) (𝓝 0) (𝓝 (0, o)) :=
      tendsto_id.prodMk_nhds tendsto_const_nhds
    filter_upwards [t1.eventually hAd, t2.eventually hmd, t3.eventually hAd,
      t2.eventually hact.eventually_nhds, hm0] with h k1 k2 k3 k4 k5
    have e1 : HasFDerivAt (fun g : V => A (g, A (h, o)))
        ((fderiv ℝ A (0, A (h, o))).comp (ContinuousLinearMap.inl ℝ V E)) 0 :=
      HasFDerivAt.comp (0 : V) k1.hasFDerivAt
        ((hasFDerivAt_id 0).prodMk (hasFDerivAt_const (A (h, o)) 0))
    have e2 : HasFDerivAt (fun g : V => m (g, h))
        ((fderiv ℝ m (0, h)).comp (ContinuousLinearMap.inl ℝ V V)) 0 :=
      HasFDerivAt.comp (0 : V) k2.hasFDerivAt
        ((hasFDerivAt_id 0).prodMk (hasFDerivAt_const h 0))
    have k3' : HasFDerivAt A (fderiv ℝ A (h, o)) (m (0, h), o) := by rw [k5]; exact k3.hasFDerivAt
    have e3 : HasFDerivAt (fun g : V => A (m (g, h), o)) ((fderiv ℝ A (h, o)).comp
        (((fderiv ℝ m (0, h)).comp (ContinuousLinearMap.inl ℝ V V)).prod 0)) 0 :=
      HasFDerivAt.comp (0 : V) k3' (e2.prodMk (hasFDerivAt_const o 0))
    have t4 : Tendsto (fun g : V => ((g, h) : V × V)) (𝓝 0) (𝓝 (0, h)) :=
      tendsto_id.prodMk_nhds tendsto_const_nhds
    exact DFunLike.congr_fun (e1.unique (e3.congr_of_eventuallyEq (t4.eventually k4))) a
  have hmu : ∀ a, fderiv ℝ m (0, 0) (a, 0) = a := fun a => by
    have h1 : HasFDerivAt (fun h : V => m (h, 0))
        ((fderiv ℝ m (0, 0)).comp (ContinuousLinearMap.inl ℝ V V)) 0 :=
      HasFDerivAt.comp (0 : V) (hm.differentiableAt one_le_two).hasFDerivAt
        ((hasFDerivAt_id 0).prodMk (hasFDerivAt_const 0 0))
    exact DFunLike.congr_fun (h1.unique ((hasFDerivAt_id 0).congr_of_eventuallyEq hm1)) a
  -- the derivative in the second group variable
  have main : ∀ a b, fieldDeriv A o a (field A b o) =
      fderiv ℝ (fderiv ℝ A) (0, o) (b, 0) (a, 0) + field A (mixed m a b) o := fun a b => by
    have f1 : HasFDerivAt (field A a) (((ContinuousLinearMap.apply ℝ E ((a, 0) : V × E)).comp
        (fderiv ℝ (fderiv ℝ A) (0, o))).comp (ContinuousLinearMap.inr ℝ V E)) (A (0, o)) := by
      rw [ho]; exact hasFDerivAt_field hA a
    have f2 := HasFDerivAt.comp (0 : V) f1 (hasFDerivAt_orbit hA)
    have f3 : HasFDerivAt (fun h : V => fderiv ℝ A (h, o))
        ((fderiv ℝ (fderiv ℝ A) (0, o)).comp (ContinuousLinearMap.inl ℝ V E)) 0 :=
      HasFDerivAt.comp (0 : V) (differentiableAt_fderiv hA).hasFDerivAt
        ((hasFDerivAt_id 0).prodMk (hasFDerivAt_const o 0))
    have f4 := (hasFDerivAt_field hm a).prodMk (hasFDerivAt_const (0 : E) (0 : V))
    have f5 := (f3.clm_apply f4).congr_of_eventuallyEq (key a)
    have f6 : fderiv ℝ (fderiv ℝ A) (0, o) (0, fderiv ℝ A (0, o) (b, 0)) (a, 0) =
        fderiv ℝ A (0, o) (fderiv ℝ (fderiv ℝ m) (0, 0) (0, b) (a, 0), 0) +
          fderiv ℝ (fderiv ℝ A) (0, o) (b, 0) (fderiv ℝ m (0, 0) (a, 0), 0) :=
      DFunLike.congr_fun (f2.unique f5) b
    rw [hmu] at f6
    rw [add_comm]
    exact f6
  have hs : fderiv ℝ (fderiv ℝ A) (0, o) (b, 0) (a, 0) =
      fderiv ℝ (fderiv ℝ A) (0, o) (a, 0) (b, 0) := (hA.isSymmSndFDerivAt (by simp)).eq _ _
  rw [main, main, hs, add_sub_add_left_eq_sub, field, field, field, ← map_sub, Prod.mk_sub_mk,
    sub_zero]

end MathlibExt.LocalAction
