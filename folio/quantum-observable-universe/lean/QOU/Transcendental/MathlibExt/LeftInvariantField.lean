import QOU.Transcendental.MathlibExt.LocalActionJet.DifferentiableAtFderiv
import Mathlib.Analysis.Calculus.FDeriv.Symmetric

/-!
# The bracket of the left-invariant fields of a local group

Let `m` be a product of class `C²` near `(0, 0)` on a real normed space `V`, associative near `0` and
with the unit `0`. The left-invariant field of `ξ` is `L(v) ξ = ∂₂m(v, 0) ξ`. This file proves that
the bracket of the fields of `ξ` and `η` is the field of `mixed m ξ η - mixed m η ξ`, the bracket of
the Lie algebra (`leftField_bracket`).

Differentiate `m (m (v, y), z) = m (v, m (y, z))` in `z` and then in `y` at `0`.

Archimedean step: T3 `MathlibExt.LocalAction.leftField_bracket`
-/

namespace MathlibExt.LocalAction

open Filter Topology

variable {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V]

/-- The value at `v` of the left-invariant fields of the product `m`. -/
noncomputable def leftField (m : V × V → V) (v : V) : V →L[ℝ] V :=
  (fderiv ℝ m (v, 0)).comp (ContinuousLinearMap.inr ℝ V V)

