import QOU.Transcendental.PillowSolid.CapSlide
import QOU.Transcendental.PillowSolid.Coordinates
import QOU.Transcendental.SimplexGluing.CrossingDrawing

/-!
# The corners of a half twist can be moved along straight edges

In a crossing two of the four corners make a half turn round each other. Here the round path is replaced by one that is a union of straight edges when the
pillowcase grows with the time: the first corner waits, goes to the middle of the front, goes to the other corner, and waits. The second one does the same on the
back.

* `slideStrand b α t`: the four corners at the time `t`, for the letter `b`. In the coordinates `pillowCoord` the first moving corner is at
  `(c, -d, 1 - d)` with `c = slideP α t` and `d = slideR α t`.
* `exists_corner_slide`: an isotopy of the pillowcase, trivial at both ends, that takes the corners moved by the half twists to `slideStrand`.

Archimedean step: T3 `exists_corner_slide`
-/

set_option autoImplicit false

open Set Topology Real

namespace QOU.Core.SimplexGluing

open QOU.Core.OctahedralGluing.Word

/-- The first half of the move. -/
noncomputable def slideU (t : ℝ) : ℝ := max 0 (min 1 (4 * t - 1))

/-- The second half of the move. -/
noncomputable def slideV (t : ℝ) : ℝ := max 0 (min 1 (4 * t - 2))

/-- The first coordinate of the first moving corner. -/
noncomputable def slideP (α t : ℝ) : ℝ := (α * (1 - slideU t) - slideV t * (α + 2)) / (α + slideU t + slideV t)

/-- Minus the second coordinate of the first moving corner. -/
noncomputable def slideR (α t : ℝ) : ℝ :=
  (α * (1 - slideU t) + (slideU t - slideV t) * ((α + 1) / 2) + slideV t * (α + 2)) / (α + slideU t + slideV t)

/-- **The four corners at the time `t` of a crossing.** -/
noncomputable def slideStrand (b : Bool) (α t : ℝ) (j : Fin 4) : Pillowcase ℝ :=
  pillowFlip b (Pillowcase.mk (![(0, 0), (1, 0), ((1 - slideP α t) / 2, (1 + slideR α t) / 2),
    ((1 - slideP α t) / 2 - 1, (1 + slideR α t) / 2)] j))

