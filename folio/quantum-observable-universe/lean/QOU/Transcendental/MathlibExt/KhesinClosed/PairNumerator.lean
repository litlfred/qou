import QOU.Transcendental.MathlibExt.KhesinClosed.ClosestLower

/-!
# The volume spanned by the difference of two curves and their velocities

Upper bounds for `det (u - v, u', v')` for two curves with velocities close to `p` and `q`, near a
closest pair of points. For times with the same sign (`det_same`) the bound uses the cross product
of the difference `y` at equal times with its derivative, which is small as well (`cross_growth`).

Archimedean step: T2 det_same
-/

set_option autoImplicit false

namespace MathlibExt.KhesinClosed

open QOU.FluidDynamics.KhesinHelicityR3

local infixl:74 " ⨯₃ " => crossProduct

lemma norm_cross_le (a b : E3) : ‖a ⨯₃ b‖ ≤ 2 * (‖a‖ * ‖b‖) := by
  have h : ∀ i j, |a i * b j| ≤ ‖a‖ * ‖b‖ := fun i j => by
    rw [abs_mul]
    exact mul_le_mul (norm_le_pi_norm a i) (norm_le_pi_norm b j) (abs_nonneg _) (norm_nonneg _)
  refine (pi_norm_le_iff_of_nonneg (by positivity)).2 fun i => ?_
  rw [Real.norm_eq_abs]
  fin_cases i <;> simp only [cross_apply, Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk,
    Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val] <;>
    refine (abs_sub _ _).trans ?_
  · linarith [h 1 2, h 2 1]
  · linarith [h 2 0, h 0 2]
  · linarith [h 0 1, h 1 0]

lemma abs_det3_le (a b c : E3) : |det3 a b c| ≤ 3 * (‖a ⨯₃ b‖ * ‖c‖) := by
  have h : ∀ i, |(a ⨯₃ b) i * c i| ≤ ‖a ⨯₃ b‖ * ‖c‖ := fun i => by
    rw [abs_mul]
    exact mul_le_mul (norm_le_pi_norm (a ⨯₃ b) i) (norm_le_pi_norm c i) (abs_nonneg _)
      (norm_nonneg _)
  have e : det3 a b c = (a ⨯₃ b) 0 * c 0 + (a ⨯₃ b) 1 * c 1 + (a ⨯₃ b) 2 * c 2 := by
    simp [det3_expand, cross_apply]; ring
  rw [e]
  refine (abs_add_three _ _ _).trans ?_
  linarith [h 0, h 1, h 2]

lemma abs_det3_le' (a b c : E3) : |det3 a b c| ≤ 6 * (‖a‖ * ‖b‖ * ‖c‖) := by
  refine (abs_det3_le a b c).trans ?_
  have := mul_le_mul_of_nonneg_right (norm_cross_le a b) (norm_nonneg c)
  linarith

