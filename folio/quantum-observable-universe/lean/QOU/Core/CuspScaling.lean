/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Core.CuspFrame
import QOU.Core.CuspWalkHolonomy

/-!
# QOU.Core.CuspScaling — a matrix that scales a cusp

Let `γ ∈ SL(2, ℂ)` fix the line of `u ∈ ℂ²` with eigenvalue `κ`.

* If `κ² ≠ 1`, then `γ` is conjugate to `diag(κ, κ⁻¹)`, by a matrix that moves `∞` to `u`
  (`exists_diag_conj`). So `γ` scales the horospheres at `u` or turns about an axis that ends at `u`.
* If `κ² = 1` for every closed walk round every cusp, then the cusps have weights that every face
  pairing preserves (`exists_cuspWeights`): the converse of `cuspReach_closed`.

-- Ref: [thurston1978] Ch. 4 (completeness at a cusp); [ratcliffe] §4.3, §10.2
-/

set_option autoImplicit false

namespace QOU.Core.CuspScaling

open QOU.Core.PlacedTetSides QOU.Core.IdealFaceForm QOU.Core.QuaternionPoincare
open QOU.Core.MobiusDivisionRing QOU.Core.EdgeCycleDevelop QOU.Core.CuspFrame
open QOU.Core.IdealGluingCombinatorics QOU.Core.CuspWalk QOU.Core.CuspWalkHolonomy

/-- A matrix is determined by the images of the two basis vectors. -/
theorem ext_linSL {A B : SL2C} (h0 : linSL A (1, 0) = linSL B (1, 0))
    (h1 : linSL A (0, 1) = linSL B (0, 1)) : A = B := by
  simp only [linSL, lin, mul_one, mul_zero, add_zero, zero_add, Prod.mk.injEq] at h0 h1
  refine Subtype.ext (funext fun i => funext fun j => ?_)
  fin_cases i <;> fin_cases j
  · exact h0.1
  · exact h1.1
  · exact h0.2
  · exact h1.2

theorem linSL_ne_zero (g : SL2C) {x : ℂ × ℂ} (hx : x ≠ 0) : linSL g x ≠ 0 := fun h => hx (by
  rw [← linSL_inv_linSL g x, h]
  simp [linSL, lin])

/-- The matrix `diag(κ, κ⁻¹)`. -/
noncomputable def diagSL {κ : ℂ} (hκ : κ ≠ 0) : SL2C := ⟨diagonal κ κ⁻¹, by simp [diagonal, hκ]⟩

theorem linSL_diagSL {κ : ℂ} (hκ : κ ≠ 0) (x : ℂ × ℂ) :
    linSL (diagSL hκ) x = (κ * x.1, κ⁻¹ * x.2) := by
  obtain ⟨x1, x2⟩ := x
  simp [linSL, lin, diagSL, diagonal]

/-- `diag(κ, κ⁻¹)` moves `(z, t)` to `(κ² z, |κ|² t)`. -/
theorem poincareExt_diagSL {κ : ℂ} (hκ : κ ≠ 0) (z : ℂ) (t : ℝ) :
    poincareExt (diagSL hκ : SL2C) ![z.re, z.im, t] =
      ![(κ ^ 2 * z).re, (κ ^ 2 * z).im, Complex.normSq κ * t] := by
  change poincareExt (diagonal κ κ⁻¹) _ = _
  rw [poincareExt_diagonal hκ, diagMap_apply]
  funext x
  fin_cases x
  · change (κ.re ^ 2 - κ.im ^ 2) * z.re - 2 * κ.re * κ.im * z.im = (κ ^ 2 * z).re
    rw [sq κ, Complex.mul_re, Complex.mul_re, Complex.mul_im]
    ring
  · change 2 * κ.re * κ.im * z.re + (κ.re ^ 2 - κ.im ^ 2) * z.im = (κ ^ 2 * z).im
    rw [sq κ, Complex.mul_im, Complex.mul_re, Complex.mul_im]
    ring
  · change (κ.re ^ 2 + κ.im ^ 2) * t = Complex.normSq κ * t
    rw [Complex.normSq_apply]
    ring

