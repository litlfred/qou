/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.IsoscelesAsymptotics.TendstoHalfTanh

set_option autoImplicit false

/-!
# The asymptotics of the symbols of isosceles tetrahedra: `tendsto_fixed`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt MathlibExt.SlowOscillation MathlibExt.LegendreSum IsoSpace

noncomputable section

variable {ι : Type*} {l : Filter ι}

namespace IsoSeq

variable {h : ι → ℝ} {n : ι → Fin 4 → Fin 4 → ℕ} {A B F : ι → ℕ} {f a b : ℝ}

/-- **The normalised symbol for a fixed first label.** -/
theorem tendsto_fixed (H : IsoSeq l h n A B F f a b) (j : ℕ) :
    Tendsto (fun i => sgn A B F i * (√(wt (pt (h i) (isoP (h i) (A i) (B i) (F i)) j)) *
      (scale (h i) * isoU (h i) (n i) j))) l
      (𝓝 (√Real.pi / 2 * (√(2 * j + 1) * legSum (arcAngle ic (0, (f, a, b))) j))) := by
  have sa := Real.sinh_pos_iff.2 H.a0
  have sb := Real.sinh_pos_iff.2 H.b0
  have p := mul_pos sa sb
  have q := (((tendsto_halfTanh H.pos H.lim (2 * j + 1)).sqrt.mul (H.tendsto_iG (2 * j + 1)).sqrt).mul
    (H.tendsto_first.mul (H.tendsto_leg j).1)).const_mul (√Real.pi / 2)
  have e : √Real.pi / 2 * (√((2 * (j : ℝ) + 1) / 2) * √(iG (0, (f, a, b))) *
      ((√(Real.sinh a * Real.sinh b))⁻¹ * legSum (arcAngle ic (0, (f, a, b))) j)) =
      √Real.pi / 2 * (√(2 * j + 1) * legSum (arcAngle ic (0, (f, a, b))) j) := by
    have r : √((2 * (j : ℝ) + 1) / 2) * √(iG (0, (f, a, b))) = √(2 * j + 1) * √(Real.sinh a * Real.sinh b) := by
      rw [H.iG_zero, ← Real.sqrt_mul (by positivity), ← Real.sqrt_mul (by positivity)]
      congr 1; ring
    have := (Real.sqrt_pos.2 p).ne'
    rw [r]; field_simp
  rw [e] at q
  refine q.congr' ?_
  filter_upwards [H.ne_zero] with i hi
  have hp := H.pos i
  have hs := Real.sqrt_pos.2 hp
  have T0 := halfTanh_pos (show 0 < (2 * (j : ℝ) + 1) * h i by positivity)
  have hh : h i = √(h i) * √(h i) := (Real.mul_self_sqrt hp.le).symm
  rw [scale, wt, Real.sqrt_mul (by exact T0.le), Real.sqrt_div T0.le]
  unfold pt
  dsimp only
  generalize √(iG ((2 * (j : ℝ) + 1) * h i, isoP (h i) (A i) (B i) (F i))) = G
  generalize √(halfTanh ((2 * (j : ℝ) + 1) * h i)) = T
  field_simp

end IsoSeq

end

end QOU.TaylorWoodward
