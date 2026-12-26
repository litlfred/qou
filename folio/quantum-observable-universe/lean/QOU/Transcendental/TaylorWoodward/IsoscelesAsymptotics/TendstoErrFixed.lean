/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.IsoscelesAsymptotics.TendstoGap

set_option autoImplicit false

/-!
# The asymptotics of the symbols of isosceles tetrahedra: `tendsto_err_fixed`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt MathlibExt.SlowOscillation MathlibExt.LegendreSum IsoSpace

noncomputable section

variable {ι : Type*} {l : Filter ι}

namespace IsoSeq

variable {h : ι → ℝ} {n : ι → Fin 4 → Fin 4 → ℕ} {A B F : ι → ℕ} {f a b : ℝ}

variable {Φ : IsoSpace → ℝ}

/-- the difference of the normalised symbol and the oscillating function -/
def err (Φ : IsoSpace → ℝ) (h : ι → ℝ) (n : ι → Fin 4 → Fin 4 → ℕ) (A B F : ι → ℕ) (i : ι) (j : ℕ) : ℝ :=
  √(wt (pt (h i) (isoP (h i) (A i) (B i) (F i)) j)) * (scale (h i) * isoU (h i) (n i) j) -
    osc ic Φ (h i) (pt (h i) (isoP (h i) (A i) (B i) (F i)) j)

theorem tendsto_err_fixed (H : IsoSeq l h n A B F f a b)
    (hΦ : ∀ y ∈ isoDom, HasDerivAt (fun s => Φ (shift y s)) (arcAngle ic y) 0)
    (hΦ0 : ∀ p : ℝ × ℝ × ℝ, Φ (0, p) = Real.pi * (p.1 + p.2.1 + p.2.2)) (j : ℕ) :
    Tendsto (fun i => |err Φ h n A B F i j|) l
      (𝓝 |√Real.pi / 2 * (√(2 * j + 1) * legSum (arcAngle ic (0, (f, a, b))) j) -
        waveAmp ic (0, (f, a, b)) * Real.cos ((j + 1 / 2) * arcAngle ic (0, (f, a, b)) - Real.pi / 4)|) := by
  refine ((H.tendsto_fixed j).sub (H.tendsto_osc_fixed hΦ hΦ0 j)).abs.congr fun i => ?_
  rw [← mul_sub, abs_mul, show |sgn A B F _| = 1 by rw [sgn, abs_pow, abs_neg, abs_one, one_pow], one_mul]; rfl

end IsoSeq

end

end QOU.TaylorWoodward
