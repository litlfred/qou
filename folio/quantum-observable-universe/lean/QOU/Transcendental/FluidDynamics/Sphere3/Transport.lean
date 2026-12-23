import QOU.Transcendental.FluidDynamics.Sphere3.Metric
import Mathlib.Analysis.InnerProductSpace.Calculus
import Mathlib.Analysis.SpecialFunctions.Trigonometric.InverseDeriv

/-!
# Parallel transport and the gradient of the distance in the 3-sphere

`S³` is the group of unit quaternions. A tangent vector at `y` is `y a` with `a` an imaginary
quaternion, so it is read as a vector of `ℝ³`: `frame y a = y a` is an isometry onto the vectors
orthogonal to `y`, and `comp y` is its inverse there, `0` on `y` (`frame_comp`, `comp_frame`). A curve
has frame velocity `u` when its derivative in `ℝ⁴` is `frame y u` (`FrameVel`).

* `gradDist x y`: the gradient of `d(x, ·)` at `y`. It is a unit vector (`norm_gradDist`), and the
  derivative of `d(x, γ)` along a curve is its inner product with the velocity
  (`hasDerivAt_dist`), for `y ≠ -x`, where the distance is differentiable.
* `transport y x`: the parallel transport from `x` to `y` along the minimal geodesic. In `ℝ⁴` it is
  `v ↦ v - ⟪y, v⟫/(1 + ⟪x, y⟫) (x + y)`, the rotation that takes `x` to `y` and fixes the vectors
  orthogonal to both. The covariant derivative on `S³ ⊂ ℝ⁴` is the tangential part of the derivative,
  and `transport_parallel` says that along every curve that leaves `x` in the direction of the
  gradient of the distance, thus along the geodesic, it is `0` for the transported vector.
* At `y = -x` there is no unique minimal geodesic, and both are given arbitrary values; the point
  has measure zero.

-- Ref: [0406276v1] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in
--   hyperbolic 3-space*.
-/

set_option autoImplicit false

open Real

namespace QOU.FluidDynamics.S3

local notation "⟪" x ", " y "⟫" => inner ℝ x y

/-- `ℝ³`, the tangent space in the frame. -/
abbrev T3 := EuclideanSpace ℝ (Fin 3)

/-- The quaternion product `y a`, `a = a₀ i + a₁ j + a₂ k`. -/
noncomputable def frame (y : E4) : T3 →ₗ[ℝ] E4 where
  toFun a := !₂[-(y 1 * a 0) - y 2 * a 1 - y 3 * a 2, y 0 * a 0 - y 3 * a 1 + y 2 * a 2,
    y 3 * a 0 + y 0 * a 1 - y 1 * a 2, -(y 2 * a 0) + y 1 * a 1 + y 0 * a 2]
  map_add' a b := by ext i; fin_cases i <;> simp <;> ring
  map_smul' c a := by ext i; fin_cases i <;> simp <;> ring

/-- The imaginary part of `ȳ w`. -/
noncomputable def comp (y : E4) : E4 →ₗ[ℝ] T3 where
  toFun w := !₂[-(y 1 * w 0) + y 0 * w 1 + y 3 * w 2 - y 2 * w 3,
    -(y 2 * w 0) - y 3 * w 1 + y 0 * w 2 + y 1 * w 3, -(y 3 * w 0) + y 2 * w 1 - y 1 * w 2 + y 0 * w 3]
  map_add' a b := by ext i; fin_cases i <;> simp <;> ring
  map_smul' c a := by ext i; fin_cases i <;> simp <;> ring

lemma sum_sq {y : E4} (hy : ‖y‖ = 1) : y 0 ^ 2 + y 1 ^ 2 + y 2 ^ 2 + y 3 ^ 2 = 1 := by
  have := EuclideanSpace.norm_sq_eq y
  rw [hy, Fin.sum_univ_four] at this
  simp only [Real.norm_eq_abs, sq_abs, one_pow] at this
  linarith

lemma inner4 (x y : E4) : ⟪x, y⟫ = x 0 * y 0 + x 1 * y 1 + x 2 * y 2 + x 3 * y 3 := by
  simp [PiLp.inner_apply, Fin.sum_univ_four, mul_comm]

lemma inner3 (x y : T3) : ⟪x, y⟫ = x 0 * y 0 + x 1 * y 1 + x 2 * y 2 := by
  simp [PiLp.inner_apply, Fin.sum_univ_three, mul_comm]

/-- `comp y` is the transpose of `frame y`. -/
lemma inner_comp (y w : E4) (a : T3) : ⟪comp y w, a⟫ = ⟪w, frame y a⟫ := by
  rw [inner3, inner4]; simp [comp, frame]; ring

