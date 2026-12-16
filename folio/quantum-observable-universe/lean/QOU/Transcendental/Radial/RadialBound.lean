import QOU.Transcendental.Radial.StepA
import QOU.Transcendental.Radial.StepB
import QOU.Core.FccRadialProfileSum

/-!
# The radial FCC sum: explicit bound

For `R ≥ 1`, `0 < η, δ ≤ 1` and `H ∈ ℕ`, with the box `K = ⌈R⌉₊`,
`|∑_{a ∈ FCC} max(R − |a|, 0) − πR⁴/6| ≤ (18δ + 66η + 33/(H+1))R² + 1960(H+1)η⁻³R^{3/2} + (89(1 + 1/δ) + 145)R + 16`.
Steps A, B, C chain the FCC sum to `(1/2)∫∑∑`, then to `(π/6)∑φ(y)`, then to `πR⁴/6`. No
measured value enters.

Archimedean step: T3 radial_bound
-/

open Real Finset MeasureTheory intervalIntegral QOU.EulerMaclaurin

namespace QOU.Radial



set_option maxHeartbeats 16000000 in
/-- **The radial FCC sum, explicit bound.** With the box `K = ⌈R⌉₊` and `T = δR`. -/
theorem radial_bound (R η δ : ℝ) (H : ℕ) (hR : 1 ≤ R) (hη : 0 < η) (hη1 : η ≤ 1) (hδ : 0 < δ)
    (hδ1 : δ ≤ 1) :
    |∑ x ∈ Ioc (2 * -(⌈R⌉₊ : ℤ)) (2 * ⌈R⌉₊), ∑ y ∈ Ioc (2 * -(⌈R⌉₊ : ℤ)) (2 * ⌈R⌉₊),
        ∑ z ∈ Ioc (2 * -(⌈R⌉₊ : ℤ)) (2 * ⌈R⌉₊), (if (x + y + z) % 2 = 0 then
          max (R - Real.sqrt ((x : ℝ) ^ 2 + (y : ℝ) ^ 2 + (z : ℝ) ^ 2)) 0 else 0) -
      π * R ^ 4 / 6| ≤
      (18 * δ + 66 * η + 33 / (H + 1)) * R ^ 2 + 1960 * (H + 1) / η ^ 3 * Real.sqrt R ^ 3 +
        (89 * (1 + 1 / δ) + 145) * R + 16 := by
  have radial_param : ∀ (R η T : ℝ) (H K : ℕ) (hR : 1 ≤ R) (hη : 0 < η) (hη1 : η ≤ 1) (hT : 0 < T) (hK : R + 1 ≤ 2 * K), |∑ x ∈ Ioc (2 * -(K : ℤ)) (2 * K), ∑ y ∈ Ioc (2 * -(K : ℤ)) (2 * K), ∑ z ∈ Ioc (2 * -(K : ℤ)) (2 * K), (if (x + y + z) % 2 = 0 then max (R - Real.sqrt ((x : ℝ) ^ 2 + (y : ℝ) ^ 2 + (z : ℝ) ^ 2)) 0 else 0) - π * R ^ 4 / 6| ≤ ((4 * K) ^ 2 * (4 / (3 * R) + 4 / (3 * T)) + 2 * (2 * T + 2) ^ 2 + (K + R / 2 + 6) + 4 * K * (4 * (2 * (10 * 1 * (H + 1) * (1 / η ^ 3 * R * Real.sqrt (2 ^ 2 / (2 * R)) + 1 / Real.sqrt (2 ^ 2 / (2 * R))) + 2 * R * 1 / (π ^ 2 * (H + 1)) + (η * R + 2))))) + (1 / 2) * ((2 * (10 * 1 * (H + 1) * (1 / η ^ 3 * R * Real.sqrt (1 ^ 2 / (1 * R)) + 1 / Real.sqrt (1 ^ 2 / (1 * R))) + 2 * R * 1 / (π ^ 2 * (H + 1)) + (η * R + 2)) + 2 * ((2 * K : ℕ) : ℝ) * (1 / (3 * R) + 1 / (3 * T)) + (2 * T + 2)) * (2 * R)) + π / 6 * (R + 1) := by
    intro R η T H K hR hη hη1 hT hK
    have hR0 : 0 < R := by linarith
    have hA := stepA R η T H K hR hη hη1 hT hK
    have hK' : R + 1 ≤ ((2 * K : ℕ) : ℝ) := by push_cast; linarith
    have hB := stepB R η T H (2 * K) hR0 hη hη1 hT hK'
    have hbx : Ioc (2 * -(K : ℤ)) (2 * K) = Ioc (-((2 * K : ℕ) : ℤ)) ((2 * K : ℕ) : ℤ) := by
      push_cast; ring_nf
    rw [← hbx] at hB
    have hC := QOU.Core.FccRadialProfileSum.profile_sum_bound R hR0.le (2 * K) hK'
      (fun y => if |(y : ℝ)| ≤ R then R ^ 3 - 3 * R * (y : ℝ) ^ 2 + 2 * |(y : ℝ)| ^ 3 else 0)
      (fun y => rfl)
    rw [← hbx] at hC
    have eΘ : ∑ y ∈ Ioc (2 * -(K : ℤ)) (2 * K),
        (if |(y : ℝ)| ≤ R then π / 3 * (R ^ 3 - 3 * R * (y : ℝ) ^ 2 + 2 * |(y : ℝ)| ^ 3) else 0) =
        π / 3 * ∑ y ∈ Ioc (2 * -(K : ℤ)) (2 * K),
          (if |(y : ℝ)| ≤ R then R ^ 3 - 3 * R * (y : ℝ) ^ 2 + 2 * |(y : ℝ)| ^ 3 else 0) := by
      rw [mul_sum]; refine sum_congr rfl fun y _ => ?_; split_ifs <;> simp
    rw [eΘ] at hB
    set S := ∑ x ∈ Ioc (2 * -(K : ℤ)) (2 * K), ∑ y ∈ Ioc (2 * -(K : ℤ)) (2 * K),
          ∑ z ∈ Ioc (2 * -(K : ℤ)) (2 * K), (if (x + y + z) % 2 = 0 then
            max (R - Real.sqrt ((x : ℝ) ^ 2 + (y : ℝ) ^ 2 + (z : ℝ) ^ 2)) 0 else 0)
    set I := ∫ t in -R..R, ∑ y ∈ Ioc (2 * -(K : ℤ)) (2 * K), ∑ x ∈ Ioc (2 * -(K : ℤ)) (2 * K),
          max (R - Real.sqrt (((y : ℝ) ^ 2 + t ^ 2) + (x : ℝ) ^ 2)) 0
    set P := ∑ y ∈ Ioc (2 * -(K : ℤ)) (2 * K),
          (if |(y : ℝ)| ≤ R then R ^ 3 - 3 * R * (y : ℝ) ^ 2 + 2 * |(y : ℝ)| ^ 3 else 0)
    have e : S - π * R ^ 4 / 6 = (S - (1 / 2) * I) + (1 / 2) * (I - π / 3 * P) + π / 6 * (P - R ^ 4) := by
      ring
    rw [e]
    have h1 := abs_le.1 hA; have h2 := abs_le.1 hB; have h3 := abs_le.1 hC
    have hpi : 0 < π := Real.pi_pos
    rw [abs_le]; constructor <;> nlinarith
  have hR0 : 0 < R := by linarith
  set K := ⌈R⌉₊ with hKdef
  have hK1 : R ≤ K := Nat.le_ceil R
  have hK2 : (K : ℝ) < R + 1 := Nat.ceil_lt_add_one hR0.le
  have hK : R + 1 ≤ 2 * K := by linarith
  have hT : 0 < δ * R := by positivity
  refine (radial_param R η (δ * R) H K hR hη hη1 hT hK).trans ?_
  set u := Real.sqrt R with hu
  have hu2 : u ^ 2 = R := Real.sq_sqrt hR0.le
  have hu1 : 1 ≤ u := by rw [hu]; exact Real.one_le_sqrt.2 hR
  have hRu : R * u = u ^ 3 := by rw [← hu2]; ring
  have hpi2 : 4 ≤ π ^ 2 := by nlinarith [Real.two_le_pi]
  have hpi4 : π ≤ 4 := Real.pi_le_four
  have hη3 : 0 < η ^ 3 := by positivity
  have hη3' : 1 ≤ 1 / η ^ 3 := by rw [le_div_iff₀ hη3, one_mul]; exact pow_le_one₀ hη.le hη1
  have hH : (0 : ℝ) < H + 1 := by positivity
  -- the square roots
  set s2 := Real.sqrt (2 ^ 2 / (2 * R)) with hs2
  set s1 := Real.sqrt (1 ^ 2 / (1 * R)) with hs1
  have hs2p : 0 < s2 := Real.sqrt_pos.2 (by positivity)
  have hs1p : 0 < s1 := Real.sqrt_pos.2 (by positivity)
  have hs2sq : s2 ^ 2 = 2 / R := by rw [hs2, Real.sq_sqrt (by positivity)]; field_simp
  have hs1sq : s1 ^ 2 = 1 / R := by rw [hs1, Real.sq_sqrt (by positivity)]; field_simp
  have hRs2 : R * s2 ≤ 2 * u := by
    have : (R * s2) ^ 2 ≤ (2 * u) ^ 2 := by
      rw [mul_pow, hs2sq, mul_pow, hu2]; field_simp; nlinarith
    nlinarith [sq_nonneg (R * s2 - 2 * u), sq_nonneg (R * s2 + 2 * u), mul_pos hR0 hs2p]
  have hs2i : 1 / s2 ≤ u := by
    rw [div_le_iff₀ hs2p]
    have : (u * s2) ^ 2 = 2 := by rw [mul_pow, hu2, hs2sq]; field_simp
    nlinarith [mul_pos (by linarith : (0:ℝ) < u) hs2p]
  have hRs1 : R * s1 = u := by
    have h : (R * s1) ^ 2 = u ^ 2 := by rw [mul_pow, hs1sq, hu2]; field_simp
    have h0 : 0 ≤ R * s1 := by positivity
    nlinarith [sq_nonneg (R * s1 - u), sq_nonneg (R * s1 + u)]
  have hs1i : 1 / s1 = u := by
    rw [div_eq_iff hs1p.ne']
    have h : (u * s1) ^ 2 = 1 := by rw [mul_pow, hu2, hs1sq]; field_simp
    have h0 : 0 ≤ u * s1 := by positivity
    nlinarith [sq_nonneg (u * s1 - 1)]
  -- the pieces
  set F2 := 10 * 1 * (H + 1) * (1 / η ^ 3 * R * s2 + 1 / s2) with hF2
  set F1 := 10 * 1 * (H + 1) * (1 / η ^ 3 * R * s1 + 1 / s1) with hF1
  set Q := 2 * R * 1 / (π ^ 2 * (H + 1)) with hQ
  have hF2b : F2 ≤ 30 * (H + 1) / η ^ 3 * u := by
    have : 1 / η ^ 3 * R * s2 + 1 / s2 ≤ 3 * u / η ^ 3 := by
      have e : 1 / η ^ 3 * R * s2 = (R * s2) / η ^ 3 := by ring
      rw [e]
      have : u ≤ u / η ^ 3 := by rw [le_div_iff₀ hη3]; nlinarith [pow_le_one₀ hη.le hη1 (n := 3)]
      have : R * s2 / η ^ 3 ≤ 2 * u / η ^ 3 := div_le_div_of_nonneg_right hRs2 hη3.le
      have e2 : 3 * u / η ^ 3 = 2 * u / η ^ 3 + u / η ^ 3 := by ring
      linarith
    calc F2 ≤ 10 * 1 * (H + 1) * (3 * u / η ^ 3) := by rw [hF2]; gcongr
      _ = _ := by ring
  have hF1b : F1 ≤ 20 * (H + 1) / η ^ 3 * u := by
    have : 1 / η ^ 3 * R * s1 + 1 / s1 ≤ 2 * u / η ^ 3 := by
      rw [show 1 / η ^ 3 * R * s1 = (R * s1) / η ^ 3 by ring, hRs1, hs1i]
      have : u ≤ u / η ^ 3 := by rw [le_div_iff₀ hη3]; nlinarith [pow_le_one₀ hη.le hη1 (n := 3)]
      have e2 : 2 * u / η ^ 3 = u / η ^ 3 + u / η ^ 3 := by ring
      linarith
    calc F1 ≤ 10 * 1 * (H + 1) * (2 * u / η ^ 3) := by rw [hF1]; gcongr
      _ = _ := by ring
  have hQb : Q ≤ R / (2 * (H + 1)) := by
    rw [hQ, div_le_div_iff₀ (by positivity) (by positivity)]
    nlinarith [mul_le_mul_of_nonneg_right hpi2 (mul_pos hR0 hH).le]
  have hQ0 : 0 ≤ Q := by positivity
  have hF20 : 0 ≤ F2 := by positivity
  have hF10 : 0 ≤ F1 := by positivity
  have hK2R : (K : ℝ) ≤ 2 * R := by linarith
  have hK0 : (0 : ℝ) ≤ K := Nat.cast_nonneg K
  have hd : 4 / (3 * R) + 4 / (3 * (δ * R)) = 4 / 3 * (1 + 1 / δ) / R := by field_simp
  have hd' : 1 / (3 * R) + 1 / (3 * (δ * R)) = 1 / 3 * (1 + 1 / δ) / R := by field_simp
  have hδi : 0 < 1 + 1 / δ := by positivity
  have p1 : (4 * (K : ℝ)) ^ 2 * (4 / (3 * R) + 4 / (3 * (δ * R))) ≤ 86 * (1 + 1 / δ) * R := by
    rw [hd]
    have h : (4 * (K : ℝ)) ^ 2 ≤ 64 * R ^ 2 := by nlinarith
    calc (4 * (K : ℝ)) ^ 2 * (4 / 3 * (1 + 1 / δ) / R) ≤ 64 * R ^ 2 * (4 / 3 * (1 + 1 / δ) / R) :=
          mul_le_mul_of_nonneg_right h (by positivity)
      _ = 256 / 3 * (1 + 1 / δ) * R := by field_simp; ring
      _ ≤ _ := by nlinarith
  have p2 : 2 * (2 * (δ * R) + 2) ^ 2 ≤ 16 * δ * R ^ 2 + 16 := by
    have : δ ^ 2 ≤ δ := by nlinarith
    nlinarith [sq_nonneg (2 * (δ * R) - 2), mul_le_mul_of_nonneg_right this (sq_nonneg R)]
  have p3 : (K : ℝ) + R / 2 + 6 ≤ 9 * R := by linarith
  have inner4 : F2 + Q + (η * R + 2) ≤ 30 * (H + 1) / η ^ 3 * u + R / (2 * (H + 1)) + (η * R + 2) := by
    linarith
  have p4 : 4 * (K : ℝ) * (4 * (2 * (F2 + Q + (η * R + 2)))) ≤
      1920 * (H + 1) / η ^ 3 * u ^ 3 + 32 / (H + 1) * R ^ 2 + 64 * η * R ^ 2 + 128 * R := by
    have h1 : 4 * (K : ℝ) * (4 * (2 * (F2 + Q + (η * R + 2)))) ≤
        64 * R * (F2 + Q + (η * R + 2)) := by
      have hX : 0 ≤ F2 + Q + (η * R + 2) := by positivity
      nlinarith [mul_le_mul_of_nonneg_right hK2R hX]
    have h2 : 64 * R * (F2 + Q + (η * R + 2)) ≤
        64 * R * (30 * (H + 1) / η ^ 3 * u + R / (2 * (H + 1)) + (η * R + 2)) :=
      mul_le_mul_of_nonneg_left inner4 (by positivity)
    have e : 64 * R * (30 * (H + 1) / η ^ 3 * u + R / (2 * (H + 1)) + (η * R + 2)) =
        1920 * (H + 1) / η ^ 3 * (R * u) + 32 / (H + 1) * R ^ 2 + 64 * η * R ^ 2 + 128 * R := by
      field_simp; ring
    rw [hRu] at e; linarith
  have p5 : 1 / 2 * ((2 * (F1 + Q + (η * R + 2)) + 2 * ((2 * K : ℕ) : ℝ) *
      (1 / (3 * R) + 1 / (3 * (δ * R))) + (2 * (δ * R) + 2)) * (2 * R)) ≤
      40 * (H + 1) / η ^ 3 * u ^ 3 + 1 / (H + 1) * R ^ 2 + 2 * η * R ^ 2 + 2 * δ * R ^ 2 +
        8 / 3 * (1 + 1 / δ) * R + 6 * R := by
    push_cast
    rw [hd']
    have e : 1 / 2 * ((2 * (F1 + Q + (η * R + 2)) + 2 * (2 * (K : ℝ)) * (1 / 3 * (1 + 1 / δ) / R) +
        (2 * (δ * R) + 2)) * (2 * R)) =
        2 * R * F1 + 2 * R * Q + 2 * η * R ^ 2 + 4 / 3 * (1 + 1 / δ) * K + 2 * δ * R ^ 2 + 6 * R := by
      field_simp; ring
    rw [e]
    have a1 : 2 * R * F1 ≤ 40 * (H + 1) / η ^ 3 * u ^ 3 := by
      calc 2 * R * F1 ≤ 2 * R * (20 * (H + 1) / η ^ 3 * u) := by gcongr
        _ = 40 * (H + 1) / η ^ 3 * (R * u) := by ring
        _ = _ := by rw [hRu]
    have a2 : 2 * R * Q ≤ 1 / (H + 1) * R ^ 2 := by
      calc 2 * R * Q ≤ 2 * R * (R / (2 * (H + 1))) := by gcongr
        _ = _ := by field_simp
    have a3 : 4 / 3 * (1 + 1 / δ) * (K : ℝ) ≤ 8 / 3 * (1 + 1 / δ) * R := by nlinarith
    linarith
  have p6 : π / 6 * (R + 1) ≤ 2 * R := by nlinarith
  have hfin : (18 * δ + 66 * η + 33 / (H + 1)) * R ^ 2 =
      16 * δ * R ^ 2 + 32 / (H + 1) * R ^ 2 + 64 * η * R ^ 2 + 1 / (H + 1) * R ^ 2 +
        2 * η * R ^ 2 + 2 * δ * R ^ 2 := by field_simp; ring
  have hfin2 : 1960 * (H + 1) / η ^ 3 * u ^ 3 =
      1920 * (H + 1) / η ^ 3 * u ^ 3 + 40 * (H + 1) / η ^ 3 * u ^ 3 := by ring
  have hpos : 0 ≤ (1 + 1 / δ) * R := by positivity
  nlinarith

end QOU.Radial
