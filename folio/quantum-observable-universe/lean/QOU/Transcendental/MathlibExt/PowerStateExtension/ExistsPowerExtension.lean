import QOU.Transcendental.MathlibExt.PowerStateExtension.PowLineIndep
import QOU.Transcendental.MathlibExt.StripRecursionN.ExistsExtension
import QOU.Transcendental.MathlibExt.PowerStateIntegral.PowLineStep
import QOU.Transcendental.MathlibExt.PowerStateIntegral.PowNumerZeta
import QOU.Transcendental.MathlibExt.PowerStateIntegral.PowLineAnalytic
import QOU.Transcendental.MathlibExt.FaddeevStateKernel.GoodLineRight

/-!
# The integral for all ζ

One step towards the state integral with `φ_b^{A+D}` as an analytic function of `(ζ, b)`.

Archimedean step: T3 exists_power_extension
-/

set_option autoImplicit false

namespace Complex.Faddeev

open MeasureTheory Filter Topology Set

open QOU.QCalculus.GaroufalidisWheelerSlash (e)

/-- **The state integral with `φ_b^{A+D}`, `A + D = 3`, extends to an analytic function of `(ζ, b)`** for all `ζ` and all
`b` with `Re b > 0`, `|b| < 1`. The strip of convergence has width `3 Re(b + b⁻¹)/2`, and the difference equation in the
step `b` has order three, so it determines the values outside the strip. -/
theorem exists_power_extension {A D : ℕ} (hAD : A + D = 3) (hA : A ≠ 0) (hD : D ≠ 0) : ∃ G : ℂ → ℂ → ℂ,
    (∀ ζ b, 0 < b.re → ‖b‖ < 1 → AnalyticAt ℂ (fun p : ℂ × ℂ => G p.1 p.2) (ζ, b)) ∧
    ∀ (ζ b : ℂ) (h : ℝ), 0 < b.re → ‖b‖ < 1 → 0 < h → h < b.re → InStrip A D h b ζ → G ζ b = powLine A D h b ζ := by
  let B : Set ℂ := {b | 0 < b.re ∧ ‖b‖ < 1}
  have hB : IsOpen B := (isOpen_lt continuous_const continuous_re).inter (isOpen_lt continuous_norm continuous_const)
  have A1 : (0 : ℝ) < A := by exact_mod_cast Nat.pos_of_ne_zero hA
  have D1 : (0 : ℝ) < D := by exact_mod_cast Nat.pos_of_ne_zero hD
  have s3 : (A : ℝ) + D = 3 := by exact_mod_cast hAD
  have inv : ∀ b ∈ B, b ≠ 0 ∧ b.re < b⁻¹.re ∧ (b + b⁻¹).re = b.re + b⁻¹.re := fun b hb => by
    have b0 : b ≠ 0 := by rintro rfl; simp [B] at hb
    refine ⟨b0, ?_, add_re _ _⟩
    have n0 := normSq_pos.2 b0
    have n1 : normSq b < 1 := by rw [normSq_eq_norm_sq]; nlinarith [norm_nonneg b, hb.2]
    rw [inv_re, lt_div_iff₀ n0]
    nlinarith [hb.1]
  let δ : ℂ → ℂ → ℝ := fun ζ b =>
    min b.re (min ((b + b⁻¹).re / 2 + ζ.re / A) ((b + b⁻¹).re / 2 - ζ.re / D)) / 2
  have iff : ∀ (ζ b : ℂ) (h : ℝ), InStrip A D h b ζ ↔
      h < (b + b⁻¹).re / 2 + ζ.re / A ∧ h < (b + b⁻¹).re / 2 - ζ.re / D := fun ζ b h => by
    have a : A * ((b + b⁻¹).re / 2 - h) + ζ.re = A * ((b + b⁻¹).re / 2 + ζ.re / A - h) := by field_simp; ring
    have d : D * ((b + b⁻¹).re / 2 - h) - ζ.re = D * ((b + b⁻¹).re / 2 - ζ.re / D - h) := by field_simp; ring
    rw [InStrip, a, d, mul_pos_iff_of_pos_left A1, mul_pos_iff_of_pos_left D1, sub_pos, sub_pos]
  have hδ : ∀ ζ, ∀ b ∈ B, -(A * ((b + b⁻¹).re / 2)) < ζ.re → ζ.re < D * ((b + b⁻¹).re / 2) →
      0 < δ ζ b ∧ δ ζ b < b.re ∧ InStrip A D (δ ζ b) b ζ := fun ζ b hb h1 h2 => by
    have p1 : 0 < (b + b⁻¹).re / 2 + ζ.re / A := by
      have : -((b + b⁻¹).re / 2) < ζ.re / A := by rw [lt_div_iff₀ A1]; linarith
      linarith
    have p2 : 0 < (b + b⁻¹).re / 2 - ζ.re / D := by
      have : ζ.re / D < (b + b⁻¹).re / 2 := by rw [div_lt_iff₀ D1]; linarith
      linarith
    have m : 0 < min b.re (min ((b + b⁻¹).re / 2 + ζ.re / A) ((b + b⁻¹).re / 2 - ζ.re / D)) :=
      lt_min hb.1 (lt_min p1 p2)
    have m1 := min_le_left b.re (min ((b + b⁻¹).re / 2 + ζ.re / A) ((b + b⁻¹).re / 2 - ζ.re / D))
    have m2 := (min_le_right b.re (min ((b + b⁻¹).re / 2 + ζ.re / A) ((b + b⁻¹).re / 2 - ζ.re / D))).trans (min_le_left _ _)
    have m3 := (min_le_right b.re (min ((b + b⁻¹).re / 2 + ζ.re / A) ((b + b⁻¹).re / 2 - ζ.re / D))).trans (min_le_right _ _)
    refine ⟨half_pos m, (half_lt_self m).trans_le m1, (iff _ _ _).2 ⟨(half_lt_self m).trans_le m2, (half_lt_self m).trans_le m3⟩⟩
  have cont : ∀ (c : ℝ), ∀ b ∈ B, ContinuousAt (fun b : ℂ => c * ((b + b⁻¹).re / 2)) b := fun c b hb =>
    continuousAt_const.mul ((continuous_re.continuousAt.comp (continuousAt_id.add (continuousAt_inv₀ (inv b hb).1))).div_const 2)
  let a : ℕ → ℂ → ℂ → ℂ := fun k η b =>
    (if k = 0 then 1 else if k = 1 then -3 else 3) - (if k = A then (-1) ^ A * e (-((η + A * b) * b)) else 0)
  have ha : ∀ k η, ∀ b ∈ B, AnalyticAt ℂ (fun p : ℂ × ℂ => a k p.1 p.2) (η, b) := fun k η b _ => by
    refine analyticAt_const.fun_sub ?_
    split_ifs
    · refine analyticAt_const.fun_mul ?_
      unfold e
      exact (analyticAt_const.fun_mul ((analyticAt_fst.fun_add (analyticAt_const.fun_mul analyticAt_snd)).fun_mul
        analyticAt_snd).fun_neg).cexp
    · exact analyticAt_const
  have good : StripRecursionN.Good 3 B id a (fun b => -(A * ((b + b⁻¹).re / 2))) (fun b => D * ((b + b⁻¹).re / 2))
      (fun ζ b => powLine A D (δ ζ b) b ζ) := by
    refine ⟨fun b hb => (cont A b hb).neg, fun b hb => cont D b hb, fun b hb => ?_, fun ζ b hb h1 h2 => ?_,
      fun η b hb h1 h2 => ?_⟩
    · obtain ⟨-, i1, i2⟩ := inv b hb
      have : (D : ℝ) * ((b + b⁻¹).re / 2) + A * ((b + b⁻¹).re / 2) = 3 * ((b + b⁻¹).re / 2) := by rw [← s3]; ring
      simp only [id]; push_cast; linarith
    · obtain ⟨b0, i1, i2⟩ := inv b hb
      obtain ⟨d0, d1, d2⟩ := hδ ζ b hb h1 h2
      refine (powLine_analyticAt hb.1 (goodLine_right hb.1 d0) d2).congr ?_
      have cz : ContinuousAt (fun p : ℂ × ℂ => p.1.re) (ζ, b) := continuous_re.continuousAt.comp continuousAt_fst
      have cb : ContinuousAt (fun p : ℂ × ℂ => p.2.re) (ζ, b) := continuous_re.continuousAt.comp continuousAt_snd
      have cl : ∀ c : ℝ, ContinuousAt (fun p : ℂ × ℂ => c * ((p.2 + p.2⁻¹).re / 2)) (ζ, b) := fun c =>
        ContinuousAt.comp (g := fun b : ℂ => c * ((b + b⁻¹).re / 2)) (f := fun p : ℂ × ℂ => p.2) (cont c b hb) continuousAt_snd
      have cg : ContinuousAt (fun p : ℂ × ℂ => (p.2 + p.2⁻¹).re / 2) (ζ, b) := by simpa using cl 1
      obtain ⟨q1, q2⟩ := (iff _ _ _).1 d2
      filter_upwards [continuousAt_snd.eventually (hB.mem_nhds hb), (cl A).neg.eventually_lt cz h1, cz.eventually_lt (cl D) h2,
        continuousAt_const.eventually_lt cb d1, continuousAt_const.eventually_lt (cg.add (cz.div_const (A : ℝ))) q1,
        continuousAt_const.eventually_lt (cg.sub (cz.div_const (D : ℝ))) q2] with p pB p1 p2 p3 p4 p5
      obtain ⟨e0, e1, e2⟩ := hδ p.1 p.2 pB p1 p2
      obtain ⟨-, j1, -⟩ := inv p.2 pB
      exact powLine_indep hAD pB.1 d0 p3 (p3.trans j1) ((iff _ _ _).2 ⟨p4, p5⟩) e0 e1 (e1.trans j1) e2
    · obtain ⟨b0, i1, i2⟩ := inv b hb
      simp only [id] at h2 ⊢
      obtain ⟨h, hh⟩ : ∃ h, h = -(b.re / 2) := ⟨_, rfl⟩
      have b1 := hb.1
      have pt : ∀ k : ℕ, k ≤ 3 → -(A * ((b + b⁻¹).re / 2)) < (η + k * b).re ∧ (η + k * b).re < D * ((b + b⁻¹).re / 2) := by
        intro k hk
        have : (k : ℝ) ≤ 3 := by exact_mod_cast hk
        have r : (η + k * b).re = η.re + k * b.re := by simp
        have k0 : (0 : ℝ) ≤ k * b.re := by positivity
        rw [r]; push_cast at h2
        constructor
        · linarith
        · nlinarith
      have val : ∀ k : ℕ, k ≤ 3 → InStrip A D h b (η + k * b) ∧ powLine A D (δ (η + k * b) b) b (η + k * b) =
          powLine A D h b (η + k * b) + 2 * Real.pi * coef2 (powNumer A D b (η + k * b)) := by
        intro k hk
        obtain ⟨d0, d1, d2⟩ := hδ _ b hb (pt k hk).1 (pt k hk).2
        obtain ⟨q1, q2⟩ := (iff _ _ _).1 d2
        have s := powLine_sub hAD b1 (h₀ := h) (by linarith) d0 (by linarith) (by linarith) d1 (d1.trans i1) d2
        exact ⟨(iff _ _ _).2 ⟨by linarith, by linarith⟩, by linear_combination s⟩
      have g0 := val 0 (by norm_num)
      have g1 := val 1 (by norm_num)
      have g2 := val 2 (by norm_num)
      have g3 := val 3 (by norm_num)
      have gA := val A (by omega)
      have p0 : η + ((0 : ℕ) : ℂ) * b = (η + A * b) - A * b := by push_cast; ring
      have p1 : η + ((1 : ℕ) : ℂ) * b = (η + A * b) + (1 - A) * b := by push_cast; ring
      have p2 : η + ((2 : ℕ) : ℂ) * b = (η + A * b) + (2 - A) * b := by push_cast; ring
      have p3 : η + ((3 : ℕ) : ℂ) * b = (η + A * b) + (3 - A) * b := by push_cast; ring
      have st := powLine_step (ζ := η + A * b) hAD b1 (Or.inl rfl) (h := h) (by linarith) (by linarith) (by linarith) (by linarith)
        (by linarith) (p0 ▸ g0.1) (p1 ▸ g1.1) (p2 ▸ g2.1) (p3 ▸ g3.1)
      have cs := coef2_powNumer_step A D b1 b (η + A * b)
      rw [← p0, ← p1, ← p2, ← p3] at st cs
      have sum : ∀ f : ℕ → ℂ, ∑ k ∈ Finset.range 3, a k η b * f k =
          f 0 - 3 * f 1 + 3 * f 2 - (-1) ^ A * e (-((η + A * b) * b)) * f A := by
        intro f
        have : A = 1 ∨ A = 2 := by omega
        simp only [Finset.sum_range_succ, Finset.sum_range_zero, a]
        rcases this with h | h <;> simp [h] <;> ring
      rw [sum (fun k => powLine A D (δ (η + k * b) b) b (η + k * b)), g3.2]
      simp only [g0.2, g1.2, g2.2, gA.2]
      linear_combination -st - 2 * Real.pi * cs
  obtain ⟨G, aG, eG⟩ := StripRecursionN.exists_extension (σ := 1) (by norm_num) one_ne_zero
    (fun η b => by simp [a, hA.symm]) hB (fun b _ => analyticAt_id) (fun b hb => hb.1) ha good
  refine ⟨G, fun ζ b h1 h2 => aG ζ b ⟨h1, h2⟩, fun ζ b h h1 h2 h3 h4 h5 => ?_⟩
  have hb : b ∈ B := ⟨h1, h2⟩
  obtain ⟨-, i1, i2⟩ := inv b hb
  obtain ⟨u, v⟩ := h5
  have l1 : -(A * ((b + b⁻¹).re / 2)) < ζ.re := by nlinarith
  have l2 : ζ.re < D * ((b + b⁻¹).re / 2) := by nlinarith
  obtain ⟨d0, d1, d2⟩ := hδ ζ b hb l1 l2
  rw [eG ζ b hb l1 l2]
  exact powLine_indep hAD h1 d0 d1 (d1.trans i1) d2 h3 h4 (h4.trans i1) ⟨u, v⟩

end Complex.Faddeev