/-- **A matrix that scales the line of `u` by `κ`, `κ² ≠ 1`, is conjugate to `diag(κ, κ⁻¹)`**, by a
matrix that moves `∞` to `u`. -/
theorem exists_diag_conj {γ : SL2C} {u : ℂ × ℂ} (hu : u ≠ 0) {κ : ℂ} (hκ : κ ≠ 0) (h1 : κ ^ 2 ≠ 1)
    (h : linSL γ u = κ • u) :
    ∃ (P : SL2C) (μ : ℂ), μ ≠ 0 ∧ linSL P (1, 0) = μ • u ∧ γ * P = P * diagSL hκ := by
  obtain ⟨g, μ, hμ, hg⟩ := exists_linSL_inf hu
  have e0 : linSL g⁻¹ (1, 0) = μ⁻¹ • u := by
    have : ((1 : ℂ), (0 : ℂ)) = μ⁻¹ • ((μ, 0) : ℂ × ℂ) := by simp [hμ]
    rw [this, linSL_smul, ← hg, linSL_inv_linSL]
  let M : SL2C := g * γ * g⁻¹
  have hM : linSL M (1, 0) = (κ, 0) := by
    rw [linSL_mul, e0, linSL_mul, linSL_smul, h, linSL_smul, linSL_smul, hg]
    simp [mul_comm κ, hμ]
  obtain ⟨b, d, hb⟩ : ∃ b d, linSL M (0, 1) = (b, d) := ⟨_, _, rfl⟩
  have hlin : ∀ x y : ℂ, linSL M (x, y) = (κ * x + b * y, d * y) := fun x y => by
    simp only [linSL, lin, mul_one, mul_zero, add_zero, zero_add, Prod.mk.injEq] at hM hb ⊢
    rw [hM.1, hM.2, hb.1, hb.2, zero_mul, zero_add]
    exact ⟨rfl, rfl⟩
  have hd : d = κ⁻¹ := by
    have := linSL_det M
    simp only [linSL, lin, mul_one, mul_zero, add_zero, zero_add, Prod.mk.injEq] at hM hb
    rw [hM.1, hM.2, hb.2, mul_zero, sub_zero] at this
    exact eq_inv_of_mul_eq_one_right this
  have hs : κ⁻¹ - κ ≠ 0 := fun e => h1 (by
    have : κ * κ⁻¹ = 1 := mul_inv_cancel₀ hκ
    linear_combination this - κ * e)
  let T : SL2C := ⟨translation (b / (κ⁻¹ - κ)), det_translation _⟩
  have hT : ∀ x y : ℂ, linSL T (x, y) = (x + b / (κ⁻¹ - κ) * y, y) := fun x y => by
    simp [linSL, lin, T, translation]
  have hMT : M * T = T * diagSL hκ := by
    refine ext_linSL ?_ ?_
    · rw [linSL_mul M T, linSL_mul T, linSL_diagSL, hT, hT, hlin]
      simp
    · rw [linSL_mul M T, linSL_mul T, linSL_diagSL, hT, hT, hlin, hd]
      refine Prod.ext ?_ rfl
      have : b / (κ⁻¹ - κ) * (κ⁻¹ - κ) = b := div_mul_cancel₀ b hs
      simp only [mul_one, mul_zero, zero_add]
      linear_combination -this
  refine ⟨g⁻¹ * T, μ⁻¹, inv_ne_zero hμ, ?_, ?_⟩
  · rw [linSL_mul, hT, mul_zero, add_zero, e0]
  · rw [mul_assoc, ← hMT, ← mul_assoc, ← mul_assoc, ← mul_assoc, ← mul_assoc, inv_mul_cancel, one_mul]

variable {n : ℕ} {G : Gluing n} {pair : Fin n → Fin 4 → SL2C}

