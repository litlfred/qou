import QOU.Transcendental.Nuclear.NewtonBallPotential
import Mathlib.MeasureTheory.Integral.Prod
import Mathlib.MeasureTheory.Group.Integral
import Mathlib.MeasureTheory.Measure.Lebesgue.VolumeOfBalls

/-!
# Near field of the surface layer (bean qou-5m3s)

For a function `h` on `ℝ³` with `|h| ≤ c` on the shell `r₁ ≤ |x| < r₂` and zero off it, replacing
the Coulomb kernel `1/|x − y|` by its ball average `K_D(|x − y|)` (`kAvg`, the potential of the
uniform ball of radius `D` divided by its volume) changes the energy by at most
`‖h‖₁ · c · 8D · 4π(r₂³ − r₁³)/(3r₁²)`.

Route, with Newton's theorem only (no polar coordinates): `1/r − K_D(r)` vanishes for `r ≥ D` and is
at most `4(1/r − K_{2D}(r))`; the shell integral of `1/|x − y| − K_{2D}(x − y)` is the shell potential
minus its average over a ball of radius `2D` (Fubini), and the shell potential is antitone and
Lipschitz with constant `4π(r₂³ − r₁³)/(3r₁²)`. So the thin shell costs `O(thickness · D)`.
No measured value appears.

Archimedean step: T3 near_energy
-/

open Real MeasureTheory Set
namespace QOU.FccMadelung

open QOU.Nuclear.FccBallCoulombLimit.Newton

/-- The ball-averaged kernel `K_D(r) = ballPotential D r / vol(B_D)`. -/
noncomputable def kAvg (D r : ℝ) : ℝ := ballPotential D r / (D ^ 3 * (π * 4 / 3))

