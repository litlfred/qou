import MathlibExt.BringPeriodMatrixLine
import Mathlib.Analysis.Complex.Basic
import Mathlib.Analysis.Complex.Order

/-!
# Bring's `S₅`-symmetric period matrices over `ℂ`

The archimedean half of `MathlibExt.BringPeriodMatrixLine`: over `ℂ` the positive sheet of the
`S₅`-symmetric hyperboloid is `f₀ − f₁ > 0`, the period matrix `τ(f) C` of `u(f)` has
`Im τ = 1 / (5(f₀ − f₁)) > 0` and lies in the Siegel half-space, and every `τ` with `Im τ > 0`
arises. The generic-ring statements (basis, block form, period-map identity) stay in the
`MathlibExt` file.

-- Ref: [riera-rodriguez-1992] Riera, Rodríguez, The period matrix of Bring's curve, Pacific J.
--   Math. 154 (1992) 179–200, Theorem 1.
-/

set_option autoImplicit false

namespace BringPeriodMatrixLine

open Finset BringSymmetricLocus BringPolarizationForm

section Complex

open Complex
open scoped ComplexOrder

/-- **The two sheets.** On the hyperboloid `Q(f) = 4`,
`(f₀ − f₁)(f₀ − 2f₁ − 2f₂) = 1 + (3f₁ + f₂)²/4`. -/
theorem sheet_product (g : Fin 4 → ℝ) (hq : bringQ g = 4) :
    (g 0 - g 1) * (g 0 - 2 * g 1 - 2 * g 2) = 1 + (3 * g 1 + g 2) ^ 2 / 4 := by
  simp only [bringQ] at hq
  linear_combination hq / 4

/-- The positive sheet `f₀ − 2f₁ − 2f₂ > 0` of `omega_u_pos_iff` is `f₀ − f₁ > 0`. -/
theorem pos_sheet_iff (g : Fin 4 → ℝ) (hq : bringQ g = 4) :
    0 < g 0 - g 1 ↔ 0 < g 0 - 2 * g 1 - 2 * g 2 := by
  have hp : 0 < (g 0 - g 1) * (g 0 - 2 * g 1 - 2 * g 2) := by
    rw [sheet_product g hq]; positivity
  exact pos_iff_pos_of_mul_pos hp

/-- The hyperboloid in the normal form used by `periodMap_u`. -/
theorem sheet_of_bringQ (g : Fin 4 → ℝ) (hs : g 1 + g 2 + 2 * g 3 = 0) (hq : bringQ g = 4) :
    cA g ^ 2 + 1 = 5 * g 0 * (g 0 - g 1) := by
  simp only [bringQ] at hq
  simp only [cA]
  linear_combination (-(1 / 4 : ℝ)) * hq + ((8 * g 0 - g 1 + 3 * g 2 + 2 * g 3) / 4) * hs

/-- The modulus `τ(f) = (i − α(f)) / (5(f₀ − f₁))` of the point `f`. -/
noncomputable def tau (g : Fin 4 → ℝ) : ℂ := (I - ((cA g : ℝ) : ℂ)) / ((5 * (g 0 - g 1) : ℝ) : ℂ)

theorem tau_im (g : Fin 4 → ℝ) : (tau g).im = 1 / (5 * (g 0 - g 1)) := by
  rw [tau, Complex.div_ofReal_im]
  simp

