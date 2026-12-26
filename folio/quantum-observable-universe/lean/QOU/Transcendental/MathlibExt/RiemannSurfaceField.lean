/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.MathlibExt.RiemannSurfaceField.IsEmbeddingValueIff

set_option autoImplicit false

/-!
# The field of meromorphic functions on a projective curve

Let `X` be a compact connected Riemann surface with a holomorphic embedding in a projective space. The quotients of the homogeneous
coordinates generate the field of meromorphic functions on `X`, and the points of `X` are the points of this field.

*Proof.* The meromorphic functions on `X` with their orders form a field of functions on a complete curve (`isCurveOn`): a function
without poles is constant by the maximum principle, and the poles are finitely many because `X` is compact. The subfield `K` generated
by the quotients of the coordinates has a local coordinate at every point, because the embedding is an immersion, and it separates the
points, because the embedding is injective. By `FunctionPoints.IsCurveOn.eq_top_and_points` it is the whole field. ∎

Archimedean step: T3 `field_and_points`
-/

open Filter Topology RiemannRoch

open scoped Manifold

namespace RiemannSurfaceField.IsEmbedding

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X] [T1Space X] [CompactSpace X] [ConnectedSpace X]
  [IsManifold 𝓘(ℂ) 1 X] {ι : Type*} {F : X → X → ι → ℂ} (h : IsEmbedding F)

/-- **The field of meromorphic functions on a projective curve.** Let `X` be a compact connected Riemann surface with a holomorphic
embedding in a projective space. The field of meromorphic functions on `X` is generated over `ℂ` by the quotients of the homogeneous
coordinates. The points of `X` are the points of this function field: `p ↦ ord_p` is a bijection from `X` to the normalised discrete
valuations that are trivial on `ℂ`. -/
theorem field_and_points : IntermediateField.adjoin ℂ (Set.range fun p : ι × ι => h.quot p.1 p.2) = ⊤ ∧
    Function.Injective (fun p : X => MeroFun.ordAt p) ∧ Set.range (fun p : X => MeroFun.ordAt p) = curvePoints ℂ (MeroFun X) := by
  set K := IntermediateField.adjoin ℂ (Set.range fun p : ι × ι => h.quot p.1 p.2)
  have hmem : ∀ i j, h.quot i j ∈ K := fun i j => IntermediateField.subset_adjoin _ _ ⟨(i, j), rfl⟩
  have hsub : ∀ i j c, h.quot i j - algebraMap ℂ (MeroFun X) c ∈ K := fun i j c => sub_mem (hmem i j) (K.algebraMap_mem c)
  refine isCurveOn.eq_top_and_points MeroFun.ordAt_zero K (fun p => ?_) fun p q e => ?_
  · obtain ⟨i, j, hj, -, h1⟩ := h.exists_order_one p
    refine ⟨_, hsub i j (F p p i / F p p j), ?_, ?_⟩
    · intro h0
      have := orderAt_eq_top.2 (MeroFun.ofMap_eq_zero (f := ratio F i j - fun _ => F p p i / F p p j)
        (hf := fun q => mero_sub (h.mero_ratio i j q) (mero_const _ q)) |>.1 h0 p)
      rw [show orderAt (ratio F i j - fun _ => F p p i / F p p j) p = ⊤ from this] at h1
      exact WithTop.top_ne_one h1
    · exact congrArg WithTop.untop₀ h1
  · obtain ⟨i₀, j, hj, -⟩ := h.immersion p
    by_cases hq : F q q j = 0
    · exfalso
      obtain ⟨i₁, l, hl, -⟩ := h.immersion q
      have h1 : 1 ≤ MeroFun.ordAt q (h.quot j l) := by
        have := (h.value_iff hl j 0).2 (by rw [hq, zero_div])
        rw [map_zero, sub_zero] at this
        exact this.resolve_left (h.quot_ne_zero hj hl)
      have h2 : 0 ≤ MeroFun.ordAt p (h.quot l j) := by
        rw [quot, ← WithTop.coe_le_coe, MeroFun.coe_ordAt (h.quot_ne_zero hl hj)]
        exact (orderAt_nonneg (h.mero_ratio l j p)).2 ⟨_, h.tendsto_ratio hj l⟩
      have h3 := isCurveOn.mul p (h.quot j l) (h.quot l j) (h.quot_ne_zero hj hl) (h.quot_ne_zero hl hj)
      have h4 : h.quot j l * h.quot l j = algebraMap ℂ (MeroFun X) 1 := by
        rw [← h.quot_inv j l, mul_inv_cancel₀ (h.quot_ne_zero hj hl), map_one]
      rw [h4, isCurveOn.const p 1 one_ne_zero, e _ (hmem j l)] at h3
      omega
    · refine h.inj p q (F p p j / F q q j) (funext fun i => ?_)
      have h1 := (h.value_iff hj i _).2 rfl
      rw [e _ (hsub i j _), h.value_iff hq] at h1
      rw [Pi.smul_apply, smul_eq_mul]
      field_simp at h1 ⊢
      linear_combination h1

end RiemannSurfaceField.IsEmbedding
