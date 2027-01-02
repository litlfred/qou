import QOU.Transcendental.FccMadelung.SurfaceNearField
import Mathlib.MeasureTheory.Integral.Prod
import Mathlib.MeasureTheory.Group.Integral

/-!
# Far field of the surface layer (bean qou-5m3s)

The ball-averaged kernel `K_D` is `1/D²`-Lipschitz and at most `3/(2D)`. For a finite family of
patches `h_j`, each supported in a ball of radius `ρ₀` about `c_j`, the smoothed energy of
`∑ h_j` is at most `(∑‖h_j‖₁)² · 2ρ₀/D² + (∑|∫h_j|)² · 3/(2D)`: each pair is the point interaction of
its charges up to the Lipschitz error. No measured value appears.

Archimedean step: T3 far_field
-/

open Real MeasureTheory Set
namespace QOU.FccMadelung

open QOU.Nuclear.FccBallCoulombLimit.Newton

set_option maxHeartbeats 16000000 in
theorem far_field {ι : Type*} (J : Finset ι) (D ρ0 : ℝ) (hD : 0 < D) (hρ0 : 0 ≤ ρ0)
    (hj : ι → E3 → ℝ) (hint : ∀ j, Integrable (hj j)) (c : ι → E3)
    (hsupp : ∀ j x, hj j x ≠ 0 → ‖x - c j‖ ≤ ρ0) :
    |∫ p : E3 × E3, (∑ j ∈ J, hj j p.1) * (∑ k ∈ J, hj k p.2) * kAvg D ‖p.1 - p.2‖ ∂(volume.prod volume)| ≤
      (∑ j ∈ J, ∫ x, |hj j x|) ^ 2 * (2 * ρ0 / D ^ 2) +
        (∑ j ∈ J, |∫ x, hj j x|) ^ 2 * (3 / (2 * D)) := by
  have kAvg_lip : ∀ (D r s : ℝ) (hD : 0 < D) (hr : 0 ≤ r) (hs : 0 ≤ s), |kAvg D r - kAvg D s| ≤ |r - s| / D ^ 2 ∧ 0 ≤ kAvg D r ∧ kAvg D r ≤ 3 / (2 * D) := by
    intro D r s hD hr hs
    have hpi := Real.pi_pos
    have hV : 0 < D ^ 3 * (π * 4 / 3) := by positivity
    -- one-sided bound for a ≤ b
    have one : ∀ a b, 0 ≤ a → a ≤ b → 0 ≤ ballPotential D a - ballPotential D b ∧
        ballPotential D a - ballPotential D b ≤ 4 * π * D / 3 * (b - a) := by
      have pin : ∀ x, x ≤ D → ballPotential D x = 2 * π * (D ^ 2 - x ^ 2 / 3) := fun x hx => by
        simp [ballPotential, hx]
      have pout : ∀ x, D ≤ x → ballPotential D x = 4 * π * D ^ 3 / (3 * x) := fun x hx => by
        rcases eq_or_lt_of_le hx with h | h
        · subst h; simp [ballPotential]; field_simp; ring
        · simp [ballPotential, not_le.2 h]
      have bin : ∀ a b, 0 ≤ a → a ≤ b → b ≤ D → 0 ≤ ballPotential D a - ballPotential D b ∧
          ballPotential D a - ballPotential D b ≤ 4 * π * D / 3 * (b - a) := by
        intro a b ha hab hb
        rw [pin a (hab.trans hb), pin b hb]
        have e : 2 * π * (D ^ 2 - a ^ 2 / 3) - 2 * π * (D ^ 2 - b ^ 2 / 3) = 2 * π / 3 * (b - a) * (b + a) := by ring
        rw [e]
        have h1 : 0 ≤ b - a := by linarith
        constructor
        · have : 0 ≤ b + a := by linarith
          positivity
        · have : 2 * π / 3 * (b - a) * (b + a) ≤ 2 * π / 3 * (b - a) * (2 * D) :=
            mul_le_mul_of_nonneg_left (by linarith) (by positivity)
          linarith
      have bout : ∀ a b, D ≤ a → a ≤ b → 0 ≤ ballPotential D a - ballPotential D b ∧
          ballPotential D a - ballPotential D b ≤ 4 * π * D / 3 * (b - a) := by
        intro a b ha hab
        have ha0 : 0 < a := lt_of_lt_of_le hD ha
        have hb0 : 0 < b := lt_of_lt_of_le ha0 hab
        rw [pout a ha, pout b (ha.trans hab)]
        have e : 4 * π * D ^ 3 / (3 * a) - 4 * π * D ^ 3 / (3 * b) = 4 * π * D / 3 * (b - a) * (D ^ 2 / (a * b)) := by
          field_simp
        rw [e]
        have h1 : 0 ≤ b - a := by linarith
        have h2 : D ^ 2 / (a * b) ≤ 1 := by
          rw [div_le_one (by positivity)]; nlinarith
        constructor
        · positivity
        · have := mul_le_mul_of_nonneg_left h2 (by positivity : 0 ≤ 4 * π * D / 3 * (b - a))
          linarith
      intro a b ha hab
      rcases le_total b D with hb | hb
      · exact bin a b ha hab hb
      rcases le_total a D with ha' | ha'
      · obtain ⟨x1, x2⟩ := bin a D ha ha' le_rfl
        obtain ⟨y1, y2⟩ := bout D b le_rfl hb
        constructor <;> nlinarith
      · exact bout a b ha' hab
    have hbd : ∀ x, 0 ≤ x → 0 ≤ ballPotential D x ∧ ballPotential D x ≤ 2 * π * D ^ 2 := by
      intro x hx
      have z : ballPotential D 0 = 2 * π * D ^ 2 := by simp [ballPotential, hD.le]
      obtain ⟨u1, _⟩ := one 0 x le_rfl hx
      refine ⟨?_, by linarith⟩
      obtain ⟨v1, _⟩ := one x (x + D + 1) hx (by linarith)
      have : 0 < ballPotential D (x + D + 1) := by
        simp only [ballPotential, if_neg (by linarith : ¬ (x + D + 1 ≤ D))]; positivity
      linarith
    unfold kAvg
    refine ⟨?_, div_nonneg (hbd r hr).1 hV.le, ?_⟩
    · rw [← sub_div, abs_div, abs_of_pos hV, div_le_div_iff₀ hV (by positivity)]
      rcases le_total r s with h | h
      · obtain ⟨a1, a2⟩ := one r s hr h
        rw [abs_of_nonneg a1, abs_of_nonpos (by linarith : r - s ≤ 0)]
        have : 4 * π * D / 3 * (s - r) * D ^ 2 = -(r - s) * (D ^ 3 * (π * 4 / 3)) := by ring
        nlinarith [pow_pos hD 2]
      · obtain ⟨a1, a2⟩ := one s r hs h
        rw [abs_of_nonpos (by linarith : ballPotential D r - ballPotential D s ≤ 0), abs_of_nonneg (by linarith : 0 ≤ r - s)]
        have : 4 * π * D / 3 * (r - s) * D ^ 2 = (r - s) * (D ^ 3 * (π * 4 / 3)) := by ring
        nlinarith [pow_pos hD 2]
    · rw [div_le_div_iff₀ hV (by positivity)]
      have := (hbd r hr).2
      nlinarith [pow_pos hD 2]
  have patch_taylor : ∀ (D : ℝ) (hD : 0 < D) (f g : E3 → ℝ) (hf : Integrable f) (hg : Integrable g) (c1 c2 : E3) (ρ1 ρ2 : ℝ) (hfs : ∀ x, f x ≠ 0 → ‖x - c1‖ ≤ ρ1) (hgs : ∀ y, g y ≠ 0 → ‖y - c2‖ ≤ ρ2), Integrable (fun p : E3 × E3 => f p.1 * g p.2 * kAvg D ‖p.1 - p.2‖) (volume.prod volume) ∧ |∫ p, f p.1 * g p.2 * kAvg D ‖p.1 - p.2‖ ∂(volume.prod volume) - (∫ x, f x) * (∫ y, g y) * kAvg D ‖c1 - c2‖| ≤ (∫ x, |f x|) * (∫ y, |g y|) * ((ρ1 + ρ2) / D ^ 2) := by
    intro D hD f g hf hg c1 c2 ρ1 ρ2 hfs hgs
    have hF : Integrable (fun p : E3 × E3 => f p.1 * g p.2) (volume.prod volume) := hf.mul_prod hg
    have hFa : Integrable (fun p : E3 × E3 => |f p.1| * |g p.2|) (volume.prod volume) := hf.abs.mul_prod hg.abs
    have hKm : Measurable fun p : E3 × E3 => kAvg D ‖p.1 - p.2‖ := by
      unfold kAvg ballPotential
      refine Measurable.div_const ?_ _
      exact Measurable.ite (measurableSet_le (by fun_prop) measurable_const) (by fun_prop) (by fun_prop)
    have hKb : ∀ p : E3 × E3, ‖kAvg D ‖p.1 - p.2‖‖ ≤ 3 / (2 * D) := by
      intro p
      obtain ⟨_, k0, k1⟩ := kAvg_lip D ‖p.1 - p.2‖ 0 hD (norm_nonneg _) le_rfl
      rw [Real.norm_eq_abs, abs_of_nonneg k0]; exact k1
    have hFK : Integrable (fun p : E3 × E3 => f p.1 * g p.2 * kAvg D ‖p.1 - p.2‖) (volume.prod volume) :=
      by
        have := MeasureTheory.Integrable.bdd_mul hF hKm.aestronglyMeasurable (Filter.Eventually.of_forall hKb)
        refine this.congr (Filter.Eventually.of_forall fun p => ?_)
        simp only; ring
    refine ⟨hFK, ?_⟩
    have e1 : (∫ x, f x) * (∫ y, g y) * kAvg D ‖c1 - c2‖ =
        ∫ p : E3 × E3, f p.1 * g p.2 * kAvg D ‖c1 - c2‖ ∂(volume.prod volume) := by
      rw [integral_mul_const, integral_prod_mul]
    have e2 : (∫ x, |f x|) * (∫ y, |g y|) * ((ρ1 + ρ2) / D ^ 2) =
        ∫ p : E3 × E3, |f p.1| * |g p.2| * ((ρ1 + ρ2) / D ^ 2) ∂(volume.prod volume) := by
      rw [integral_mul_const, integral_prod_mul (fun x => |f x|) (fun y => |g y|)]
    rw [e1, e2, ← integral_sub hFK (hF.mul_const _)]
    refine (abs_integral_le_integral_abs).trans (integral_mono (hFK.sub (hF.mul_const _)).abs (hFa.mul_const _) ?_)
    intro p
    show |f p.1 * g p.2 * kAvg D ‖p.1 - p.2‖ - f p.1 * g p.2 * kAvg D ‖c1 - c2‖| ≤ |f p.1| * |g p.2| * ((ρ1 + ρ2) / D ^ 2)
    rw [← mul_sub, abs_mul, abs_mul]
    by_cases h1 : f p.1 = 0
    · simp [h1]
    by_cases h2 : g p.2 = 0
    · simp [h2]
    have d1 := hfs _ h1
    have d2 := hgs _ h2
    have hl := (kAvg_lip D ‖p.1 - p.2‖ ‖c1 - c2‖ hD (norm_nonneg _) (norm_nonneg _)).1
    have hd : |‖p.1 - p.2‖ - ‖c1 - c2‖| ≤ ρ1 + ρ2 := by
      have : p.1 - p.2 - (c1 - c2) = (p.1 - c1) - (p.2 - c2) := by abel
      calc |‖p.1 - p.2‖ - ‖c1 - c2‖| ≤ ‖(p.1 - p.2) - (c1 - c2)‖ := abs_norm_sub_norm_le _ _
        _ = ‖(p.1 - c1) - (p.2 - c2)‖ := by rw [this]
        _ ≤ ‖p.1 - c1‖ + ‖p.2 - c2‖ := norm_sub_le _ _
        _ ≤ ρ1 + ρ2 := add_le_add d1 d2
    have : |kAvg D ‖p.1 - p.2‖ - kAvg D ‖c1 - c2‖| ≤ (ρ1 + ρ2) / D ^ 2 :=
      hl.trans (div_le_div_of_nonneg_right hd (by positivity))
    exact mul_le_mul_of_nonneg_left this (by positivity)
  have hT := fun j k => patch_taylor D hD (hj j) (hj k) (hint j) (hint k) (c j) (c k) ρ0 ρ0
    (hsupp j) (hsupp k)
  have e : (fun p : E3 × E3 => (∑ j ∈ J, hj j p.1) * (∑ k ∈ J, hj k p.2) * kAvg D ‖p.1 - p.2‖) =
      fun p => ∑ j ∈ J, ∑ k ∈ J, hj j p.1 * hj k p.2 * kAvg D ‖p.1 - p.2‖ := by
    funext p; rw [Finset.sum_mul, Finset.sum_mul]
    refine Finset.sum_congr rfl fun j _ => ?_
    rw [Finset.mul_sum, Finset.sum_mul]
  rw [e, integral_finset_sum _ (fun j _ => integrable_finset_sum _ fun k _ => (hT j k).1)]
  simp_rw [integral_finset_sum _ (fun k _ => (hT _ k).1)]
  set Q : ι → ℝ := fun j => ∫ x, hj j x
  set N : ι → ℝ := fun j => ∫ x, |hj j x|
  have hK : ∀ j k, |kAvg D ‖c j - c k‖| ≤ 3 / (2 * D) := by
    intro j k
    obtain ⟨_, k0, k1⟩ := kAvg_lip D ‖c j - c k‖ 0 hD (norm_nonneg _) le_rfl
    rw [abs_of_nonneg k0]; exact k1
  have hpair : ∀ j k, |∫ p : E3 × E3, hj j p.1 * hj k p.2 * kAvg D ‖p.1 - p.2‖ ∂(volume.prod volume)| ≤
      N j * N k * (2 * ρ0 / D ^ 2) + |Q j| * |Q k| * (3 / (2 * D)) := by
    intro j k
    have h1 := (hT j k).2
    have h2 : |Q j * Q k * kAvg D ‖c j - c k‖| ≤ |Q j| * |Q k| * (3 / (2 * D)) := by
      rw [abs_mul, abs_mul]; exact mul_le_mul_of_nonneg_left (hK j k) (by positivity)
    have e2 : (ρ0 + ρ0) / D ^ 2 = 2 * ρ0 / D ^ 2 := by ring
    rw [e2] at h1
    calc _ ≤ |∫ p : E3 × E3, hj j p.1 * hj k p.2 * kAvg D ‖p.1 - p.2‖ ∂(volume.prod volume) -
            Q j * Q k * kAvg D ‖c j - c k‖| + |Q j * Q k * kAvg D ‖c j - c k‖| := by
          have := abs_sub_abs_le_abs_sub (∫ p : E3 × E3, hj j p.1 * hj k p.2 * kAvg D ‖p.1 - p.2‖ ∂(volume.prod volume))
            (Q j * Q k * kAvg D ‖c j - c k‖)
          linarith
      _ ≤ _ := add_le_add h1 h2
  calc _ ≤ ∑ j ∈ J, ∑ k ∈ J, |∫ p : E3 × E3, hj j p.1 * hj k p.2 * kAvg D ‖p.1 - p.2‖ ∂(volume.prod volume)| :=
        (Finset.abs_sum_le_sum_abs _ _).trans (Finset.sum_le_sum fun j _ => Finset.abs_sum_le_sum_abs _ _)
    _ ≤ ∑ j ∈ J, ∑ k ∈ J, (N j * N k * (2 * ρ0 / D ^ 2) + |Q j| * |Q k| * (3 / (2 * D))) :=
        Finset.sum_le_sum fun j _ => Finset.sum_le_sum fun k _ => hpair j k
    _ = _ := by
        simp only [Finset.sum_add_distrib, ← Finset.sum_mul, ← Finset.mul_sum, sq]; rfl

end QOU.FccMadelung
