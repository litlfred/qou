import QOU.Core.HyperbolicVolume.HoroForm
import QOU.Core.HyperbolicVolume.Coordinates
import QOU.Transcendental.HyperbolicVolume.Isometry.VolImageIsometry
import QOU.Transcendental.FluidDynamics.HyperbolicSpace3.Metric
import QOU.Transcendental.HyperbolicVolume.Moebius.CoshDistEqBf

/-!
# Linear maps that preserve the Lorentz form act on `H³` and preserve volume

Archimedean step: T3 vol_preimage_lorentz
-/

set_option autoImplicit false

open QOU.FluidDynamics

namespace QOU.HyperbolicVolume

/-- The form of two lifted points is positive. -/
theorem Bf_liftH_pos (p q : H3) : 0 < Bf (liftH p) (liftH q) := by
  have hp := p.pos
  have hq := q.pos
  simp only [Bf, liftH, Complex.sq_norm, Complex.normSq_apply]
  nlinarith [sq_nonneg (p.z.re - q.z.re), sq_nonneg (p.z.im - q.z.im), sq_nonneg p.t,
    sq_nonneg q.t, mul_pos hp hp, mul_pos hq hq]

/-- A timelike vector with positive last coordinate is a positive multiple of a lifted point. -/
theorem exists_liftH_eq {X : ℝ × ℂ × ℝ} (hQ : 0 < Q X) (hc : 0 < X.2.2) :
    ∃ p : H3, liftH p = X.2.2⁻¹ • X ∧ p.t = √(Q X) / X.2.2 := by
  refine ⟨⟨X.2.2⁻¹ • X.2.1, √(Q X) / X.2.2, div_pos (Real.sqrt_pos.2 hQ) hc⟩, ?_, rfl⟩
  refine Prod.ext ?_ (Prod.ext rfl ?_)
  · simp only [liftH, Prod.smul_fst, smul_eq_mul]
    rw [norm_smul, mul_pow, div_pow, Real.sq_sqrt hQ.le, Real.norm_of_nonneg (inv_pos.2 hc).le,
      Complex.sq_norm, Q]
    field_simp; ring
  · simp only [liftH, Prod.smul_snd, smul_eq_mul]
    field_simp

