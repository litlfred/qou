import QOU.Transcendental.QCalculus.GaroufalidisWheelerFigureEightModular.AverageModular

/-!
# `GaroufalidisWheelerFigureEightModular`, step 4 of 5: `cocycle_AvU_eq_V`

-- Ref: [garoufalidis-wheeler-modular] Theorem 1.7, eqs. (31)–(33).

`Av(M)` has rows `(−1, 0)` and `(Av(M)₂₁, 1)`, so `Av(M)² = 1` and the weight-`1` law of its
entry is the monodromy law (6) for every `γ ∈ SL(2, ℤ)`. Equation (72) then identifies the
cocycles of `Av(U) = V · Av(M)` and `V`.

Archimedean step: T3 cocycle_AvU_eq_V
-/

namespace QOU.QCalculus.GaroufalidisWheelerFigureEight

open QOU.QCalculus.GaroufalidisWheelerSlash Complex
open scoped MatrixGroups

noncomputable section

/-- **First clause of Theorem 1.7(b)**: `Av(M)` satisfies the monodromy law, and
`Ω_{Av(U),γ} = Ω_{V,γ}` for every `γ ∈ SL(2, ℤ)`, wherever `V` is invertible at the point. -/
theorem cocycle_AvU_eq_V (γ : SL(2, ℤ)) {z u τ : ℂ} (hτ : 0 < τ.im) :
    MonodromyLawAt kappa kappa (P := ℂ) AvM γ z u τ ∧
      (IsUnit (V z u τ).det →
        cocycle kappa (P := ℂ) AvU γ z u τ = cocycle kappa (P := ℂ) V γ z u τ) := by
  have hent : ∀ (z u τ : ℂ), 0 < τ.im → AvM z u τ 0 0 = -1 ∧ AvM z u τ 0 1 = 0 ∧
      AvM z u τ 1 0 = avM21 z u τ ∧ AvM z u τ 1 1 = 1 := by
    intro z u τ hτ
    have h0 : τ ≠ 0 := fun h => by simp [h] at hτ
    have hT : jfac T τ = 1 := by simp [jfac, T]
    have hT' : actT T τ = τ + 1 := by simp [actT, nfac, jfac, T]
    have hS : jfac S τ = τ := by simp [jfac, S]
    have hS' : actT S τ = -1 / τ := by simp [actT, nfac, jfac, S]
    have hu : ∀ j : ℂ, j⁻¹ • u = u / j := fun j => by rw [smul_eq_mul]; ring
    unfold AvM Delta slash
    rw [hT, hT', hS, hS', hu, hu, div_one, div_one]
    unfold avM21
    have a : ∀ z u τ, Mmat z u τ 0 0 = -1 ∧ Mmat z u τ 0 1 = 0 ∧ Mmat z u τ 1 0 = M21 z u τ ∧
        Mmat z u τ 1 1 = 1 := fun z u τ => by simp [Mmat]
    rw [← (a z u τ).2.2.1, ← (a z u (τ + 1)).2.2.1, ← (a (z / τ) (u / τ) (-1 / τ)).2.2.1]
    have a1 := a z u τ
    have a2 := a z u (τ + 1)
    have a3 := a (z / τ) (u / τ) (-1 / τ)
    generalize Mmat z u τ = N1 at a1 ⊢
    generalize Mmat z u (τ + 1) = N2 at a2 ⊢
    generalize Mmat (z / τ) (u / τ) (-1 / τ) = N3 at a3 ⊢
    refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [kappa, a1, a2, a3, h0] <;> norm_num
  obtain ⟨hj, him, hav⟩ := avM21_modular γ z u hτ
  obtain ⟨a, b, c, d⟩ := hent z u τ hτ
  obtain ⟨a', b', c', d'⟩ := hent (z / jfac γ τ) (u / jfac γ τ) (actT γ τ) him
  have hlaw : MonodromyLawAt kappa kappa (P := ℂ) AvM γ z u τ := by
    unfold MonodromyLawAt Delta slash
    rw [show (jfac γ τ)⁻¹ • u = u / jfac γ τ by rw [smul_eq_mul]; ring]
    ext i k
    fin_cases i <;> fin_cases k <;> simp [kappa, a, b, c, d, a', b', c', d', hav, hj,
      mul_div_cancel₀]
  refine ⟨hlaw, fun hV => ?_⟩
  have hsq : AvM z u τ * AvM z u τ = 1 := by
    have hm : ∀ i k, (AvM z u τ * AvM z u τ) i k =
        AvM z u τ i 0 * AvM z u τ 0 k + AvM z u τ i 1 * AvM z u τ 1 k :=
      fun i k => Fin.sum_univ_two (fun l => AvM z u τ i l * AvM z u τ l k)
    ext i k
    rw [hm]
    fin_cases i <;> fin_cases k <;> simp [a, b, c, d]
  have hM : IsUnit (AvM z u τ).det := by
    have h := congrArg (·.det) hsq
    (try simp only at h)
    exact isUnit_iff_exists_inv.mpr ⟨_, by simpa using h⟩
  exact cocycle_eq_of_monodromy_modular kappa kappa AvU V AvM γ hj rfl rfl hlaw hV hM


end

end QOU.QCalculus.GaroufalidisWheelerFigureEight
