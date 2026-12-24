/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.FlatLimit.AmplEq

set_option autoImplicit false

/-!
# The limit at a flat tetrahedron: `Flat.end_value`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt TurningPoint EdgeSpace

noncomputable section

variable {p q r σ : ℝ} {y y₀ : EdgeSpace}

variable {ι : Type*} {l : Filter ι} {h : ι → ℝ} {X m n : ι → ℕ} {M : ι → ℕ × ℕ × ℕ × ℕ × ℕ}

/-- the labels tend to a flat tetrahedron -/
structure Flat (l : Filter ι) (p q r : ℝ) (y₀ : EdgeSpace) (h : ι → ℝ) (X m : ι → ℕ) (M : ι → ℕ × ℕ × ℕ × ℕ × ℕ) : Prop where
  hh : Tendsto h l (𝓝[>] 0)
  lim : Tendsto (fun i => Lab.pos (h i) (X i, M i)) l (𝓝 y₀)
  adm : ∀ i, Lab.Adm (X i, M i)
  hm : ∀ i, foldTwice p q r ((X i : ℝ), ((M i).1 : ℝ), ((M i).2.1 : ℝ), ((M i).2.2.1 : ℝ), ((M i).2.2.2.1 : ℝ), ((M i).2.2.2.2 : ℝ)) = 4 * m i

theorem Flat.end_value (H : Flat l p q r y₀ h X m M) (S : Signs y₀ p q r) {s₁ : ℝ} (hs : shift y₀ (-(q * r) * s₁) ∈ tetDom)
    (hn : Tendsto (fun i => n i * (2 * h i)) l (𝓝 s₁)) (hx : ∀ᶠ i in l, 2 * n i ≤ X i) :
    Tendsto (fun i => vals p (-(q * r)) (m i) (h i) (X i) (M i) (n i) - ampl (c0 p (-(q * r)) (Lab.pos (h i) (X i, M i))) (n i * (2 * h i)) *
      Real.cos (psi p q r (-(q * r)) (h i) (Lab.pos (h i) (X i, M i)) (n i * (2 * h i)) - Real.pi / 4)) l (𝓝 0) := by
  have hσ : -(q * r) = 1 ∨ -(q * r) = -1 := by
    rcases sign_mul S.hq S.hr with e | e <;> rw [e] <;> norm_num
  have L : Tendsto (fun i => shift (Lab.pos (h i) (X i, M i)) (-(q * r) * (n i * (2 * h i)))) l (𝓝 (shift y₀ (-(q * r) * s₁))) := by
    have c : Continuous fun z : EdgeSpace × ℝ => shift z.1 (-(q * r) * z.2) := by unfold shift; fun_prop
    exact (c.tendsto (y₀, s₁)).comp (H.lim.prodMk_nhds hn)
  have pos_along : ∀ {i : ι}, 2 * n i ≤ X i → Lab.pos (h i) (along (-(q * r)) (X i) (n i), M i) = shift (Lab.pos (h i) (X i, M i)) (-(q * r) * (n i * (2 * h i))) := fun hi =>
    shift_along (by norm_num) hσ hi _ _
  have L' : Tendsto (fun i => Lab.pos (h i) (along (-(q * r)) (X i) (n i), M i)) l (𝓝 (shift y₀ (-(q * r) * s₁))) := by
    refine L.congr' ?_
    filter_upwards [hx] with i hi
    rw [pos_along hi]
  have hA : ∀ᶠ i in l, along (-(q * r)) (X i) (n i) = along (-(q * r)) (X i) (n i) ∧ Lab.Adm (along (-(q * r)) (X i) (n i), M i) := by
    filter_upwards [hx] with i hi
    exact ⟨rfl, adm_along hi (H.adm i)⟩
  have G := (good_phase hs).comp H.hh L' (hA.mono fun i hi => ⟨trivial, hi.2⟩)
  have G' := (Lab.gerr_iff (Φ := phase) hs L').2 G
  rw [tendsto_zero_iff_abs_tendsto_zero] at G' ⊢
  refine G'.congr' ?_
  filter_upwards [hx, L.eventually (isOpen_tetDom.mem_nhds hs), H.hh.eventually self_mem_nhdsWithin] with i hi hz h0
  have hz' : Lab.pos (h i) (along (-(q * r)) (X i) (n i), M i) ∈ tetDom := by rw [pos_along hi]; exact hz
  have e := cos_psi S.hp S.hq S.hr S.ne (H.hm i) h0 (n i)
  change (-1) ^ m i * p ^ n i * Real.cos (phase (shift (Lab.pos (h i) (X i, M i)) (-(q * r) * (n i * (2 * h i)))) / (2 * h i) + Real.pi / 4) =
    Real.cos (psi p q r (-(q * r)) (h i) (Lab.pos (h i) (X i, M i)) (n i * (2 * h i)) - Real.pi / 4) at e
  have ps : |(-1 : ℝ) ^ m i * p ^ n i| = 1 := by rw [abs_mul, abs_pow, abs_pow, abs_neg, abs_one, one_pow, (abs_eq zero_le_one).2 S.hp, one_pow, one_mul]
  have ge : Lab.gerr (phase ∘ absE) (h i) (along (-(q * r)) (X i) (n i), M i) = √(gg (Lab.pos (h i) (along (-(q * r)) (X i) (n i), M i))) * Lab.labValue (h i) (along (-(q * r)) (X i) (n i), M i) -
      waveAmp (Lab.pos (h i) (along (-(q * r)) (X i) (n i), M i)) * Real.cos (phase (Lab.pos (h i) (along (-(q * r)) (X i) (n i), M i)) / (2 * h i) + Real.pi / 4) := by
    rw [Lab.gerr]; unfold EdgeSpace.osc; rw [Function.comp_apply, absE_of_mem hz']
  have k : ∀ a b c : ℝ, |(-1) ^ m i * p ^ n i * a - b * ((-1) ^ m i * p ^ n i * c)| = |a - b * c| := fun a b c => by
    rw [show (-1) ^ m i * p ^ n i * a - b * ((-1) ^ m i * p ^ n i * c) = (-1) ^ m i * p ^ n i * (a - b * c) by ring, abs_mul, ps, one_mul]
  simp only [Function.comp_apply]
  rw [← e, ampl_eq S.hp hz, vals, k, ge, pos_along hi]

end

end QOU.TaylorWoodward
