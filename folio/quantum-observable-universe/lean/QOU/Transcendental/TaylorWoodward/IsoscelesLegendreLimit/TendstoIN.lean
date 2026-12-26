/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.IsoscelesLegendreLimit.NeZero

set_option autoImplicit false

/-!
# Isosceles symbols with a fixed first label tend to Legendre polynomials: `tendsto_iN`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt MathlibExt.SlowOscillation MathlibExt.LegendreSum IsoSpace

noncomputable section

variable {ι : Type*} {l : Filter ι}

namespace IsoSeq

variable {h : ι → ℝ} {n : ι → Fin 4 → Fin 4 → ℕ} {A B F : ι → ℕ} {f a b : ℝ}

theorem tendsto_iN (H : IsoSeq l h n A B F f a b) (c : ℝ) :
    Tendsto (fun i => iN (h i) (c * h i, isoP (h i) (A i) (B i) (F i))) l (𝓝 (iN 0 (0, (f, a, b)))) :=
  have k : ∀ {u : ι → ℝ} {z : ℝ}, Tendsto u l (𝓝 z) → Tendsto (fun i => Real.cosh (u i)) l (𝓝 (Real.cosh z)) :=
    fun t => (Real.continuous_cosh.tendsto _).comp t
  have x : Tendsto (fun i => c * h i) l (𝓝 0) := by simpa using H.lim.const_mul c
  (((k x).add (k H.lim)).mul (k H.hf)).sub (((k H.ha).const_mul 2).mul (k H.hb))

end IsoSeq

end

end QOU.TaylorWoodward