/-- **Weights of the cusps.** If every closed walk round a cusp fixes the vertex vector up to a sign,
then the vertices have weights `ψ` that the face pairings preserve. -/
theorem exists_cuspWeights (hwf : G.WellFormed)
    (hpp : ∀ i k, pair (G.partner i k).1 (G.partner i k).2 = (pair i k)⁻¹)
    (W : Fin n × Fin 4 → ℂ × ℂ) (hW : ∀ c, W c ≠ 0)
    (hpv : ∀ i k m, m ≠ k → ∃ d : ℂ, d ≠ 0 ∧ linSL (pair i k) (W (i, m)) =
      d • W ((G.partner i k).1, G.perm i k m))
    (hcl : ∀ (c₀ : Fin n × Fin 4) (t : SL2C) (κ : ℂ), CuspReach G pair c₀ c₀ t →
      linSL t (W c₀) = κ • W c₀ → κ ^ 2 = 1) :
    ∃ ψ : Fin n × Fin 4 → ℂ, (∀ c, ψ c ≠ 0) ∧ ∀ i k m (c : ℂ), m ≠ k →
      linSL (pair i k) (W (i, m)) = c • W ((G.partner i k).1, G.perm i k m) →
        c ^ 2 * ψ ((G.partner i k).1, G.perm i k m) = ψ (i, m) := by
  let s : Setoid (Fin n × Fin 4) :=
    { r := fun c c' => ∃ h, CuspReach G pair c c' h
      iseqv := ⟨fun c => ⟨1, CuspReach.base⟩, fun ⟨h, hr⟩ => ⟨_, hr.symm hwf hpp⟩,
        fun ⟨_, h1⟩ ⟨_, h2⟩ => ⟨_, h1.trans h2⟩⟩ }
  let r : Fin n × Fin 4 → Fin n × Fin 4 := fun c => (Quotient.mk s c).out
  have hr : ∀ c, ∃ h, CuspReach G pair (r c) c h := fun c => Quotient.mk_out (s := s) c
  choose w hw using hr
  have hκ : ∀ c, ∃ κ : ℂ, κ ≠ 0 ∧ linSL (w c) (W c) = κ • W (r c) := fun c =>
    cuspReach_vertex_ne W hpv (hw c)
  choose κ hκ0 hκ using hκ
  refine ⟨fun c => κ c ^ 2, fun c => pow_ne_zero 2 (hκ0 c), fun i k m c hm hc => ?_⟩
  set c' : Fin n × Fin 4 := ((G.partner i k).1, G.perm i k m)
  have hstep : CuspReach G pair (r (i, m)) c' (w (i, m) * (pair i k)⁻¹) :=
    CuspReach.step (c := (i, m)) k (Ne.symm hm) (hw (i, m))
  have hrr : r c' = r (i, m) := congrArg Quotient.out (Quotient.sound
    (s := s) (CuspReach.symm hwf hpp (CuspReach.step (c := (i, m)) k (Ne.symm hm) CuspReach.base) |>
      fun h => ⟨_, h⟩))
  have h1 := hw c'
  have h2 := hκ c'
  rw [hrr] at h1 h2
  have hc0 : c ≠ 0 := by
    rintro rfl
    rw [zero_smul] at hc
    refine hW (i, m) ?_
    rw [← linSL_inv_linSL (pair i k) (W (i, m)), hc]
    simp [linSL, lin]
  -- the closed walk along one way and back along the other
  have hclosed := hcl _ _ (κ c' * c * (κ (i, m))⁻¹) (hstep.closed_of_two hwf hpp h1) (by
    have e1 : W (r (i, m)) = (κ (i, m))⁻¹ • linSL (w (i, m)) (W (i, m)) := by
      rw [hκ, smul_smul, inv_mul_cancel₀ (hκ0 _), one_smul]
    have e2 : linSL (w (i, m) * (pair i k)⁻¹)⁻¹ (linSL (w (i, m)) (W (i, m))) = c • W c' := by
      rw [mul_inv_rev, inv_inv, linSL_mul, linSL_inv_linSL, hc]
    rw [linSL_mul]
    conv_lhs => rw [e1]
    rw [linSL_smul, linSL_smul, e2, linSL_smul, h2, smul_smul, smul_smul]
    congr 1
    ring)
  have h3 : κ (i, m) * (κ (i, m))⁻¹ = 1 := mul_inv_cancel₀ (hκ0 _)
  linear_combination κ (i, m) ^ 2 * hclosed -
    c ^ 2 * κ c' ^ 2 * (κ (i, m) * (κ (i, m))⁻¹ + 1) * h3

end QOU.Core.CuspScaling