set_option maxHeartbeats 16000000 in
theorem near_energy (h : E3 → ℝ) (hh : Integrable h) (hm : Measurable h) (r1 r2 D c : ℝ)
    (h1 : 0 < r1) (h12 : r1 ≤ r2) (hD : 0 < D) (hc : 0 ≤ c)
    (hS : ∀ y, |h y| ≤ c * (Metric.ball (0 : E3) r2 \ Metric.ball 0 r1).indicator 1 y) :
    |∫ p, h p.1 * h p.2 * (1 / ‖p.1 - p.2‖ - kAvg D ‖p.1 - p.2‖) ∂(volume.prod volume)| ≤
      (∫ x, |h x|) * c * (4 * (2 * D * (4 * π * (r2 ^ 3 - r1 ^ 3) / (3 * r1 ^ 2)))) := by
  have shell_pot_lip : ∀ (r1 r2 a b : ℝ) (h1 : 0 < r1) (h12 : r1 ≤ r2) (hab : a ≤ b), 0 ≤ (ballPotential r2 a - ballPotential r1 a) - (ballPotential r2 b - ballPotential r1 b) ∧ (ballPotential r2 a - ballPotential r1 a) - (ballPotential r2 b - ballPotential r1 b) ≤ 4 * π * (r2 ^ 3 - r1 ^ 3) / (3 * r1 ^ 2) * (b - a) := by
    intro r1 r2 a b h1 h12 hab
    have hpi := Real.pi_pos
    set P := (r2 ^ 3 - r1 ^ 3) / r1 ^ 2 with hP
    have hLe : 4 * π * (r2 ^ 3 - r1 ^ 3) / (3 * r1 ^ 2) = (4 * π / 3) * P := by
      rw [hP]; field_simp
    rw [hLe]
    have h2 : 0 < r2 := lt_of_lt_of_le h1 h12
    have hP3 : 3 * (r2 - r1) ≤ P := by
      rw [hP, le_div_iff₀ (by positivity)]
      nlinarith [mul_nonneg (sub_nonneg.2 h12) (sq_nonneg (r2 - r1)), mul_nonneg (sub_nonneg.2 h12) (mul_nonneg h1.le (sub_nonneg.2 h12))]
    have hc : r1 ^ 3 ≤ r2 ^ 3 := pow_le_pow_left₀ h1.le h12 3
    have hP0 : 0 ≤ P := by rw [hP]; apply div_nonneg _ (by positivity); linarith
    set ψ : ℝ → ℝ := fun r => ballPotential r2 r - ballPotential r1 r with hψ
    show 0 ≤ ψ a - ψ b ∧ ψ a - ψ b ≤ 4 * π / 3 * P * (b - a)
    -- the three pieces
    have pA : ∀ x, x ≤ r1 → ψ x = 2 * π * (r2 ^ 2 - r1 ^ 2) := by
      intro x hx; simp only [hψ, ballPotential, if_pos hx, if_pos (hx.trans h12)]; ring
    have pB : ∀ x, r1 < x → x ≤ r2 → ψ x = 2 * π * (r2 ^ 2 - x ^ 2 / 3) - 4 * π * r1 ^ 3 / (3 * x) := by
      intro x hx1 hx2; simp only [hψ, ballPotential, if_pos hx2, if_neg (not_le.2 hx1)]
    have pC : ∀ x, r2 < x → ψ x = 4 * π * (r2 ^ 3 - r1 ^ 3) / (3 * x) := by
      intro x hx; simp only [hψ, ballPotential, if_neg (not_le.2 hx), if_neg (not_le.2 (lt_of_le_of_lt h12 hx))]; ring
    -- piece bounds
    have bB : ∀ x y, r1 ≤ x → x ≤ y → y ≤ r2 → 0 ≤ ψ x - ψ y ∧ ψ x - ψ y ≤ 4 * π / 3 * P * (y - x) := by
      intro x y hx hxy hy
      have ex : ψ x = 2 * π * (r2 ^ 2 - x ^ 2 / 3) - 4 * π * r1 ^ 3 / (3 * x) := by
        rcases eq_or_lt_of_le hx with h | h
        · rw [← h, pA r1 le_rfl]; field_simp; ring
        · exact pB x h (hxy.trans hy)
      have ey : ψ y = 2 * π * (r2 ^ 2 - y ^ 2 / 3) - 4 * π * r1 ^ 3 / (3 * y) := by
        rcases eq_or_lt_of_le (hx.trans hxy) with h | h
        · rw [← h, pA r1 le_rfl]; field_simp; ring
        · exact pB y h hy
      have hx0 : 0 < x := lt_of_lt_of_le h1 hx
      have hy0 : 0 < y := lt_of_lt_of_le hx0 hxy
      rw [ex, ey]
      have e : 2 * π * (r2 ^ 2 - x ^ 2 / 3) - 4 * π * r1 ^ 3 / (3 * x) -
          (2 * π * (r2 ^ 2 - y ^ 2 / 3) - 4 * π * r1 ^ 3 / (3 * y)) =
          (2 * π / 3) * (y - x) * ((x + y) - 2 * r1 ^ 3 / (x * y)) := by field_simp; ring
      rw [e]
      have k1 : (x + y) - 2 * r1 ^ 3 / (x * y) ≤ 2 * P := by
        have hxy2 : x * y ≤ r2 ^ 2 := by nlinarith
        have t1 : 2 * r1 ^ 3 / r2 ^ 2 ≤ 2 * r1 ^ 3 / (x * y) :=
          div_le_div_of_nonneg_left (by positivity) (by positivity) hxy2
        have t2 : 2 * r2 - 2 * r1 ^ 3 / r2 ^ 2 ≤ 2 * P := by
          have : 2 * r2 - 2 * r1 ^ 3 / r2 ^ 2 = 2 * ((r2 ^ 3 - r1 ^ 3) / r2 ^ 2) := by field_simp
          rw [this, hP]; gcongr <;> linarith
        linarith
      have : 0 ≤ (2 * π / 3) * (y - x) := by have := sub_nonneg.2 hxy; positivity
      have k0 : 0 ≤ (x + y) - 2 * r1 ^ 3 / (x * y) := by
        have : 2 * r1 ^ 3 / (x * y) ≤ 2 * r1 := by
          rw [div_le_iff₀ (by positivity)]; nlinarith [mul_le_mul hx (hx.trans hxy) h1.le hx0.le, mul_pos h1 h1]
        linarith
      refine ⟨mul_nonneg this k0, ?_⟩
      calc (2 * π / 3) * (y - x) * ((x + y) - 2 * r1 ^ 3 / (x * y)) ≤ (2 * π / 3) * (y - x) * (2 * P) :=
            mul_le_mul_of_nonneg_left k1 this
        _ = 4 * π / 3 * P * (y - x) := by ring
    have bC : ∀ x y, r2 ≤ x → x ≤ y → 0 ≤ ψ x - ψ y ∧ ψ x - ψ y ≤ 4 * π / 3 * P * (y - x) := by
      intro x y hx hxy
      have hx0 : 0 < x := lt_of_lt_of_le h2 hx
      have hy0 : 0 < y := lt_of_lt_of_le hx0 hxy
      have eC : ∀ z, r2 ≤ z → ψ z = 4 * π * (r2 ^ 3 - r1 ^ 3) / (3 * z) := by
        intro z hz
        rcases eq_or_lt_of_le hz with h | h
        · rw [← h]
          rcases eq_or_lt_of_le h12 with h' | h'
          · subst h'; rw [pA _ le_rfl]; simp
          · rw [pB r2 h' le_rfl]; field_simp; ring
        · exact pC z h
      rw [eC x hx, eC y (hx.trans hxy)]
      have e : 4 * π * (r2 ^ 3 - r1 ^ 3) / (3 * x) - 4 * π * (r2 ^ 3 - r1 ^ 3) / (3 * y) =
          4 * π / 3 * ((r2 ^ 3 - r1 ^ 3) / (x * y)) * (y - x) := by field_simp
      rw [e]
      have : (r2 ^ 3 - r1 ^ 3) / (x * y) ≤ P := by
        rw [hP]; apply div_le_div_of_nonneg_left (by linarith) (by positivity); nlinarith
      have := sub_nonneg.2 hxy
      refine ⟨by apply mul_nonneg _ this; apply mul_nonneg (by positivity); apply div_nonneg (by linarith) (by positivity), ?_⟩
      gcongr
    have bA : ∀ x y, x ≤ y → y ≤ r1 → 0 ≤ ψ x - ψ y ∧ ψ x - ψ y ≤ 4 * π / 3 * P * (y - x) := by
      intro x y hxy hy
      rw [pA x (hxy.trans hy), pA y hy, sub_self]; have := sub_nonneg.2 hxy; exact ⟨le_rfl, by positivity⟩
    -- chain through clamps
    have mono : ∀ x y z, x ≤ y → y ≤ z → (0 ≤ ψ x - ψ y ∧ ψ x - ψ y ≤ 4 * π / 3 * P * (y - x)) →
        (0 ≤ ψ y - ψ z ∧ ψ y - ψ z ≤ 4 * π / 3 * P * (z - y)) →
        0 ≤ ψ x - ψ z ∧ ψ x - ψ z ≤ 4 * π / 3 * P * (z - x) := by
      intro x y z _ _ h1 h2; constructor <;> nlinarith [h1.1, h1.2, h2.1, h2.2]
    rcases le_total b r1 with hb | hb
    · exact bA a b hab hb
    rcases le_total a r1 with ha1 | ha1
    · rcases le_total b r2 with hb2 | hb2
      · exact mono a r1 b ha1 hb (bA a r1 ha1 le_rfl) (bB r1 b le_rfl hb hb2)
      · exact mono a r1 b ha1 hb (bA a r1 ha1 le_rfl)
          (mono r1 r2 b h12 hb2 (bB r1 r2 le_rfl h12 le_rfl) (bC r2 b le_rfl hb2))
    · rcases le_total a r2 with ha2 | ha2
      · rcases le_total b r2 with hb2 | hb2
        · exact bB a b ha1 hab hb2
        · exact mono a r2 b ha2 hb2 (bB a r2 ha1 ha2 le_rfl) (bC r2 b le_rfl hb2)
      · exact bC a b ha2 hab
  have shell_avg_fubini : ∀ (r1 r2 Δ : ℝ) (h1 : 0 < r1) (h12 : r1 ≤ r2) (hΔ : 0 < Δ) (x : E3), ∫ y in Metric.ball (0 : E3) r2 \ Metric.ball 0 r1, ballPotential Δ ‖x - y‖ = ∫ w in Metric.ball (0 : E3) Δ, (ballPotential r2 ‖x - w‖ - ballPotential r1 ‖x - w‖) := by
    intro r1 r2 Δ h1 h12 hΔ x
    set S := Metric.ball (0 : E3) r2 \ Metric.ball 0 r1
    set B := Metric.ball (0 : E3) Δ
    have hS : MeasurableSet S := Metric.isOpen_ball.measurableSet.diff Metric.isOpen_ball.measurableSet
    have hB : MeasurableSet B := Metric.isOpen_ball.measurableSet
    have eL : ∀ y, ballPotential Δ ‖x - y‖ = ∫ w in B, 1 / ‖(x - y) - w‖ := fun y => (newton_ball Δ hΔ (x - y)).2.symm
    have eR : ∀ w, ballPotential r2 ‖x - w‖ - ballPotential r1 ‖x - w‖ = ∫ y in S, 1 / ‖(x - w) - y‖ := by
      intro w
      obtain ⟨i2, e2⟩ := newton_ball r2 (by linarith) (x - w)
      obtain ⟨_, e1⟩ := newton_ball r1 h1 (x - w)
      rw [setIntegral_sdiff Metric.isOpen_ball.measurableSet i2 (Metric.ball_subset_ball h12), e2, e1]
    simp_rw [eL, eR]
    have hc : ∀ w y : E3, x - w - y = x - y - w := fun w y => sub_right_comm _ _ _
    have hψm : Measurable fun r : ℝ => ballPotential r2 r - ballPotential r1 r := by
      unfold ballPotential
      refine Measurable.sub ?_ ?_ <;>
        exact Measurable.ite (measurableSet_le measurable_id measurable_const) (by fun_prop) (by fun_prop)
    have hmeas : AEStronglyMeasurable (Function.uncurry fun y w : E3 => 1 / ‖x - y - w‖)
        ((volume.restrict S).prod (volume.restrict B)) := by
      apply Measurable.aestronglyMeasurable
      exact measurable_const.div ((measurable_const.sub measurable_fst).sub measurable_snd).norm
    have hint : Integrable (Function.uncurry fun y w : E3 => 1 / ‖x - y - w‖)
        ((volume.restrict S).prod (volume.restrict B)) := by
      rw [integrable_prod_iff' hmeas]
      have hin : ∀ w, IntegrableOn (fun y => 1 / ‖x - y - w‖) S ∧
          ∫ y in S, ‖1 / ‖x - y - w‖‖ = ballPotential r2 ‖x - w‖ - ballPotential r1 ‖x - w‖ := by
        intro w
        obtain ⟨i2, e2⟩ := newton_ball r2 (by linarith) (x - w)
        obtain ⟨_, e1⟩ := newton_ball r1 h1 (x - w)
        have hc' : ∀ y, ‖1 / ‖x - y - w‖‖ = 1 / ‖x - w - y‖ := by
          intro y; rw [Real.norm_eq_abs, abs_of_nonneg (by positivity), hc]
        have i2' : IntegrableOn (fun y => 1 / ‖x - y - w‖) (Metric.ball (0 : E3) r2) := by
          refine i2.congr_fun (fun y _ => ?_) Metric.isOpen_ball.measurableSet; simp only [hc]
        refine ⟨i2'.mono_set diff_subset, ?_⟩
        simp_rw [hc']
        rw [setIntegral_sdiff Metric.isOpen_ball.measurableSet i2 (Metric.ball_subset_ball h12), e2, e1]
      refine ⟨Filter.Eventually.of_forall fun w => (hin w).1, ?_⟩
      refine Integrable.congr (f := fun w => ballPotential r2 ‖x - w‖ - ballPotential r1 ‖x - w‖) ?_
        (Filter.Eventually.of_forall fun w => ((hin w).2).symm)
      have hfin : volume B < ⊤ := measure_ball_lt_top
      haveI : IsFiniteMeasure (volume.restrict B) := isFiniteMeasure_restrict.2 hfin.ne
      refine Integrable.of_bound (C := 2 * π * r2 ^ 2)
        ((hψm.comp (measurable_const.sub measurable_id).norm).aestronglyMeasurable) ?_
      refine Filter.Eventually.of_forall fun w => ?_
      have h0 := (shell_pot_lip r1 r2 0 ‖x - w‖ h1 h12 (norm_nonneg _)).1
      have hnn : 0 ≤ ballPotential r2 ‖x - w‖ - ballPotential r1 ‖x - w‖ := by
        rw [← (hin w).2]; exact integral_nonneg fun _ => norm_nonneg _
      have hz : ballPotential r2 0 - ballPotential r1 0 = 2 * π * (r2 ^ 2 - r1 ^ 2) := by
        simp only [ballPotential, if_pos h1.le, if_pos (by linarith : (0:ℝ) ≤ r2)]; ring
      rw [Real.norm_eq_abs, abs_of_nonneg hnn]
      nlinarith [Real.pi_pos, sq_nonneg r1]
    calc _ = ∫ w in B, ∫ y in S, 1 / ‖x - y - w‖ := integral_integral_swap hint
      _ = _ := by
        congr 1; funext w; congr 1; funext y; rw [sub_right_comm]
  have shell_near : ∀ (r1 r2 Δ : ℝ) (h1 : 0 < r1) (h12 : r1 ≤ r2) (hΔ : 0 < Δ) (x : E3), IntegrableOn (fun y => 1 / ‖x - y‖ - ballPotential Δ ‖x - y‖ / (Δ ^ 3 * (π * 4 / 3))) (Metric.ball (0 : E3) r2 \ Metric.ball 0 r1) ∧ ∫ y in Metric.ball (0 : E3) r2 \ Metric.ball 0 r1, (1 / ‖x - y‖ - ballPotential Δ ‖x - y‖ / (Δ ^ 3 * (π * 4 / 3))) ≤ Δ * (4 * π * (r2 ^ 3 - r1 ^ 3) / (3 * r1 ^ 2)) := by
    intro r1 r2 Δ h1 h12 hΔ x
    set S := Metric.ball (0 : E3) r2 \ Metric.ball 0 r1
    set B := Metric.ball (0 : E3) Δ
    set L := 4 * π * (r2 ^ 3 - r1 ^ 3) / (3 * r1 ^ 2)
    set V := Δ ^ 3 * (π * 4 / 3) with hVdef
    have hpi := Real.pi_pos
    have hV : 0 < V := by positivity
    have hS : MeasurableSet S := Metric.isOpen_ball.measurableSet.diff Metric.isOpen_ball.measurableSet
    have hSfin : volume S < ⊤ := (measure_mono diff_subset).trans_lt measure_ball_lt_top
    have hBfin : volume B ≠ ⊤ := measure_ball_lt_top.ne
    have hvB : volume.real B = V := by
      rw [measureReal_def, EuclideanSpace.volume_ball_fin_three, ENNReal.toReal_mul, ENNReal.toReal_pow,
        ENNReal.toReal_ofReal hΔ.le, ENNReal.toReal_ofReal (by positivity)]
    have hbpm : ∀ R : ℝ, Measurable fun r : ℝ => ballPotential R r := by
      intro R; unfold ballPotential
      exact Measurable.ite (measurableSet_le measurable_id measurable_const) (by fun_prop) (by fun_prop)
    have hbp_bd : ∀ R r : ℝ, 0 < R → 0 ≤ r → 0 ≤ ballPotential R r ∧ ballPotential R r ≤ 2 * π * R ^ 2 := by
      intro R r hR hr
      unfold ballPotential
      split_ifs with h
      · have := mul_le_mul h h hr hR.le
        constructor <;> nlinarith [sq_nonneg r]
      · push_neg at h
        have hr' : 0 < r := by linarith
        constructor
        · positivity
        · rw [div_le_iff₀ (by positivity)]; nlinarith [pow_pos hR 2, mul_pos (mul_pos hpi (pow_pos hR 2)) (sub_pos.2 h)]
    obtain ⟨i2, e2⟩ := newton_ball r2 (by linarith) x
    obtain ⟨_, e1⟩ := newton_ball r1 h1 x
    have iA : IntegrableOn (fun y => 1 / ‖x - y‖) S := i2.mono_set diff_subset
    have eA : ∫ y in S, 1 / ‖x - y‖ = ballPotential r2 ‖x‖ - ballPotential r1 ‖x‖ := by
      rw [setIntegral_sdiff Metric.isOpen_ball.measurableSet i2 (Metric.ball_subset_ball h12), e2, e1]
    haveI : IsFiniteMeasure (volume.restrict S) := isFiniteMeasure_restrict.2 hSfin.ne
    have iB : IntegrableOn (fun y => ballPotential Δ ‖x - y‖ / V) S := by
      refine Integrable.of_bound (C := 2 * π * Δ ^ 2 / V)
        ((((hbpm Δ).comp (measurable_const.sub measurable_id).norm).div_const V).aestronglyMeasurable) ?_
      refine Filter.Eventually.of_forall fun y => ?_
      have := hbp_bd Δ ‖x - y‖ hΔ (norm_nonneg _)
      rw [Real.norm_eq_abs, abs_of_nonneg (div_nonneg this.1 hV.le)]
      exact div_le_div_of_nonneg_right this.2 hV.le
    refine ⟨iA.sub iB, ?_⟩
    rw [integral_sub iA iB, eA, integral_div, shell_avg_fubini r1 r2 Δ h1 h12 hΔ x]
    set ψ : E3 → ℝ := fun w => ballPotential r2 ‖x - w‖ - ballPotential r1 ‖x - w‖
    haveI : IsFiniteMeasure (volume.restrict B) := isFiniteMeasure_restrict.2 hBfin
    have iψ : IntegrableOn ψ B := by
      refine Integrable.of_bound (C := 2 * π * r2 ^ 2 + 2 * π * r1 ^ 2)
        ((((hbpm r2).comp (measurable_const.sub measurable_id).norm).sub
          ((hbpm r1).comp (measurable_const.sub measurable_id).norm)).aestronglyMeasurable) ?_
      refine Filter.Eventually.of_forall fun w => ?_
      have a2 := hbp_bd r2 ‖x - w‖ (by linarith) (norm_nonneg _)
      have a1 := hbp_bd r1 ‖x - w‖ h1 (norm_nonneg _)
      rw [Real.norm_eq_abs, abs_le]; constructor <;> linarith
    -- the pointwise bound on B
    have hpt : ∀ w ∈ B, (ballPotential r2 ‖x‖ - ballPotential r1 ‖x‖) - ψ w ≤ L * Δ := by
      intro w hw
      have hwΔ : ‖w‖ < Δ := by simpa [B] using hw
      have hL0 : 0 ≤ L := by
        have : r1 ^ 3 ≤ r2 ^ 3 := pow_le_pow_left₀ h1.le h12 3
        have : 0 ≤ r2 ^ 3 - r1 ^ 3 := by linarith
        positivity
      rcases le_total ‖x‖ ‖x - w‖ with h | h
      · have := (shell_pot_lip r1 r2 ‖x‖ ‖x - w‖ h1 h12 h).2
        have ht : ‖x - w‖ - ‖x‖ ≤ ‖w‖ := by
          have := norm_sub_le x w; linarith
        calc _ ≤ L * (‖x - w‖ - ‖x‖) := this
          _ ≤ L * Δ := by apply mul_le_mul_of_nonneg_left _ hL0; linarith
      · have := (shell_pot_lip r1 r2 ‖x - w‖ ‖x‖ h1 h12 h).1
        have : 0 ≤ L * Δ := mul_nonneg hL0 hΔ.le
        show (ballPotential r2 ‖x‖ - ballPotential r1 ‖x‖) -
          (ballPotential r2 ‖x - w‖ - ballPotential r1 ‖x - w‖) ≤ L * Δ
        linarith
    have hmain : V * (ballPotential r2 ‖x‖ - ballPotential r1 ‖x‖) - ∫ w in B, ψ w ≤ L * Δ * V := by
      have hconst : ∫ w in B, (ballPotential r2 ‖x‖ - ballPotential r1 ‖x‖) = V * (ballPotential r2 ‖x‖ - ballPotential r1 ‖x‖) := by
        rw [setIntegral_const, smul_eq_mul, hvB]
      rw [← hconst, ← integral_sub (integrable_const _) iψ]
      have hc2 : ∫ w in B, (L * Δ) = L * Δ * V := by rw [setIntegral_const, smul_eq_mul, hvB]; ring
      rw [← hc2]
      exact setIntegral_mono_on ((integrable_const _).sub iψ) (integrable_const _)
        Metric.isOpen_ball.measurableSet hpt
    have : (ballPotential r2 ‖x‖ - ballPotential r1 ‖x‖) - (∫ w in B, ψ w) / V ≤ L * Δ := by
      have e : (ballPotential r2 ‖x‖ - ballPotential r1 ‖x‖) - (∫ w in B, ψ w) / V =
          (V * (ballPotential r2 ‖x‖ - ballPotential r1 ‖x‖) - ∫ w in B, ψ w) / V := by field_simp
      rw [e, div_le_iff₀ hV]; linarith [hmain]
    linarith [this, mul_comm Δ L]
  have bp_avg_bounds : ∀ (D r : ℝ) (hD : 0 < D) (hr : 0 < r), 0 ≤ ballPotential (2 * D) r / (4 * π * (2 * D) ^ 3 / 3) ∧ ballPotential (2 * D) r / (4 * π * (2 * D) ^ 3 / 3) ≤ 1 / r ∧ (r < D → 1 / r ≤ 4 * (1 / r - ballPotential (2 * D) r / (4 * π * (2 * D) ^ 3 / 3))) := by
    intro D r hD hr
    have hpi := Real.pi_pos
    have hV : 0 < 4 * π * (2 * D) ^ 3 / 3 := by positivity
    unfold ballPotential
    split_ifs with h
    · have e : 2 * π * ((2 * D) ^ 2 - r ^ 2 / 3) / (4 * π * (2 * D) ^ 3 / 3) =
          3 / (4 * D) - r ^ 2 / (16 * D ^ 3) := by field_simp; ring
      rw [e]
      have e2 : 3 / (4 * D) - r ^ 2 / (16 * D ^ 3) = (12 * D ^ 2 - r ^ 2) / (16 * D ^ 3) := by
        field_simp; ring
      refine ⟨?_, ?_, fun hrD => ?_⟩
      · rw [e2]; apply div_nonneg _ (by positivity); nlinarith
      · rw [e2, div_le_div_iff₀ (by positivity) hr]
        nlinarith [mul_nonneg (sq_nonneg (r - 2 * D)) (by linarith : (0:ℝ) ≤ r + 4 * D)]
      · have h1 : 3 / (4 * D) < 3 / (4 * r) := by
          apply div_lt_div_of_pos_left (by norm_num) (by positivity); linarith
        have h2 : 0 ≤ r ^ 2 / (16 * D ^ 3) := by positivity
        have h3 : 3 / (4 * r) = (3 / 4) * (1 / r) := by field_simp
        nlinarith
    · have e : 4 * π * (2 * D) ^ 3 / (3 * r) / (4 * π * (2 * D) ^ 3 / 3) = 1 / r := by field_simp
      rw [e]
      refine ⟨by positivity, le_rfl, fun hrD => ?_⟩
      exfalso; push_neg at h; linarith
  have kernel_pairing : ∀ (G : ℝ → ℝ) (hGm : Measurable G) (f g : E3 → ℝ) (hf : Integrable f) (hg : Measurable g) (S : Set E3) (hS : MeasurableSet S) (c V : ℝ) (hc : 0 ≤ c) (hgS : ∀ y, |g y| ≤ c * S.indicator 1 y) (hSint : ∀ x, IntegrableOn (fun y => G ‖x - y‖) S) (hV : ∀ x, ∫ y in S, |G ‖x - y‖| ≤ V), Integrable (fun p : E3 × E3 => f p.1 * g p.2 * G ‖p.1 - p.2‖) (volume.prod volume) ∧ |∫ p, f p.1 * g p.2 * G ‖p.1 - p.2‖ ∂(volume.prod volume)| ≤ (∫ x, |f x|) * c * V := by
    intro G hGm f g hf hg S hS c V hc hgS hSint hV
    have hmeas : AEStronglyMeasurable (fun p : E3 × E3 => f p.1 * g p.2 * G ‖p.1 - p.2‖)
        (volume.prod volume) :=
      ((hf.aestronglyMeasurable.comp_fst).mul (hg.comp measurable_snd).aestronglyMeasurable).mul
        ((hGm.comp (measurable_norm.comp (measurable_fst.sub measurable_snd))).aestronglyMeasurable)
    have hdom : ∀ x y, ‖f x * g y * G ‖x - y‖‖ ≤ |f x| * c * (S.indicator (fun y => |G ‖x - y‖|) y) := by
      intro x y
      rw [Real.norm_eq_abs, abs_mul, abs_mul]
      by_cases hy : y ∈ S
      · have := hgS y; rw [Set.indicator_of_mem hy] at this ⊢
        simp only [Pi.one_apply, mul_one] at this
        exact mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left this (abs_nonneg _)) (abs_nonneg _)
      · have := hgS y; rw [Set.indicator_of_notMem hy] at this ⊢
        simp at this; simp [this]
    have hsec : ∀ x, Integrable (fun y => |f x| * c * S.indicator (fun y => |G ‖x - y‖|) y) :=
      by
        intro x
        have h1 : IntegrableOn (fun y => |G ‖x - y‖|) S := (hSint x).abs
        exact ((integrable_indicator_iff hS).mpr h1).const_mul _
    have hsecbd : ∀ x, ∫ y, |f x| * c * S.indicator (fun y => |G ‖x - y‖|) y ≤ |f x| * c * V := by
      intro x
      rw [integral_const_mul, integral_indicator hS]
      exact mul_le_mul_of_nonneg_left (hV x) (by positivity)
    have hfib : ∀ x, Integrable (fun y => f x * g y * G ‖x - y‖) :=
      fun x => (hsec x).mono' ((hg.const_mul (f x)).mul (hGm.comp (by fun_prop : Measurable fun y : E3 => ‖x - y‖))).aestronglyMeasurable (Filter.Eventually.of_forall (hdom x))
    have hfibbd : ∀ x, ∫ y, ‖f x * g y * G ‖x - y‖‖ ≤ |f x| * c * V := fun x =>
      (integral_mono (hfib x).norm (hsec x) (hdom x)).trans (hsecbd x)
    have hint : Integrable (fun p : E3 × E3 => f p.1 * g p.2 * G ‖p.1 - p.2‖) (volume.prod volume) := by
      refine (integrable_prod_iff hmeas).mpr ⟨Filter.Eventually.of_forall hfib, ?_⟩
      refine ((hf.abs.mul_const c).mul_const V).mono' hmeas.norm.integral_prod_right' ?_
      refine Filter.Eventually.of_forall fun x => ?_
      rw [Real.norm_eq_abs, abs_of_nonneg (integral_nonneg fun y => norm_nonneg _)]
      exact hfibbd x
    refine ⟨hint, ?_⟩
    calc |∫ p, f p.1 * g p.2 * G ‖p.1 - p.2‖ ∂(volume.prod volume)|
        ≤ ∫ p, |f p.1 * g p.2 * G ‖p.1 - p.2‖| ∂(volume.prod volume) := abs_integral_le_integral_abs
      _ = ∫ x, ∫ y, ‖f x * g y * G ‖x - y‖‖ := by
          rw [integral_prod _ hint.abs]; rfl
      _ ≤ ∫ x, |f x| * c * V := integral_mono hint.abs.integral_prod_left
          ((hf.abs.mul_const c).mul_const V) hfibbd
      _ = (∫ x, |f x|) * c * V := by rw [integral_mul_const, integral_mul_const]
  set S := Metric.ball (0 : E3) r2 \ Metric.ball 0 r1
  have hpi := Real.pi_pos
  have hSm : MeasurableSet S := Metric.isOpen_ball.measurableSet.diff Metric.isOpen_ball.measurableSet
  have hbpm : ∀ R : ℝ, Measurable fun r : ℝ => ballPotential R r := by
    intro R; unfold ballPotential
    exact Measurable.ite (measurableSet_le measurable_id measurable_const) (by fun_prop) (by fun_prop)
  have hk : ∀ r, 0 < r → |1 / r - kAvg D r| ≤ 4 * (1 / r - kAvg (2 * D) r) := by
    intro r hr
    have hD2 : 0 < D / 2 := by positivity
    obtain ⟨a0, a1, _⟩ := bp_avg_bounds (D / 2) r hD2 hr
    obtain ⟨b0, b1, b2⟩ := bp_avg_bounds D r hD hr
    have eA : kAvg D r = ballPotential (2 * (D / 2)) r / (4 * π * (2 * (D / 2)) ^ 3 / 3) := by
      unfold kAvg; congr 1 <;> ring_nf
    have eB : kAvg (2 * D) r = ballPotential (2 * D) r / (4 * π * (2 * D) ^ 3 / 3) := by
      unfold kAvg; congr 1; ring
    rw [eA, eB, abs_of_nonneg (by linarith)]
    rcases lt_or_ge r D with hrD | hrD
    · have := b2 hrD; linarith
    · have hv : ballPotential (2 * (D / 2)) r / (4 * π * (2 * (D / 2)) ^ 3 / 3) = 1 / r := by
        have e2 : 2 * (D / 2) = D := by ring
        rw [e2]; unfold ballPotential
        split_ifs with hh'
        · have : r = D := le_antisymm hh' hrD
          subst this; field_simp; ring
        · field_simp
      rw [hv]; linarith
  have hGm : Measurable fun r : ℝ => 1 / r - kAvg D r := by
    unfold kAvg; exact (measurable_const.div measurable_id).sub ((hbpm D).div_const _)
  obtain ⟨iN, bN⟩ := shell_near r1 r2 (2 * D) h1 h12 (by positivity) (0 : E3)
  have hGint : ∀ x, IntegrableOn (fun y => 1 / ‖x - y‖ - kAvg D ‖x - y‖) S := by
    intro x
    obtain ⟨i, _⟩ := shell_near r1 r2 (2 * D) h1 h12 (by positivity) x
    refine Integrable.mono' (i.const_mul 4) ((hGm.comp (by fun_prop)).aestronglyMeasurable) ?_
    have hne : ∀ᵐ y ∂(volume.restrict S), y ≠ x := by
      apply ae_restrict_of_ae
      have : volume ({x} : Set E3) = 0 := measure_singleton x
      simpa [Filter.EventuallyEq, ae_iff] using this
    filter_upwards [hne] with y hy
    have hpos : 0 < ‖x - y‖ := norm_pos_iff.2 (sub_ne_zero.2 hy.symm)
    have := hk _ hpos
    rw [Real.norm_eq_abs]
    simpa [kAvg] using this
  refine (kernel_pairing (fun r => 1 / r - kAvg D r) hGm h h hh hm S hSm c _ hc hS hGint ?_).2
  · intro x
    obtain ⟨i, b⟩ := shell_near r1 r2 (2 * D) h1 h12 (by positivity) x
    have hne : ∀ᵐ y ∂(volume.restrict S), y ≠ x := by
      apply ae_restrict_of_ae
      have : volume ({x} : Set E3) = 0 := measure_singleton x
      simpa [Filter.EventuallyEq, ae_iff] using this
    calc ∫ y in S, |1 / ‖x - y‖ - kAvg D ‖x - y‖|
        ≤ ∫ y in S, 4 * (1 / ‖x - y‖ - ballPotential (2 * D) ‖x - y‖ / ((2 * D) ^ 3 * (π * 4 / 3))) := by
          refine integral_mono_ae ?_ (i.const_mul 4) ?_
          · exact (hGint x).abs
          · filter_upwards [hne] with y hy
            have hpos : 0 < ‖x - y‖ := norm_pos_iff.2 (sub_ne_zero.2 hy.symm)
            simpa [kAvg] using hk _ hpos
      _ ≤ 4 * (2 * D * (4 * π * (r2 ^ 3 - r1 ^ 3) / (3 * r1 ^ 2))) := by
          rw [integral_const_mul]; linarith [b]

end QOU.FccMadelung
