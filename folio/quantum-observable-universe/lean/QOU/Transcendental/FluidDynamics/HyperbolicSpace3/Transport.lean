import QOU.Transcendental.FluidDynamics.HyperbolicSpace3.Metric
import Mathlib.Analysis.InnerProductSpace.PiL2
import Mathlib.Analysis.InnerProductSpace.Calculus
import Mathlib.Analysis.InnerProductSpace.Projection.Reflection
import Mathlib.Analysis.SpecialFunctions.Log.Deriv
import Mathlib.Analysis.SpecialFunctions.Sqrt

/-!
# Parallel transport and the gradient of the distance in hyperbolic 3-space

Tangent vectors of the upper half-space are read in the orthonormal frame `t ∂₁, t ∂₂, t ∂₃`, so a
vector is an element of `ℝ³`. A curve has frame velocity `u` when its coordinates have the derivative
`t u` (`FrameVel`).

* `gradDist x y`: the gradient of `d(x, ·)` at `y`. It is a unit vector (`norm_gradDist`), and the
  derivative of `d(x, γ)` along a curve is its inner product with the velocity (`hasDerivAt_dist`).
* `covDeriv u w w' = w' + ⟪u, w⟫ e - ⟪e, w⟫ u`, `e` the vertical unit vector: the Levi-Civita
  derivative, in the frame, of a field `w` along a curve of velocity `u`. It is metric
  (`covDeriv_metric`), and for constant `u`, `w` its antisymmetric part `⟪e, u⟫ w - ⟪e, w⟫ u` is the
  bracket of the frame fields, `[t∂₃, t∂ᵢ] = t∂ᵢ`, so it has no torsion (`covDeriv_torsion`).
* `transport y x`: the parallel transport from `x` to `y` along the geodesic, the product of two
  half-turns, hence a rotation. `transport_parallel`: along every curve that leaves `x` in the
  direction of the gradient of the distance, thus along the geodesic, the transported vector has
  covariant derivative `0`.

-- Ref: [0406276v1] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in
--   hyperbolic 3-space*.
-/

set_option autoImplicit false

open Real

namespace QOU.FluidDynamics.H3

/-- `ℝ³`, the tangent space in the frame. -/
abbrev T3 := EuclideanSpace ℝ (Fin 3)

local notation "⟪" x ", " y "⟫" => inner ℝ x y

/-- The vertical unit vector. -/
noncomputable def e : T3 := !₂[0, 0, 1]

/-- The point as a vector of `ℝ³`. -/
noncomputable def pos' (p : H3) : T3 := !₂[p.z.re, p.z.im, p.t]

lemma norm_e : ‖e‖ = 1 := by simp [e, EuclideanSpace.norm_eq, Fin.sum_univ_three]

lemma inner_ee : ⟪e, e⟫ = 1 := by rw [real_inner_self_eq_norm_sq, norm_e, one_pow]