/-- The cross product of `y` and `y'`, if `y` is close to `z + τ k` and `y'` to `k`. -/
theorem cross_growth {z k y y' : E3} {C τ : ℝ} (hC : 1 ≤ C) (hτ : |τ| ≤ 1)
    (h1 : ‖y - z - τ • k‖ ≤ C * τ ^ 2 * (‖z‖ + ‖k‖)) (h2 : ‖y' - k‖ ≤ C * |τ| * (‖z‖ + ‖k‖)) :
    ‖y ⨯₃ y'‖ ≤ 2 * (‖z‖ * ‖k‖) +
      8 * C ^ 2 * (|τ| * (‖z‖ + ‖k‖) * (‖z‖ + ‖k‖ * |τ|)) := by
  set e₁ := y - z - τ • k with he₁
  set e₂ := y' - k with he₂
  set d := ‖z‖
  set κ := ‖k‖
  have hd : 0 ≤ d := norm_nonneg _
  have hκ : 0 ≤ κ := norm_nonneg _
  have ht := abs_nonneg τ
  have e : y ⨯₃ y' = z ⨯₃ k + z ⨯₃ e₂ + τ • (k ⨯₃ e₂) + e₁ ⨯₃ y' := by
    have a1 : y = z + τ • k + e₁ := by rw [he₁]; abel
    have a2 : y' = k + e₂ := by rw [he₂]; abel
    have a3 : y ⨯₃ y' = (z + τ • k) ⨯₃ (k + e₂) + e₁ ⨯₃ y' := by
      conv_lhs => rw [a1]
      rw [map_add, LinearMap.add_apply, ← a2]
    rw [a3]
    simp only [map_add, map_smul, LinearMap.add_apply, LinearMap.smul_apply, cross_self, smul_zero,
      add_zero]
    abel
  have m0 : |τ| * (d + κ) ≤ d + κ * |τ| := by nlinarith
  have h3 : ‖y'‖ ≤ κ + C * |τ| * (d + κ) := by
    calc ‖y'‖ = ‖k + e₂‖ := by rw [he₂]; congr 1; abel
      _ ≤ _ := (norm_add_le _ _).trans (by gcongr)
  have hτ2 : τ ^ 2 = |τ| * |τ| := by rw [← sq_abs, pow_two]
  have C1 : C ≤ C ^ 2 := by nlinarith
  have hP : 0 ≤ |τ| * (d + κ) := by positivity
  have b1 := norm_cross_le z k
  have b2 : ‖z ⨯₃ e₂‖ ≤ 2 * C ^ 2 * (|τ| * (d + κ) * d) := by
    calc _ ≤ 2 * (d * (C * |τ| * (d + κ))) := (norm_cross_le _ _).trans (by gcongr)
      _ = 2 * C * (|τ| * (d + κ) * d) := by ring
      _ ≤ _ := by gcongr
  have b3 : ‖τ • (k ⨯₃ e₂)‖ ≤ 2 * C ^ 2 * (|τ| * (d + κ) * (κ * |τ|)) := by
    rw [norm_smul, Real.norm_eq_abs]
    calc _ ≤ |τ| * (2 * (κ * (C * |τ| * (d + κ)))) := by
          gcongr; exact (norm_cross_le _ _).trans (by gcongr)
      _ = 2 * C * (|τ| * (d + κ) * (κ * |τ|)) := by ring
      _ ≤ _ := by gcongr
  have b4 : ‖e₁ ⨯₃ y'‖ ≤ 4 * C ^ 2 * (|τ| * (d + κ) * (d + κ * |τ|)) := by
    calc _ ≤ 2 * (C * τ ^ 2 * (d + κ) * (κ + C * |τ| * (d + κ))) :=
          (norm_cross_le _ _).trans (by gcongr)
      _ = 2 * C * (|τ| * (d + κ) * (κ * |τ| + C * |τ| * (|τ| * (d + κ)))) := by rw [hτ2]; ring
      _ ≤ 2 * C * (|τ| * (d + κ) * (C * (d + κ * |τ|) + C * 1 * (d + κ * |τ|))) := by
          have b5 : κ * |τ| ≤ C * (d + κ * |τ|) := by nlinarith [mul_nonneg hκ ht]
          gcongr
      _ = _ := by ring
  rw [e]
  refine (norm_add_le _ _).trans (le_trans (add_le_add ((norm_add_le _ _).trans
    (add_le_add ((norm_add_le _ _).trans (add_le_add b1 b2)) b3)) b4) ?_)
  have hC2 : 0 ≤ C ^ 2 * (|τ| * (d + κ) * (d + κ * |τ|)) := by positivity
  nlinarith

/-- Times with the same sign: `w = y + a u' + O(a²)` and `u' = v' + y' + O(a)`. -/
theorem det_same {w y y' u' v' : E3} {a K : ℝ} (hK : 1 ≤ K)
    (h1 : ‖w - y - a • u'‖ ≤ K * a ^ 2) (h2 : ‖u' - v' - y'‖ ≤ K * |a|) (hv : ‖v'‖ ≤ K) :
    |det3 w u' v'| ≤ 12 * K ^ 3 * (‖y ⨯₃ y'‖ + |a| * ‖y‖ + a ^ 2 * ‖y'‖ + |a| ^ 3) := by
  set e := w - y - a • u' with he
  set f := u' - v' - y' with hf
  have ex : det3 w u' v' = det3 y y' v' + det3 y f v' + det3 e (y' + f) v' := by
    have a1 : w = y + a • (v' + y' + f) + e := by rw [he, hf]; abel_nf
    have a2 : u' = v' + y' + f := by rw [hf]; abel
    rw [a1]; conv_lhs => rw [a2]
    simp only [det3_expand, Pi.add_apply, Pi.smul_apply, smul_eq_mul]
    ring
  have hK0 : 0 ≤ K := by linarith
  have hKK : K ≤ K ^ 3 := by nlinarith [mul_nonneg hK0 hK0]
  have hKK' : K ^ 2 ≤ K ^ 3 := by nlinarith [mul_nonneg hK0 hK0]
  have b1 : |det3 y y' v'| ≤ 12 * K ^ 3 * ‖y ⨯₃ y'‖ := by
    calc _ ≤ 3 * (‖y ⨯₃ y'‖ * K) := (abs_det3_le _ _ _).trans (by gcongr)
      _ = 3 * K * ‖y ⨯₃ y'‖ := by ring
      _ ≤ 12 * K ^ 3 * ‖y ⨯₃ y'‖ := by gcongr; norm_num
  have b2 : |det3 y f v'| ≤ 12 * K ^ 3 * (|a| * ‖y‖) := by
    calc _ ≤ 6 * (‖y‖ * (K * |a|) * K) := (abs_det3_le' _ _ _).trans (by gcongr)
      _ = 6 * K ^ 2 * (|a| * ‖y‖) := by ring
      _ ≤ _ := by gcongr; norm_num
  have b3 : |det3 e (y' + f) v'| ≤ 12 * K ^ 3 * (a ^ 2 * ‖y'‖ + |a| ^ 3) := by
    calc _ ≤ 6 * (K * a ^ 2 * (‖y'‖ + K * |a|) * K) :=
          (abs_det3_le' _ _ _).trans (by gcongr; exact (norm_add_le _ _).trans (by gcongr))
      _ ≤ 6 * (K * a ^ 2 * (K * ‖y'‖ + K * |a|) * K) := by
          gcongr; exact le_mul_of_one_le_left (norm_nonneg _) hK
      _ = 6 * K ^ 3 * (a ^ 2 * ‖y'‖ + |a| ^ 3) := by rw [← sq_abs a]; ring
      _ ≤ _ := by gcongr; norm_num
  rw [ex]
  refine (abs_add_three _ _ _).trans ?_
  linarith

/-- Times with opposite signs: `w = z + σ p - τ q + O(ρ²)`, `u' = p + O(ρ)` and `v' = q + O(ρ)`. -/
theorem det_other {w z p q u' v' : E3} {σ τ K ρ : ℝ} (hK : 1 ≤ K) (hσ : |σ| ≤ ρ) (hτ : |τ| ≤ ρ)
    (h1 : ‖w - (z + (σ • p - τ • q))‖ ≤ K * ρ ^ 2) (h2 : ‖u' - p‖ ≤ K * ρ) (h3 : ‖v' - q‖ ≤ K * ρ)
    (hp : ‖p‖ ≤ K) (hq : ‖q‖ ≤ K) (hu : ‖u'‖ ≤ K) (hv : ‖v'‖ ≤ K) :
    |det3 w u' v'| ≤ 36 * K ^ 3 * (‖z‖ + ρ ^ 2) := by
  set e := w - (z + (σ • p - τ • q)) with he
  set f := u' - p with hf
  set g := v' - q with hg
  have hρ : 0 ≤ ρ := (abs_nonneg _).trans hσ
  have ex : det3 w u' v' = det3 z u' v' + σ * det3 p f v' - τ * det3 q u' g + det3 e u' v' := by
    have a1 : w = z + (σ • (u' - f) - τ • (v' - g)) + e := by rw [he, hf, hg]; abel_nf
    have a2 : p = u' - f := by rw [hf]; abel
    have a3 : q = v' - g := by rw [hg]; abel
    rw [a1, a2, a3]
    simp only [det3_expand, Pi.add_apply, Pi.smul_apply, Pi.sub_apply, smul_eq_mul]
    ring
  have hK0 : 0 ≤ K := by linarith
  have hKK' : K ^ 2 ≤ K ^ 3 := by nlinarith [mul_nonneg hK0 hK0]
  have b1 : |det3 z u' v'| ≤ 36 * K ^ 3 * ‖z‖ := by
    calc _ ≤ 6 * (‖z‖ * K * K) := (abs_det3_le' _ _ _).trans (by gcongr)
      _ = 6 * K ^ 2 * ‖z‖ := by ring
      _ ≤ _ := by gcongr; norm_num
  have b2 : |σ * det3 p f v'| ≤ 6 * K ^ 3 * ρ ^ 2 := by
    rw [abs_mul]
    calc _ ≤ ρ * (6 * (K * (K * ρ) * K)) := by gcongr; exact (abs_det3_le' _ _ _).trans (by gcongr)
      _ = _ := by ring
  have b3 : |τ * det3 q u' g| ≤ 6 * K ^ 3 * ρ ^ 2 := by
    rw [abs_mul]
    calc _ ≤ ρ * (6 * (K * K * (K * ρ))) := by gcongr; exact (abs_det3_le' _ _ _).trans (by gcongr)
      _ = _ := by ring
  have b4 : |det3 e u' v'| ≤ 6 * K ^ 3 * ρ ^ 2 := by
    calc _ ≤ 6 * (K * ρ ^ 2 * K * K) := (abs_det3_le' _ _ _).trans (by gcongr)
      _ = _ := by ring
  rw [ex]
  have := abs_add_le (det3 z u' v' + σ * det3 p f v' - τ * det3 q u' g) (det3 e u' v')
  have := abs_sub (det3 z u' v' + σ * det3 p f v') (τ * det3 q u' g)
  have := abs_add_le (det3 z u' v') (σ * det3 p f v')
  have : 0 ≤ K ^ 3 * ρ ^ 2 := by positivity
  linarith

end MathlibExt.KhesinClosed
