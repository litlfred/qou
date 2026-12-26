/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.IsoscelesLegendreLimit.TendstoSinhDiv

set_option autoImplicit false

/-!
# Isosceles symbols with a fixed first label tend to Legendre polynomials: `ne_zero`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt MathlibExt.SlowOscillation MathlibExt.LegendreSum IsoSpace

noncomputable section

variable {ι : Type*} {l : Filter ι}

namespace IsoSeq

variable {h : ι → ℝ} {n : ι → Fin 4 → Fin 4 → ℕ} {A B F : ι → ℕ} {f a b : ℝ}

/-- the first value is not zero -/
theorem ne_zero (H : IsoSeq l h n A B F f a b) : ∀ᶠ i in l, isoU (h i) (n i) 0 ≠ 0 := by
  have T := ((triangle H.pos H.lim H.ha H.hb H.hf H.t1).and (triangle H.pos H.lim H.hb H.ha H.hf H.t2)).and
    (triangle H.pos H.lim H.hf H.ha H.hb H.t3)
  filter_upwards [T] with i ⟨⟨t1, t2⟩, t3⟩
  rw [iso_zero (H.pos i) (H.iso i) (H.even i) (by omega) (by omega) (by omega)]
  have p : ∀ m, 0 < Real.sinh (len (h i) m) := fun m =>
    Real.sinh_pos_iff.2 (mul_pos (by positivity) (H.pos i))
  exact div_ne_zero (mul_ne_zero (pow_ne_zero _ (by norm_num)) (Real.sinh_pos_iff.2 (H.pos i)).ne')
    (Real.sqrt_pos.2 (mul_pos (p _) (p _))).ne'

end IsoSeq

end

end QOU.TaylorWoodward