lemma inner_e_pos (p : H3) : ⟪e, pos' p⟫ = p.t := by
  simp [e, pos', PiLp.inner_apply, Fin.sum_univ_three]

lemma norm_pos_sub (p q : H3) :
    ‖pos' q - pos' p‖ ^ 2 = ‖p.z - q.z‖ ^ 2 + (p.t - q.t) ^ 2 := by
  rw [EuclideanSpace.norm_sq_eq, Fin.sum_univ_three, Complex.sq_norm, Complex.normSq_apply]
  simp [pos']; ring

/-- The axis of the rotation from `x` to `y`: half way between the directions at the two ends. -/
noncomputable def axis (x y : H3) : T3 := pos' y - pos' x + (2 * x.t) • e

lemma inner_e_axis (x y : H3) : ⟪e, axis x y⟫ = x.t + y.t := by
  rw [axis, inner_add_right, inner_sub_right, inner_smul_right, inner_e_pos, inner_e_pos, inner_ee]
  ring

lemma axis_ne_zero (x y : H3) : axis x y ≠ 0 := fun h => by
  have h1 := inner_e_axis x y
  have := x.pos
  have := y.pos
  rw [h, inner_zero_right] at h1; linarith

lemma cosh_dist_axis (x y : H3) :
    cosh (dist x y) = ‖axis x y‖ ^ 2 / (2 * x.t * y.t) - 1 := by
  have hx := x.pos
  have hy := y.pos
  have h1 : ‖axis x y‖ ^ 2 = ‖pos' y - pos' x‖ ^ 2 + 4 * x.t * y.t := by
    rw [axis, @norm_add_sq_real, inner_smul_right, real_inner_comm, inner_sub_right, inner_e_pos,
      inner_e_pos, norm_smul, norm_e, Real.norm_eq_abs, mul_one, sq_abs]
    ring
  rw [cosh_dist, ← norm_pos_sub, h1]
  field_simp
  ring

/-! ### The gradient of the distance -/

/-- The gradient of `cosh d(x, ·)` at `y`. -/
noncomputable def gradCosh (x y : H3) : T3 :=
  x.t⁻¹ • (axis x y - (‖axis x y‖ ^ 2 / (2 * y.t)) • e)

/-- The gradient of `d(x, ·)` at `y`. -/
noncomputable def gradDist (x y : H3) : T3 := ‖gradCosh x y‖⁻¹ • gradCosh x y

lemma norm_gradCosh (x y : H3) : ‖gradCosh x y‖ = sinh (dist x y) := by
  have hx := x.pos
  have hy := y.pos
  have h : ‖gradCosh x y‖ ^ 2 = sinh (dist x y) ^ 2 := by
    rw [sinh_sq, cosh_dist_axis, gradCosh, norm_smul, mul_pow, @norm_sub_sq_real, inner_smul_right,
      real_inner_comm, inner_e_axis, norm_smul, norm_e, Real.norm_eq_abs, Real.norm_eq_abs, mul_one,
      sq_abs, sq_abs]
    field_simp
    ring
  exact (pow_left_inj₀ (norm_nonneg _) (sinh_nonneg_iff.2 dist_nonneg) two_ne_zero).1 h

theorem norm_gradDist {x y : H3} (h : x ≠ y) : ‖gradDist x y‖ = 1 := by
  have : ‖gradCosh x y‖ ≠ 0 := by
    rw [norm_gradCosh]; exact (sinh_pos_iff.2 (dist_pos.2 h)).ne'
  rw [gradDist, norm_smul, norm_inv, norm_norm, inv_mul_cancel₀ this]

/-- The curve `γ` has the frame velocity `u` at the time `s`. -/
def FrameVel (γ : ℝ → H3) (u : T3) (s : ℝ) : Prop :=
  HasDerivAt (fun r => pos' (γ r)) ((γ s).t • u) s

variable {γ : ℝ → H3} {u : T3} {s : ℝ}

lemma FrameVel.height (h : FrameVel γ u s) :
    HasDerivAt (fun r => (γ r).t) ((γ s).t * ⟪e, u⟫) s := by
  have h1 := (hasDerivAt_const s e).inner ℝ h
  simp only [inner_zero_left, add_zero, inner_smul_right, inner_e_pos] at h1
  exact h1

lemma FrameVel.axis (h : FrameVel γ u s) (x : H3) :
    HasDerivAt (fun r => axis x (γ r)) ((γ s).t • u) s :=
  (h.sub_const _).add_const _

lemma FrameVel.normSq (h : FrameVel γ u s) (x : H3) :
    HasDerivAt (fun r => ‖H3.axis x (γ r)‖ ^ 2) (2 * (γ s).t * ⟪H3.axis x (γ s), u⟫) s := by
  have h1 := (h.axis x).norm_sq
  rw [inner_smul_right, ← mul_assoc] at h1
  exact h1

lemma FrameVel.cosh_dist (h : FrameVel γ u s) (x : H3) :
    HasDerivAt (fun r => cosh (dist x (γ r))) ⟪gradCosh x (γ s), u⟫ s := by
  have hx := x.pos
  have hy := (γ s).pos
  simp only [cosh_dist_axis]
  have h1 := ((h.normSq x).div (h.height.const_mul (2 * x.t)) (by positivity)).sub_const 1
  convert h1 using 1
  rw [gradCosh, real_inner_smul_left, inner_sub_left, real_inner_smul_left]
  field_simp

/-- **`gradDist` is the gradient of the distance.** -/
theorem hasDerivAt_dist (h : FrameVel γ u s) {x : H3} (hne : x ≠ γ s) :
    HasDerivAt (fun r => dist x (γ r)) ⟪gradDist x (γ s), u⟫ s := by
  have hd : 0 < dist x (γ s) := dist_pos.2 hne
  have hs : 0 < sinh (dist x (γ s)) := sinh_pos_iff.2 hd
  have e1 : ∀ r, dist x (γ r)
      = log (cosh (dist x (γ r)) + √(cosh (dist x (γ r)) ^ 2 - 1)) := fun r => by
    rw [← sinh_sq, sqrt_sq (sinh_nonneg_iff.2 dist_nonneg), cosh_add_sinh, log_exp]
  have hc := h.cosh_dist x
  have hsq : cosh (dist x (γ s)) ^ 2 - 1 = sinh (dist x (γ s)) ^ 2 := (sinh_sq _).symm
  have h1 : HasDerivAt (fun r => cosh (dist x (γ r)) ^ 2 - 1)
      (2 * cosh (dist x (γ s)) * ⟪gradCosh x (γ s), u⟫) s := by
    simpa using (hc.pow 2).sub_const 1
  have h2 := h1.sqrt (by rw [hsq]; positivity)
  have hcs := cosh_add_sinh (dist x (γ s))
  have h3 := (hc.add h2).log (by
    simp only [Pi.add_apply]
    rw [hsq, sqrt_sq hs.le, hcs]; exact (exp_pos _).ne')
  have h4 : (fun r => dist x (γ r)) = fun r => log ((fun r => cosh (dist x (γ r))) r
      + (fun r => √(cosh (dist x (γ r)) ^ 2 - 1)) r) := funext e1
  rw [h4]
  convert h3 using 1
  simp only [Pi.add_apply]
  rw [hsq, sqrt_sq hs.le, gradDist, real_inner_smul_left, norm_gradCosh]
  have hcp := cosh_pos (dist x (γ s))
  field_simp
  ring

/-! ### The covariant derivative and parallel transport -/

/-- The covariant derivative, in the frame, of a field with value `w` and derivative `w'` along a
curve of frame velocity `u`. -/
noncomputable def covDeriv (u w w' : T3) : T3 := w' + ⟪u, w⟫ • e - ⟪e, w⟫ • u

/-- The connection is metric. -/
theorem covDeriv_metric (u a a' b b' : T3) :
    ⟪covDeriv u a a', b⟫ + ⟪a, covDeriv u b b'⟫ = ⟪a', b⟫ + ⟪a, b'⟫ := by
  simp only [covDeriv, inner_add_left, inner_sub_left, inner_add_right, inner_sub_right,
    inner_smul_right, real_inner_smul_left]
  rw [real_inner_comm a e, real_inner_comm a u]; ring

/-- The connection has no torsion: on frame fields its antisymmetric part is the bracket. -/
theorem covDeriv_torsion (u w : T3) :
    covDeriv u w 0 - covDeriv w u 0 = ⟪e, u⟫ • w - ⟪e, w⟫ • u := by
  rw [covDeriv, covDeriv, real_inner_comm]; abel

/-- **Parallel transport** from `x` to `y` along the geodesic, in the frame. -/
noncomputable def transport (y x : H3) : T3 ≃ₗᵢ[ℝ] T3 :=
  (Submodule.reflection (Submodule.span ℝ {e})).trans
    (Submodule.reflection (Submodule.span ℝ {axis x y}))

/-- The half-turn about `e`. -/
noncomputable def flip (v : T3) : T3 := (2 * ⟪e, v⟫) • e - v

lemma transport_apply (y x : H3) (v : T3) :
    transport y x v = (2 * ⟪axis x y, flip v⟫ / ‖axis x y‖ ^ 2) • axis x y - flip v := by
  have h1 : Submodule.reflection (Submodule.span ℝ {e}) v = flip v := by
    rw [Submodule.reflection_singleton_apply, norm_e, flip]
    simp [two_mul, two_smul, add_smul]
  rw [transport, LinearIsometryEquiv.trans_apply, h1, Submodule.reflection_singleton_apply,
    ← Nat.cast_smul_eq_nsmul ℝ, smul_smul, mul_div_assoc]
  norm_num

theorem transport_self (x : H3) : transport x x = LinearIsometryEquiv.refl ℝ T3 := by
  ext1 v
  have hx := x.pos
  have ha : axis x x = (2 * x.t) • e := by rw [axis, sub_self, zero_add]
  rw [transport_apply, ha, norm_smul, norm_e, real_inner_smul_left, smul_smul, flip, inner_sub_right,
    inner_smul_right, inner_ee, Real.norm_eq_abs, mul_pow, sq_abs, LinearIsometryEquiv.coe_refl,
    id_eq, one_pow, mul_one, mul_one]
  have : 2 * (2 * x.t * (2 * ⟪e, v⟫ * 1 - ⟪e, v⟫)) / (2 * x.t) ^ 2 * (2 * x.t) = 2 * ⟪e, v⟫ := by
    field_simp; ring
  rw [mul_one] at this
  rw [this]; abel

/-- **The transported vector is parallel** along every curve whose velocity is a multiple of the
gradient of the distance from `x`, in particular along the geodesics from `x`. -/
theorem transport_parallel (x : H3) (v : T3) {c : ℝ}
    (h : FrameVel γ (c • gradCosh x (γ s)) s) :
    ∃ w', HasDerivAt (fun r => transport (γ r) x v) w' s ∧
      covDeriv (c • gradCosh x (γ s)) (transport (γ s) x v) w' = 0 := by
  have hx := x.pos
  have hy := (γ s).pos
  set m := H3.axis x (γ s) with hm
  set τ := (γ s).t
  set N := ‖m‖ ^ 2 with hN
  have hNpos : 0 < N := by
    have := norm_pos_iff.2 (axis_ne_zero x (γ s)); positivity
  set f := flip v
  have hu : c • gradCosh x (γ s) = (c / x.t) • (m - (N / (2 * τ)) • e) := by
    rw [gradCosh, smul_smul, div_eq_mul_inv c]
  have hem : ⟪e, m⟫ = x.t + τ := inner_e_axis x (γ s)
  have hmm : ⟪m, m⟫ = N := real_inner_self_eq_norm_sq m
  have h1 := h.axis x
  have h2 := h.normSq x
  have h3 : HasDerivAt (fun r => ⟪H3.axis x (γ r), f⟫) ⟪τ • (c • gradCosh x (γ s)), f⟫ s := by
    simpa using h1.inner ℝ (hasDerivAt_const s f)
  have h4 := ((((h3.const_mul 2).div h2 hNpos.ne').smul h1).sub_const f)
  simp only [transport_apply]
  refine ⟨_, h4, ?_⟩
  change covDeriv _ _ ((2 * ⟪m, f⟫ / N) • τ • (c • gradCosh x (γ s)) + ((2 * ⟪τ • (c • gradCosh x (γ s)), f⟫ * N
    - 2 * ⟪m, f⟫ * (2 * τ * ⟪m, c • gradCosh x (γ s)⟫)) / N ^ 2) • m) = 0
  rw [covDeriv, hu]
  simp only [← hm, ← hN, inner_sub_right, inner_smul_right, real_inner_smul_left, inner_sub_left, hmm, hem]
  have h5 : ⟪m, e⟫ = x.t + τ := by rw [real_inner_comm]; exact hem
  simp only [h5]
  generalize ⟪m, f⟫ = μ
  generalize ⟪e, f⟫ = β
  match_scalars <;> field_simp <;> ring

end QOU.FluidDynamics.H3