/-- **The period matrix over `ℂ`.** For `f` on the positive sheet, the period map with period
matrix `τ(f) C` turns `u(f)` into multiplication by `i`. -/
theorem periodMap_u_complex (g : Fin 4 → ℝ) (hs : g 1 + g 2 + 2 * g 3 = 0) (hq : bringQ g = 4)
    (hpos : 0 < g 0 - 2 * g 1 - 2 * g 2) (v : Fin 8 → ℂ) :
    periodMap (tau g) (u (fun k => (g k : ℂ)) v) = I • periodMap (tau g) v := by
  have hc : g 0 - g 1 ≠ 0 := ((pos_sheet_iff g hq).2 hpos).ne'
  have hc' : (5 : ℂ) * ((g 0 : ℂ) - g 1) ≠ 0 := by exact_mod_cast mul_ne_zero (by norm_num) hc
  refine periodMap_u _ I (tau g) (by exact_mod_cast hs) ?_ I_mul_I ?_ (isUnit_iff_ne_zero.2 hc') v
  · have h := congrArg (fun r : ℝ => (r : ℂ)) (sheet_of_bringQ g hs hq)
    simp only [cA] at h ⊢
    push_cast at h
    exact h
  · have ha : (g 0 : ℂ) - g 1 ≠ 0 := by exact_mod_cast hc
    simp only [tau]
    push_cast
    simp only [cA]
    push_cast
    field_simp

/-- `h(v, Cv) > 0` for `v ≠ 0` over `ℂ`. -/
theorem stdH_polEnd_pos (v : Fin 4 → ℂ) (hv : v ≠ 0) : 0 < stdH v (polEnd v) := by
  have hsq : ∀ a : ℂ, star a * a = ((normSq a : ℝ) : ℂ) := fun a => by
    rw [Complex.star_def, mul_comm, Complex.mul_conj]
  rw [stdH_polC_self]
  simp only [hsq]
  norm_cast
  obtain ⟨i, hi⟩ := Function.ne_iff.1 hv
  have h0 := normSq_nonneg (v 0); have h1 := normSq_nonneg (v 1)
  have h2 := normSq_nonneg (v 2); have h3 := normSq_nonneg (v 3)
  have r := fun a : ℂ => normSq_nonneg a
  have hpos : 0 < normSq (v i) := normSq_pos.2 hi
  have hle : normSq (v i) ≤ normSq (v 0) + normSq (v 1) + normSq (v 2) + normSq (v 3) := by
    fin_cases i <;> simp <;> linarith
  linarith [r (v 0 + v 1), r (v 0 + v 2), r (v 0 - v 3), r (v 1 - v 2), r (v 1 + v 3),
    r (v 2 + v 3)]

/-- **Riera–Rodríguez, Theorem 1.** For `Im τ > 0`, `τ C` lies in the Siegel half-space. -/
theorem tau_mem_siegelSet (τ : ℂ) (h : 0 < τ.im) :
    τ • (polEnd : Module.End ℂ (Fin 4 → ℂ)) ∈ SiegelUpperHalfSpace.siegelSet stdS stdH I := by
  rw [smul_polEnd_mem_siegelSet_iff]
  intro v hv
  have hI : I * (star τ - τ) = ((2 * τ.im : ℝ) : ℂ) := by
    apply Complex.ext <;> (simp; try ring)
  rw [← mul_assoc, hI]
  exact mul_pos (by exact_mod_cast (by positivity : (0 : ℝ) < 2 * τ.im)) (stdH_polEnd_pos v hv)

/-- **The `S₅`-symmetric points have period matrix in the Siegel half-space.** -/
theorem periodMatrix_mem_siegelSet (g : Fin 4 → ℝ) (hq : bringQ g = 4)
    (hpos : 0 < g 0 - 2 * g 1 - 2 * g 2) :
    tau g • (polEnd : Module.End ℂ (Fin 4 → ℂ)) ∈ SiegelUpperHalfSpace.siegelSet stdS stdH I := by
  apply tau_mem_siegelSet
  have := (pos_sheet_iff g hq).2 hpos
  rw [tau_im]; positivity

/-- **Every `τ` in the upper half-plane arises.** -/
theorem exists_on_sheet (τ : ℂ) (h : 0 < τ.im) :
    ∃ g : Fin 4 → ℝ, g 1 + g 2 + 2 * g 3 = 0 ∧ bringQ g = 4 ∧
      0 < g 0 - 2 * g 1 - 2 * g 2 ∧ tau g = τ := by
  set x := τ.re
  set y := τ.im
  have hy : y ≠ 0 := h.ne'
  let g0 : ℝ := (x ^ 2 + y ^ 2) / y
  let g1 : ℝ := g0 - 1 / (5 * y)
  let g2 : ℝ := g1 - 2 * x / y - 4 * g0
  let g3 : ℝ := -(g1 + g2) / 2
  let gv : Fin 4 → ℝ := ![g0, g1, g2, g3]
  have e0 : gv 0 = g0 := rfl
  have e1 : gv 1 = g1 := rfl
  have e2 : gv 2 = g2 := rfl
  have e3 : gv 3 = g3 := rfl
  have hs : gv 1 + gv 2 + 2 * gv 3 = 0 := by rw [e1, e2, e3]; simp only [g3]; ring
  have hq : bringQ gv = 4 := by
    simp only [bringQ, e0, e1, e2, g2, g1, g0]
    field_simp
    ring
  have hc : gv 0 - gv 1 = 1 / (5 * y) := by rw [e0, e1]; simp only [g1]; ring
  have hpos : 0 < gv 0 - gv 1 := by rw [hc]; positivity
  refine ⟨gv, hs, hq, (pos_sheet_iff _ hq).1 hpos, ?_⟩
  apply Complex.ext
  · rw [tau, Complex.div_ofReal_re]
    simp only [cA, e0, e2, e3, e1, g3, g2, g1, g0]
    simp
    field_simp
    ring
  · rw [tau_im, hc]
    field_simp
    rfl

end Complex

end BringPeriodMatrixLine
