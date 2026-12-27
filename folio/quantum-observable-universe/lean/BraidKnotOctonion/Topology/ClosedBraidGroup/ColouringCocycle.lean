/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.BraidKnotOctonion.ClosedBraidGroup.ContinuousOver
import QOU.Transcendental.BraidKnotOctonion.ClosedBraidGroup.ContinuousUnder
import QOU.Transcendental.BraidKnotOctonion.ClosedBraidGroup.SignConst

set_option autoImplicit false

/-!
# The cocycle of an admissible colouring

An admissible colouring `S` of the regions gives a cocycle for the vertical charts (`Shape.Adm.cocycle`): from the upper
to the lower chart it is the colour of the region, from the upper to the middle chart of a crossing it depends only on the
side of the over-strand, and from the middle to the lower chart only on the side of the under-strand.  This is possible
exactly because the four colours at the crossing satisfy the crossing rule: the colour is a product of a function of the
side of the one strand and a function of the side of the other.

The point `Shape.P s j` lies in the region `j` in front of the crossing `s`.
-/

namespace BraidKnotOctonion.ClosedBraidPlane

open Set Topology MathlibExt

namespace Shape

variable {B : Shape} {K : Type*} [Group K] {S : ℕ → ℕ → K}

/-- The number of the region near a crossing. -/
theorem G_box {s : ℕ} (hs : s < B.m) {q : ℝ × ℝ} (hq : q ∈ B.Box s) (hf : f B s q ≠ 0) (hk : k B s q ≠ 0) :
    B.G q = B.g s + (if 0 < f B s q ∨ 0 < k B s q then 1 else 0) + (if 0 < f B s q ∧ 0 < k B s q then 1 else 0) := by
  obtain ⟨x, y⟩ := q
  obtain ⟨h1, h2, h3, h4⟩ := hq
  unfold f k at *
  simp only at h1 h2 h3 h4 hf hk ⊢
  have hg := B.g_le s hs
  have hg0 : (0 : ℝ) ≤ B.g s := Nat.cast_nonneg _
  have hsm : (s : ℝ) + 1 ≤ B.m := by exact_mod_cast hs
  have hs0 : (0 : ℝ) ≤ s := Nat.cast_nonneg s
  have hy : y < 0 := by linarith
  obtain ⟨ξ, rfl⟩ : ∃ ξ, x = s + ξ := ⟨x - s, by ring⟩
  have hξ : ξ ∈ Icc (0 : ℝ) 1 := ⟨by linarith, by linarith⟩
  rw [show (s : ℝ) + ξ - s = ξ by ring] at *
  have key : ∀ j < B.n, (j < B.G ((s : ℝ) + ξ, y) ↔ B.R (j + 1) ((s : ℝ) + ξ, y) < -y) := fun j hj => by
    rw [lt_G (R_mono _) hj, ρ_strip (by simp only; linarith) (by simp only; linarith) hy]
  have hle := G_le (B := B) ((s : ℝ) + ξ, y)
  -- below the crossing
  have h0 : B.g s ≤ B.G ((s : ℝ) + ξ, y) := by
    by_contra hc
    have := (key (B.G ((s : ℝ) + ξ, y)) (by omega)).2 (by
      rw [R_strip hs hξ hy, if_neg (by omega), if_neg (by omega), add_zero]
      have : ((B.G ((s : ℝ) + ξ, y) + 1 : ℕ) : ℝ) ≤ B.g s := by exact_mod_cast (by omega)
      linarith)
    omega
  have h9 : B.G ((s : ℝ) + ξ, y) ≤ B.g s + 2 := by
    by_contra hc
    have := (key (B.g s + 2) (by omega)).1 (by omega)
    rw [R_strip hs hξ hy, if_neg (by omega), if_neg (by omega), add_zero] at this
    push_cast at this
    linarith
  have k1 := key (B.g s) (by omega)
  have k2 := key (B.g s + 1) (by omega)
  rw [R_strip hs hξ hy, if_pos rfl] at k1
  rw [R_strip hs hξ hy, if_neg (by omega), if_pos rfl] at k2
  push_cast at k1 k2
  obtain ⟨i0, i1⟩ := hξ
  have e1 : (B.g s : ℝ) + 1 + min (min ξ (1 - ξ)) (-y) < -y ↔ (0 < -y - (B.g s + 1) - ξ ∨ 0 < -y - (B.g s + 2) + ξ) := by
    constructor
    · intro h
      rcases min_cases (min ξ (1 - ξ)) (-y) with ⟨c, d⟩ | ⟨c, d⟩ <;> rw [c] at h
      · rcases min_cases ξ (1 - ξ) with ⟨c', d'⟩ | ⟨c', d'⟩ <;> rw [c'] at h
        · left; linarith
        · right; linarith
      · linarith
    · intro h
      have a1 := min_le_left (min ξ (1 - ξ)) (-y)
      have a2 := min_le_left ξ (1 - ξ)
      have a3 := min_le_right ξ (1 - ξ)
      rcases h with h | h <;> linarith
  have e2 : (B.g s : ℝ) + 1 + 1 + -min (min ξ (1 - ξ)) (-y) < -y ↔ (0 < -y - (B.g s + 1) - ξ ∧ 0 < -y - (B.g s + 2) + ξ) := by
    constructor
    · intro h
      have a1 := min_le_left (min ξ (1 - ξ)) (-y)
      have a2 := min_le_left ξ (1 - ξ)
      have a3 := min_le_right ξ (1 - ξ)
      constructor <;> linarith
    · rintro ⟨h, h'⟩
      have : min ξ (1 - ξ) ≤ -y := (min_le_left _ _).trans (by linarith)
      rw [min_eq_left this]
      rcases min_cases ξ (1 - ξ) with ⟨c', d'⟩ | ⟨c', d'⟩ <;> rw [c'] <;> linarith
  rw [e1] at k1
  rw [e2] at k2
  split_ifs with a b b
  · have := k2.2 b; omega
  · have := k1.2 a; have := mt k2.1 b; omega
  · exact absurd (Or.inl b.1) a
  · have := mt k1.1 a; omega

/-- The values of the function on the four regions at a crossing. -/
theorem Adm.val_box (h : B.Adm S) {s : ℕ} (hs : s < B.m) {q : ℝ × ℝ} (hq : q ∈ B.Box s) (hf : f B s q ≠ 0) (hk : k B s q ≠ 0) :
    B.val S q = if 0 < f B s q then (if 0 < k B s q then S s (B.g s + 2) else S s (B.g s + 1)) else
      (if 0 < k B s q then S (s + 1) (B.g s + 1) else S s (B.g s)) := by
  have hg := B.g_le s hs
  have hsl : B.sl q = if 1 / 2 < q.1 - s then s + 1 else s := by
    have e : q = ((s : ℝ) + (q.1 - s), q.2) := by ext <;> simp
    have hg0 : (0 : ℝ) ≤ B.g s := Nat.cast_nonneg _
    conv_lhs => rw [e]
    exact sl_strip hs ⟨by linarith [hq.1], by linarith [hq.2.1]⟩ (by linarith [hq.2.2.1])
  have hd : f B s q - k B s q = 1 - 2 * (q.1 - s) := by unfold f k; ring
  unfold val
  rw [G_box hs hq hf hk, hsl]
  by_cases a : 0 < f B s q <;> by_cases b : 0 < k B s q <;> simp only [a, b, or_true, true_or, or_false, false_or, and_true, true_and, and_false, false_and, if_true, if_false, or_self, and_self]
  · split_ifs
    · exact h.step s hs _ (by omega) (by omega)
    · rfl
  · have := lt_of_le_of_ne (not_lt.1 b) hk
    rw [if_neg (by linarith)]
  · have := lt_of_le_of_ne (not_lt.1 a) hf
    rw [if_pos (by linarith)]
  · split_ifs
    · exact h.step s hs _ (by omega) (by omega)
    · rfl

variable (B) in
/-- The value of a chart between two strands relative to the chart above. -/
noncomputable def wv (S : ℕ → ℕ → K) (s : ℕ) (q : ℝ × ℝ) : K :=
  if 0 < B.e s then (if 0 < ov B s q then S s (B.g s + 1) else S s (B.g s))
  else (if 0 < ov B s q then S s (B.g s + 2) * (S s (B.g s + 1))⁻¹ else 1)

variable (B) in
/-- The value of the chart below relative to a chart between two strands. -/
noncomputable def uv (S : ℕ → ℕ → K) (s : ℕ) (q : ℝ × ℝ) : K :=
  if 0 < B.e s then (if 0 < un B s q then (S s (B.g s + 1))⁻¹ * S s (B.g s + 2) else 1)
  else (if 0 < un B s q then S s (B.g s + 1) else S s (B.g s))

/-- The colours at a crossing are products of a function of the side of the over-strand and a function of the side of the under-strand. -/
theorem Adm.val_eq_mul (h : B.Adm S) {s : ℕ} (hs : s < B.m) {q : ℝ × ℝ} (hq : q ∈ B.Box s) (ho : ov B s q ≠ 0) (hu : un B s q ≠ 0) :
    B.val S q = wv B S s q * uv B S s q := by
  unfold wv uv ov un at *
  rcases B.e_eq s with e | e
  · have e0 : 0 < B.e s := by rw [e]; norm_num
    simp only [if_pos e0] at ho hu ⊢
    rw [h.val_box hs hq ho hu]
    split_ifs
    · group
    · group
    · rw [h.pos s hs e]; group
    · group
  · have e0 : ¬ 0 < B.e s := by rw [e]; norm_num
    simp only [if_neg e0] at ho hu ⊢
    rw [h.val_box hs hq hu ho]
    split_ifs
    · group
    · group
    · rw [h.neg s hs e]
    · group

/-- **The transition functions of an admissible family.** -/
noncomputable def Adm.cocycle (h : B.Adm S) : (cov B).Cocycle K where
  t := fun
    | .top, .top => fun _ => 1
    | .top, .bot => B.val S
    | .top, .mid s => wv B S s
    | .bot, .top => fun q => (B.val S q)⁻¹
    | .bot, .bot => fun _ => 1
    | .bot, .mid s => fun q => (uv B S s q)⁻¹
    | .mid s, .top => fun q => (wv B S s q)⁻¹
    | .mid s, .bot => uv B S s
    | .mid _, .mid _ => fun _ => 1
  t_self := by rintro (_ | _ | s) q - <;> rfl
  t_mul := by
    have key : ∀ (s : Fin B.m) (q : ℝ × ℝ), q ∈ (cov B).V .top (.mid s) → q ∈ (cov B).V (.mid s) .bot →
        B.val S q = wv B S s q * uv B S s q := fun s q h1 h2 =>
      h.val_eq_mul s.2 (V_top_mid.1 h1).1 (V_top_mid.1 h1).2 (V_mid_bot.1 h2).2
    rintro (_ | _ | s) (_ | _ | s') (_ | _ | s'') q h1 h2 h3 <;> simp only
    · rw [one_mul]
    · rw [one_mul]
    · rw [one_mul]
    · rw [mul_inv_cancel]
    · rw [mul_one]
    · rw [key s'' q h3 (V_symm h2)]; group
    · rw [mul_inv_cancel]
    · rw [key s' q h1 h2]
    · obtain rfl := V_mid_mid h2; rw [mul_one]
    · rw [mul_one]
    · rw [inv_mul_cancel]
    · rw [key s'' q h2 (V_symm h3)]; group
    · rw [one_mul]
    · rw [one_mul]
    · rw [one_mul]
    · rw [key s' q (V_symm h2) (V_symm h1)]; group
    · rw [inv_mul_cancel]
    · obtain rfl := V_mid_mid h2; rw [mul_one]
    · rw [mul_one]
    · rw [key s q (V_symm h1) h3]; group
    · obtain rfl := V_mid_mid h3; rw [inv_mul_cancel]
    · rw [key s q (V_symm h3) h1]; group
    · rw [mul_one]
    · obtain rfl := V_mid_mid h3; rw [mul_inv_cancel]
    · obtain rfl := V_mid_mid h1; rw [one_mul]
    · obtain rfl := V_mid_mid h1; rw [one_mul]
    · rw [one_mul]
  t_const := by
    have c1 : ∀ (s : Fin B.m) (q : ℝ × ℝ), q ∈ (cov B).V .top (.mid s) → ∀ᶠ q' in 𝓝 q, wv B S s q' = wv B S s q := by
      intro s q hq
      filter_upwards [sign_const (continuous_ov s) (V_top_mid.1 hq).2] with q' h'
      unfold wv; simp only [h']
    have c2 : ∀ (s : Fin B.m) (q : ℝ × ℝ), q ∈ (cov B).V (.mid s) .bot → ∀ᶠ q' in 𝓝 q, uv B S s q' = uv B S s q := by
      intro s q hq
      filter_upwards [sign_const (continuous_un s) (V_mid_bot.1 hq).2] with q' h'
      unfold uv; simp only [h']
    have c3 : ∀ q : ℝ × ℝ, q ∈ (cov B).V .top .bot → ∀ᶠ q' in 𝓝 q, B.val S q' = B.val S q := fun q hq =>
      h.val_const (V_top_bot.1 hq)
    rintro (_ | _ | s) (_ | _ | s') q hq <;> simp only
    · simp
    · exact c3 q hq
    · exact c1 s' q hq
    · filter_upwards [c3 q (V_symm hq)] with q' e; rw [e]
    · simp
    · filter_upwards [c2 s' q (V_symm hq)] with q' e; rw [e]
    · filter_upwards [c1 s q (V_symm hq)] with q' e; rw [e]
    · exact c2 s q hq
    · simp

/-- The standard point of the region between the strands `j` and `j + 1` before the crossing `s`. -/
noncomputable def P (s j : ℕ) : ℝ × ℝ := (s, -(j + 1 / 2))

/-- The point `P s j` has the colour `S s j`. -/
theorem val_P {s j : ℕ} (hs : s ≤ B.m) (hj : j ≤ B.n) : B.val S (P s j) = S s j := by
  have hj0 : (0 : ℝ) ≤ j := Nat.cast_nonneg j
  have hy : (P s j).2 < 0 := by unfold P; simp only; linarith
  have hs0 : (0 : ℝ) ≤ s := Nat.cast_nonneg s
  have hsm : (s : ℝ) ≤ B.m := by exact_mod_cast hs
  have h1 : B.sl (P s j) = s := by
    rcases hs.lt_or_eq with h | h
    · have := sl_strip (B := B) h (ξ := 0) ⟨le_rfl, zero_le_one⟩ hy
      rw [add_zero, if_neg (by norm_num)] at this
      exact this
    · rw [h]; exact sl_right (by unfold P; simp) (by unfold P at hy ⊢; exact hy)
  have hR : ∀ i, B.R i (P s j) = i := by
    intro i
    rcases hs.lt_or_eq with h | h
    · have := R_strip (B := B) h (ξ := 0) ⟨le_rfl, zero_le_one⟩ hy i
      rw [add_zero] at this
      refine (show B.R i (P s j) = _ from this).trans ?_
      have h0 : min (min (0 : ℝ) (1 - 0)) (-(P s j).2) = 0 := by
        rw [min_eq_left (by norm_num : (0 : ℝ) ≤ 1 - 0), min_eq_left (by linarith)]
      rw [h0]; simp
    · exact R_outer (fun hc => by have := hc.2.1; rw [← h] at this; exact lt_irrefl _ this) i
  have hρ : B.ρ (P s j) = j + 1 / 2 := by
    rw [ρ_strip hs0 hsm hy]; unfold P; ring
  have key : ∀ i < B.n, (i < B.G (P s j) ↔ i < j) := fun i hi => by
    rw [lt_G (R_mono _) hi, hR, hρ]
    constructor
    · intro h
      push_cast at h
      have : (i : ℝ) < j := by linarith
      exact_mod_cast this
    · intro h
      have : (i : ℝ) + 1 ≤ j := by exact_mod_cast h
      push_cast; linarith
  have h2 : B.G (P s j) = j := by
    have hle := G_le (B := B) (P s j)
    rcases lt_trichotomy (B.G (P s j)) j with h | h | h
    · have := (key _ (by omega)).2 h; omega
    · exact h
    · have := (key _ (by omega)).1 h; omega
  unfold val; rw [h1, h2]

end Shape
end BraidKnotOctonion.ClosedBraidPlane