/-- **A linear map that preserves the Lorentz form and one point of the upper sheet** acts on `H³`
by an isometry. -/
theorem exists_isometry_of_lorentz {A B : ℝ × ℂ × ℝ →ₗ[ℝ] ℝ × ℂ × ℝ}
    (hA : ∀ X Y, Bf (A X) (A Y) = Bf X Y) (hAB : ∀ X, A (B X) = X) {p₀ : H3} (h₀ : 0 < (A (liftH p₀)).2.2) :
    ∃ φ : H3 → H3, Isometry φ ∧ Function.Surjective φ ∧ ∀ p, ∃ r : ℝ, 0 < r ∧ A (liftH p) = r • liftH (φ p) := by
  have hQ : ∀ X, Q (A X) = Q X := fun X => by
    have := hA X X
    simpa only [Bf, Q_eq] using (by simp only [Bf] at this; simp only [Q_eq]; linarith :
      Q (A X) = Q X)
  have hQp : ∀ p, 0 < Q (A (liftH p)) := fun p => by
    rw [hQ, Q_liftH]; exact pow_pos p.pos 2
  have hpos : ∀ p, 0 < (A (liftH p)).2.2 := by
    intro p
    by_contra hneg
    have h1 := hQp p
    have hne : (A (liftH p)).2.2 ≠ 0 := by
      intro h0
      rw [Q_eq, h0] at h1
      nlinarith [sq_nonneg (A (liftH p)).2.1.re, sq_nonneg (A (liftH p)).2.1.im]
    have hlt : 0 < (-A (liftH p)).2.2 := by
      have := lt_of_le_of_ne (not_lt.1 hneg) hne
      simpa using this
    have h2 : 0 < Q (-A (liftH p)) := by
      rw [show -A (liftH p) = (-1 : ℝ) • A (liftH p) by simp, Q_smul]; simpa using h1
    obtain ⟨p1, e1, -⟩ := exists_liftH_eq h2 hlt
    obtain ⟨p2, e2, -⟩ := exists_liftH_eq (hQp p₀) h₀
    have h3 := Bf_liftH_pos p1 p2
    rw [e1, e2, Bf_smul, show -A (liftH p) = (-1 : ℝ) • A (liftH p) by simp,
      show A (liftH p₀) = (1 : ℝ) • A (liftH p₀) by simp, Bf_smul, hA] at h3
    have h4 := Bf_liftH_pos p p₀
    have h5 : 0 < ((-1 : ℝ) • A (liftH p)).2.2⁻¹ := by
      rw [show (-1 : ℝ) • A (liftH p) = -A (liftH p) by simp]; exact inv_pos.2 hlt
    have h6 : 0 < ((1 : ℝ) • A (liftH p₀)).2.2⁻¹ := by rw [one_smul]; exact inv_pos.2 h₀
    nlinarith [mul_pos (mul_pos h5 h6) h4]
  choose φ hφ ht using fun p => exists_liftH_eq (hQp p) (hpos p)
  have hr : ∀ p, A (liftH p) = (A (liftH p)).2.2 • liftH (φ p) := fun p => by
    rw [hφ, smul_smul, mul_inv_cancel₀ (hpos p).ne', one_smul]
  have hinj : ∀ p q : H3, ∀ r : ℝ, r • liftH p = liftH q → p = q := fun p q r h => by
    have h1 := congrArg (fun X : ℝ × ℂ × ℝ => X.2.2) h
    simp only [liftH, Prod.smul_snd, smul_eq_mul, mul_one] at h1
    rw [h1, one_smul] at h
    have h2 := congrArg Q h
    rw [Q_liftH, Q_liftH] at h2
    exact H3.ext (congrArg (fun X : ℝ × ℂ × ℝ => X.2.1) h)
      ((pow_left_inj₀ p.pos.le q.pos.le two_ne_zero).1 h2)
  have hsurj : Function.Surjective φ := by
    intro q
    have hBq : 0 < Q (B (liftH q)) := by rw [← hQ, hAB, Q_liftH]; exact pow_pos q.pos 2
    have hne : (B (liftH q)).2.2 ≠ 0 := by
      intro h0
      rw [Q_eq, h0] at hBq
      nlinarith [sq_nonneg (B (liftH q)).2.1.re, sq_nonneg (B (liftH q)).2.1.im]
    have hex : ∃ (p : H3) (r : ℝ), liftH p = r • B (liftH q) := by
      rcases hne.lt_or_gt with h | h
      · have h2 : 0 < Q ((-1 : ℝ) • B (liftH q)) := by rw [Q_smul]; simpa using hBq
        obtain ⟨p, hp, -⟩ := exists_liftH_eq h2 (by simpa using h)
        exact ⟨p, _, by rw [hp, smul_smul]⟩
      · obtain ⟨p, hp, -⟩ := exists_liftH_eq hBq h
        exact ⟨p, _, hp⟩
    obtain ⟨p, r, hp⟩ := hex
    refine ⟨p, hinj _ _ ((A (liftH p)).2.2 / r) ?_⟩
    have h1 := hr p
    have h2 : A (liftH p) = r • liftH q := by rw [hp, map_smul, hAB]
    have hr0 : r ≠ 0 := by
      rintro rfl
      have := hQp p
      rw [h2, zero_smul] at this
      simp [Q] at this
    rw [div_eq_inv_mul, ← smul_smul, ← h1, h2, smul_smul, inv_mul_cancel₀ hr0, one_smul]
  refine ⟨φ, Isometry.of_dist_eq fun p q => ?_, hsurj, fun p => ⟨_, hpos p, hr p⟩⟩
  have hcosh : Real.cosh (dist (φ p) (φ q)) = Real.cosh (dist p q) := by
    have hp := p.pos
    have hq := q.pos
    rw [cosh_dist_eq_Bf, cosh_dist_eq_Bf, hφ, hφ, Bf_smul, hA, ht, ht, hQ, hQ, Q_liftH, Q_liftH, Real.sqrt_sq hp.le,
      Real.sqrt_sq hq.le]
    have h1 := (hpos p).ne'
    have h2 := (hpos q).ne'
    field_simp
  exact Real.cosh_strictMonoOn.injOn dist_nonneg dist_nonneg hcosh

/-- **The volume of a set defined through the lift is invariant** under such maps. -/
theorem vol_preimage_lorentz {A B : ℝ × ℂ × ℝ →ₗ[ℝ] ℝ × ℂ × ℝ}
    (hA : ∀ X Y, Bf (A X) (A Y) = Bf X Y) (hAB : ∀ X, A (B X) = X) {p₀ : H3}
    (h₀ : 0 < (A (liftH p₀)).2.2) {s : Set (ℝ × ℂ × ℝ)}
    (hs : ∀ X ∈ s, ∀ r : ℝ, 0 < r → r • X ∈ s) :
    H3.vol {p | A (liftH p) ∈ s} = H3.vol {p | liftH p ∈ s} := by
  obtain ⟨φ, hφ, hsurj, h⟩ := exists_isometry_of_lorentz hA hAB h₀
  rw [← vol_image_isometry hφ]
  congr 1
  ext q
  constructor
  · rintro ⟨p, hp, rfl⟩
    obtain ⟨r, hr, e⟩ := h p
    have := hs _ hp r⁻¹ (inv_pos.2 hr)
    rwa [e, smul_smul, inv_mul_cancel₀ hr.ne', one_smul] at this
  · intro hq
    obtain ⟨p, rfl⟩ := hsurj q
    obtain ⟨r, hr, e⟩ := h p
    exact ⟨p, by rw [Set.mem_setOf_eq, e]; exact hs _ hq r hr, rfl⟩

end QOU.HyperbolicVolume
