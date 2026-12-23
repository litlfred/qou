import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.SingularGroup.Flux
import QOU.Transcendental.FluidDynamics.Sphere3.DeTurckGluck
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.PointsNull

/-!
# The 3-sphere as the group of unit quaternions

The group structure of `S³`, with the flows `x ↦ (cos s + sin s eₐ) x`. The volume is invariant under left translations.

Archimedean step: T2 the invariant volume of the group of unit quaternions

-- Ref: [0406276v1] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §4.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology
open QOU.FluidDynamics.SingularGroup
open scoped Pointwise

namespace QOU.FluidDynamics.S3

/-- The product of quaternions. -/
def qm (a b : E4) : E4 := !₂[a 0 * b 0 - a 1 * b 1 - a 2 * b 2 - a 3 * b 3, a 0 * b 1 + a 1 * b 0 + a 2 * b 3 - a 3 * b 2,
  a 0 * b 2 - a 1 * b 3 + a 2 * b 0 + a 3 * b 1, a 0 * b 3 + a 1 * b 2 - a 2 * b 1 + a 3 * b 0]

/-- The conjugate quaternion. -/
def qconj (a : E4) : E4 := !₂[a 0, -a 1, -a 2, -a 3]

lemma norm_sq4 (a : E4) : ‖a‖ ^ 2 = a 0 ^ 2 + a 1 ^ 2 + a 2 ^ 2 + a 3 ^ 2 := by
  rw [EuclideanSpace.norm_sq_eq, Fin.sum_univ_four]; simp

lemma norm_qm (a b : E4) : ‖qm a b‖ = ‖a‖ * ‖b‖ := by
  refine (pow_left_inj₀ (norm_nonneg _) (by positivity) two_ne_zero).1 ?_
  rw [mul_pow, norm_sq4, norm_sq4, norm_sq4]; simp [qm]; ring

lemma norm_qconj (a : E4) : ‖qconj a‖ = ‖a‖ := by
  refine (pow_left_inj₀ (norm_nonneg _) (by positivity) two_ne_zero).1 ?_
  rw [norm_sq4, norm_sq4]; simp [qconj]

noncomputable instance : Group S3 where
  mul x y := ⟨qm x.v y.v, by rw [norm_qm, x.norm_v, y.norm_v, one_mul]⟩
  one := ⟨!₂[1, 0, 0, 0], (pow_left_inj₀ (norm_nonneg _) zero_le_one two_ne_zero).1 (by rw [norm_sq4]; simp)⟩
  inv x := ⟨qconj x.v, by rw [norm_qconj, x.norm_v]⟩
  mul_assoc x y z := S3.ext (by
    change qm (qm x.v y.v) z.v = qm x.v (qm y.v z.v)
    ext i; fin_cases i <;> simp [qm] <;> ring)
  one_mul x := S3.ext (by
    change qm !₂[1, 0, 0, 0] x.v = x.v
    ext i; fin_cases i <;> simp [qm])
  mul_one x := S3.ext (by
    change qm x.v !₂[1, 0, 0, 0] = x.v
    ext i; fin_cases i <;> simp [qm])
  inv_mul_cancel x := S3.ext (by
    change qm (qconj x.v) x.v = !₂[1, 0, 0, 0]
    have h := sum_sq x.norm_v
    ext i; fin_cases i <;> simp [qm, qconj]
    · linear_combination h
    all_goals ring)

lemma mul_v (x y : S3) : (x * y).v = qm x.v y.v := rfl

lemma one_v : (1 : S3).v = !₂[1, 0, 0, 0] := rfl

lemma inv_v (x : S3) : (x⁻¹).v = qconj x.v := rfl

lemma continuous_qm : Continuous fun p : E4 × E4 => qm p.1 p.2 :=
  (PiLp.continuous_toLp 2 _).comp (continuous_pi fun i => by fin_cases i <;> simp <;> fun_prop)

instance : IsTopologicalGroup S3 where
  continuous_mul := isEmbedding_v.continuous_iff.2 (continuous_qm.comp
    ((isEmbedding_v.continuous.comp continuous_fst).prodMk (isEmbedding_v.continuous.comp continuous_snd)))
  continuous_inv := isEmbedding_v.continuous_iff.2 (by
    have : Continuous qconj :=
      (PiLp.continuous_toLp 2 _).comp (continuous_pi fun i => by fin_cases i <;> simp <;> fun_prop)
    exact this.comp isEmbedding_v.continuous)

instance : CompactSpace S3 := isClosedEmbedding_toSphere.compactSpace

instance : SecondCountableTopology S3 := isEmbedding_v.secondCountableTopology