lemma frame_comp {y : E4} (hy : ‖y‖ = 1) (w : E4) : frame y (comp y w) = w - ⟪y, w⟫ • y := by
  have h := sum_sq hy
  rw [inner4]
  ext i
  fin_cases i <;> simp [comp, frame]
  · linear_combination w 0 * h
  · linear_combination w 1 * h
  · linear_combination w 2 * h
  · linear_combination w 3 * h

lemma comp_frame {y : E4} (hy : ‖y‖ = 1) (a : T3) : comp y (frame y a) = a := by
  have h := sum_sq hy
  ext i
  fin_cases i <;> simp [comp, frame]
  · linear_combination a 0 * h
  · linear_combination a 1 * h
  · linear_combination a 2 * h

lemma comp_self (y : E4) : comp y y = 0 := by
  ext i; fin_cases i <;> simp [comp] <;> ring

lemma inner_frame (y : E4) (a : T3) : ⟪y, frame y a⟫ = 0 := by
  rw [← inner_comp, comp_self, inner_zero_left]

lemma norm_frame {y : E4} (hy : ‖y‖ = 1) (a : T3) : ‖frame y a‖ = ‖a‖ := by
  refine (pow_left_inj₀ (norm_nonneg _) (norm_nonneg _) two_ne_zero).1 ?_
  rw [← real_inner_self_eq_norm_sq, ← inner_comp, comp_frame hy, real_inner_self_eq_norm_sq]

lemma norm_comp_sq {y : E4} (hy : ‖y‖ = 1) (w : E4) : ‖comp y w‖ ^ 2 = ‖w‖ ^ 2 - ⟪y, w⟫ ^ 2 := by
  rw [← real_inner_self_eq_norm_sq, inner_comp, frame_comp hy, inner_sub_right, inner_smul_right,
    real_inner_self_eq_norm_sq, real_inner_comm]; ring

/-! ### The gradient of the distance -/

lemma inner_eq_neg_one_iff (x y : S3) : ⟪x.v, y.v⟫ = -1 ↔ y.v = -x.v := by
  constructor
  · intro h
    have h1 : ‖y.v + x.v‖ ^ 2 = 0 := by
      rw [@norm_add_sq_real, real_inner_comm, h, x.norm_v, y.norm_v]; norm_num
    exact eq_neg_of_add_eq_zero_left (norm_eq_zero.1 (pow_eq_zero_iff two_ne_zero |>.1 h1))
  · intro h
    rw [h, inner_neg_right, real_inner_self_eq_norm_sq, x.norm_v, one_pow]

/-- The gradient of `d(x, ·)` at `y`, in the frame; an arbitrary unit vector if `y = -x`. -/
noncomputable def gradDist (x y : S3) : T3 :=
  if ⟪x.v, y.v⟫ = -1 then EuclideanSpace.single 0 1 else (sin (dist x y))⁻¹ • comp y.v (-x.v)

