/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.MathlibExt.EDCoherentLocalityReal
import ToricConicOpt.EDMultiplier
import QOU.Transcendental.ToricConicOpt.LagrangianCollisionFlowReal
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Tactic.FieldSimp

/-!
# Spin-Coherent Overlap & Reproducing-Kernel Specialization of `EDMultiplier` (`ℝ` Companion)

Trigonometric and asymptotic specialization of `ToricConicOpt.EDMultiplier` to the spin-`n/2`
coherent-state overlap `p_n(γ) = cos^{2n}(γ/2)` (`MathlibExt.EDCoherentLocality`) and reproducing
kernel `K_n(γ) = (n + 1) p_n(γ)` (`epic qou-dk7p`).
-/

set_option autoImplicit false
set_option linter.dupNamespace false

namespace QOU.Optimization.EDMultiplier

open Real Filter Topology Matrix
open QOU.Archimedean.EDCoherentLocality QOU.Optimization.LagrangianCollisionFlow

/-! ### The overlap and the kernel on the divisor -/

theorem overlap_nonneg (n : ℕ) (γ : ℝ) : 0 ≤ overlap n γ := by
  unfold overlap; rw [pow_mul]; positivity

theorem overlap_le_one (n : ℕ) (γ : ℝ) : overlap n γ ≤ 1 := by
  unfold overlap; rw [pow_mul]
  exact pow_le_one₀ (sq_nonneg _) (Real.cos_sq_le_one _)

/-- **Monotone in the angle**: `p_n` decreases on `[0, π]`. -/
theorem overlap_antitoneOn (n : ℕ) : AntitoneOn (overlap n) (Set.Icc 0 π) := by
  intro a ha b hb hab
  unfold overlap
  have hc : Real.cos (b / 2) ≤ Real.cos (a / 2) :=
    Real.cos_le_cos_of_nonneg_of_le_pi (by linarith [ha.1]) (by linarith [hb.2, Real.pi_pos])
      (by linarith)
  have h0 : 0 ≤ Real.cos (b / 2) :=
    Real.cos_nonneg_of_neg_pi_div_two_le_of_le (by linarith [hb.1, Real.pi_pos])
      (by linarith [hb.2])
  exact pow_le_pow_left₀ h0 hc _

/-- Strictly below `1` away from coincidence. -/
theorem overlap_lt_one {n : ℕ} (hn : 1 ≤ n) {γ : ℝ} (h0 : 0 < γ) (hπ : γ ≤ π) :
    overlap n γ < 1 := by
  unfold overlap; rw [pow_mul]
  have hs : 0 < Real.sin (γ / 2) :=
    Real.sin_pos_of_pos_of_lt_pi (by linarith) (by linarith [Real.pi_pos])
  have hc : Real.cos (γ / 2) ^ 2 < 1 := by
    nlinarith [Real.sin_sq_add_cos_sq (γ / 2)]
  exact pow_lt_one₀ (sq_nonneg _) hc (by omega)

/-- Reproducing kernel of the spin-`n/2` coherent states for the normalised
round measure: `K_n(γ) = (n+1) cos^{2n}(γ/2)`. -/
noncomputable def kernel (n : ℕ) (γ : ℝ) : ℝ := ((n : ℝ) + 1) * overlap n γ

theorem kernel_nonneg (n : ℕ) (γ : ℝ) : 0 ≤ kernel n γ :=
  mul_nonneg (by positivity) (overlap_nonneg n γ)

theorem kernel_zero (n : ℕ) : kernel n 0 = n + 1 := by
  simp [kernel, overlap_zero]

theorem kernel_antitoneOn (n : ℕ) : AntitoneOn (kernel n) (Set.Icc 0 π) :=
  fun _ ha _ hb hab =>
    mul_le_mul_of_nonneg_left (overlap_antitoneOn n ha hb hab) (by positivity)

theorem kernel_le (n : ℕ) {γ : ℝ} (hγ : |γ| ≤ π) :
    kernel n γ ≤ ((n : ℝ) + 1) * (1 / (1 + γ ^ 2 / 4)) ^ n :=
  mul_le_mul_of_nonneg_left (overlap_le n hγ) (by positivity)

