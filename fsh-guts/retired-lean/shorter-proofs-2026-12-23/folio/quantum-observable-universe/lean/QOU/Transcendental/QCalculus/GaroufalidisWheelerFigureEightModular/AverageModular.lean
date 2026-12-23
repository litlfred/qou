import QOU.Transcendental.QCalculus.GaroufalidisWheelerFigureEightModular.M21Generators
import QOU.Core.CosetAverageInvariant
import Mathlib.LinearAlgebra.Matrix.FixedDetMatrices

/-!
# `GaroufalidisWheelerFigureEightModular`, step 3 of 5: `avM21_modular`

-- Ref: [garoufalidis-wheeler-modular] Theorem 1.7, eqs. (31)–(33).

For fixed `p = (z, u, τ)` put `f(γ) = (cτ + d) M₂₁(γp)`. The laws of `M₂₁` say that `f` is
invariant under left multiplication by `T²`, `STS` and `TST`, so its average over `1, T, S` is
constant on `SL(2, ℤ)` by `QOU.Core.CosetAverageInvariant.average_eq`.

Archimedean step: T3 avM21_modular
-/

namespace QOU.QCalculus.GaroufalidisWheelerFigureEight

open QOU.QCalculus.GaroufalidisWheelerSlash Complex
open scoped MatrixGroups

noncomputable section

/-- The lower-left entry of `Av(M)` (33). -/
def avM21 (z u τ : ℂ) : ℂ :=
  1 / 3 * (M21 z u τ + M21 z u (τ + 1) + τ * M21 (z / τ) (u / τ) (-1 / τ))

