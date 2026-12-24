/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.IsoscelesPoints.SqrtGramIso

set_option autoImplicit false

/-!
# The asymptotics nearLabels isosceles tetrahedra, for all labels: `serr_iso`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt EdgeSpace MathlibExt.SlowOscillation IsoSpace

noncomputable section

namespace Lab

open MathlibExt.Tetrahedron.Lab

variable {Φ : EdgeSpace → ℝ} {p : EdgeSpace}

/-- the error at isosceles labels is the error of the isosceles recurrence -/
theorem serr_iso (H : IsPhase Φ) {h : ℝ} {m f a c : ℕ} (hp : pos h (2 * m, f, a, a, c, c) ∈ tetDom) {ι : Type*} {hh : ι → ℝ}
    {n : ι → Fin 4 → Fin 4 → ℕ} {A B F : ι → ℕ} {i : ι} (e1 : hh i = h) (e2 : n i = six 0 f a a c c) (e3 : A i = a) (e4 : B i = c)
    (e5 : F i = f) :
    serr Φ h (2 * m, f, a, a, c, c) = √(sinCoef ic (pt h (isoP h a c f) m)) * IsoSeq.err flatPhase hh n A B F i m := by
  have hy : pos h (2 * m, f, a, a, c, c) = toEdge (pt h (isoP h a c f) m) := by
    simp only [pos, toEdge, pt, isoP, len]; push_cast; rfl
  rw [hy] at hp
  have d := (mem_iff (pos_of_mem hp)).1 hp
  have n0 := sne_pos (ic_sq_lt d)
  have n1 := (Real.sqrt_pos.2 n0).ne'
  have ph : Φ (toEdge (pt h (isoP h a c f) m)) = flatPhase (pt h (isoP h a c f) m) := phase_eq H hp
  rw [serr, IsoSeq.err, e1, e2, e3, e4, e5, hy, sqrt_gram_iso hp, ph, Real.sqrt_mul n0.le, SlowOscillation.osc, SlowOscillation.waveAmp, isoU, setE_six]
  unfold labValue S6
  field_simp

end Lab

end

end QOU.TaylorWoodward