/-- **The corners can be moved along straight edges.** -/
theorem exists_corner_slide {Ψ : Bool → ℝ → Pillowcase ℝ ≃ Pillowcase ℝ} (hΨ : HalfTwists Ψ) (b : Bool) {α : ℝ} (hα : 0 < α) :
    ∃ Θ : ℝ → Pillowcase ℝ ≃ Pillowcase ℝ, Continuous (fun p : ℝ × Pillowcase ℝ => Θ p.1 p.2) ∧
      Continuous (fun p : ℝ × Pillowcase ℝ => (Θ p.1).symm p.2) ∧ (∀ t, t ≤ 0 ∨ 1 ≤ t → Θ t = Equiv.refl _) ∧
      ∀ t ∈ Icc (0 : ℝ) 1, ∀ z, (∃ q, Θ t (Ψ b t (strandCorner q)) = z) ↔ ∃ j, slideStrand b α t j = z := by
  have uv : ∀ t, 0 ≤ slideV t ∧ slideV t ≤ slideU t ∧ slideU t ≤ 1 := fun t =>
    ⟨le_max_left _ _, max_le_max_left _ (min_le_min_left _ (by linarith)), max_le zero_le_one (min_le_left _ _)⟩
  have uv' : ∀ t, slideU t = 1 ∨ slideV t = 0 := fun t => by
    rcases le_total (4 * t - 2) 0 with h | h
    · right; exact max_eq_left ((min_le_right _ _).trans h)
    · left; unfold slideU; rw [min_eq_left (by linarith), max_eq_right zero_le_one]
  have cU : Continuous slideU := by unfold slideU; fun_prop
  have cV : Continuous slideV := by unfold slideV; fun_prop
  have den : ∀ t, 0 < α + slideU t + slideV t := fun t => by have := uv t; linarith
  have cp : Continuous (slideP α) := by
    unfold slideP
    exact ((continuous_const.mul (continuous_const.sub cU)).sub (cV.mul continuous_const)).div
      ((continuous_const.add cU).add cV) fun t => (den t).ne'
  have cr : Continuous (slideR α) := by
    unfold slideR
    exact (((continuous_const.mul (continuous_const.sub cU)).add ((cU.sub cV).mul continuous_const)).add (cV.mul continuous_const)).div
      ((continuous_const.add cU).add cV) fun t => (den t).ne'
  have r0 : ∀ t, 0 < slideR α t := fun t => by
    obtain ⟨h1, h2, h3⟩ := uv t
    refine div_pos ?_ (den t)
    have a1 : 0 ≤ α * (1 - slideU t) := mul_nonneg hα.le (by linarith)
    have a2 : 0 ≤ (slideU t - slideV t) * ((α + 1) / 2) := mul_nonneg (by linarith) (by linarith)
    have a3 : 0 ≤ slideV t * (α + 2) := mul_nonneg h1 (by linarith)
    rcases uv' t with h | h
    · rw [h] at a2 ⊢
      rcases h1.eq_or_lt with h' | h'
      · rw [← h']; nlinarith
      · have := mul_pos h' (show 0 < α + 2 by linarith); linarith
    · rw [h] at a2 ⊢
      rcases h3.eq_or_lt with h' | h'
      · rw [h']; nlinarith
      · have := mul_pos hα (show 0 < 1 - slideU t by linarith); linarith
  have r1 : ∀ t, slideR α t ≤ 1 := fun t => by
    obtain ⟨h1, h2, h3⟩ := uv t
    refine (div_le_one (den t)).2 ?_
    rcases uv' t with h | h <;> rw [h] <;> nlinarith
  have pr : ∀ t, |slideP α t| ≤ slideR α t := fun t => by
    obtain ⟨h1, h2, h3⟩ := uv t
    have a1 : 0 ≤ α * (1 - slideU t) := mul_nonneg hα.le (by linarith)
    have a2 : 0 ≤ (slideU t - slideV t) * ((α + 1) / 2) := mul_nonneg (by linarith) (by linarith)
    have a3 : 0 ≤ slideV t * (α + 2) := mul_nonneg h1 (by linarith)
    unfold slideP slideR
    rw [abs_div, abs_of_pos (den t)]
    exact div_le_div_of_nonneg_right (abs_le.2 ⟨by linarith, by linarith⟩) (den t).le
  -- the path in the chart
  let v : ℝ → ℝ × ℝ := fun t => capChart (Pillowcase.mk ((1 - slideP α t) / 2, (1 + slideR α t) / 2))
  obtain ⟨cl, cc, -, inv, -, -, hinv'⟩ := exists_cap_chart
  have cm := pillow_topology.1
  have cv : Continuous v := cc.comp (cm.comp (((continuous_const.sub cp).div_const _).prodMk ((continuous_const.add cr).div_const _)))
  have ends : ∀ t, slideU t = slideV t → slideR α t = 1 := fun t h => by
    have := den t
    unfold slideR
    rw [div_eq_one_iff_eq this.ne', h]
    rcases uv' t with h' | h' <;> [rw [← h, h']; rw [h']] <;> ring
  have u0 : slideU 0 = 0 ∧ slideV 0 = 0 := by unfold slideU slideV; norm_num
  have u1 : slideU 1 = 1 ∧ slideV 1 = 1 := by unfold slideU slideV; norm_num
  have p0 : slideP α 0 = 1 := by
    unfold slideP; rw [u0.1, u0.2, div_eq_one_iff_eq (by linarith)]; ring
  have p1 : slideP α 1 = -1 := by
    unfold slideP; rw [u1.1, u1.2, div_eq_iff (by linarith)]; ring
  have rr0 : slideR α 0 = 1 := ends 0 (u0.1.trans u0.2.symm)
  have rr1 : slideR α 1 = 1 := ends 1 (u1.1.trans u1.2.symm)
  have x0 : ∀ t, 0 ≤ (1 - slideP α t) / 2 ∧ (1 - slideP α t) / 2 ≤ 1 := fun t => by
    obtain ⟨h1, h2⟩ := abs_le.1 (pr t)
    have := r1 t
    constructor <;> linarith
  have lev : ∀ t, cos (π * ((1 + slideR α t) / 2)) < 0 := fun t =>
    cos_neg_of_pi_div_two_lt_of_lt (by nlinarith [pi_pos, mul_pos pi_pos (r0 t)]) (by nlinarith [pi_pos, r1 t])
  obtain ⟨Θ, c1, c2, h1, h2, h3⟩ := exists_cap_slide (v := v) cv.continuousOn
    (by
      change (cos (π * ((1 - slideP α 0) / 2)) * (1 + cos (π * ((1 + slideR α 0) / 2)) / 2),
        sin (π * ((1 - slideP α 0) / 2)) * sin (π * ((1 + slideR α 0) / 2))) = _
      rw [p0, rr0]
      norm_num)
    (by
      change (cos (π * ((1 - slideP α 1) / 2)) * (1 + cos (π * ((1 + slideR α 1) / 2)) / 2),
        sin (π * ((1 - slideP α 1) / 2)) * sin (π * ((1 + slideR α 1) / 2))) = _
      rw [p1, rr1]
      norm_num)
    (fun t _ => mul_nonneg (sin_nonneg_of_nonneg_of_le_pi (mul_nonneg pi_pos.le (x0 t).1) (by nlinarith [pi_pos, (x0 t).2]))
      (sin_nonneg_of_nonneg_of_le_pi (mul_nonneg pi_pos.le (by linarith [r0 t])) (by nlinarith [pi_pos, r1 t])))
    (fun t _ h => by
      -- the centre of the disc is not on the path
      have h4 : cos (π * ((1 - slideP α t) / 2)) * (1 + cos (π * ((1 + slideR α t) / 2)) / 2) = 0 := congrArg Prod.fst h
      have h5 : sin (π * ((1 - slideP α t) / 2)) * sin (π * ((1 + slideR α t) / 2)) = 0 := congrArg Prod.snd h
      have h6 := (mul_eq_zero.1 h4).resolve_right (by linarith [neg_one_le_cos (π * ((1 + slideR α t) / 2))])
      have h7 : slideP α t = 0 := by
        have := injOn_cos (show π * ((1 - slideP α t) / 2) ∈ Icc 0 π from ⟨mul_nonneg pi_pos.le (x0 t).1, by nlinarith [pi_pos, (x0 t).2]⟩)
          (show π / 2 ∈ Icc 0 π from ⟨by linarith [pi_pos], by linarith [pi_pos]⟩) (h6.trans cos_pi_div_two.symm)
        have := mul_left_cancel₀ pi_ne_zero (this.trans (div_eq_mul_one_div π 2))
        linarith
      have h8 : sin (π * ((1 + slideR α t) / 2)) = 0 := by
        refine (mul_eq_zero.1 h5).resolve_left ?_
        rw [h7, sub_zero, ← div_eq_mul_one_div, sin_pi_div_two]; exact one_ne_zero
      have h9 : slideR α t < 1 := by
        obtain ⟨k1, k2, k3⟩ := uv t
        have h7 := (div_eq_zero_iff.1 h7).resolve_right (den t).ne'
        refine (div_lt_one (den t)).2 ?_
        rcases uv' t with h | h
        · rw [h] at h7 ⊢
          have : slideV t = 0 := by nlinarith
          rw [this]; linarith
        · rw [h] at h7 ⊢
          have : slideU t = 1 := by nlinarith
          rw [this]; linarith
      exact (sin_pos_of_pos_of_lt_pi (mul_pos pi_pos (by linarith [r0 t])) (by nlinarith [pi_pos])).ne' h8)
    (fun t _ => by
      change (cos (π * ((1 - slideP α t) / 2)) * (1 + cos (π * ((1 + slideR α t) / 2)) / 2)) ^ 2 +
        (sin (π * ((1 - slideP α t) / 2)) * sin (π * ((1 + slideR α t) / 2))) ^ 2 < 1
      have k1 := sin_sq_add_cos_sq (π * ((1 - slideP α t) / 2))
      have k2 := sin_sq_add_cos_sq (π * ((1 + slideR α t) / 2))
      have k3 := lev t
      have k4 := neg_one_le_cos (π * ((1 + slideR α t) / 2))
      rw [mul_pow, mul_pow]
      have s0 : 0 ≤ sin (π * ((1 - slideP α t) / 2)) ^ 2 := sq_nonneg _
      generalize cos (π * ((1 + slideR α t) / 2)) = k at *
      generalize sin (π * ((1 + slideR α t) / 2)) ^ 2 = l at *
      generalize sin (π * ((1 - slideP α t) / 2)) ^ 2 = m at *
      have m0 : 0 ≤ cos (π * ((1 - slideP α t) / 2)) ^ 2 := sq_nonneg _
      generalize cos (π * ((1 - slideP α t) / 2)) ^ 2 = c at *
      have a1 : (1 + k / 2) ^ 2 < 1 := by nlinarith
      have a2 : l < 1 := by nlinarith
      rcases m0.eq_or_lt with h | h
      · rw [← h] at k1 ⊢; nlinarith
      · nlinarith [mul_lt_mul_of_pos_left a1 h, mul_le_mul_of_nonneg_left a2.le s0])
  have cs : Continuous pillowSwap := continuous_quot_lift _ (cm.comp continuous_swap)
  have ff : ∀ z, pillowFlip b (pillowFlip b z) = z := by
    cases b
    · rintro ⟨x⟩; rfl
    · intro z; rfl
  have cf : Continuous (pillowFlip b) := by
    cases b
    · exact cs
    · exact continuous_id
  let σ : Pillowcase ℝ ≃ Pillowcase ℝ := ⟨pillowFlip b, pillowFlip b, ff, ff⟩
  have cq : Continuous fun p : ℝ × Pillowcase ℝ => (p.1, pillowFlip b p.2) := continuous_fst.prodMk (cf.comp continuous_snd)
  -- the four corners
  have four : ∀ {P : Pillowcase ℝ → Prop}, (∃ q, P (strandCorner q)) ↔ P (pillowFlip b (Pillowcase.mk (0, 0))) ∨ P (pillowFlip b (Pillowcase.mk (1, 0))) ∨
      P (pillowFlip b (Pillowcase.mk (0, 1))) ∨ P (pillowFlip b (Pillowcase.mk (1, 1))) := by
    intro P
    cases b
    · constructor
      · rintro ⟨_ | q, h⟩
        · exact .inl h
        · fin_cases q
          exacts [.inr (.inr (.inl h)), .inr (.inr (.inr h)), .inr (.inl h)]
      · rintro (h | h | h | h)
        exacts [⟨none, h⟩, ⟨some 2, h⟩, ⟨some 0, h⟩, ⟨some 1, h⟩]
    · constructor
      · rintro ⟨_ | q, h⟩
        · exact .inl h
        · fin_cases q
          exacts [.inr (.inl h), .inr (.inr (.inr h)), .inr (.inr (.inl h))]
      · rintro (h | h | h | h)
        exacts [⟨none, h⟩, ⟨some 0, h⟩, ⟨some 2, h⟩, ⟨some 1, h⟩]
  refine ⟨fun t => σ.trans ((Θ t).trans σ), cf.comp (c1.comp cq), cf.comp (c2.comp cq), fun t ht => ?_, fun t ht z => ?_⟩
  · refine Equiv.ext fun z => ?_
    change pillowFlip b (Θ t (pillowFlip b z)) = z
    rw [h1 t ht]; exact ff z
  · have cap : ∀ x ∈ ({0, 1} : Set ℝ), Θ t (pillowFlip b (Ψ b t (pillowFlip b (Pillowcase.mk (x, 0))))) = Pillowcase.mk (x, 0) := by
      intro x hx
      rw [hΨ.fixed b t x hx, ff]
      refine h2 t _ ?_
      change 0 ≤ cos (π * 0)
      rw [mul_zero, cos_zero]; exact zero_le_one
    have eq : ∀ {z z'}, capLevel z ≤ 0 → capLevel z' ≤ 0 → capChart z = capChart z' → z = z' := fun h h' e => by
      rw [← hinv' _ h, ← hinv' _ h', e]
    have e0 : Θ t (pillowFlip b (Ψ b t (pillowFlip b (Pillowcase.mk (0, 1))))) =
        Pillowcase.mk ((1 - slideP α t) / 2, (1 + slideR α t) / 2) := by
      obtain ⟨k1, k2⟩ := hΨ.turn b t ht.1 ht.2 0 (.inl rfl)
      rw [sub_zero] at k2
      obtain ⟨k3, k4⟩ := (h3 t ht _ k1).1 k2
      exact eq k3 (lev t).le k4
    have e1 : Θ t (pillowFlip b (Ψ b t (pillowFlip b (Pillowcase.mk (1, 1))))) =
        Pillowcase.mk ((1 - slideP α t) / 2 - 1, (1 + slideR α t) / 2) := by
      obtain ⟨k1, k2⟩ := hΨ.turn b t ht.1 ht.2 1 (.inr rfl)
      have : rotate t (1 / 2 - 1, 0) = -rotate t (1 / 2, 0) := by
        unfold rotate
        exact Prod.ext (by change (1 / 2 - 1 : ℝ) * _ - 0 * _ = -(1 / 2 * _ - 0 * _); ring)
          (by change (1 / 2 - 1 : ℝ) * _ + 0 * _ = -(1 / 2 * _ + 0 * _); ring)
      rw [this] at k2
      obtain ⟨k3, k4⟩ := (h3 t ht _ k1).2 k2
      refine eq k3 (lev t).le (k4.trans ?_)
      change -(cos (π * ((1 - slideP α t) / 2)) * (1 + cos (π * ((1 + slideR α t) / 2)) / 2),
        sin (π * ((1 - slideP α t) / 2)) * sin (π * ((1 + slideR α t) / 2))) =
        (cos (π * ((1 - slideP α t) / 2 - 1)) * (1 + cos (π * ((1 + slideR α t) / 2)) / 2),
        sin (π * ((1 - slideP α t) / 2 - 1)) * sin (π * ((1 + slideR α t) / 2)))
      rw [mul_sub, mul_one, cos_sub_pi, sin_sub_pi]
      exact Prod.ext (neg_mul _ _).symm (neg_mul _ _).symm
    change (∃ q, pillowFlip b (Θ t (pillowFlip b (Ψ b t (strandCorner q)))) = z) ↔ _
    rw [four (P := fun y => pillowFlip b (Θ t (pillowFlip b (Ψ b t y))) = z), cap 0 (.inl rfl), cap 1 (.inr rfl), e0, e1]
    constructor
    · rintro (h | h | h | h)
      exacts [⟨0, h⟩, ⟨1, h⟩, ⟨2, h⟩, ⟨3, h⟩]
    · rintro ⟨j, h⟩
      fin_cases j
      exacts [.inl h, .inr (.inl h), .inr (.inr (.inl h)), .inr (.inr (.inr h))]

end QOU.Core.SimplexGluing
