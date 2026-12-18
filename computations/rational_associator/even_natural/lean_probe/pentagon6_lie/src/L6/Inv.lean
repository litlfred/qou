import L6.Words
import QOU.BraidsAndKnots.RationalAssociator.GRTClosure
import QOU.BraidsAndKnots.RationalAssociator.GRTFlowExact
open QOU.BraidsAndKnots.RationalAssociator.U4NF
open QOU.BraidsAndKnots.RationalAssociator
open QOU.BraidsAndKnots.RationalAssociator.Natural

/-!
# Inversion (5.12) for `Φ = 1 + Φ₂ + Φ₄ + Φ₆`

`Φ(X, Y) Φ(Y, X) ≡ 1` modulo words of length `7` (`inv_mem_FF`), by one word-level kernel
check; hence `Inv512 (Fil 7 1) Φ` in `U4 7`.
-/

namespace L6

local notation "F2" => FreeAlgebra ℚ (Fin 2)

noncomputable section

/-- The letter swap `X ↔ Y`. -/
def swapA : F2 →ₐ[ℚ] F2 := FreeAlgebra.lift ℚ ![FreeAlgebra.ι ℚ 1, FreeAlgebra.ι ℚ 0]

theorem eval_swapA {R : Type*} [Ring R] [Algebra ℚ R] (a b : R) (p : F2) :
    eval a b (swapA p) = eval b a p := by
  have : (eval a b).comp swapA = eval b a := by
    ext i; fin_cases i <;> simp [swapA, eval]
  exact congrArg (fun f : F2 →ₐ[ℚ] R => f p) this

def wswap (p : WPoly) : WPoly := p.map fun a => (a.1.map Fin.rev, a.2)

theorem word_rev (w : List (Fin 2)) : word (w.map Fin.rev) = swapA (word w) := by
  induction w with
  | nil => simp [word]
  | cons i w ih =>
    simp only [List.map_cons, word, List.prod_cons, map_mul] at ih ⊢
    rw [ih]; congr 1; fin_cases i <;> simp [swapA]

theorem evw_wswap (p : WPoly) : evw (wswap p) = swapA (evw p) := by
  induction p with
  | nil => simp [wswap, evw]
  | cons a p ih =>
    obtain ⟨w, c⟩ := a
    simp only [wswap, List.map_cons] at ih ⊢
    rw [evw, evw, ih, word_rev, map_add, map_zsmul]

def lowW (p : WPoly) : WPoly := p.filter fun a => decide (a.1.length < 7)
def highW (p : WPoly) : WPoly := p.filter fun a => !decide (a.1.length < 7)

theorem evw_split (p : WPoly) : evw p = evw (lowW p) + evw (highW p) := by
  induction p with
  | nil => simp [lowW, highW, evw]
  | cons a p ih =>
    obtain ⟨w, c⟩ := a
    by_cases h : w.length < 7
    · simp [lowW, highW, List.filter_cons, h, evw] at ih ⊢; rw [ih]; abel
    · simp [lowW, highW, List.filter_cons, h, evw] at ih ⊢; rw [ih]; abel

theorem evw_highW_mem (p : WPoly) : evw (highW p) ∈ FF 7 := by
  induction p with
  | nil => simp [highW, evw]
  | cons a p ih =>
    obtain ⟨w, c⟩ := a
    by_cases h : w.length < 7
    · simpa [highW, List.filter_cons, h] using ih
    · simp only [highW, List.filter_cons, h, decide_false, Bool.not_false, ite_true, evw] at ih ⊢
      exact add_mem (Submodule.smul_of_tower_mem _ c (word_mem_FF w (by omega))) ih

/-- `2903040 · Φ` as integer words. -/
def LW : WPoly := [([], 2903040)] ++ wscale 120960 (wS numDeg2) ++ wscale 504 (wS numDeg4) ++
  wS numDeg6

theorem evw_LW : evw LW = (2903040 : ℚ) • (1 + phiDeg2 + phiDeg4 + phiDeg6) := by
  simp only [LW, evw_append, evw_wscale, evw_wS, phiDeg2, phiDeg4, phiDeg6, smul_add, smul_smul]
  simp only [evw, word, List.map_nil, List.prod_nil, add_zero, ← Int.cast_smul_eq_zsmul ℚ]
  norm_num

theorem inv_check : normS (toP (lowW (wmul LW (wswap LW)) ++ [([], -(2903040 ^ 2))])) = [] := by
  decide +kernel

theorem inv_mem_FF :
    (1 + phiDeg2 + phiDeg4 + phiDeg6) * swapA (1 + phiDeg2 + phiDeg4 + phiDeg6) - 1 ∈ FF 7 := by
  have h0 : evw (lowW (wmul LW (wswap LW)) ++ [([], -(2903040 ^ 2))]) = evw ([] : WPoly) :=
    evw_eq_of_normS (by rw [inv_check]; rfl)
  rw [evw_append] at h0
  have hs := evw_split (wmul LW (wswap LW))
  rw [evw_wmul, evw_wswap, evw_LW, map_smul] at hs
  set Φ := 1 + phiDeg2 + phiDeg4 + phiDeg6
  have hc : evw [([], -(2903040 ^ 2 : ℤ))] = -((2903040 : ℚ) ^ 2 • (1 : F2)) := by
    simp [evw, word, ← Int.cast_smul_eq_zsmul ℚ]; norm_num
  rw [hc] at h0
  simp only [evw] at h0
  have hl : evw (lowW (wmul LW (wswap LW))) = (2903040 : ℚ) ^ 2 • (1 : F2) := add_neg_eq_zero.mp h0
  have hp : (2903040 : ℚ) ^ 2 • (Φ * swapA Φ) =
      evw (lowW (wmul LW (wswap LW))) + evw (highW (wmul LW (wswap LW))) := by
    rw [← hs, smul_mul_smul_comm, pow_two]
  have key : ((2903040 : ℚ) ^ 2) • (Φ * swapA Φ - 1) = evw (highW (wmul LW (wswap LW))) := by
    rw [smul_sub, hp, hl]; abel
  have hm := Submodule.smul_mem (FF 7) (((2903040 : ℚ) ^ 2)⁻¹) (key ▸ evw_highW_mem _ :
    ((2903040 : ℚ) ^ 2) • (Φ * swapA Φ - 1) ∈ FF 7)
  rwa [smul_smul, inv_mul_cancel₀ (by norm_num), one_smul] at hm

end

end L6