/-- **Locality**: for a fixed angle `0 < |γ| ≤ π`, `K_n(γ) → 0` as `n → ∞`. -/
theorem kernel_tendsto_zero {γ : ℝ} (hγ0 : γ ≠ 0) (hγ : |γ| ≤ π) :
    Tendsto (fun n : ℕ => kernel n γ) atTop (𝓝 0) := by
  set r : ℝ := 1 / (1 + γ ^ 2 / 4)
  have hpos : 0 < 1 + γ ^ 2 / 4 := by positivity
  have hr0 : 0 ≤ r := by positivity
  have hr1 : r < 1 := by
    have : 0 < γ ^ 2 := by positivity
    rw [div_lt_one hpos]; linarith
  have hup : Tendsto (fun n : ℕ => ((n : ℝ) + 1) * r ^ n) atTop (𝓝 0) := by
    have h := (tendsto_self_mul_const_pow_of_lt_one hr0 hr1).add
      (tendsto_pow_atTop_nhds_zero_of_lt_one hr0 hr1)
    rw [add_zero] at h
    refine h.congr (fun n => ?_)
    ring
  exact tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds hup
    (fun n => kernel_nonneg n γ) (fun n => kernel_le n hγ)

/-- **Explicit outer radius**: `K_n(γ) < 1` once `32 < (n − 1) γ⁴`. -/
theorem kernel_lt_one_of_far {n : ℕ} {γ : ℝ} (hγ : |γ| ≤ π)
    (hfar : 32 < ((n : ℝ) - 1) * γ ^ 4) : kernel n γ < 1 :=
  kernel_upper_lt_one_of_far (kernel_le n hγ) hfar

/-- **Explicit inner radius**: `K_n(γ) > 1` once `1 ≤ n` and `(n+1) γ² < 4`. -/
theorem kernel_gt_one_of_near {n : ℕ} (hn : 1 ≤ n) {γ : ℝ}
    (hnear : ((n : ℝ) + 1) * γ ^ 2 < 4) : 1 < kernel n γ := by
  have hg2' : γ ^ 2 < 2 := by
    have hn1 : (1 : ℝ) ≤ n := by exact_mod_cast hn
    have hg2 : 0 ≤ γ ^ 2 := sq_nonneg γ
    nlinarith
  have hcos : 1 - γ ^ 2 / 8 ≤ Real.cos (γ / 2) := by
    have := Real.one_sub_sq_div_two_le_cos (x := γ / 2)
    have e : (γ / 2) ^ 2 / 2 = γ ^ 2 / 8 := by ring
    linarith
  have hc2 : 1 - γ ^ 2 / 4 ≤ Real.cos (γ / 2) ^ 2 := by
    have h0 : 0 ≤ 1 - γ ^ 2 / 8 := by linarith
    nlinarith [mul_le_mul hcos hcos h0 (le_trans h0 hcos)]
  have hp : (Real.cos (γ / 2) ^ 2) ^ n ≤ overlap n γ := by
    unfold overlap; rw [pow_mul]
  exact kernel_lower_gt_one_of_near hn hnear hc2 hp

/-! ### The multiplier and the dual cells along the ray of `μ★` -/

variable {ι : Type*} [Fintype ι] [Nonempty ι] {m : ℕ}

/-- Peak-normalised multiplier: `μ(γ) = p_n(γ) • μ★`. -/
noncomputable def peakMultiplier (μs : Fin m → ℝ) (n : ℕ) (γ : ℝ) : Fin m → ℝ :=
  overlap n γ • μs

/-- Kernel-normalised multiplier: `μ(γ) = K_n(γ) • μ★`. -/
noncomputable def edMultiplier (μs : Fin m → ℝ) (n : ℕ) (γ : ℝ) : Fin m → ℝ :=
  kernel n γ • μs

theorem edMultiplier_zero (μs : Fin m → ℝ) (n : ℕ) :
    edMultiplier μs n 0 = ((n : ℝ) + 1) • μs := by
  simp [edMultiplier, kernel_zero]

theorem peakMultiplier_zero (μs : Fin m → ℝ) (n : ℕ) : peakMultiplier μs n 0 = μs := by
  simp [peakMultiplier, overlap_zero]