lemma sin_dist_pos {x y : S3} (h : x ≠ y) (h' : y.v ≠ -x.v) : 0 < sin (dist x y) := by
  refine sin_pos_of_pos_of_lt_pi (dist_pos.2 h) (lt_of_le_of_ne (dist_le_pi x y) fun h1 => h' ?_)
  rw [← inner_eq_neg_one_iff, ← cos_dist, h1, cos_pi]

theorem norm_gradDist {x y : S3} (h : x ≠ y) : ‖gradDist x y‖ = 1 := by
  rw [gradDist]
  split_ifs with h'
  · simp
  · have hs := sin_dist_pos h fun h1 => h' ((inner_eq_neg_one_iff _ _).2 h1)
    have h1 : ‖comp y.v (-x.v)‖ = sin (dist x y) := by
      refine (pow_left_inj₀ (norm_nonneg _) hs.le two_ne_zero).1 ?_
      rw [norm_comp_sq y.norm_v, norm_neg, x.norm_v, inner_neg_right, real_inner_comm, ← cos_dist,
        sin_sq]; ring
    rw [norm_smul, h1, Real.norm_of_nonneg (inv_nonneg.2 hs.le), inv_mul_cancel₀ hs.ne']

/-- The curve `γ` has the frame velocity `u` at the time `s`. -/
def FrameVel (γ : ℝ → S3) (u : T3) (s : ℝ) : Prop :=
  HasDerivAt (fun r => (γ r).v) (frame (γ s).v u) s

/-- **`gradDist` is the gradient of the distance.** -/
theorem hasDerivAt_dist {γ : ℝ → S3} {u : T3} {s : ℝ} (h : FrameVel γ u s) {x : S3} (hne : x ≠ γ s)
    (hne' : (γ s).v ≠ -x.v) : HasDerivAt (fun r => dist x (γ r)) ⟪gradDist x (γ s), u⟫ s := by
  have hs := sin_dist_pos hne hne'
  have e : (fun r => dist x (γ r)) = fun r => arccos ⟪x.v, (γ r).v⟫ := funext fun r => by
    rw [← cos_dist, arccos_cos dist_nonneg (dist_le_pi _ _)]
  have h1 : HasDerivAt (fun r => ⟪x.v, (γ r).v⟫) ⟪x.v, frame (γ s).v u⟫ s := by
    simpa using (hasDerivAt_const s x.v).inner ℝ h
  have hsq : 1 - ⟪x.v, (γ s).v⟫ ^ 2 = sin (dist x (γ s)) ^ 2 := by rw [← cos_dist, sin_sq]
  have n1 : ⟪x.v, (γ s).v⟫ ≠ -1 := fun h => hne' ((inner_eq_neg_one_iff _ _).1 h)
  have n2 : ⟪x.v, (γ s).v⟫ ≠ 1 := fun h => by
    rw [h] at hsq; nlinarith [pow_pos hs 2]
  rw [e]
  convert (hasDerivAt_arccos n1 n2).comp s h1 using 1
  rw [hsq, sqrt_sq hs.le, gradDist, if_neg n1, real_inner_smul_left, inner_comp, inner_neg_left,
    one_div]
  ring

/-! ### Parallel transport -/

/-- Parallel transport from `x` to `y` in `ℝ⁴`. -/
noncomputable def ambient (x y : E4) : E4 →ₗ[ℝ] E4 where
  toFun v := v - (⟪y, v⟫ / (1 + ⟪x, y⟫)) • (x + y)
  map_add' a b := by rw [inner_add_right, add_div, add_smul]; abel
  map_smul' c a := by
    rw [inner_smul_right, mul_div_assoc, mul_smul, smul_sub]; rfl

lemma ambient_apply (x y v : E4) :
    ambient x y v = v - (⟪y, v⟫ / (1 + ⟪x, y⟫)) • (x + y) := rfl

lemma one_add_ne {x y : S3} (h : y.v ≠ -x.v) : 1 + ⟪x.v, y.v⟫ ≠ 0 := fun h1 =>
  h ((inner_eq_neg_one_iff x y).1 (by linarith))

/-- The transported vector is tangent at `y`. -/
lemma inner_ambient {x y : S3} (h : y.v ≠ -x.v) (v : E4) : ⟪y.v, ambient x.v y.v v⟫ = 0 := by
  have h1 := one_add_ne h
  rw [ambient_apply, inner_sub_right, inner_smul_right, inner_add_right, real_inner_self_eq_norm_sq,
    y.norm_v, real_inner_comm x.v y.v, one_pow, add_comm ⟪x.v, y.v⟫ 1, div_mul_cancel₀ _ h1, sub_self]

lemma norm_ambient {x y : S3} (h : y.v ≠ -x.v) {v : E4} (hv : ⟪x.v, v⟫ = 0) :
    ‖ambient x.v y.v v‖ = ‖v‖ := by
  have h1 := one_add_ne h
  refine (pow_left_inj₀ (norm_nonneg _) (norm_nonneg _) two_ne_zero).1 ?_
  have h2 : ‖x.v + y.v‖ ^ 2 = 2 * (1 + ⟪x.v, y.v⟫) := by
    rw [@norm_add_sq_real, x.norm_v, y.norm_v]; ring
  rw [ambient_apply, @norm_sub_sq_real, norm_smul, mul_pow, h2, inner_smul_right, inner_add_right,
    real_inner_comm y.v v, real_inner_comm x.v v, hv, Real.norm_eq_abs, sq_abs]
  field_simp
  ring

/-- The transport in the frames. -/
noncomputable def transportIso {x y : S3} (h : y.v ≠ -x.v) : T3 →ₗᵢ[ℝ] T3 where
  toLinearMap := comp y.v ∘ₗ ambient x.v y.v ∘ₗ frame x.v
  norm_map' a := by
    refine (pow_left_inj₀ (norm_nonneg _) (norm_nonneg _) two_ne_zero).1 ?_
    change ‖comp y.v (ambient x.v y.v (frame x.v a))‖ ^ 2 = _
    rw [norm_comp_sq y.norm_v, inner_ambient h, norm_ambient h (inner_frame _ _), norm_frame x.norm_v]
    ring

/-- **Parallel transport** from `x` to `y` along the minimal geodesic, in the frame; the identity if
`y = -x`. -/
noncomputable def transport (y x : S3) : T3 ≃ₗᵢ[ℝ] T3 :=
  if h : ⟪x.v, y.v⟫ = -1 then LinearIsometryEquiv.refl ℝ T3
  else (transportIso fun h1 => h ((inner_eq_neg_one_iff _ _).2 h1)).toLinearIsometryEquiv rfl

lemma transport_apply {x y : S3} (h : y.v ≠ -x.v) (a : T3) :
    transport y x a = comp y.v (ambient x.v y.v (frame x.v a)) := by
  rw [transport, dif_neg fun h1 => h ((inner_eq_neg_one_iff _ _).1 h1)]; rfl

/-- The transported vector, seen in `ℝ⁴`. -/
theorem frame_transport {x y : S3} (h : y.v ≠ -x.v) (a : T3) :
    frame y.v (transport y x a) = ambient x.v y.v (frame x.v a) := by
  rw [transport_apply h, frame_comp y.norm_v, inner_ambient h, zero_smul, sub_zero]

theorem transport_self (x : S3) : transport x x = LinearIsometryEquiv.refl ℝ T3 := by
  have h : x.v ≠ -x.v := fun h => by
    have h1 : x.v = 0 := (self_eq_neg ℝ E4).1 h
    have := x.norm_v
    rw [h1, norm_zero] at this; exact zero_ne_one this
  ext1 a
  rw [transport_apply h, ambient_apply, inner_frame, zero_div, zero_smul, sub_zero,
    comp_frame x.norm_v]; rfl

/-- **The transported vector is parallel** along every curve whose velocity is a multiple of the
gradient of the distance from `x`, in particular along the geodesics from `x`: the derivative in `ℝ⁴`
has no tangential part. -/
theorem transport_parallel (x : S3) (a : T3) {γ : ℝ → S3} {s c : ℝ} (hne : (γ s).v ≠ -x.v)
    (h : FrameVel γ (c • comp (γ s).v (-x.v)) s) :
    ∃ W', HasDerivAt (fun r => frame (γ r).v (transport (γ r) x a)) W' s ∧ comp (γ s).v W' = 0 := by
  set y := (γ s).v
  set v := frame x.v a
  set q := ⟪x.v, y⟫ with hq
  have hxv : ⟪x.v, v⟫ = 0 := inner_frame _ _
  have h1q : 1 + q ≠ 0 := one_add_ne hne
  have hvel : frame y (c • comp y (-x.v)) = c • (q • y - x.v) := by
    rw [map_smul, frame_comp (γ s).norm_v, inner_neg_right, real_inner_comm, ← hq, neg_smul]
    congr 1; abel
  have hd : HasDerivAt (fun r => (γ r).v) (c • (q • y - x.v)) s := by rw [← hvel]; exact h
  have hnear : ∀ᶠ r in nhds s, (γ r).v ≠ -x.v := hd.continuousAt.eventually_ne hne
  have d1 : HasDerivAt (fun r => ⟪(γ r).v, v⟫) (c * (q * ⟪y, v⟫)) s := by
    have := hd.inner ℝ (hasDerivAt_const s v)
    simpa [real_inner_smul_left, inner_sub_left, hxv] using this
  have hxx : ⟪x.v, x.v⟫ = 1 := by rw [real_inner_self_eq_norm_sq, x.norm_v, one_pow]
  have d2 : HasDerivAt (fun r => 1 + ⟪x.v, (γ r).v⟫) (c * (q * q - 1)) s := by
    have := ((hasDerivAt_const s x.v).inner ℝ hd).const_add 1
    simpa [inner_smul_right, inner_sub_right, hxx, ← hq] using this
  have d3 := ((d1.div d2 h1q).smul (hd.const_add x.v)).const_sub v
  refine ⟨_, d3.congr_of_eventuallyEq ?_, ?_⟩
  · filter_upwards [hnear] with r hr
    rw [frame_transport hr]; rfl
  · set k := ⟪y, v⟫ / (1 + q) with hk
    have e : -((((fun r => ⟪(γ r).v, v⟫) / fun r => 1 + ⟪x.v, (γ r).v⟫) s) • c • (q • y - x.v)
        + ((c * (q * ⟪y, v⟫) * (1 + ⟪x.v, (γ s).v⟫) - ⟪(γ s).v, v⟫ * (c * (q * q - 1)))
          / (1 + ⟪x.v, (γ s).v⟫) ^ 2) • (x.v + (γ s).v)) = (-(c * k * (1 + q))) • y := by
      change -(k • c • (q • y - x.v) + ((c * (q * ⟪y, v⟫) * (1 + q) - ⟪y, v⟫ * (c * (q * q - 1)))
          / (1 + q) ^ 2) • (x.v + y)) = _
      have e1 : (c * (q * ⟪y, v⟫) * (1 + q) - ⟪y, v⟫ * (c * (q * q - 1))) / (1 + q) ^ 2 = c * k := by
        rw [hk]; field_simp; ring
      rw [e1]; module
    rw [e, map_smul, comp_self, smul_zero]

end QOU.FluidDynamics.S3
