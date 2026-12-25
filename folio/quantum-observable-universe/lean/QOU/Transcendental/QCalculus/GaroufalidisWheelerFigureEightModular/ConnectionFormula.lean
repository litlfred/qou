import QOU.Transcendental.QCalculus.GaroufalidisWheelerFigureEightModular.M21Generators

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# `GaroufalidisWheelerFigureEightModular`: `GWTheorem17a_iff_monodromy`

-- Ref: [garoufalidis-wheeler-modular] Theorem 1.7, eqs. (31)–(33).

The modular laws (32) of `M` under `T²`, `STS` and `TST` are the laws of `M₂₁`, so Theorem 1.7(a)
reduces to the connection formula `V⁻¹ U = M`, proved in `GaroufalidisWheelerConnection`.

Archimedean step: T3 GWTheorem17a_iff_monodromy
-/

namespace QOU.QCalculus.GaroufalidisWheelerFigureEight

open QOU.QCalculus.GaroufalidisWheelerSlash Complex
open scoped MatrixGroups

noncomputable section

/-- Theorem 1.7(a) is equivalent to its connection formula (30)–(31): the modular laws (32) hold
at every point of the upper half-plane. -/
theorem GWTheorem17a_iff_monodromy :
    GWTheorem17a ↔ ∀ z u τ, Valid z u τ → (V z u τ)⁻¹ * U z u τ = Mmat z u τ := by
  have hmul : ∀ (a b : SL(2, ℤ)) (i k : Fin 2), (a * b) i k = a i 0 * b 0 k + a i 1 * b 1 k :=
    fun a b i k => Fin.sum_univ_two (fun l => a i l * b l k)
  have law : ∀ (γ : SL(2, ℤ)) (z u τ : ℂ), jfac γ τ ≠ 0 →
      M21 (z / jfac γ τ) (u / jfac γ τ) (actT γ τ) = M21 z u τ / jfac γ τ →
      MonodromyLawAt kappa kappa (P := ℂ) Mmat γ z u τ := by
    intro γ z u τ hj h
    unfold MonodromyLawAt Delta slash
    rw [show (jfac γ τ)⁻¹ • u = u / jfac γ τ by rw [smul_eq_mul]; ring]
    have a : ∀ z u τ, Mmat z u τ 0 0 = -1 ∧ Mmat z u τ 0 1 = 0 ∧ Mmat z u τ 1 0 = M21 z u τ ∧
        Mmat z u τ 1 1 = 1 := fun z u τ => by simp [Mmat]
    have b := a (z / jfac γ τ) (u / jfac γ τ) (actT γ τ)
    rw [h] at b
    have c := a z u τ
    generalize Mmat (z / jfac γ τ) (u / jfac γ τ) (actT γ τ) = N at b ⊢
    generalize Mmat z u τ = N' at c ⊢
    ext i k
    fin_cases i <;> fin_cases k <;> simp [kappa, b, c, hj, mul_div_cancel₀]
  refine ⟨fun h => h.1, fun h => ⟨h, ?_⟩⟩
  intro γ hγ z u τ hτ _ _
  have hp : τ + 1 ≠ 0 := fun h => by simpa [hτ.ne'] using congrArg Complex.im h
  have hm : τ - 1 ≠ 0 := fun h => by simpa [hτ.ne'] using congrArg Complex.im h
  have hG := M21_generators z u hτ
  rcases hγ with rfl | rfl | rfl
  · exact monodromyLaw_T2 z u τ
  · have h1 : jfac (S * T * S) τ = τ - 1 := by simp [jfac, hmul, S, T]; ring
    have h2 : actT (S * T * S) τ = -τ / (τ - 1) := by
      simp [actT, nfac, jfac, hmul, S, T, sub_eq_add_neg]
    exact law _ z u τ (by rwa [h1]) (by rw [h1, h2]; exact hG.2.1)
  · have h1 : jfac (T * S * T) τ = τ + 1 := by simp [jfac, hmul, S, T]
    have h2 : actT (T * S * T) τ = τ / (τ + 1) := by simp [actT, nfac, jfac, hmul, S, T]
    exact law _ z u τ (by rwa [h1]) (by rw [h1, h2]; exact hG.1)


end

end QOU.QCalculus.GaroufalidisWheelerFigureEight
