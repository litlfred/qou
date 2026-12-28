import BraidKnotOctonion.FigureEightKashaev
import QOU.MassTheory.TwistKnotColouredJonesExamples
import QOU.Transcendental.MassTheory.FiveTwoVolume.VolumeConjecture

/-!
# The volume conjecture for the coloured Jones polynomials of the diagram of `5₂`

`cj (twistKnot 2) m` is the coloured Jones polynomial of the standard diagram of the twist knot `5₂` for the representation of dimension
`N = m + 1`, computed as a state sum, with value `[N]` at the unknot.

Archimedean step: T3 volume_conjecture_fiveTwo_diagram
-/

set_option autoImplicit false

namespace QOU.Mass.FiveTwoVolume

open Complex Finset Filter Topology LaurentPolynomial QOU.BraidKnot.AJFiveTwo QOU.Knot.FiveTwoVolume QOU.Mass.QuantumSl2 QOU.Mass.QuantumSl2.TwistKnot
  QOU.Mass.QuantumSl2.StateSumHolonomic QOU.Mass.QuantumSl2.FigureEightClosure

/-- **The volume conjecture for `5₂`.** The coloured Jones polynomial of the diagram is `[N] J_N` for a unique Laurent polynomial `J_N` with integer
coefficients. For some `C > 0`, `|J_N(e^{πi/N})| ~ C N^{3/2} e^{N Vol(S³ ∖ 5₂)/2π}`, so `(2π/N) log |J_N(e^{πi/N})| → Vol(S³ ∖ 5₂)`. The variable of `J_N` is the square root of `q`, so this is the value at `q = e^{2πi/N}`. -/
theorem volume_conjecture_fiveTwo_diagram :
    (∀ m : ℕ, ∃! J : ℤ[T;T⁻¹], cj (twistKnot 2) m = qintOf (T 1) (T (-1)) (m + 1) * J) ∧
    ∀ J : ℕ → ℤ[T;T⁻¹], (∀ m, cj (twistKnot 2) m = qintOf (T 1) (T (-1)) (m + 1) * J m) → ∀ a : ℕ → ℂˣ, (∀ m, (a m : ℂ) = cexp (Real.pi * I / (m + 1 : ℕ))) →
      (∃ C : ℝ, 0 < C ∧ Tendsto (fun m : ℕ => ‖eval₂ (Int.castRingHom ℂ) (a m) (J m)‖ /
        (((m + 1 : ℕ) : ℝ) ^ (3 / 2 : ℝ) * Real.exp ((m + 1 : ℕ) * (VOL_5_2 / (2 * Real.pi))))) atTop (𝓝 C)) ∧
      Tendsto (fun m : ℕ => 2 * Real.pi / (m + 1 : ℕ) * Real.log ‖eval₂ (Int.castRingHom ℂ) (a m) (J m)‖) atTop (𝓝 VOL_5_2) := by
  have hne : ∀ m : ℕ, (qintOf (T 1) (T (-1)) (m + 1) : ℤ[T;T⁻¹]) ≠ 0 := fun m h => by
    have := qdim_eq_dbl m
    rw [h, map_zero] at this
    exact MathlibExt.KashaevJones.qdim_ne_zero (m + 1) this
  have hid : ∀ P : ℤ[T;T⁻¹], eval₂ (Int.castRingHom ℤ[T;T⁻¹]) qU P = P := fun P => by
    induction P using LaurentPolynomial.induction_on' with
    | add p q hp hq => rw [map_add, hp, hq]
    | C_mul_T n b =>
      rw [map_mul, eval₂_C, eval₂_T]
      have e : ((qU ^ n : ℤ[T;T⁻¹]ˣ) : ℤ[T;T⁻¹]) = T n := by
        have : ∀ k : ℕ, ((qU ^ (k : ℤ) : ℤ[T;T⁻¹]ˣ) : ℤ[T;T⁻¹]) = T k := fun k => by
          rw [zpow_natCast, Units.val_pow_eq_pow_val, show (qU : ℤ[T;T⁻¹]) = T 1 from rfl, T_pow, mul_one]
        obtain ⟨k, rfl | rfl⟩ := n.eq_nat_or_neg
        · exact this k
        · rw [zpow_neg, ← inv_zpow, zpow_natCast, Units.val_pow_eq_pow_val, show ((qU⁻¹ : ℤ[T;T⁻¹]ˣ) : ℤ[T;T⁻¹]) = T (-1) from rfl, T_pow, mul_neg_one]
      rw [e]; congr 1; simp
  have hJ : ∀ m : ℕ, cj (twistKnot 2) m = qintOf (T 1) (T (-1)) (m + 1) * coloredJones52 ((T 1 : ℤ[T;T⁻¹]) ^ 2) (m + 1) := fun m => by
    have h := eval_cj_fiveTwo (qU) m
    rw [hid] at h
    rw [h, coloredJones52_eq_sum]
    have hi : Ring.inverse ((qU : ℤ[T;T⁻¹]) ^ 2) = ((qU⁻¹ : ℤ[T;T⁻¹]ˣ) : ℤ[T;T⁻¹]) ^ 2 := by
      rw [← Units.val_pow_eq_pow_val, Ring.inverse_unit, ← Units.val_pow_eq_pow_val, inv_pow]
    change _ = _ * ∑ n ∈ range (m + 1), ((qU : ℤ[T;T⁻¹]) ^ 2) ^ n * masbaumU ((qU : ℤ[T;T⁻¹]) ^ 2) n *
      ∏ j ∈ range n, ((1 - ((qU : ℤ[T;T⁻¹]) ^ 2) ^ (m + 1) * ((qU : ℤ[T;T⁻¹]) ^ 2) ^ (j + 1)) *
        (1 - Ring.inverse ((qU : ℤ[T;T⁻¹]) ^ 2) ^ (m + 1) * ((qU : ℤ[T;T⁻¹]) ^ 2) ^ (j + 1)))
    rw [hi]; rfl
  refine ⟨fun m => ⟨_, hJ m, fun P hP => mul_left_cancel₀ (hne m) (hP.symm.trans (hJ m))⟩, fun J h a ha => ?_⟩
  suffices key : ∀ m, eval₂ (Int.castRingHom ℂ) (a m) (J m) = coloredJones52 (cexp (2 * Real.pi * I / (m + 1 : ℕ))) (m + 1) by
    obtain ⟨C, hC, hg⟩ := fiveTwo_growth
    simp only [key]
    exact ⟨⟨C, hC, hg.comp (tendsto_add_atTop_nat 1)⟩, volume_conjecture_fiveTwo.comp (tendsto_add_atTop_nat 1)⟩
  intro m
  have e : J m = coloredJones52 ((T 1 : ℤ[T;T⁻¹]) ^ 2) (m + 1) := mul_left_cancel₀ (hne m) ((h m).symm.trans (hJ m))
  have hu : IsUnit ((T 1 : ℤ[T;T⁻¹]) ^ 2) := (qU ^ 2).isUnit
  have ea : ((a m : ℂˣ) : ℂ) ^ 2 = cexp (2 * Real.pi * I / (m + 1 : ℕ)) := by
    rw [ha, ← exp_nat_mul]; congr 1; push_cast; ring
  rw [e, map_coloredJones52 _ hu, map_pow, eval₂_T, zpow_one, ea]

end QOU.Mass.FiveTwoVolume
