import QOU.Core.ClosedPolygon
import QOU.Transcendental.Knot.MilnorCrofton.SineRule
import Mathlib.MeasureTheory.Measure.Haar.InnerProductSpace
import Mathlib.MeasureTheory.Measure.Lebesgue.EqHaar
import QOU.Transcendental.Knot.FenchelPolygon

/-!
# `MilnorCrofton`, step 19 of 30: `linear_of_additive`

Split from `QOU.Transcendental.Knot.MilnorCrofton` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 linear_of_additive
-/

namespace QOU.Transcendental.Knot.MilnorCrofton
open MeasureTheory InnerProductGeometry Real
open QOU.Transcendental.Knot.FenchelPolygon
variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
local notation "⟪" x ", " y "⟫" => inner ℝ x y
section Volume
variable [FiniteDimensional ℝ V] [MeasurableSpace V] [BorelSpace V]
section Plane
variable {e₁ e₂ : V} (h₁ : ‖e₁‖ = 1) (h₂ : ‖e₂‖ = 1) (h₁₂ : ⟪e₁, e₂⟫ = 0)

end Plane

/-! ### A monotone additive function on `[0, π]` is linear -/

theorem linear_of_additive (F : ℝ → ℝ) (h0 : ∀ t, 0 ≤ t → t ≤ π → 0 ≤ F t)
    (hadd : ∀ t s, 0 ≤ t → 0 ≤ s → t + s ≤ π → F (t + s) = F t + F s) :
    ∀ t, 0 ≤ t → t ≤ π → F t = t / π * F π := by
  have hπ := pi_pos
  -- monotone
  have hmono : ∀ a b, 0 ≤ a → a ≤ b → b ≤ π → F a ≤ F b := by
    intro a b ha hab hb
    have := hadd a (b - a) ha (by linarith) (by linarith)
    rw [add_sub_cancel] at this
    rw [this]; linarith [h0 (b - a) (by linarith) (by linarith)]
  -- multiples of `π / n`
  have hmul : ∀ n : ℕ, 0 < n → ∀ k : ℕ, k ≤ n → F (k * (π / n)) = k * F (π / n) := by
    intro n hn k
    induction k with
    | zero => intro _; simp [show F 0 = 0 by have := hadd 0 0 le_rfl le_rfl (by linarith); simpa using this]
    | succ k ih =>
        intro hk
        have hpos : (0 : ℝ) < n := by exact_mod_cast hn
        have hk' : ((k : ℝ) + 1) * (π / n) ≤ π := by
          have h1 : ((k : ℝ) + 1) / n ≤ 1 := by
            rw [div_le_one hpos]; exact_mod_cast hk
          calc ((k : ℝ) + 1) * (π / n) = ((k + 1) / n) * π := by ring
            _ ≤ 1 * π := mul_le_mul_of_nonneg_right h1 hπ.le
            _ = π := one_mul π
        have := hadd (k * (π / n)) (π / n) (by positivity) (by positivity) (by
          rw [show (k : ℝ) * (π / n) + π / n = ((k : ℝ) + 1) * (π / n) by ring]; exact hk')
        push_cast
        rw [show ((k : ℝ) + 1) * (π / n) = k * (π / n) + π / n by ring, this, ih (by omega)]
        ring
  intro t ht0 htπ
  -- squeeze: `|F t - t/π F π| ≤ F π / n` for every `n ≥ 1`
  have hFπ : 0 ≤ F π := h0 π hπ.le le_rfl
  have key : ∀ n : ℕ, 0 < n → |F t - t / π * F π| ≤ F π / n := by
    intro n hn
    have hpos : (0 : ℝ) < n := by exact_mod_cast hn
    have hπn : F π = n * F (π / n) := by
      have := hmul n hn n le_rfl
      rwa [mul_div_cancel₀ _ hpos.ne'] at this
    set k := ⌊t / π * n⌋₊ with hk
    have hk1 : (k : ℝ) ≤ t / π * n := Nat.floor_le (by positivity)
    have hk2 : t / π * n < k + 1 := Nat.lt_floor_add_one _
    have htπ1 : t / π ≤ 1 := (div_le_one hπ).mpr htπ
    have hkn : k ≤ n := by
      have : t / π * n ≤ n := by nlinarith
      exact_mod_cast hk1.trans this
    have hlo : (k : ℝ) * (π / n) ≤ t := by
      have h1 : (k : ℝ) / n ≤ t / π := by rw [div_le_iff₀ hpos]; linarith
      calc (k : ℝ) * (π / n) = (k / n) * π := by ring
        _ ≤ (t / π) * π := mul_le_mul_of_nonneg_right h1 hπ.le
        _ = t := div_mul_cancel₀ t hπ.ne'
    have hFlo : (k : ℝ) * F (π / n) ≤ F t := by
      rw [← hmul n hn k hkn]; exact hmono _ _ (by positivity) hlo htπ
    have hFhi : F t ≤ ((k : ℝ) + 1) * F (π / n) := by
      rcases Nat.lt_or_ge k n with hlt | hge
      · have hhi : t ≤ ((k : ℝ) + 1) * (π / n) := by
          have h1 : t / π ≤ ((k : ℝ) + 1) / n := by rw [le_div_iff₀ hpos]; linarith
          calc t = (t / π) * π := (div_mul_cancel₀ t hπ.ne').symm
            _ ≤ (((k : ℝ) + 1) / n) * π := mul_le_mul_of_nonneg_right h1 hπ.le
            _ = ((k : ℝ) + 1) * (π / n) := by ring
        have := hmul n hn (k + 1) hlt
        push_cast at this
        rw [← this]
        exact hmono _ _ ht0 hhi (by
          have h1 : ((k : ℝ) + 1) / n ≤ 1 := by
            rw [div_le_one hpos]; exact_mod_cast hlt
          calc ((k : ℝ) + 1) * (π / n) = ((k + 1) / n) * π := by ring
            _ ≤ 1 * π := mul_le_mul_of_nonneg_right h1 hπ.le
            _ = π := one_mul π)
      · have hkn' : k = n := le_antisymm hkn hge
        have : F t ≤ F π := hmono _ _ ht0 htπ le_rfl
        rw [hπn] at this
        have hF0 : 0 ≤ F (π / n) := h0 _ (by positivity) (div_le_self hπ.le (by
          exact_mod_cast hn))
        rw [hkn']; nlinarith
    have hF0 : 0 ≤ F (π / n) := h0 _ (by positivity) (div_le_self hπ.le (by exact_mod_cast hn))
    have ht1 : t / π * F π = t / π * n * F (π / n) := by rw [hπn]; ring
    rw [abs_le, ht1, hπn, mul_div_cancel_left₀ _ hpos.ne']
    constructor <;> nlinarith
  -- conclude
  by_contra hne
  have hd : 0 < |F t - t / π * F π| := abs_pos.mpr (sub_ne_zero.mpr hne)
  obtain ⟨n, hn⟩ := exists_nat_gt (F π / |F t - t / π * F π|)
  have hn0 : 0 < n := by
    have : (0 : ℝ) < n := lt_of_le_of_lt (div_nonneg hFπ hd.le) hn
    exact_mod_cast this
  have h1 := key n hn0
  have hpos : (0 : ℝ) < n := by exact_mod_cast hn0
  rw [div_lt_iff₀ hd] at hn
  rw [le_div_iff₀ hpos] at h1
  linarith

end Volume

/-! ### Counting maxima: the Crofton bound -/

section Crofton

variable [FiniteDimensional ℝ V] [MeasurableSpace V] [BorelSpace V]
variable {n : ℕ}

/-! The edges of a closed polygon are in `QOU/Core/ClosedPolygon.lean`, over any commutative group. -/
export QOU.Core.ClosedPolygon (edge sum_edge)

/-- The number of vertices of `p` at which the height `⟪u, ·⟫` has a strict local
maximum: the height rises along edge `i` and falls along edge `i+1`. -/
noncomputable def maxCount (p : Fin n → V) (u : V) : ℕ :=
  (Finset.univ.filter fun i => u ∈ lune (edge p i) (edge p (finRotate n i))).card

/-- A direction `u` is generic for `p` when the height is not constant on any edge. -/
def Generic (p : Fin n → V) (u : V) : Prop := ∀ i, ⟪u, edge p i⟫ ≠ 0

/-- The total curvature of the closed polygon `p`: the sum of its turning angles. -/
noncomputable def totalCurv (p : Fin n → V) : ℝ :=
  ∑ i, angle (edge p i) (edge p (finRotate n i))
end Crofton
end QOU.Transcendental.Knot.MilnorCrofton
