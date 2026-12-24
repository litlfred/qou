import QOU.Transcendental.Radial.RadialLittleOBox

/-!
# The FCC ball count is `(2π/3)R³ + o(R²)`

The number of FCC sites with `|a| ≤ R` is `(2π/3)R³ + o(R²)`. The ramp sum
`F(R) = Σ max(R − |a|, 0)` is convex in `R` with slope the count, so
`F(R) − F(R − t) ≤ t·#(R) ≤ F(R + t) − F(R)`; with `F = πR⁴/6 + o(R²)` and `t` a small multiple of
`ε`, both difference quotients are `(2π/3)R³ + O(εR²)`. No lattice-point estimate on the sphere is
needed.

Archimedean step: T3 count_little_o
-/

open Real Finset

namespace QOU.Radial

set_option maxHeartbeats 16000000 in
/-- **The sharp FCC ball count is `(2π/3)R³ + o(R²)`**, from the ramp sum by convexity. -/
theorem count_little_o (ε : ℝ) (hε : 0 < ε) : ∃ R₀ : ℝ, ∀ R ≥ R₀,
    |∑ x ∈ Ioc (2 * -((⌈R⌉₊ + 1 : ℕ) : ℤ)) (2 * ((⌈R⌉₊ + 1 : ℕ) : ℤ)),
      ∑ y ∈ Ioc (2 * -((⌈R⌉₊ + 1 : ℕ) : ℤ)) (2 * ((⌈R⌉₊ + 1 : ℕ) : ℤ)),
        ∑ z ∈ Ioc (2 * -((⌈R⌉₊ + 1 : ℕ) : ℤ)) (2 * ((⌈R⌉₊ + 1 : ℕ) : ℤ)),
          (if (x + y + z) % 2 = 0 ∧ Real.sqrt ((x : ℝ) ^ 2 + (y : ℝ) ^ 2 + (z : ℝ) ^ 2) ≤ R
            then (1 : ℝ) else 0) - 2 * π / 3 * R ^ 3| ≤ ε * R ^ 2 := by
  set e := min ε 1 with he
  have he0 : 0 < e := lt_min hε one_pos
  have he1 : e ≤ 1 := min_le_right _ _
  have heε : e ≤ ε := min_le_left _ _
  set t := e / 10 with ht
  have ht0 : 0 < t := by positivity
  have ht1 : t ≤ 1 / 10 := by rw [ht]; linarith
  obtain ⟨R₁, hR₁⟩ := radial_little_o_box (e * t / 10) (by positivity)
  refine ⟨max (R₁ + 1) 2, fun R hR => ?_⟩
  have hR2 : 2 ≤ R := (le_max_right _ _).trans hR
  have hRR1 : R₁ + 1 ≤ R := (le_max_left _ _).trans hR
  set K := ⌈R⌉₊ + 1 with hK
  have hKa : R ≤ ⌈R⌉₊ := Nat.le_ceil R
  have hKb : (⌈R⌉₊ : ℝ) < R + 1 := Nat.ceil_lt_add_one (by linarith)
  have hKc : (K : ℝ) = ⌈R⌉₊ + 1 := by rw [hK]; push_cast; ring
  set bx := Ioc (2 * -((K : ℕ) : ℤ)) (2 * ((K : ℕ) : ℤ))
  set F : ℝ → ℝ := fun w => ∑ x ∈ bx, ∑ y ∈ bx, ∑ z ∈ bx, (if (x + y + z) % 2 = 0 then
          max (w - Real.sqrt ((x : ℝ) ^ 2 + (y : ℝ) ^ 2 + (z : ℝ) ^ 2)) 0 else 0) with hF
  set N := ∑ x ∈ bx, ∑ y ∈ bx, ∑ z ∈ bx,
          (if (x + y + z) % 2 = 0 ∧ Real.sqrt ((x : ℝ) ^ 2 + (y : ℝ) ^ 2 + (z : ℝ) ^ 2) ≤ R
            then (1 : ℝ) else 0) with hN
  have bnd : ∀ w, R₁ ≤ w → w ≤ K → (K : ℝ) ≤ w + 3 → |F w - π * w ^ 4 / 6| ≤ e * t / 10 * w ^ 2 :=
    fun w hw h1 h2 => hR₁ w hw K h1 h2
  have b1 := bnd (R + t) (by linarith) (by linarith) (by linarith)
  have b0 := bnd R (by linarith) (by linarith) (by linarith)
  have bm := bnd (R - t) (by linarith) (by linarith) (by linarith)
  have up : t * N ≤ F (R + t) - F R := by
    simp only [hN, hF, mul_sum, ← sum_sub_distrib]
    refine sum_le_sum fun x _ => sum_le_sum fun y _ => sum_le_sum fun z _ => ?_
    set r := Real.sqrt ((x : ℝ) ^ 2 + (y : ℝ) ^ 2 + (z : ℝ) ^ 2)
    by_cases hp : (x + y + z) % 2 = 0
    · rw [if_pos hp, if_pos hp]
      by_cases hr : r ≤ R
      · rw [if_pos ⟨hp, hr⟩, max_eq_left (by linarith), max_eq_left (by linarith)]; linarith
      · rw [if_neg (fun h => hr h.2), mul_zero, sub_nonneg]
        exact max_le_max (by linarith) le_rfl
    · rw [if_neg hp, if_neg hp, if_neg (fun h => hp h.1)]; simp
  have dn : F R - F (R - t) ≤ t * N := by
    simp only [hN, hF, mul_sum, ← sum_sub_distrib]
    refine sum_le_sum fun x _ => sum_le_sum fun y _ => sum_le_sum fun z _ => ?_
    set r := Real.sqrt ((x : ℝ) ^ 2 + (y : ℝ) ^ 2 + (z : ℝ) ^ 2)
    by_cases hp : (x + y + z) % 2 = 0
    · rw [if_pos hp, if_pos hp]
      by_cases hr : r ≤ R
      · rw [if_pos ⟨hp, hr⟩, max_eq_left (by linarith : 0 ≤ R - r), mul_one]
        have := le_max_left (R - t - r) 0
        linarith
      · rw [if_neg (fun h => hr h.2), mul_zero, max_eq_right (by linarith : R - r ≤ 0),
          max_eq_right (by linarith : R - t - r ≤ 0)]; simp
    · rw [if_neg hp, if_neg hp, if_neg (fun h => hp h.1)]; simp
  have hR0 : 0 < R := by linarith
  have q1 : (R + t) ^ 2 ≤ 2 * R ^ 2 := by nlinarith
  have q2 : (R - t) ^ 2 ≤ R ^ 2 := by nlinarith
  have hpi : π ≤ 4 := Real.pi_le_four
  have hpi0 : 0 < π := Real.pi_pos
  have ab1 := abs_le.1 b1; have ab0 := abs_le.1 b0; have abm := abs_le.1 bm
  have et : 0 ≤ e * t / 10 := by positivity
  have hu : t * N - t * (2 * π / 3 * R ^ 3) ≤ t * (e * R ^ 2) := by
    have poly : π * (R + t) ^ 4 / 6 - π * R ^ 4 / 6 - t * (2 * π / 3 * R ^ 3) =
        π * t ^ 2 * (6 * R ^ 2 + 4 * R * t + t ^ 2) / 6 := by ring
    have pb : π * t ^ 2 * (6 * R ^ 2 + 4 * R * t + t ^ 2) / 6 ≤ 5 * t ^ 2 * R ^ 2 := by
      have : 6 * R ^ 2 + 4 * R * t + t ^ 2 ≤ 7 * R ^ 2 := by nlinarith
      have h2 : π * t ^ 2 * (6 * R ^ 2 + 4 * R * t + t ^ 2) ≤ 4 * t ^ 2 * (7 * R ^ 2) := by
        apply mul_le_mul (mul_le_mul_of_nonneg_right hpi (sq_nonneg t)) this (by positivity)
          (by positivity)
      have : 0 ≤ t ^ 2 * R ^ 2 := by positivity
      linarith
    have e1 : e * t / 10 * (R + t) ^ 2 ≤ e * t / 10 * (2 * R ^ 2) := mul_le_mul_of_nonneg_left q1 et
    have e2 : 5 * t ^ 2 * R ^ 2 = t * (e / 2) * R ^ 2 := by rw [ht]; ring
    nlinarith
  have hl : t * (2 * π / 3 * R ^ 3) - t * N ≤ t * (e * R ^ 2) := by
    have poly : t * (2 * π / 3 * R ^ 3) - (π * R ^ 4 / 6 - π * (R - t) ^ 4 / 6) =
        π * t ^ 2 * (6 * R ^ 2 - 4 * R * t + t ^ 2) / 6 := by ring
    have pb : π * t ^ 2 * (6 * R ^ 2 - 4 * R * t + t ^ 2) / 6 ≤ 5 * t ^ 2 * R ^ 2 := by
      have : 6 * R ^ 2 - 4 * R * t + t ^ 2 ≤ 7 * R ^ 2 := by nlinarith
      have h0 : 0 ≤ 6 * R ^ 2 - 4 * R * t + t ^ 2 := by nlinarith
      have h2 : π * t ^ 2 * (6 * R ^ 2 - 4 * R * t + t ^ 2) ≤ 4 * t ^ 2 * (7 * R ^ 2) := by
        apply mul_le_mul (mul_le_mul_of_nonneg_right hpi (sq_nonneg t)) this h0 (by positivity)
      have : 0 ≤ t ^ 2 * R ^ 2 := by positivity
      linarith
    have e1 : e * t / 10 * (R - t) ^ 2 ≤ e * t / 10 * R ^ 2 := mul_le_mul_of_nonneg_left q2 et
    have e2 : 5 * t ^ 2 * R ^ 2 = t * (e / 2) * R ^ 2 := by rw [ht]; ring
    nlinarith
  have key : |N - 2 * π / 3 * R ^ 3| ≤ e * R ^ 2 := by
    have h1 : t * (2 * π / 3 * R ^ 3 - N) ≤ t * (e * R ^ 2) := by linarith
    have h2 : t * (N - 2 * π / 3 * R ^ 3) ≤ t * (e * R ^ 2) := by linarith
    have h1' := le_of_mul_le_mul_left h1 ht0
    have h2' := le_of_mul_le_mul_left h2 ht0
    rw [abs_le]; constructor <;> linarith
  calc _ = |N - 2 * π / 3 * R ^ 3| := rfl
    _ ≤ e * R ^ 2 := key
    _ ≤ ε * R ^ 2 := mul_le_mul_of_nonneg_right heε (sq_nonneg R)

end QOU.Radial