/-- `γ ∈ SL(2, ℤ)` keeps the upper half-plane, and `Av(M)₂₁` has weight `1` under `γ`. -/
theorem avM21_modular (γ : SL(2, ℤ)) (z u : ℂ) {τ : ℂ} (hτ : 0 < τ.im) :
    jfac γ τ ≠ 0 ∧ 0 < (actT γ τ).im ∧
      avM21 (z / jfac γ τ) (u / jfac γ τ) (actT γ τ) = avM21 z u τ / jfac γ τ := by
  have hdet : ∀ γ : SL(2, ℤ), ((γ 0 0 : ℤ) : ℝ) * (γ 1 1 : ℤ) - (γ 0 1 : ℤ) * (γ 1 0 : ℤ) = 1 := by
    intro γ
    have h := entries_det γ
    exact_mod_cast h
  have hj : ∀ γ : SL(2, ℤ), jfac γ τ ≠ 0 := by
    intro γ h
    have him := congrArg Complex.im h
    have hre := congrArg Complex.re h
    simp [jfac] at him hre
    rcases him with hc | hc
    · have hd := hdet γ
      simp [hc] at hre hd
      simp [hre] at hd
    · exact hτ.ne' hc
  have him : ∀ γ : SL(2, ℤ), 0 < (actT γ τ).im := by
    intro γ
    have hd := hdet γ
    have : (actT γ τ).im = τ.im / Complex.normSq (jfac γ τ) := by
      rw [actT, Complex.div_im, ← sub_div]
      congr 1
      simp [jfac]
      linear_combination τ.im * hd
    rw [this]; exact div_pos hτ (Complex.normSq_pos.mpr (hj γ))
  have hmul : ∀ (a b : SL(2, ℤ)) (i k : Fin 2), (a * b) i k = a i 0 * b 0 k + a i 1 * b 1 k :=
    fun a b i k => Fin.sum_univ_two (fun l => a i l * b l k)
  have hjmul : ∀ a b : SL(2, ℤ), jfac (a * b) τ = jfac a (actT b τ) * jfac b τ := by
    intro a b
    have h := hj b
    rw [jfac, jfac, add_mul, mul_assoc, actT, div_mul_cancel₀ _ h, hmul, hmul, jfac]
    push_cast; ring
  have hact : ∀ a b : SL(2, ℤ), actT (a * b) τ = actT a (actT b τ) := by
    intro a b
    have h := hj b
    have hnum : (((a * b) 0 0 : ℤ) : ℂ) * τ + ((a * b) 0 1 : ℤ) =
        ((a 0 0 : ℤ) * actT b τ + (a 0 1 : ℤ)) * jfac b τ := by
      rw [actT, add_mul, mul_assoc, div_mul_cancel₀ _ h, hmul, hmul, jfac]
      push_cast; ring
    rw [actT, hjmul a b, hnum, mul_div_mul_right _ _ h]; rfl
  set f : SL(2, ℤ) → ℂ := fun γ => jfac γ τ * M21 (z / jfac γ τ) (u / jfac γ τ) (actT γ τ)
    with hf
  have step : ∀ δ γ : SL(2, ℤ), f (δ * γ) = jfac γ τ * (jfac δ (actT γ τ) *
      M21 (z / jfac γ τ / jfac δ (actT γ τ)) (u / jfac γ τ / jfac δ (actT γ τ))
        (actT δ (actT γ τ))) := by
    intro δ γ
    simp only [hf]
    rw [hjmul, hact, div_div, div_div, mul_comm (jfac γ τ) (jfac δ _)]; ring
  have hjT : ∀ σ : ℂ, jfac T σ = 1 := fun σ => by simp [jfac, T]
  have haT : ∀ σ : ℂ, actT T σ = σ + 1 := fun σ => by simp [actT, jfac, T]
  have hjS : ∀ σ : ℂ, jfac S σ = σ := fun σ => by simp [jfac, S]
  have haS : ∀ σ : ℂ, actT S σ = -1 / σ := fun σ => by simp [actT, jfac, S]
  have hlaw : ∀ (δ γ : SL(2, ℤ)) (c : ℂ), c ≠ 0 → jfac δ (actT γ τ) = c →
      M21 (z / jfac γ τ / c) (u / jfac γ τ / c) (actT δ (actT γ τ)) =
        M21 (z / jfac γ τ) (u / jfac γ τ) (actT γ τ) / c → f (δ * γ) = f γ := by
    intro δ γ c hc h1 h2
    rw [step, h1, h2, mul_div_cancel₀ _ hc]
  have hne : ∀ (γ : SL(2, ℤ)) (r : ℤ), actT γ τ + r ≠ 0 := fun γ r h => by
    have := congrArg Complex.im h
    simp at this
    exact (him γ).ne' this
  have h1 : ∀ x, f (T * (T * x)) = f x := by
    intro x
    rw [step, hjmul, hact]
    simp only [hjT, haT, one_mul, div_one]
    rw [show actT x τ + 1 + 1 = actT x τ + 2 by ring, M21_add_two]
  have h2 : ∀ x, f (S * T * S * x) = f x := by
    intro x
    have hm : actT x τ - 1 ≠ 0 := by simpa [sub_eq_add_neg] using hne x (-1)
    refine hlaw _ x _ hm (by simp [jfac, hmul, S, T]; ring) ?_
    have := (M21_generators (z / jfac x τ) (u / jfac x τ) (him x)).2.1
    rwa [show actT (S * T * S) (actT x τ) = -actT x τ / (actT x τ - 1) by
      simp [actT, jfac, hmul, S, T, sub_eq_add_neg]]
  have h3 : ∀ x, f (T * S * T * x) = f x := by
    intro x
    have hp : actT x τ + 1 ≠ 0 := by simpa using hne x 1
    refine hlaw _ x _ hp (by simp [jfac, hmul, S, T]) ?_
    have := (M21_generators (z / jfac x τ) (u / jfac x τ) (him x)).1
    rwa [show actT (T * S * T) (actT x τ) = actT x τ / (actT x τ + 1) by
      simp [actT, jfac, hmul, S, T]]
  have hST : S * S = S * T * S * (T * S * T) := by
    ext i k; fin_cases i <;> fin_cases k <;> rfl
  have hgen : Subgroup.closure {S, T} = ⊤ := SpecialLinearGroup.SL2Z_generators
  have havg : ∀ x : SL(2, ℤ), jfac x τ * avM21 (z / jfac x τ) (u / jfac x τ) (actT x τ) =
      1 / 3 * (f x + f (T * x) + f (S * x)) := by
    intro x
    rw [step T, step S, hjT, haT, hjS, haS, avM21, div_one, div_one]
    simp only [hf]; ring
  refine ⟨hj γ, him γ, ?_⟩
  have h := QOU.Core.CosetAverageInvariant.average_eq hgen h1 h2 h3 hST
  have e1 := havg 1
  have j1 : jfac (1 : SL(2, ℤ)) τ = 1 := by simp [jfac]
  have a1 : actT (1 : SL(2, ℤ)) τ = τ := by simp [actT, jfac]
  rw [mul_one, mul_one, ← h γ, ← havg γ, j1, a1, div_one, div_one, one_mul] at e1
  rw [e1, mul_div_cancel_left₀ _ (hj γ)]


end

end QOU.QCalculus.GaroufalidisWheelerFigureEight
