import QOU.Transcendental.MathlibExt.RothSiegelBound.NormAuxMatrixIntLeHouse

/-!
# `RothSiegelBound`: `siegelHeight ≤ #box · max(1, ‖auxMatrixInt‖)` when `2 · #E ≤ #box`

Split from `QOU.Transcendental.MathlibExt.RothSiegelBound` so that each module carries one
archimedean step (issue #12834, bean `qou-tnz0`).

Archimedean step: T3 siegelHeight_le_base
-/

open NumberField Finset
open scoped RothSiegelNorm

namespace MvPolynomial

variable {K : Type*} [Field K] [NumberField K] {m : ℕ}

/-- **Siegel's exponent is at most one**, and then the height is at most its base. -/
theorem siegelHeight_le_base (r : Fin m → ℕ) (α : Fin m → 𝓞 K) (μ : ℚ)
    (hE : 2 * Fintype.card ({i // i ∈ (idxBoxF r).filter (fun i => idxWeight r i ≤ μ)}
            × Module.Free.ChooseBasisIndex ℤ (𝓞 K))
          ≤ Fintype.card {n // n ∈ idxBoxF r}) :
    siegelHeight r α μ
      ≤ (Fintype.card {n // n ∈ idxBoxF r} : ℝ) * max 1 ‖auxMatrixInt r α μ‖ := by
  have hbox : 1 ≤ Fintype.card {n // n ∈ idxBoxF r} := by
    rw [Fintype.card_coe, card_idxBoxF]
    exact card_idxBox_pos r
  have hboxR : (1 : ℝ) ≤ (Fintype.card {n // n ∈ idxBoxF r} : ℝ) := by exact_mod_cast hbox
  have hnorm : (1 : ℝ) ≤ max 1 ‖auxMatrixInt r α μ‖ := le_max_left _ _
  have hX1 : (1 : ℝ) ≤ (Fintype.card {n // n ∈ idxBoxF r} : ℝ)
      * max 1 ‖auxMatrixInt r α μ‖ := by nlinarith
  have hden : (0 : ℝ) < (Fintype.card {n // n ∈ idxBoxF r} : ℝ)
      - (Fintype.card ({i // i ∈ (idxBoxF r).filter (fun i => idxWeight r i ≤ μ)}
          × Module.Free.ChooseBasisIndex ℤ (𝓞 K)) : ℝ) := by
    have : (2 : ℝ) * (Fintype.card ({i // i ∈ (idxBoxF r).filter (fun i => idxWeight r i ≤ μ)}
        × Module.Free.ChooseBasisIndex ℤ (𝓞 K)) : ℝ)
        ≤ (Fintype.card {n // n ∈ idxBoxF r} : ℝ) := by exact_mod_cast hE
    nlinarith [Nat.cast_nonneg (α := ℝ) (Fintype.card
      ({i // i ∈ (idxBoxF r).filter (fun i => idxWeight r i ≤ μ)}
        × Module.Free.ChooseBasisIndex ℤ (𝓞 K)))]
  have hrho : (Fintype.card ({i // i ∈ (idxBoxF r).filter (fun i => idxWeight r i ≤ μ)}
        × Module.Free.ChooseBasisIndex ℤ (𝓞 K)) : ℝ)
      / ((Fintype.card {n // n ∈ idxBoxF r} : ℝ)
        - (Fintype.card ({i // i ∈ (idxBoxF r).filter (fun i => idxWeight r i ≤ μ)}
            × Module.Free.ChooseBasisIndex ℤ (𝓞 K)) : ℝ)) ≤ 1 := by
    rw [div_le_one hden]
    have : (2 : ℝ) * (Fintype.card ({i // i ∈ (idxBoxF r).filter (fun i => idxWeight r i ≤ μ)}
        × Module.Free.ChooseBasisIndex ℤ (𝓞 K)) : ℝ)
        ≤ (Fintype.card {n // n ∈ idxBoxF r} : ℝ) := by exact_mod_cast hE
    linarith
  rw [siegelHeight]
  calc ((Fintype.card {n // n ∈ idxBoxF r} : ℝ) * max 1 ‖auxMatrixInt r α μ‖) ^ _
      ≤ ((Fintype.card {n // n ∈ idxBoxF r} : ℝ) * max 1 ‖auxMatrixInt r α μ‖) ^ (1 : ℝ) :=
        Real.rpow_le_rpow_of_exponent_le hX1 hrho
    _ = (Fintype.card {n // n ∈ idxBoxF r} : ℝ) * max 1 ‖auxMatrixInt r α μ‖ :=
        Real.rpow_one _

end MvPolynomial
