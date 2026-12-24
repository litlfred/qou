/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.Transcendental.MathlibExt.FaddeevContour.RecipShift

/-!
# The two families of poles

The left family is `-B_j - (m b⁻¹ + n b)`, the right family is `b + b⁻¹ - A_i + (m b⁻¹ + n b)`. Only finitely many
members of the left family lie to the right of a vertical line, uniformly for `b` near `b₀`.

Archimedean step: T3 `cone_bound`
-/

set_option autoImplicit false

open Set Filter Topology

namespace Complex.Faddeev

variable {ι : Type*} {b : ℂ} {A B : ι → ℂ}

/-- The poles of `Π_j E(w + B_j)`. -/
def leftPoles (b : ℂ) (B : ι → ℂ) : Set ℂ := {w | ∃ j, Pole b (w + B j)}

/-- The poles of `Π_i E(w + A_i)⁻¹`. -/
def rightPoles (b : ℂ) (A : ι → ℂ) : Set ℂ := {w | ∃ i, Pole b (b + b⁻¹ - (w + A i))}

/-- The left pole with index `(j, m, n)`. -/
noncomputable def leftPole (b : ℂ) (B : ι → ℂ) (p : ι × ℕ × ℕ) : ℂ := -(B p.1 + (p.2.1 * b⁻¹ + p.2.2 * b))

theorem mem_leftPoles {w : ℂ} : w ∈ leftPoles b B ↔ ∃ p, leftPole b B p = w := by
  simp only [leftPoles, Pole, mem_setOf_eq, leftPole, Prod.exists]
  refine exists_congr fun j => exists₂_congr fun m n => ⟨fun h => by linear_combination -h, fun h => by linear_combination -h⟩

theorem re_cone (b : ℂ) (m n : ℕ) : (m * b⁻¹ + n * b : ℂ).re = m * b⁻¹.re + n * b.re := by simp

/-- **Only finitely many points of the cone** have real part at most `R`, uniformly near `b₀`. -/
theorem cone_bound {b₀ : ℂ} (hb : 0 < b₀.re) (R : ℝ) : ∃ K : ℕ, ∀ᶠ b in 𝓝 b₀, 0 < b.re ∧
    ∀ m n : ℕ, m * b⁻¹.re + n * b.re ≤ R → m < K ∧ n < K := by
  have hbi := inv_re_pos hb
  have h1 : ∀ᶠ b : ℂ in 𝓝 b₀, b₀.re / 2 < b.re := continuous_re.continuousAt.eventually (lt_mem_nhds (by linarith))
  have h2 : ∀ᶠ b : ℂ in 𝓝 b₀, b₀⁻¹.re / 2 < b⁻¹.re := (continuous_re.continuousAt.comp
    (continuousAt_inv₀ (ne_zero_of_re_pos hb))).eventually (lt_mem_nhds (by show b₀⁻¹.re / 2 < b₀⁻¹.re; linarith))
  obtain ⟨K, hK⟩ := exists_nat_gt (max (R / (b₀.re / 2)) (R / (b₀⁻¹.re / 2)))
  refine ⟨K, ?_⟩
  filter_upwards [h1, h2] with b h1 h2
  refine ⟨by linarith, fun m n h => ?_⟩
  have k1 := (le_max_left _ _).trans_lt hK
  have k2 := (le_max_right _ _).trans_lt hK
  rw [div_lt_iff₀ (by positivity)] at k1 k2
  have m0 : (0 : ℝ) ≤ m := by positivity
  have n0 : (0 : ℝ) ≤ n := by positivity
  constructor
  · by_contra hc
    have : (K : ℝ) ≤ m := by exact_mod_cast not_lt.1 hc
    nlinarith
  · by_contra hc
    have : (K : ℝ) ≤ n := by exact_mod_cast not_lt.1 hc
    nlinarith

theorem not_pole_of_re_pos {w : ℂ} (hb : 0 < b.re) (hw : 0 < w.re) : ¬ Pole b w := by
  rintro ⟨m, n, rfl⟩
  have := inv_re_pos hb
  rw [neg_re, re_cone] at hw
  have : 0 ≤ m * b⁻¹.re + n * b.re := by positivity
  linarith

/-- Not being a pole is an open condition, jointly in `w` and `b`. -/
theorem eventually_not_pole {b₀ w₀ : ℂ} (hb : 0 < b₀.re) (h : ¬ Pole b₀ w₀) :
    ∀ᶠ p : ℂ × ℂ in 𝓝 (w₀, b₀), ¬ Pole p.2 p.1 := by
  obtain ⟨K, hK⟩ := cone_bound hb (-w₀.re + 1)
  have hb0 := ne_zero_of_re_pos hb
  have h1 : ∀ᶠ p : ℂ × ℂ in 𝓝 (w₀, b₀), w₀.re - 1 < p.1.re :=
    (continuous_re.comp continuous_fst).continuousAt.eventually (lt_mem_nhds (by simp))
  have h2 : ∀ᶠ p : ℂ × ℂ in 𝓝 (w₀, b₀), ∀ m ∈ Finset.range K, ∀ n ∈ Finset.range K, p.1 ≠ -(m * p.2⁻¹ + n * p.2) := by
    refine (Finset.eventually_all _).2 fun m _ => (Finset.eventually_all _).2 fun n _ => ?_
    have hi : ContinuousAt (fun p : ℂ × ℂ => p.2⁻¹) (w₀, b₀) := continuousAt_snd.inv₀ hb0
    have hc : ContinuousAt (fun p : ℂ × ℂ => p.1 + (m * p.2⁻¹ + n * p.2)) (w₀, b₀) := by fun_prop
    refine (hc.eventually_ne (y := 0) fun e => h ⟨m, n, by linear_combination e⟩).mono fun p hp e => hp (by rw [e]; ring)
  filter_upwards [h1, h2, continuousAt_snd.eventually hK] with p h1 h2 h3
  rintro ⟨m, n, h⟩
  have hr := congrArg re h
  rw [neg_re, re_cone] at hr
  obtain ⟨u, v⟩ := h3.2 m n (by linarith)
  exact h2 m (Finset.mem_range.2 u) n (Finset.mem_range.2 v) h

end Complex.Faddeev
