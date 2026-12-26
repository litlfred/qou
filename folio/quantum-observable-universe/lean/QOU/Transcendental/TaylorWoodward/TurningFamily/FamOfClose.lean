/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.TurningFamily.FamRange

set_option autoImplicit false

/-!
# Families of recurrences with a turning point: `Fam.of_close`
-/

namespace QOU.TaylorWoodward.TurningPoint

open Set Complex ComplexConjugate Filter Topology

noncomputable section

variable {ι : Type*} {l : Filter ι} {C c ρ T : ℝ} {e t : ι → ℝ} {a a₁ a₂ a₃ Ψ : ι → ℝ → ℝ}

variable (H : Fam l C c ρ T e t a a₁ a₂ a₃ Ψ)

include H

/-- a function on the window which is close to a continuous one -/
theorem Fam.of_close {F : ι → ℝ → ℝ} {f : ℝ → ℝ} {Z : ℝ} (hZ : 0 < Z) {B : ℝ → ℝ} {k : ℕ} (hk : k ≠ 0) (hf : ContinuousAt f Z)
    (h : ∀ R, 0 < R → ∀ᶠ i in l, ∀ y, 0 < y → y ≤ R → |F i y - f y| ≤ B R * un e t a₁ i ^ k) :
    Tendsto (fun p : ι × ℝ => F p.1 p.2) (l ×ˢ 𝓝 Z) (𝓝 (f Z)) := by
  have near : ∀ᶠ p : ι × ℝ in l ×ˢ 𝓝 Z, 0 < p.2 ∧ p.2 ≤ 2 * Z :=
    tendsto_snd.eventually ((lt_mem_nhds hZ).and ((gt_mem_nhds (by linarith : Z < 2 * Z)).mono fun _ h => h.le))
  have s : Tendsto (fun p : ι × ℝ => F p.1 p.2 - f p.2) (l ×ˢ 𝓝 Z) (𝓝 0) := by
    refine squeeze_zero_norm' (a := fun p => B (2 * Z) * un e t a₁ p.1 ^ k) ?_ ?_
    · filter_upwards [near, tendsto_fst.eventually (h (2 * Z) (by linarith))] with p h1 h2 using h2 p.2 h1.1 h1.2
    · simpa [hk] using ((H.un_lim.comp tendsto_fst).pow k).const_mul (B (2 * Z))
  have := s.add (hf.tendsto.comp tendsto_snd)
  simpa using this

end

end QOU.TaylorWoodward.TurningPoint
