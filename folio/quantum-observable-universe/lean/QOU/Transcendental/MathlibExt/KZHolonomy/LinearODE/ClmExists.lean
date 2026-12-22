import QOU.Transcendental.MathlibExt.KZHolonomy.LinearODE.ClmLocalExists
import QOU.Transcendental.MathlibExt.KZHolonomy.LinearODE
import Mathlib.Analysis.ODE.PicardLindelof
import Mathlib.Analysis.ODE.Gronwall
import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.Analysis.Normed.Operator.Mul

/-!
# `LinearODE`, step 4 of 11: `clm_exists`

Split from `QOU.Transcendental.MathlibExt.KZHolonomy.LinearODE` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 clm_exists
-/


open Set NNReal

namespace KZHolonomy


section General

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]


/-- Global existence on `[0,1]` for a linear ODE with continuous coefficients. -/
theorem clm_exists {B : ℝ → E →L[ℝ] E} (hB : ContinuousOn B (Icc 0 1)) (x₀ : E) :
    ∃ W : ℝ → E, W 0 = x₀ ∧
      ∀ t ∈ Icc (0:ℝ) 1, HasDerivWithinAt W (B t (W t)) (Icc 0 1) t := by
  obtain ⟨C₀, hC₀⟩ := (isCompact_Icc (a := (0:ℝ)) (b := 1)).exists_bound_of_continuousOn hB
  set C : ℝ≥0 := C₀.toNNReal
  have hC : ∀ t ∈ Icc (0:ℝ) 1, ‖B t‖ ≤ C := fun t ht =>
    (hC₀ t ht).trans (Real.le_coe_toNNReal C₀)
  have hC0 : (0:ℝ) ≤ C := C.2
  set h : ℝ := 1 / (2 * C + 1) with hh
  have hpos : 0 < 2 * (C:ℝ) + 1 := by linarith
  have hh0 : 0 < h := by positivity
  have hlen : 2 * (C:ℝ) * h ≤ 1 := by
    rw [hh, mul_one_div, div_le_one hpos]; linarith
  let P : ℝ → Prop := fun σ => ∃ W : ℝ → E, W 0 = x₀ ∧
      ∀ t ∈ Icc (0:ℝ) σ, HasDerivWithinAt W (B t (W t)) (Icc 0 σ) t
  -- gluing step
  have step : ∀ s s' : ℝ, 0 ≤ s → s ≤ s' → s' ≤ 1 → 2 * (C:ℝ) * (s' - s) ≤ 1 →
      P s → P s' := by
    intro s s' hs hss' hs' hl ⟨W, hW0, hW⟩
    obtain ⟨φ, hφs, hφ⟩ := clm_local_exists hB hC hs hss' hs' hl (W s)
    refine ⟨fun t => if t ≤ s then W t else φ t, by simp [hs, hW0], fun t ht => ?_⟩
    rw [← Icc_union_Icc_eq_Icc hs hss']
    apply HasDerivWithinAt.union
    · by_cases hts : t ≤ s
      · have := hW t ⟨ht.1, hts⟩
        simp only [hts, if_true]
        exact this.congr (fun y hy => if_pos hy.2) (if_pos hts)
      · apply HasFDerivWithinAt.of_notMem_closure
        rw [closure_Icc]
        exact fun h' => hts h'.2
    · by_cases hts : s ≤ t
      · have := hφ t ⟨hts, ht.2⟩
        have hval : (if t ≤ s then W t else φ t) = φ t := by
          split_ifs with h'
          · rw [le_antisymm h' hts, hφs]
          · rfl
        simp only [hval]
        refine this.congr (fun y hy => ?_) hval
        split_ifs with h'
        · rw [le_antisymm h' hy.1, hφs]
        · rfl
      · apply HasFDerivWithinAt.of_notMem_closure
        rw [closure_Icc]
        exact fun h' => hts h'.1
  -- induction
  have key : ∀ k : ℕ, P (min (((k:ℝ) + 1) * h) 1) := by
    intro k
    induction k with
    | zero =>
      have hm : min ((((0:ℕ):ℝ) + 1) * h) 1 ≤ 1 := min_le_right _ _
      have hm0 : 0 ≤ min ((((0:ℕ):ℝ) + 1) * h) 1 := le_min (by positivity) zero_le_one
      have hmh : min ((((0:ℕ):ℝ) + 1) * h) 1 ≤ h := (min_le_left _ _).trans (by simp)
      obtain ⟨φ, hφ0, hφ⟩ := clm_local_exists hB hC le_rfl hm0 hm
        (by nlinarith) x₀
      exact ⟨φ, hφ0, hφ⟩
    | succ k ih =>
      refine step _ _ (le_min (by positivity) zero_le_one) ?_ (min_le_right _ _) ?_ ih
      · apply min_le_min_right; push_cast; nlinarith
      · push_cast
        rcases min_cases (((k:ℝ) + 1) * h) 1 with ⟨h1, _⟩ | ⟨h1, _⟩
        · rw [h1]
          have : min (((k:ℝ) + 1 + 1) * h) 1 ≤ ((k:ℝ) + 1 + 1) * h := min_le_left _ _
          nlinarith
        · rw [h1]
          have : min (((k:ℝ) + 1 + 1) * h) 1 ≤ 1 := min_le_right _ _
          nlinarith
  obtain ⟨W, hW0, hW⟩ := key ⌈2 * (C:ℝ)⌉₊
  have hone : min ((((⌈2 * (C:ℝ)⌉₊ : ℕ) : ℝ) + 1) * h) 1 = 1 := by
    apply min_eq_right
    have hc := Nat.le_ceil (2 * (C:ℝ))
    rw [hh, ← div_eq_mul_one_div, le_div_iff₀ hpos]
    linarith
  rw [hone] at hW
  exact ⟨W, hW0, hW⟩

end General

variable {A : Type*} [NormedRing A] [NormedAlgebra ℝ A] [CompleteSpace A] [NormOneClass A]

/-- `U` is the fundamental solution of `U' = X U` on `[0,1]` with `U 0 = 1`. -/
def IsFundSol (X : ℝ → A) (U : ℝ → A) : Prop :=
  U 0 = 1 ∧ ∀ t ∈ Icc (0:ℝ) 1, HasDerivWithinAt U (X t * U t) (Icc 0 1) t


end KZHolonomy