/-- **Near coincidence the ILP word is selected** (kernel normalisation):
if `i` is active at `μ★` with dominant reading, `1 ≤ n` and `(n+1) γ² < 4`,
then `i` is the unique active word at `edMultiplier μ★ n γ`, and stays active
on a neighbourhood of it. -/
theorem edMultiplier_selects_ilp {c : ι → ℝ} {x : ι → Fin m → ℝ} {i : ι}
    {μs : Fin m → ℝ} (hact : Active c x μs i)
    (hdom : ∀ j, j ≠ i → μs ⬝ᵥ x j < μs ⬝ᵥ x i)
    {n : ℕ} (hn : 1 ≤ n) {γ : ℝ} (hnear : ((n : ℝ) + 1) * γ ^ 2 < 4) :
    edMultiplier μs n γ ∈ cell c x i ∧
      ∀ᶠ ν in 𝓝 (edMultiplier μs n γ), Active c x ν i := by
  have h := ray_mem_cell_above (active_le hact) hdom (kernel_gt_one_of_near hn hnear)
  exact ⟨h, selected_locally_constant h⟩

/-- **Far from coincidence the free word is selected** (kernel normalisation). -/
theorem edMultiplier_selects_free {c : ι → ℝ} {x : ι → Fin m → ℝ} {a : ι}
    {μs : Fin m → ℝ} (hcheap : ∀ j, j ≠ a → c a < c j) (hact : Active c x μs a)
    {n : ℕ} {γ : ℝ} (hγ : |γ| ≤ π) (hfar : 32 < ((n : ℝ) - 1) * γ ^ 4) :
    edMultiplier μs n γ ∈ cell c x a :=
  ray_mem_cell_below hcheap (active_le hact) (kernel_nonneg n γ) (kernel_lt_one_of_far hγ hfar)

/-- The same, for any `γ` with `K_n(γ) < 1` (the exact switch condition). -/
theorem edMultiplier_selects_free_of_kernel_lt {c : ι → ℝ} {x : ι → Fin m → ℝ} {a : ι}
    {μs : Fin m → ℝ} (hcheap : ∀ j, j ≠ a → c a < c j) (hact : Active c x μs a)
    {n : ℕ} {γ : ℝ} (hk : kernel n γ < 1) : edMultiplier μs n γ ∈ cell c x a :=
  ray_mem_cell_below hcheap (active_le hact) (kernel_nonneg n γ) hk

/-- **Negative result for the peak normalisation**: if the free word `a` is
active at `μ★` (as it is when `μ★` sits on the wall between `a` and the ILP
word), then for every `0 < γ ≤ π` and `n ≥ 1` the selected word at
`peakMultiplier μ★ n γ` is `a`, never the ILP word. -/
theorem peakMultiplier_selects_free {c : ι → ℝ} {x : ι → Fin m → ℝ} {a : ι}
    {μs : Fin m → ℝ} (hcheap : ∀ j, j ≠ a → c a < c j) (hact : Active c x μs a)
    {n : ℕ} (hn : 1 ≤ n) {γ : ℝ} (h0 : 0 < γ) (hπ : γ ≤ π) :
    peakMultiplier μs n γ ∈ cell c x a :=
  ray_mem_cell_below hcheap (active_le hact) (overlap_nonneg n γ) (overlap_lt_one hn h0 hπ)

/-- Along the peak-normalised approach the dual value is a monotone function of
the angle: it decreases as `γ` grows on `[0, π]`, and equals `g(μ★)` at `γ = 0`. -/
theorem peak_dual_antitoneOn {c : ι → ℝ} {x : ι → Fin m → ℝ} {μs : Fin m → ℝ}
    (hmax : ∀ ν, dual c x ν ≤ dual c x μs) (n : ℕ) :
    AntitoneOn (fun γ => dual c x (peakMultiplier μs n γ)) (Set.Icc 0 π) := by
  intro γ₁ h₁ γ₂ h₂ h12
  exact dual_monotoneOn_ray hmax ⟨overlap_nonneg n γ₂, overlap_le_one n γ₂⟩
    ⟨overlap_nonneg n γ₁, overlap_le_one n γ₁⟩ (overlap_antitoneOn n h₁ h₂ h12)

end QOU.Optimization.EDMultiplier
