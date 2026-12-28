import QOU.Core.PillowSolid
import QOU.Transcendental.PillowSolid.Coordinates

/-!
# A flat pillow is filled by smaller pillows

Let `a` and `b` be increasing functions on `[0, T]` with `a 0 = 0 < b 0` and `a T = b T`. The boundaries of the pillows with half widths `a s`, `b s` fill the
pillow with half widths `a T`, `a T`. Each point is on one of them only. The one for `s = 0` is a segment, and there each curve of the slope `(0, 1)` is one
point.

Archimedean step: T3 `solid_levels`
-/

set_option autoImplicit false

open Set Topology

namespace QOU.Core.SimplexGluing

/-- The pillowcase as the boundary of the flat pillow with half widths `a`, `b`. -/
noncomputable def solidMap (a b : ℝ) (z : Pillowcase ℝ) : Fin 3 → ℝ :=
  ![a * (pillowCoord z).1, b * (pillowCoord z).2.1, a * (pillowCoord z).2.2]

/-- The norm whose unit ball is the flat pillow with half widths `1`, `1`. -/
def solidNorm (X : Fin 3 → ℝ) : ℝ := max (|X 0| + |X 2|) (|X 1| + |X 2|)

/-- **The pillow is filled by smaller pillows.** -/
theorem solid_levels {a b : ℝ → ℝ} {T : ℝ} (hT : 0 < T) (a0 : a 0 = 0) (b0 : 0 < b 0) (ca : ContinuousOn a (Icc 0 T))
    (cb : ContinuousOn b (Icc 0 T)) (ma : StrictMonoOn a (Icc 0 T)) (mb : StrictMonoOn b (Icc 0 T)) (hab : a T = b T) :
    (∀ z z' : Pillowcase ℝ, ∀ s ∈ Icc 0 T, ∀ s' ∈ Icc 0 T, solidMap (a s) (b s) z = solidMap (a s') (b s') z' ↔
      s = s' ∧ (z = z' ∨ s = 0 ∧ Pillowcase.slopeSetoid ℝ 0 1 z z')) ∧
    (∀ z, ∀ s ∈ Icc 0 T, solidNorm (solidMap (a s) (b s) z) ≤ a T ∧ (solidNorm (solidMap (a s) (b s) z) = a T ↔ s = T)) ∧
    ∀ X, solidNorm X ≤ a T → ∃ z, ∃ s ∈ Icc 0 T, solidMap (a s) (b s) z = X := by
  obtain ⟨-, inj, hc, surj, slope, -, -, -⟩ := pillowCoord_props
  have m0 : (0 : ℝ) ∈ Icc 0 T := ⟨le_rfl, hT.le⟩
  have mT : T ∈ Icc 0 T := ⟨hT.le, le_rfl⟩
  have apos : ∀ s ∈ Icc 0 T, 0 < s → 0 < a s := fun s hs h => a0 ▸ ma m0 hs h
  have ann : ∀ s ∈ Icc 0 T, 0 ≤ a s := fun s hs => a0 ▸ ma.monotoneOn m0 hs hs.1
  have bpos : ∀ s ∈ Icc 0 T, 0 < b s := fun s hs => b0.trans_le (mb.monotoneOn m0 hs hs.1)
  -- the boundary
  have k1 : ∀ z, |(pillowCoord z).1| + |(pillowCoord z).2.2| ≤ 1 := fun z => by
    rw [(hc z).2.2]; linarith [min_le_left (1 - |(pillowCoord z).1|) (1 - |(pillowCoord z).2.1|)]
  have k2 : ∀ z, |(pillowCoord z).2.1| + |(pillowCoord z).2.2| ≤ 1 := fun z => by
    rw [(hc z).2.2]; linarith [min_le_right (1 - |(pillowCoord z).1|) (1 - |(pillowCoord z).2.1|)]
  have k3 : ∀ z, |(pillowCoord z).1| + |(pillowCoord z).2.2| = 1 ∨ |(pillowCoord z).2.1| + |(pillowCoord z).2.2| = 1 := fun z => by
    rw [(hc z).2.2]
    rcases min_choice (1 - |(pillowCoord z).1|) (1 - |(pillowCoord z).2.1|) with h | h <;> rw [h]
    · left; ring
    · right; ring
  have ext : ∀ {u v : ℝ × ℝ × ℝ}, u.1 = v.1 → u.2.1 = v.2.1 → u.2.2 = v.2.2 → u = v := fun h h' h'' => Prod.ext h (Prod.ext h' h'')
  have ne : ∀ {z z' s s'}, s ∈ Icc 0 T → s' ∈ Icc 0 T → s < s' → solidMap (a s) (b s) z ≠ solidMap (a s') (b s') z' := by
    intro z z' s s' hs hs' h e
    exact pillow_boundary_disjoint (ann s hs) (bpos s hs) (ma hs hs' h) (mb hs hs' h) (k1 z) (k2 z) (k3 z')
      (congrFun e 0) (congrFun e 1) (congrFun e 2)
  refine ⟨fun z z' s hs s' hs' => ⟨fun e => ?_, ?_⟩, fun z s hs => ?_, fun X hX => ?_⟩
  · rcases lt_trichotomy s s' with h | rfl | h
    · exact absurd e (ne hs hs' h)
    · refine ⟨rfl, ?_⟩
      have e2 : (pillowCoord z).2.1 = (pillowCoord z').2.1 := mul_left_cancel₀ (bpos s hs).ne' (congrFun e 1)
      rcases hs.1.eq_or_lt with h | h
      · exact .inr ⟨h.symm, (slope z z').2 e2⟩
      · have n := (apos s hs h).ne'
        exact .inl (inj (ext (mul_left_cancel₀ n (congrFun e 0)) e2 (mul_left_cancel₀ n (congrFun e 2))))
    · exact absurd e.symm (ne hs' hs h)
  · rintro ⟨rfl, rfl | ⟨rfl, h⟩⟩
    · rfl
    · unfold solidMap
      rw [a0, (slope z z').1 h, zero_mul, zero_mul, zero_mul, zero_mul]
  · have A := ann s hs
    have B := bpos s hs
    have e : solidNorm (solidMap (a s) (b s) z) = max (a s * (|(pillowCoord z).1| + |(pillowCoord z).2.2|))
        (b s * |(pillowCoord z).2.1| + a s * |(pillowCoord z).2.2|) := by
      change max (|a s * _| + |a s * _|) (|b s * _| + |a s * _|) = _
      rw [abs_mul, abs_mul, abs_mul, abs_of_nonneg A, abs_of_pos B, mul_add]
    rcases hs.2.eq_or_lt with rfl | h
    · have : solidNorm (solidMap (a s) (b s) z) = a s := by
        rw [e, ← hab, ← mul_add]
        refine le_antisymm (max_le ?_ ?_) ?_
        · exact mul_le_of_le_one_right A (k1 z)
        · exact mul_le_of_le_one_right A (k2 z)
        · rcases k3 z with h | h
          · exact le_max_of_le_left (by rw [h, mul_one])
          · exact le_max_of_le_right (by rw [h, mul_one])
      exact ⟨this.le, fun _ => rfl, fun _ => this⟩
    · have h1 := ma hs mT h
      have h2 := mb hs mT h
      have : solidNorm (solidMap (a s) (b s) z) < a T := by
        rw [e]
        refine max_lt ((mul_le_of_le_one_right A (k1 z)).trans_lt h1) ?_
        have r0 := abs_nonneg (pillowCoord z).2.1
        have h3 : a s * |(pillowCoord z).2.2| ≤ a s * (1 - |(pillowCoord z).2.1|) := mul_le_mul_of_nonneg_left (by linarith [k2 z]) A
        rcases r0.eq_or_lt with h | h
        · rw [← h, sub_zero] at h3; rw [← h]; linarith
        · have h4 := mul_lt_mul_of_pos_right (hab ▸ h2 : b s < a T) h
          have h5 := mul_le_mul_of_nonneg_right h1.le (sub_nonneg.2 (hc z).2.1)
          linarith
      exact ⟨this.le, fun h' => absurd h' this.ne, fun h' => absurd h' h.ne⟩
  · have X1 : |X 0| + |X 2| ≤ a T := (le_max_left _ _).trans hX
    have X2 : |X 1| + |X 2| ≤ a T := (le_max_right _ _).trans hX
    -- a point on the boundary of the pillow number `s`
    have key : ∀ s ∈ Icc 0 T, 0 < a s → |X 0| + |X 2| ≤ a s → |X 2| * b s + |X 1| * a s ≤ a s * b s →
        (|X 0| + |X 2| = a s ∨ |X 2| * b s + |X 1| * a s = a s * b s) → ∃ z, solidMap (a s) (b s) z = X := by
      intro s hs A h1 h2 h3
      have B := bpos s hs
      have p0 : |X 0 / a s| = |X 0| / a s := by rw [abs_div, abs_of_pos A]
      have p1 : |X 1 / b s| = |X 1| / b s := by rw [abs_div, abs_of_pos B]
      have p2 : |X 2 / a s| = |X 2| / a s := by rw [abs_div, abs_of_pos A]
      have q1 : |X 0| / a s + |X 2| / a s ≤ 1 := by rw [← add_div]; exact (div_le_one A).2 h1
      have E : |X 1| / b s + |X 2| / a s = (|X 2| * b s + |X 1| * a s) / (a s * b s) := by
        rw [div_add_div _ _ B.ne' A.ne']; congr 1 <;> ring
      have q2 : |X 1| / b s + |X 2| / a s ≤ 1 := by rw [E]; exact (div_le_one (mul_pos A B)).2 h2
      have n0 : 0 ≤ |X 2| / a s := div_nonneg (abs_nonneg _) A.le
      obtain ⟨z, hz⟩ := surj (X 0 / a s) (X 1 / b s) (X 2 / a s) (by rw [p0]; linarith) (by rw [p1]; linarith) (by
        rw [p0, p1, p2]
        refine le_antisymm (le_min (by linarith) (by linarith)) ?_
        rcases h3 with h | h
        · refine (min_le_left _ _).trans ?_
          have : |X 0| / a s + |X 2| / a s = 1 := by rw [← add_div, h, div_self A.ne']
          linarith
        · refine (min_le_right _ _).trans ?_
          rw [h, div_self (mul_pos A B).ne'] at E
          linarith)
      refine ⟨z, ?_⟩
      unfold solidMap
      rw [hz]
      funext i
      fin_cases i
      · exact mul_div_cancel₀ _ A.ne'
      · exact mul_div_cancel₀ _ B.ne'
      · exact mul_div_cancel₀ _ A.ne'
    by_cases h0 : |X 0| + |X 2| = 0
    · have x0 : X 0 = 0 := abs_eq_zero.1 (by linarith [abs_nonneg (X 0), abs_nonneg (X 2)])
      have x2 : X 2 = 0 := abs_eq_zero.1 (by linarith [abs_nonneg (X 0), abs_nonneg (X 2)])
      rcases le_total |X 1| (b 0) with h | h
      · have : |X 1 / b 0| ≤ 1 := by rw [abs_div, abs_of_pos b0]; exact (div_le_one b0).2 h
        obtain ⟨z, hz⟩ := surj 0 (X 1 / b 0) (1 - |X 1 / b 0|) (by simp) this (by
          rw [abs_of_nonneg (sub_nonneg.2 this), abs_zero, sub_zero]
          exact (min_eq_right (by linarith [abs_nonneg (X 1 / b 0)])).symm)
        refine ⟨z, 0, m0, ?_⟩
        unfold solidMap
        rw [hz, a0]
        funext i
        fin_cases i
        · exact (zero_mul _).trans x0.symm
        · exact mul_div_cancel₀ _ b0.ne'
        · exact (zero_mul _).trans x2.symm
      · obtain ⟨s, hs, e⟩ := intermediate_value_Icc hT.le cb ⟨h, by rw [← hab]; linarith [abs_nonneg (X 2)]⟩
        rcases hs.1.eq_or_lt with rfl | hp
        · have : |X 1 / b 0| ≤ 1 := by rw [abs_div, abs_of_pos b0, ← e, div_self b0.ne']
          obtain ⟨z, hz⟩ := surj 0 (X 1 / b 0) (1 - |X 1 / b 0|) (by simp) this (by
            rw [abs_of_nonneg (sub_nonneg.2 this), abs_zero, sub_zero]
            exact (min_eq_right (by linarith [abs_nonneg (X 1 / b 0)])).symm)
          refine ⟨z, 0, m0, ?_⟩
          unfold solidMap
          rw [hz, a0]
          funext i
          fin_cases i
          · exact (zero_mul _).trans x0.symm
          · exact mul_div_cancel₀ _ b0.ne'
          · exact (zero_mul _).trans x2.symm
        · have A := apos s hs hp
          obtain ⟨z, hz⟩ := key s hs A (by rw [h0]; exact A.le) (by rw [x2, abs_zero, zero_mul, zero_add, ← e, mul_comm])
            (.inr (by rw [x2, abs_zero, zero_mul, zero_add, ← e, mul_comm]))
          exact ⟨z, s, hs, hz⟩
    · have h0 : 0 < |X 0| + |X 2| := lt_of_le_of_ne (by positivity) (Ne.symm h0)
      let f : ℝ → ℝ := fun s => min (a s - (|X 0| + |X 2|)) (a s * b s - (|X 2| * b s + |X 1| * a s))
      have cf : ContinuousOn f (Icc 0 T) := continuous_min.comp_continuousOn
        ((ca.sub continuousOn_const).prodMk ((ca.mul cb).sub ((continuousOn_const.mul cb).add (continuousOn_const.mul ca))))
      have f0 : f 0 ≤ 0 := (min_le_left _ _).trans (by rw [a0]; linarith)
      have fT : 0 ≤ f T := by
        have := mul_le_mul_of_nonneg_right X2 (ann T mT)
        refine le_min (by linarith) ?_
        rw [← hab]; linarith
      obtain ⟨s, hs, e⟩ := intermediate_value_Icc hT.le cf ⟨f0, fT⟩
      have h1 : 0 ≤ a s - (|X 0| + |X 2|) := e ▸ min_le_left _ _
      have h2 : 0 ≤ a s * b s - (|X 2| * b s + |X 1| * a s) := e ▸ min_le_right _ _
      obtain ⟨z, hz⟩ := key s hs (by linarith) (by linarith) (by linarith) (by
        rcases min_choice (a s - (|X 0| + |X 2|)) (a s * b s - (|X 2| * b s + |X 1| * a s)) with h | h
        · left; have := h.symm.trans e; linarith
        · right; have := h.symm.trans e; linarith)
      exact ⟨z, s, hs, hz⟩

end QOU.Core.SimplexGluing