/-- **The bracket of the left-invariant fields of a local group.** -/
theorem leftField_bracket {m : V × V → V} (hm : ContDiffAt ℝ 2 m (0, 0))
    (h0 : ∀ᶠ v in 𝓝 (0 : V), m (0, v) = v) (h1 : ∀ᶠ v in 𝓝 (0 : V), m (v, 0) = v)
    (assoc : ∀ᶠ p : V × V × V in 𝓝 0, m (m (p.1, p.2.1), p.2.2) = m (p.1, m (p.2.1, p.2.2))) :
    ∀ᶠ v in 𝓝 (0 : V), ∀ ξ η, fderiv ℝ (leftField m) v (leftField m v ξ) η -
      fderiv ℝ (leftField m) v (leftField m v η) ξ =
        leftField m v (mixed m ξ η - mixed m η ξ) := by
  have c1 : Tendsto (fun v : V => (v, (0 : V))) (𝓝 0) (𝓝 (0, 0)) :=
    (Continuous.prodMk_left (0 : V)).tendsto 0
  have m00 : m (0, 0) = 0 := h0.self_of_nhds
  -- the derivative of the frame of left-invariant fields
  have dL {v : V} (hv : ContDiffAt ℝ 2 m (v, 0)) (w η : V) :
      HasFDerivAt (leftField m) (fderiv ℝ (leftField m) v) v ∧
      fderiv ℝ (leftField m) v w η = fderiv ℝ (fderiv ℝ m) (v, 0) (w, 0) (0, η) := by
    have k1 : HasFDerivAt (fun v : V => (v, (0 : V))) (ContinuousLinearMap.inl ℝ V V) v :=
      (hasFDerivAt_id v).prodMk (hasFDerivAt_const 0 v)
    have k2 := HasFDerivAt.comp v (differentiableAt_fderiv hv).hasFDerivAt k1
    have k3 := k2.clm_comp (hasFDerivAt_const (ContinuousLinearMap.inr ℝ V V) v)
    have k4 : HasFDerivAt (leftField m) _ v := k3
    refine ⟨k4.differentiableAt.hasFDerivAt, ?_⟩
    rw [k4.fderiv]
    simp
  have sm : ∀ᶠ p in 𝓝 ((0, 0) : V × V), ContDiffAt ℝ 2 m p := hm.eventually (by simp)
  have L0 (η : V) : leftField m 0 η = η := by
    have k1 : HasFDerivAt (fun v : V => m (0, v)) (leftField m 0) 0 :=
      HasFDerivAt.comp (0 : V) (hm.differentiableAt one_le_two).hasFDerivAt
        ((hasFDerivAt_const (0 : V) (0 : V)).prodMk (hasFDerivAt_id (0 : V)))
    have k2 := k1.unique ((hasFDerivAt_id (0 : V)).congr_of_eventuallyEq h0)
    rw [k2]; rfl
  have a1 : ∀ᶠ v in 𝓝 (0 : V), ∀ᶠ q : V × V in 𝓝 (0, 0),
      m (m (v, q.1), q.2) = m (v, m (q.1, q.2)) := by
    have := (nhds_prod_eq (x := (0 : V)) (y := ((0, 0) : V × V))) ▸ assoc
    exact this.curry
  have cm : Tendsto m (𝓝 (0, 0)) (𝓝 0) := by simpa only [m00] using hm.continuousAt.tendsto
  have key : ∀ᶠ v in 𝓝 (0 : V), ∀ ξ η, fderiv ℝ (leftField m) v (leftField m v ξ) η =
      fderiv ℝ (fderiv ℝ m) (v, 0) (0, ξ) (0, η) + leftField m v (mixed m ξ η) := by
    filter_upwards [a1, c1.eventually sm, h1] with v b1 b2 b3 ξ η
    have c2 : Tendsto (fun y : V => (v, y)) (𝓝 0) (𝓝 (v, 0)) :=
      (Continuous.prodMk_right v).tendsto 0
    have c3 : Tendsto (fun y : V => (m (v, y), (0 : V))) (𝓝 0) (𝓝 (v, 0)) := by
      have := (b2.continuousAt.tendsto.comp c2).prodMk_nhds (tendsto_const_nhds (x := (0 : V)))
      simpa only [Function.comp_apply, b3] using this
    have b2' : ∀ᶠ p in 𝓝 (v, (0 : V)), ContDiffAt ℝ 2 m p := b2.eventually (by simp)
    -- the derivative in `z`
    have e1 : (fun y => leftField m (m (v, y)) η) =ᶠ[𝓝 0]
        fun y => fderiv ℝ m (v, y) (0, leftField m y η) := by
      filter_upwards [b1.curry_nhds, c2.eventually b2', c3.eventually b2', c1.eventually sm, h1]
        with y d1 d2 d3 d4 d5
      have k1 : HasFDerivAt (fun z : V => m (m (v, y), z)) (leftField m (m (v, y))) 0 :=
        HasFDerivAt.comp (0 : V) (d3.differentiableAt one_le_two).hasFDerivAt
          ((hasFDerivAt_const (m (v, y)) (0 : V)).prodMk (hasFDerivAt_id (0 : V)))
      have k2 : HasFDerivAt (fun z : V => m (y, z)) (leftField m y) 0 :=
        HasFDerivAt.comp (0 : V) (d4.differentiableAt one_le_two).hasFDerivAt
          ((hasFDerivAt_const y (0 : V)).prodMk (hasFDerivAt_id (0 : V)))
      have k3 : HasFDerivAt (fun z : V => m (v, m (y, z)))
          ((fderiv ℝ m (v, y)).comp ((0 : V →L[ℝ] V).prod (leftField m y))) 0 :=
        HasFDerivAt.comp (0 : V) (g := m) (f := fun z : V => (v, m (y, z)))
          (by
            change HasFDerivAt m _ (v, m (y, 0))
            rw [d5]
            exact (d2.differentiableAt one_le_two).hasFDerivAt)
          ((hasFDerivAt_const v (0 : V)).prodMk k2)
      have k4 := k1.unique (k3.congr_of_eventuallyEq d1)
      rw [k4]; rfl
    -- the derivative in `y`
    have f1 : HasFDerivAt (fun y : V => m (v, y)) (leftField m v) 0 :=
      HasFDerivAt.comp (0 : V) (b2.differentiableAt one_le_two).hasFDerivAt
        ((hasFDerivAt_const v (0 : V)).prodMk (hasFDerivAt_id (0 : V)))
    have f2 : HasFDerivAt (fun y : V => leftField m (m (v, y)))
        ((fderiv ℝ (leftField m) v).comp (leftField m v)) 0 :=
      HasFDerivAt.comp (0 : V) (g := leftField m) (by rw [b3]; exact (dL b2 0 0).1) f1
    have f3 := f2.clm_apply (hasFDerivAt_const η (0 : V))
    have f4 : HasFDerivAt (fun y : V => fderiv ℝ m (v, y))
        ((fderiv ℝ (fderiv ℝ m) (v, 0)).comp (ContinuousLinearMap.inr ℝ V V)) 0 :=
      HasFDerivAt.comp (0 : V) (differentiableAt_fderiv b2).hasFDerivAt
        ((hasFDerivAt_const v (0 : V)).prodMk (hasFDerivAt_id (0 : V)))
    have f5 := (dL hm 0 0).1.clm_apply (hasFDerivAt_const η (0 : V))
    have f6 := f4.clm_apply ((hasFDerivAt_const (0 : V) (0 : V)).prodMk f5)
    have f7 := DFunLike.congr_fun (f3.unique (f6.congr_of_eventuallyEq e1)) ξ
    have f8 := (dL hm ξ η).2
    have f9 : mixed m ξ η = fderiv ℝ (leftField m) 0 ξ η := by
      rw [f8]
      exact (hm.isSymmSndFDerivAt (by simp)).eq _ _
    simp only [ContinuousLinearMap.add_apply, ContinuousLinearMap.comp_apply, L0] at f7
    rw [f9]
    simpa [leftField, add_comm, Prod.mk_zero_zero] using f7
  filter_upwards [key, c1.eventually sm] with v k1 k2 ξ η
  rw [k1, k1, map_sub, (k2.isSymmSndFDerivAt (by simp)).eq (0, ξ) (0, η)]
  abel

end MathlibExt.LocalAction
