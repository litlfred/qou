/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.IsoscelesLegendreLimit.CosEq

set_option autoImplicit false

/-!
# Isosceles symbols with a fixed first label tend to Legendre polynomials: `tendsto_one`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt MathlibExt.SlowOscillation MathlibExt.LegendreSum IsoSpace

noncomputable section

variable {ι : Type*} {l : Filter ι}

namespace IsoSeq

variable {h : ι → ℝ} {n : ι → Fin 4 → Fin 4 → ℕ} {A B F : ι → ℕ} {f a b : ℝ}

theorem tendsto_one (H : IsoSeq l h n A B F f a b) :
    Tendsto (fun i => isoU (h i) (n i) 1 / isoU (h i) (n i) 0) l (𝓝 (legSum (arcAngle ic (0, (f, a, b))) 1)) := by
  have dm := H.mem_dom
  have g0 := iG_pos dm
  have T := ((triangle H.pos H.lim H.ha H.hb H.hf H.t1).and (triangle H.pos H.lim H.hb H.ha H.hf H.t2)).and
    (triangle H.pos H.lim H.hf H.ha H.hb H.t3)
  rw [leg_one, H.cos_eq]
  refine ((H.tendsto_iN 1).div (H.tendsto_iG 2) g0.ne').congr' ?_
  filter_upwards [T, H.ne_zero, (H.tendsto_pt 2).eventually (isOpen_isoDom.mem_nhds dm)] with i ⟨⟨t1, t2⟩, t3⟩ hi hd
  have q := iso_one (H.pos i) (H.iso i) (H.even i) t1 t2 t3
  have e1 : pt (h i) (isoP (h i) (A i) (B i) (F i)) 0 = (1 * h i, isoP (h i) (A i) (B i) (F i)) := by
    simp [pt]
  have e2 : shift (1 * h i, isoP (h i) (A i) (B i) (F i)) (h i) = (2 * h i, isoP (h i) (A i) (B i) (F i)) := by
    simp only [shift, Prod.mk.injEq, and_true]; ring
  rw [e1, e2] at q
  have := (iG_pos hd).ne'
  rw [Pi.div_apply, div_eq_div_iff this hi, ← q]; ring

end IsoSeq

end

end QOU.TaylorWoodward
