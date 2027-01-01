import QOU.Transcendental.QCalculus.FiveTwoResurgence.ProductSeries
import QOU.Transcendental.QCalculus.FiveTwoResurgence.QuotientSeries

/-!
# The combinations of matrix entries for the third saddle point

One step towards the Borel transform of the state integral of the knot `5₂`.

Archimedean step: T3 comb_series
-/

set_option autoImplicit false

namespace QOU.QCalculus.FiveTwoResurgence

open Complex Set Filter Topology

open QCalculus.FiveTwoStokesQSeries (quot) in
/-- For convergent integer series with `A(0) = 1`, the quotient `(E₁E₂ + E₃E₄)/A` converges near `0` to the
quotient of the values. -/
theorem comb_series {A E₁ E₂ E₃ E₄ : PowerSeries ℤ} (h1 : PowerSeries.constantCoeff A = 1) {κ₀ : ℂ} (h0 : κ₀ ≠ 0)
    (s0 : Summable fun n => ((PowerSeries.coeff n A : ℤ) : ℂ) * κ₀ ^ n)
    (s1 : Summable fun n => ((PowerSeries.coeff n E₁ : ℤ) : ℂ) * κ₀ ^ n)
    (s2 : Summable fun n => ((PowerSeries.coeff n E₂ : ℤ) : ℂ) * κ₀ ^ n)
    (s3 : Summable fun n => ((PowerSeries.coeff n E₃ : ℤ) : ℂ) * κ₀ ^ n)
    (s4 : Summable fun n => ((PowerSeries.coeff n E₄ : ℤ) : ℂ) * κ₀ ^ n) :
    ∃ ρ > 0, (Summable fun n => ‖((PowerSeries.coeff n (quot (E₁ * E₂ + E₃ * E₄) A) : ℤ) : ℂ)‖ * ρ ^ n) ∧
      ∀ κ : ℂ, ‖κ‖ ≤ ρ → ∀ a x₁ x₂ x₃ x₄, HasSum (fun n => ((PowerSeries.coeff n A : ℤ) : ℂ) * κ ^ n) a →
        HasSum (fun n => ((PowerSeries.coeff n E₁ : ℤ) : ℂ) * κ ^ n) x₁ →
        HasSum (fun n => ((PowerSeries.coeff n E₂ : ℤ) : ℂ) * κ ^ n) x₂ →
        HasSum (fun n => ((PowerSeries.coeff n E₃ : ℤ) : ℂ) * κ ^ n) x₃ →
        HasSum (fun n => ((PowerSeries.coeff n E₄ : ℤ) : ℂ) * κ ^ n) x₄ →
        ∃ q, HasSum (fun n => ((PowerSeries.coeff n (quot (E₁ * E₂ + E₃ * E₄) A) : ℤ) : ℂ) * κ ^ n) q ∧ a * q = x₁ * x₂ + x₃ * x₄ := by
  have R0 : 0 < ‖κ₀‖ / 2 := half_pos (norm_pos_iff.2 h0)
  obtain ⟨κ₁, hκ₁⟩ : ∃ κ₁ : ℂ, κ₁ = ((‖κ₀‖ / 2 : ℝ) : ℂ) := ⟨_, rfl⟩
  have n1 : ‖κ₁‖ = ‖κ₀‖ / 2 := by rw [hκ₁, norm_real, Real.norm_of_nonneg R0.le]
  have k1 : κ₁ ≠ 0 := norm_pos_iff.1 (n1 ▸ R0)
  have at1 : ∀ {P : PowerSeries ℤ}, (Summable fun n => ((PowerSeries.coeff n P : ℤ) : ℂ) * κ₀ ^ n) →
      Summable fun n => ((PowerSeries.coeff n P : ℤ) : ℂ) * κ₁ ^ n := fun {P} h => by
    obtain ⟨-, -, nA, -⟩ := series_near_zero h0 h
    refine nA.of_norm_bounded fun n => ?_
    rw [norm_mul, norm_pow, n1]
  have comb : ∀ κ : ℂ, ‖κ‖ ≤ ‖κ₀‖ / 2 → ∀ x₁ x₂ x₃ x₄, HasSum (fun n => ((PowerSeries.coeff n E₁ : ℤ) : ℂ) * κ ^ n) x₁ →
      HasSum (fun n => ((PowerSeries.coeff n E₂ : ℤ) : ℂ) * κ ^ n) x₂ →
      HasSum (fun n => ((PowerSeries.coeff n E₃ : ℤ) : ℂ) * κ ^ n) x₃ →
      HasSum (fun n => ((PowerSeries.coeff n E₄ : ℤ) : ℂ) * κ ^ n) x₄ →
      HasSum (fun n => ((PowerSeries.coeff n (E₁ * E₂ + E₃ * E₄) : ℤ) : ℂ) * κ ^ n) (x₁ * x₂ + x₃ * x₄) :=
    fun κ hκ x₁ x₂ x₃ x₄ h1 h2 h3 h4 => by
      refine ((product_series h0 s1 s2 κ hκ _ _ h1 h2).add (product_series h0 s3 s4 κ hκ _ _ h3 h4)).congr_fun fun n => ?_
      rw [map_add]; push_cast; ring
  obtain ⟨ρ, ρ0, sq, hq⟩ := quotient_series (E := E₁ * E₂ + E₃ * E₄) h1 k1 (at1 s0)
    (comb κ₁ n1.le _ _ _ _ (at1 s1).hasSum (at1 s2).hasSum (at1 s3).hasSum (at1 s4).hasSum).summable
  refine ⟨min ρ (‖κ₀‖ / 2), lt_min ρ0 R0, ?_, fun κ hκ a x₁ x₂ x₃ x₄ ha h1 h2 h3 h4 =>
    hq κ (hκ.trans (min_le_left _ _)) a _ ha (comb κ (hκ.trans (min_le_right _ _)) _ _ _ _ h1 h2 h3 h4)⟩
  exact sq.of_nonneg_of_le (fun n => by positivity) fun n =>
    mul_le_mul_of_nonneg_left (pow_le_pow_left₀ (le_min ρ0.le R0.le) (min_le_left _ _) n) (norm_nonneg _)

end QOU.QCalculus.FiveTwoResurgence