/-- The left translation of `ℝ⁴` by a unit quaternion. -/
noncomputable def leftL (h : S3) : E4 ≃ₗᵢ[ℝ] E4 where
  toFun := qm h.v
  invFun := qm (h⁻¹).v
  map_add' a b := by ext i; fin_cases i <;> simp [qm] <;> ring
  map_smul' c a := by ext i; fin_cases i <;> simp [qm] <;> ring
  left_inv a := by
    have e := sum_sq h.norm_v
    ext i; fin_cases i <;> simp [qm, inv_v, qconj]
    · linear_combination a 0 * e
    · linear_combination a 1 * e
    · linear_combination a 2 * e
    · linear_combination a 3 * e
  right_inv a := by
    have e := sum_sq h.norm_v
    ext i; fin_cases i <;> simp [qm, inv_v, qconj]
    · linear_combination a 0 * e
    · linear_combination a 1 * e
    · linear_combination a 2 * e
    · linear_combination a 3 * e
  norm_map' a := by change ‖qm h.v a‖ = ‖a‖; rw [norm_qm, h.norm_v, one_mul]

lemma vol_apply {s : Set S3} (hs : MeasurableSet s) : vol s = 4 * volume (Ioo (0 : ℝ) 1 • (S3.v '' s)) := by
  have hemb : MeasurableEmbedding toSphere := isClosedEmbedding_toSphere.measurableEmbedding
  rw [vol, hemb.comap_apply, Measure.toSphere_apply' _ (hemb.measurableSet_image.2 hs), finrank_euclideanSpace_fin, image_image]
  rfl

instance : vol.IsMulLeftInvariant where
  map_mul_left_eq_self h := by
    refine Measure.ext fun s hs => ?_
    have hc : Continuous fun x : S3 => h * x := continuous_const.mul continuous_id
    rw [Measure.map_apply hc.measurable hs, vol_apply (hc.measurable hs), vol_apply hs]
    conv_rhs => rw [← (leftL h).measurePreserving.measure_preimage_emb (leftL h).toHomeomorph.measurableEmbedding]
    congr 2
    ext x
    constructor
    · rintro ⟨r, hr, _, ⟨y, hy, rfl⟩, rfl⟩
      exact ⟨r, hr, _, ⟨h * y, hy, rfl⟩, ((leftL h).map_smul r y.v).symm⟩
    · rintro ⟨r, hr, _, ⟨y, hy, rfl⟩, e⟩
      refine ⟨r, hr, _, ⟨h⁻¹ * y, by simpa using hy, rfl⟩, (leftL h).injective ?_⟩
      rw [← e]
      refine ((leftL h).map_smul r _).trans ?_
      change r • (h * (h⁻¹ * y)).v = r • y.v
      rw [mul_inv_cancel_left]

lemma vol_univ : vol univ = ENNReal.ofReal (2 * π ^ 2) := by
  let m : S3 := ⟨-(1 : S3).v, by rw [norm_neg, (1 : S3).norm_v]⟩
  have h : (univ : Set S3) = Metric.ball 1 π ∪ {m} := by
    refine (eq_univ_of_forall fun x => ?_).symm
    rcases (S3.dist_le_pi x 1).lt_or_eq with h | h
    · exact Or.inl h
    · refine Or.inr (S3.ext ?_)
      have e := cos_dist 1 x
      rw [dist_comm, h, cos_pi] at e
      exact (inner_eq_neg_one_iff 1 x).1 e.symm
  have hm : vol {m} = 0 := DeTurckGluck.sphereSpace.vol_singleton m
  refine le_antisymm ?_ ?_
  · rw [h]
    refine (measure_union_le _ _).trans ?_
    rw [hm, add_zero, vol_ball _ pi_pos le_rfl, sin_pi, zero_mul, sub_zero, mul_assoc, ← sq]
  · refine le_trans (le_of_eq ?_) (measure_mono (subset_univ (Metric.ball 1 π)))
    rw [vol_ball _ pi_pos le_rfl, sin_pi, zero_mul, sub_zero, mul_assoc, ← sq]

/-- The flows. -/
noncomputable def flow (a : Fin 3) (s : ℝ) : S3 :=
  ⟨!₂[cos s, if a = 0 then sin s else 0, if a = 1 then sin s else 0, if a = 2 then sin s else 0],
    (pow_left_inj₀ (norm_nonneg _) zero_le_one two_ne_zero).1 (by
      rw [norm_sq4]; fin_cases a <;> simp)⟩

lemma flows : Flows flow where
  add a s t := S3.ext (by
    rw [mul_v]; ext i
    fin_cases a <;> fin_cases i <;> simp [flow, qm, cos_add, sin_add] <;> ring)
  cont a := isEmbedding_v.continuous_iff.2
    ((PiLp.continuous_toLp 2 _).comp (continuous_pi fun i => by fin_cases a <;> fin_cases i <;> simp [flow] <;> fun_prop))

end QOU.FluidDynamics.S3
