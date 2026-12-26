import QOU.Transcendental.SimplexGluing.CapChart

/-!
# SimplexGluing: the shear of the pillowcase is the end of a half twist of two corners

* `exists_half_twist`: an isotopy `Φ` of the pillowcase from the identity to the shear `(x, y) ↦ (x + y, y)`. It
  fixes the corners `(0, 0)` and `(1, 0)`. In the round chart `capChart` of the half of the pillowcase around the
  corners `(0, 1)` and `(1, 1)`, these two corners go through a half turn round the centre of the disc: the first one
  over the front, where the second coordinate of the chart is positive, and the second one over the back.

So the shear that changes the slope of a rational tangle is a crossing of two strands.

Archimedean step: T3 `exists_half_twist`
-/

set_option autoImplicit false

open Set Topology Real

namespace QOU.Core.SimplexGluing

/-- The rotation of the plane by the angle `π t`. -/
noncomputable def rotate (t : ℝ) (v : ℝ × ℝ) : ℝ × ℝ :=
  (v.1 * cos (π * t) - v.2 * sin (π * t), v.1 * sin (π * t) + v.2 * cos (π * t))

/-- **The shear is the end of a half twist.** -/
theorem exists_half_twist : ∃ Φ : ℝ → Pillowcase ℝ ≃ Pillowcase ℝ,
    Continuous (fun p : ℝ × Pillowcase ℝ => Φ p.1 p.2) ∧ Continuous (fun p : ℝ × Pillowcase ℝ => (Φ p.1).symm p.2) ∧
      (∀ t ≤ 0, Φ t = Equiv.refl _) ∧ (∀ t, 1 ≤ t → ∀ x, Φ t (Pillowcase.mk x) = Pillowcase.mk (x.1 + x.2, x.2)) ∧
        (∀ t, Φ t (Pillowcase.mk (0, 0)) = Pillowcase.mk (0, 0) ∧ Φ t (Pillowcase.mk (1, 0)) = Pillowcase.mk (1, 0)) ∧
          ∀ t, 0 ≤ t → t ≤ 1 →
            (capLevel (Φ t (Pillowcase.mk (0, 1))) ≤ 0 ∧
              capChart (Φ t (Pillowcase.mk (0, 1))) = rotate t (1 / 2, 0)) ∧
            capLevel (Φ t (Pillowcase.mk (1, 1))) ≤ 0 ∧
              capChart (Φ t (Pillowcase.mk (1, 1))) = rotate t (-1 / 2, 0) := by
  obtain ⟨cl, cc, hdisc, inv, cinv, hinv, hinv'⟩ := exists_cap_chart
  obtain ⟨cm, om, t2, -⟩ := pillow_topology
  have sm : Function.Surjective (Pillowcase.mk (R := ℝ)) := Quot.exists_rep
  -- The triangle wave.
  obtain ⟨g, cg, godd, gper, glow⟩ : ∃ g : ℝ → ℝ, Continuous g ∧ (∀ y, g (-y) = -g y) ∧
      (∀ (y : ℝ) (n : ℤ), g (y + 2 * n) = g y) ∧ ∀ y : ℝ, |y| ≤ 1 / 2 → g y = 2 * y ∧ g (y + 1) = -(2 * y) := by
    have hpi := pi_pos
    have hl : ∀ y : ℝ, |y| ≤ 1 / 2 → arcsin (sin (π * y)) = π * y := fun y hy => by
      obtain ⟨h1, h2⟩ := abs_le.1 hy
      exact arcsin_sin (by nlinarith) (by nlinarith)
    refine ⟨fun y => 2 * arcsin (sin (π * y)) / π, ?_, fun y => ?_, fun y n => ?_, fun y hy => ⟨?_, ?_⟩⟩
    · exact (continuous_const.mul (continuous_arcsin.comp
        (continuous_sin.comp (continuous_const.mul continuous_id)))).div_const _
    · dsimp only; rw [mul_neg, sin_neg, arcsin_neg]; ring
    · dsimp only
      rw [show π * (y + 2 * n) = π * y + n * (2 * π) by ring, sin_add_int_mul_two_pi]
    · dsimp only; rw [hl y hy]; field_simp
    · dsimp only; rw [mul_add, mul_one, sin_add_pi, arcsin_neg, hl y hy]; field_simp
  -- Sliding the curves `y = const`.
  have hrel : ∀ (t : ℝ) (x y : ℝ × ℝ), PillowRel x y → PillowRel (x.1 + t * g x.2, x.2) (y.1 + t * g y.2, y.2) := by
    rintro t x y ⟨m, n, ⟨h1, h2⟩ | ⟨h1, h2⟩⟩
    · exact ⟨m, n, .inl ⟨by dsimp only; rw [h1, h2, gper]; ring, h2⟩⟩
    · exact ⟨m, n, .inr ⟨by dsimp only; rw [h1, h2, gper, godd]; ring, h2⟩⟩
  let L : ℝ → Pillowcase ℝ → Pillowcase ℝ := fun t =>
    Quot.map (fun x : ℝ × ℝ => (x.1 + t * g x.2, x.2)) (hrel t)
  have hL : ∀ t x, L t (Pillowcase.mk x) = Pillowcase.mk (x.1 + t * g x.2, x.2) := fun _ _ => rfl
  have cL : Continuous fun p : ℝ × Pillowcase ℝ => L p.1 p.2 := by
    have q : IsOpenQuotientMap (Prod.map (id : ℝ → ℝ) (Pillowcase.mk (R := ℝ))) :=
      IsOpenQuotientMap.id.prodMap ⟨sm, cm, om⟩
    rw [q.isQuotientMap.continuous_iff]
    exact cm.comp (((continuous_fst.comp continuous_snd).add
      (continuous_fst.mul (cg.comp (continuous_snd.comp continuous_snd)))).prodMk
        (continuous_snd.comp continuous_snd))
  have Ladd : ∀ s t z, L s (L t z) = L (t + s) z := by
    rintro s t ⟨x⟩
    refine congrArg Pillowcase.mk (Prod.ext ?_ rfl)
    change x.1 + t * g x.2 + s * g x.2 = x.1 + (t + s) * g x.2
    ring
  have L0 : ∀ z, L 0 z = z := by
    rintro ⟨x⟩
    exact congrArg Pillowcase.mk (Prod.ext (by change x.1 + 0 * g x.2 = x.1; ring) rfl)
  have Llev : ∀ t z, capLevel (L t z) = capLevel z := by rintro t ⟨x⟩; rfl
  -- Rotations.
  have rnorm : ∀ t v, (rotate t v).1 ^ 2 + (rotate t v).2 ^ 2 = v.1 ^ 2 + v.2 ^ 2 := fun t v => by
    have := sin_sq_add_cos_sq (π * t)
    unfold rotate
    linear_combination (v.1 ^ 2 + v.2 ^ 2) * this
  have radd : ∀ s t v, rotate s (rotate t v) = rotate (t + s) v := fun s t v => by
    unfold rotate
    rw [mul_add, cos_add, sin_add]
    exact Prod.ext (by dsimp only; ring) (by dsimp only; ring)
  have r0 : ∀ v, rotate 0 v = v := fun v => by simp [rotate]
  have cr : Continuous fun p : ℝ × ℝ × ℝ => rotate p.1 p.2 := by unfold rotate; fun_prop
  let D : ℝ → Pillowcase ℝ → Pillowcase ℝ := fun t z => inv (rotate t (capChart z))
  have hD : ∀ t z, capLevel z ≤ 0 → capLevel (D t z) ≤ 0 ∧ capChart (D t z) = rotate t (capChart z) :=
    fun t z hz => hinv _ (by rw [rnorm]; exact hdisc z hz)
  have Dadd : ∀ s t z, capLevel z ≤ 0 → D s (D t z) = D (t + s) z := fun s t z hz => by
    change inv (rotate s (capChart (D t z))) = _
    rw [(hD t z hz).2, radd]
  have D0 : ∀ z, capLevel z ≤ 0 → D 0 z = z := fun z hz => by
    change inv (rotate 0 _) = _
    rw [r0, hinv' z hz]
  have cD : ContinuousOn (fun p : ℝ × Pillowcase ℝ => D p.1 p.2) {p | capLevel p.2 ≤ 0} :=
    cinv.comp (cr.comp (continuous_fst.prodMk (cc.comp continuous_snd))).continuousOn
      fun p hp => (rnorm _ _).trans_le (hdisc _ hp)
  -- On the boundary of the disc the rotation is a slide.
  have hbd : ∀ t z, capLevel z = 0 → D t z = L t z := by
    rintro t ⟨x⟩ (hz : cos (π * x.2) = 0)
    obtain ⟨σ, hs, hg⟩ : ∃ σ, sin (π * x.2) = σ ∧ g x.2 = σ := by
      obtain ⟨k, hk⟩ := cos_eq_zero_iff.1 hz
      have hk' : x.2 = k + 1 / 2 := mul_left_cancel₀ pi_ne_zero (by rw [hk]; ring)
      have hh := glow (1 / 2) (by rw [abs_of_pos] <;> norm_num)
      obtain ⟨m, rfl | rfl⟩ := Int.even_or_odd' k
      · refine ⟨1, ?_, ?_⟩
        · rw [hk', show π * (((2 * m : ℤ) : ℝ) + 1 / 2) = π / 2 + m * (2 * π) by push_cast; ring,
            sin_add_int_mul_two_pi, sin_pi_div_two]
        · rw [hk', show ((2 * m : ℤ) : ℝ) + 1 / 2 = 1 / 2 + 2 * m by push_cast; ring, gper, hh.1]; norm_num
      · refine ⟨-1, ?_, ?_⟩
        · rw [hk', show π * (((2 * m + 1 : ℤ) : ℝ) + 1 / 2) = π / 2 + π + m * (2 * π) by push_cast; ring,
            sin_add_int_mul_two_pi, sin_add_pi, sin_pi_div_two]
        · rw [hk', show ((2 * m + 1 : ℤ) : ℝ) + 1 / 2 = 1 / 2 + 1 + 2 * m by push_cast; ring, gper, hh.2]; norm_num
    have hσ : σ = 1 ∨ σ = -1 := by
      have := sin_sq_add_cos_sq (π * x.2)
      rw [hs, hz] at this
      exact mul_self_eq_one_iff.1 (by linarith [sq σ])
    have h1 : capLevel (L t (Pillowcase.mk x)) ≤ 0 := hz.le
    change inv (rotate t (capChart (Pillowcase.mk x))) = L t (Pillowcase.mk x)
    rw [← hinv' _ h1]
    refine congrArg inv (Prod.ext ?_ ?_)
    · change (cos (π * x.1) * (1 + cos (π * x.2) / 2)) * cos (π * t) - (sin (π * x.1) * sin (π * x.2)) * sin (π * t) =
        cos (π * (x.1 + t * g x.2)) * (1 + cos (π * x.2) / 2)
      rw [hz, hs, hg]
      rcases hσ with rfl | rfl
      · rw [show π * (x.1 + t * 1) = π * x.1 + π * t by ring, cos_add]; ring
      · rw [show π * (x.1 + t * -1) = π * x.1 - π * t by ring, cos_sub]; ring
    · change (cos (π * x.1) * (1 + cos (π * x.2) / 2)) * sin (π * t) + (sin (π * x.1) * sin (π * x.2)) * cos (π * t) =
        sin (π * (x.1 + t * g x.2)) * sin (π * x.2)
      rw [hz, hs, hg]
      rcases hσ with rfl | rfl
      · rw [show π * (x.1 + t * 1) = π * x.1 + π * t by ring, sin_add]; ring
      · rw [show π * (x.1 + t * -1) = π * x.1 - π * t by ring, sin_sub]; ring
  -- The half twist.
  let F : ℝ → Pillowcase ℝ → Pillowcase ℝ := fun t z => if 0 ≤ capLevel z then L (t / 2) z else D t (L (-t / 2) z)
  let G : ℝ → Pillowcase ℝ → Pillowcase ℝ := fun t z => if 0 ≤ capLevel z then L (-t / 2) z else L (t / 2) (D (-t) z)
  have Flow : ∀ t z, 0 ≤ capLevel z → F t z = L (t / 2) z := fun t z h => if_pos h
  have Fcap : ∀ t z, capLevel z ≤ 0 → F t z = D t (L (-t / 2) z) := fun t z h => by
    rcases h.lt_or_eq with h | h
    · exact if_neg (not_le.2 h)
    · rw [Flow t z h.ge, hbd _ _ (by rw [Llev, h]), Ladd]; congr 1; ring
  have Glow : ∀ t z, 0 ≤ capLevel z → G t z = L (-t / 2) z := fun t z h => if_pos h
  have Gcap : ∀ t z, capLevel z ≤ 0 → G t z = L (t / 2) (D (-t) z) := fun t z h => by
    rcases h.lt_or_eq with h | h
    · exact if_neg (not_le.2 h)
    · rw [Glow t z h.ge, hbd _ _ h, Ladd]; congr 1; ring
  have hcl : IsClosed {p : ℝ × Pillowcase ℝ | 0 ≤ capLevel p.2} :=
    isClosed_le continuous_const (cl.comp continuous_snd)
  have hcc : IsClosed {p : ℝ × Pillowcase ℝ | capLevel p.2 ≤ 0} :=
    isClosed_le (cl.comp continuous_snd) continuous_const
  have glue : ∀ f : ℝ × Pillowcase ℝ → Pillowcase ℝ, ContinuousOn f {p | 0 ≤ capLevel p.2} →
      ContinuousOn f {p | capLevel p.2 ≤ 0} → Continuous f := fun f h1 h2 => by
    rw [← continuousOn_univ]
    exact (h1.union_of_isClosed h2 hcl hcc).mono fun p _ => le_total 0 (capLevel p.2)
  have cF : Continuous fun p : ℝ × Pillowcase ℝ => F p.1 p.2 := by
    refine glue _ (ContinuousOn.congr (f := fun p => L (p.1 / 2) p.2) ?_ fun p hp => Flow _ _ hp)
      (ContinuousOn.congr (f := fun p => D p.1 (L (-p.1 / 2) p.2)) ?_ fun p hp => Fcap _ _ hp)
    · exact (cL.comp ((continuous_fst.div_const 2).prodMk continuous_snd)).continuousOn
    · exact cD.comp (continuous_fst.prodMk
        (cL.comp ((continuous_fst.neg.div_const 2).prodMk continuous_snd))).continuousOn
          fun p hp => (Llev _ _).trans_le hp
  have cG : Continuous fun p : ℝ × Pillowcase ℝ => G p.1 p.2 := by
    refine glue _ (ContinuousOn.congr (f := fun p => L (-p.1 / 2) p.2) ?_ fun p hp => Glow _ _ hp)
      (ContinuousOn.congr (f := fun p => L (p.1 / 2) (D (-p.1) p.2)) ?_ fun p hp => Gcap _ _ hp)
    · exact (cL.comp ((continuous_fst.neg.div_const 2).prodMk continuous_snd)).continuousOn
    · exact cL.comp_continuousOn ((continuous_fst.div_const 2).continuousOn.prodMk
        (cD.comp (continuous_fst.neg.prodMk continuous_snd).continuousOn fun p hp => hp))
  have GF : ∀ t z, G t (F t z) = z := fun t z => by
    rcases le_total 0 (capLevel z) with h | h
    · rw [Flow t z h, Glow _ _ (by rw [Llev]; exact h), Ladd, show t / 2 + -t / 2 = 0 by ring, L0]
    · have h' : capLevel (L (-t / 2) z) ≤ 0 := by rw [Llev]; exact h
      rw [Fcap t z h, Gcap _ _ (hD _ _ h').1, Dadd _ _ _ h', show t + -t = 0 by ring, D0 _ h', Ladd,
        show -t / 2 + t / 2 = 0 by ring, L0]
  have FG : ∀ t z, F t (G t z) = z := fun t z => by
    rcases le_total 0 (capLevel z) with h | h
    · rw [Glow t z h, Flow _ _ (by rw [Llev]; exact h), Ladd, show -t / 2 + t / 2 = 0 by ring, L0]
    · have h' := (hD (-t) z h).1
      rw [Gcap t z h, Fcap _ _ (by rw [Llev]; exact h'), Ladd, show t / 2 + -t / 2 = 0 by ring, L0,
        Dadd _ _ _ h, show -t + t = 0 by ring, D0 _ h]
  have F0 : ∀ z, F 0 z = z := fun z => by
    rcases le_total 0 (capLevel z) with h | h
    · rw [Flow 0 z h, zero_div, L0]
    · rw [Fcap 0 z h, neg_zero, zero_div, L0, D0 z h]
  -- A half turn of the disc is the turn `x ↦ x + 1`.
  have D1 : ∀ x : ℝ × ℝ, capLevel (Pillowcase.mk x) ≤ 0 →
      D 1 (Pillowcase.mk x) = Pillowcase.mk (x.1 + 1, x.2) := fun x hx => by
    have h : capLevel (Pillowcase.mk (x.1 + 1, x.2)) ≤ 0 := hx
    rw [← hinv' _ h]
    refine congrArg inv (Prod.ext ?_ ?_)
    · change (cos (π * x.1) * (1 + cos (π * x.2) / 2)) * cos (π * 1) - _ * sin (π * 1) =
        cos (π * (x.1 + 1)) * (1 + cos (π * x.2) / 2)
      rw [show π * (x.1 + 1) = π * x.1 + π by ring, mul_one, cos_pi, sin_pi, cos_add_pi]; ring
    · change _ * sin (π * 1) + (sin (π * x.1) * sin (π * x.2)) * cos (π * 1) =
        sin (π * (x.1 + 1)) * sin (π * x.2)
      rw [show π * (x.1 + 1) = π * x.1 + π by ring, mul_one, cos_pi, sin_pi, sin_add_pi]; ring
  have F1 : ∀ x : ℝ × ℝ, F 1 (Pillowcase.mk x) = Pillowcase.mk (x.1 + x.2, x.2) := by
    intro x
    obtain ⟨y, n, hy, e⟩ : ∃ (y : ℝ) (n : ℤ), |y| ≤ 1 / 2 ∧ x.2 = y + n :=
      ⟨x.2 - round x.2, round x.2, abs_sub_round _, by ring⟩
    have hcos : 0 ≤ cos (π * y) := by
      obtain ⟨h1, h2⟩ := abs_le.1 hy
      have := pi_pos
      exact cos_nonneg_of_neg_pi_div_two_le_of_le (by nlinarith) (by nlinarith)
    obtain ⟨m, rfl | rfl⟩ := Int.even_or_odd' n
    · have e' : x.2 = y + 2 * m := by rw [e]; push_cast; ring
      have hl : 0 ≤ capLevel (Pillowcase.mk x) := by
        change 0 ≤ cos (π * x.2)
        rwa [e', show π * (y + 2 * m) = π * y + m * (2 * π) by ring, cos_add_int_mul_two_pi]
      rw [Flow _ _ hl, hL]
      refine Pillowcase.mk_eq_iff.2 ⟨m, 0, .inl ⟨?_, by simp⟩⟩
      change x.1 + x.2 = x.1 + 1 / 2 * g x.2 + 2 * m
      rw [e', gper, (glow y hy).1]; ring
    · have e' : x.2 = y + 1 + 2 * m := by rw [e]; push_cast; ring
      have hl : capLevel (Pillowcase.mk x) ≤ 0 := by
        change cos (π * x.2) ≤ 0
        rw [e', show π * (y + 1 + 2 * m) = π * y + π + m * (2 * π) by ring, cos_add_int_mul_two_pi, cos_add_pi]
        linarith
      rw [Fcap _ _ hl, hL, D1 (x.1 + -1 / 2 * g x.2, x.2) hl]
      refine Pillowcase.mk_eq_iff.2 ⟨m, 0, .inl ⟨?_, by simp⟩⟩
      change x.1 + x.2 = x.1 + -1 / 2 * g x.2 + 1 + 2 * m
      rw [e', gper, (glow y hy).2]; ring
  -- The corners.
  have g01 := glow 0 (by rw [abs_zero]; norm_num)
  have hlow : ∀ t x : ℝ, F t (Pillowcase.mk (x, 0)) = Pillowcase.mk (x, 0) := fun t x => by
    have hl : 0 ≤ capLevel (Pillowcase.mk (x, 0)) := by
      change 0 ≤ cos (π * 0); rw [mul_zero, cos_zero]; exact zero_le_one
    rw [Flow _ _ hl, hL, g01.1, mul_zero, mul_zero, add_zero]
  have hcap : ∀ t x : ℝ, capLevel (F t (Pillowcase.mk (x, 1))) ≤ 0 ∧
      capChart (F t (Pillowcase.mk (x, 1))) = rotate t (cos (π * x) / 2, 0) := fun t x => by
    have hl : capLevel (Pillowcase.mk (x, 1)) ≤ 0 := by
      change cos (π * 1) ≤ 0; rw [mul_one, cos_pi]; norm_num
    have hg : g 1 = 0 := by have := g01.2; rwa [zero_add, mul_zero, neg_zero] at this
    have hv : capChart (Pillowcase.mk (x, 1)) = (cos (π * x) / 2, 0) := by
      refine Prod.ext ?_ ?_
      · change cos (π * x) * (1 + cos (π * 1) / 2) = cos (π * x) / 2
        rw [mul_one, cos_pi]; ring
      · change sin (π * x) * sin (π * 1) = 0
        rw [mul_one, sin_pi, mul_zero]
    rw [Fcap _ _ hl, hL, hg, mul_zero, add_zero, ← hv]
    exact hD t _ hl
  let c : ℝ → ℝ := fun t => max 0 (min 1 t)
  have hc : Continuous c := continuous_const.max (continuous_const.min continuous_id)
  have c0 : ∀ t ≤ 0, c t = 0 := fun t ht => max_eq_left (min_le_of_right_le ht)
  have c1 : ∀ t, 1 ≤ t → c t = 1 := fun t ht => by
    change max 0 (min 1 t) = 1; rw [min_eq_left ht]; exact max_eq_right zero_le_one
  have c2 : ∀ t, 0 ≤ t → t ≤ 1 → c t = t := fun t h h' => by
    change max 0 (min 1 t) = t; rw [min_eq_right h', max_eq_right h]
  refine ⟨fun t => ⟨F (c t), G (c t), GF _, FG _⟩, cF.comp ((hc.comp continuous_fst).prodMk continuous_snd),
    cG.comp ((hc.comp continuous_fst).prodMk continuous_snd), fun t ht => Equiv.ext fun z => ?_, fun t ht x => ?_,
    fun t => ⟨?_, ?_⟩, fun t h0 h1 => ?_⟩
  · change F (c t) z = z; rw [c0 t ht, F0]
  · change F (c t) _ = _; rw [c1 t ht, F1]
  · exact hlow _ _
  · exact hlow _ _
  · change (capLevel (F (c t) _) ≤ 0 ∧ capChart (F (c t) _) = _) ∧ capLevel (F (c t) _) ≤ 0 ∧ capChart (F (c t) _) = _
    rw [c2 t h0 h1]
    refine ⟨?_, ?_⟩
    · have := hcap t 0; rwa [mul_zero, cos_zero] at this
    · have := hcap t 1; rwa [mul_one, cos_pi] at this

end QOU.Core.SimplexGluing
