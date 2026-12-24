/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.Transcendental.MathlibExt.FaddeevContour.IntegrandRelations

/-!
# The integrand after `N` steps to the left

`Ψ(w − N c) = e^{2πi c z N} · Π_{s=1}^{N} Π_i (1 − e_c(w + A_i) q_c^{-s}) / (1 − e_c(w + B_i) q_c^{-s}) · Ψ(w)`,
`c = b` or `c = b⁻¹`, `q_c = e^{2πi c²}`.

Archimedean step: T1 `integrand_sub_nat_mul`
-/

set_option autoImplicit false

open Set Filter Topology

namespace Complex.Faddeev

attribute [local irreducible] extension

variable {ι : Type*} [Fintype ι] {b z c w : ℂ} {A B : ι → ℂ}

/-- The factor of the step from `w − s c` to `w − (s + 1) c`. -/
noncomputable def ratio (c : ℂ) (A B : ι → ℂ) (w : ℂ) (s : ℕ) : ℂ :=
  ∏ i, (1 - expMul c (w + A i) * (expMul c c)⁻¹ ^ (s + 1)) / (1 - expMul c (w + B i) * (expMul c c)⁻¹ ^ (s + 1))

theorem expMul_ne_zero (c w : ℂ) : expMul c w ≠ 0 := exp_ne_zero _

theorem expMul_sub_nat_mul (c w : ℂ) (n : ℕ) : expMul c (w - n * c) = expMul c w * (expMul c c)⁻¹ ^ n := by
  unfold expMul; rw [← exp_neg, ← exp_nat_mul, ← exp_add]; congr 1; ring

omit [Fintype ι] in
theorem leftPoles_sub (hc : c = b ∨ c = b⁻¹) (h : w ∈ leftPoles b B) : w - c ∈ leftPoles b B := by
  obtain ⟨j, hj⟩ := h
  exact ⟨j, Pole.of_step hc (by rwa [show w - c + B j + c = w + B j by ring])⟩

omit [Fintype ι] in
theorem not_rightPoles_sub (hc : c = b ∨ c = b⁻¹) (h : w ∉ rightPoles b A) : w - c ∉ rightPoles b A := by
  rintro ⟨i, hi⟩
  exact h ⟨i, Pole.of_step hc (by rwa [show b + b⁻¹ - (w + A i) + c = b + b⁻¹ - (w - c + A i) by ring])⟩

/-- One step. -/
theorem integrand_sub (hb : 0 < b.re) (hc : c = b ∨ c = b⁻¹) (hL : w - c ∉ leftPoles b B) (hR : w ∉ rightPoles b A)
    (hd : ∀ i, 1 - expMul c (w - c + B i) ≠ 0) : integrand b z A B (w - c) =
      expMul c z * (∏ i, (1 - expMul c (w - c + A i)) / (1 - expMul c (w - c + B i))) * integrand b z A B w := by
  have h1 : ∀ i, extension b (w + B i) = (1 - expMul c (w - c + B i)) * extension b (w - c + B i) := fun i => by
    rw [← extension_step hb hc fun h => hL ⟨i, h⟩]; congr 1; ring
  have h2 : ∀ i, recip b (w - c + A i) = (1 - expMul c (w - c + A i)) * recip b (w + A i) := fun i => by
    rw [recip_step hb hc fun h => hR ⟨i, by rwa [show w + A i = w - c + A i + c by ring]⟩]
    congr 2; ring
  have h3 : exp (-(2 * Real.pi * I * z * (w - c))) = expMul c z * exp (-(2 * Real.pi * I * z * w)) := by
    unfold expMul; rw [← exp_add]; congr 1; ring
  have h4 : ∏ i, (1 - expMul c (w - c + B i)) ≠ 0 := Finset.prod_ne_zero_iff.2 fun i _ => hd i
  simp only [integrand, h1, h2, h3, Finset.prod_mul_distrib, Finset.prod_div_distrib]
  field_simp

/-- **`N` steps.** -/
theorem integrand_sub_nat_mul (hb : 0 < b.re) (hc : c = b ∨ c = b⁻¹) (hR : w ∉ rightPoles b A) : ∀ (N : ℕ),
    (∀ s < N, w - (s + 1 : ℕ) * c ∉ leftPoles b B) →
    (∀ s < N, ∀ i, 1 - expMul c (w + B i) * (expMul c c)⁻¹ ^ (s + 1) ≠ 0) →
    integrand b z A B (w - N * c) = expMul c z ^ N * (∏ s ∈ Finset.range N, ratio c A B w s) * integrand b z A B w
  | 0, _, _ => by simp
  | N + 1, hL, hd => by
    have ih := integrand_sub_nat_mul hb hc hR N (fun s hs => hL s (by omega)) fun s hs => hd s (by omega)
    have hR' : ∀ n : ℕ, w - n * c ∉ rightPoles b A := fun n => by
      induction n with
      | zero => simpa using hR
      | succ n h => simpa [add_mul, sub_sub] using not_rightPoles_sub hc h
    have e1 : ∀ C : ι → ℂ, ∀ i, expMul c (w - N * c - c + C i) = expMul c (w + C i) * (expMul c c)⁻¹ ^ (N + 1) :=
      fun C i => by rw [← expMul_sub_nat_mul]; congr 1; push_cast; ring
    have e2 : w - (N + 1 : ℕ) * c = w - N * c - c := by push_cast; ring
    rw [e2, integrand_sub hb hc (by rw [← e2]; exact hL N (by omega)) (hR' N) fun i => by
      rw [e1]; exact hd N (by omega) i, ih, Finset.prod_range_succ]
    simp only [e1, ratio]
    ring

end Complex.Faddeev
